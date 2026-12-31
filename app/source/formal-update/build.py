"""Rebuild the formal 1.1.2 updater over the exact approved APK payload."""
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import zipfile


HERE = Path(__file__).resolve().parent
ROOT = Path(os.environ.get('HUIKE_WORKSPACE', HERE.parents[3])).resolve()
TOOLS = ROOT.parent / '工具/迁入工具集/开发工具'
SDK = TOOLS / '迁入工具集/安卓SDK'
BT = SDK / 'build-tools/35.0.0'
JDK = next((TOOLS / '迁入工具集/Java开发工具').glob('jdk-17*/bin/java.exe')).parent
ANDROID = SDK / 'platforms/android-35/android.jar'
APKTOOL = TOOLS / '构建工具/Apktool.jar'
BASE_SHA = '3d6fa39871f2718741bc19a5e943970c0b26356f88a9f0660882eaaa6e1be977'
# formal-ui rebuilds the exact payload using a different DEFLATE encoder.
REBUILT_UI_SHA = '0b97ad163ea63f9b4e0ecb91ce48709e2eb735f9a84423b95bff8895d0f9eea2'
CERT_SHA = 'b8b347828462c8eac90e0de3ba92f54a8cbd15812f13fef566ac0cc9b8b56a81'
PKG = 'Lcom/ache/replay/'


def run(*args, **options):
    return subprocess.run([str(x) for x in args], check=True, **options).stdout


def replace_once(file, old, new):
    text = file.read_text(encoding='utf-8')
    if text.count(old) != 1:
        raise ValueError(f'Unexpected anchor count in {file.name}')
    file.write_text(text.replace(old, new), encoding='utf-8', newline='\n')


def wire_entries(decoded):
    smali = decoded / 'smali/com/ache/replay'
    resume = f'    invoke-direct {{p0}}, {PKG}MainActivity;->ensureGameWatch()V'
    replace_once(smali / 'MainActivity.smali', resume, resume + f'\n\n    invoke-static {{p0}}, {PKG}UpdateChecker;->checkOnLaunch(Landroid/app/Activity;)V')

    dispatch = '    :cond_0\n    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I'
    update = f'''    :cond_0
    const-string v0, "checkUpdate"
    invoke-virtual {{v0, p1}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :dispatch_existing
    invoke-static {{p0}}, {PKG}UpdateChecker;->checkNow(Landroid/app/Activity;)V
    return-void

    :dispatch_existing
    invoke-virtual {{p1}}, Ljava/lang/String;->hashCode()I'''
    replace_once(smali / 'TrialSettings.smali', dispatch, update)

    about = f'''    invoke-direct {{v1, p0}}, {PKG}TrialRecord$$ExternalSyntheticLambda18;-><init>({PKG}TrialRecord;)V

    invoke-direct {{p0, v0, v1}}, {PKG}TrialRecord;->line(Ljava/lang/String;Ljava/lang/Runnable;)V'''
    replace_once(smali / 'TrialRecord.smali', about, about + f'''

    const-string v0, "检查更新"
    invoke-static {{p0}}, {PKG}UpdateChecker;->manualAction(Landroid/app/Activity;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-direct {{p0, v0, v1}}, {PKG}TrialRecord;->line(Ljava/lang/String;Ljava/lang/Runnable;)V''')

    settings = decoded / 'assets/trial/settings.html'
    replace_once(settings, "'logs','about','back'", "'logs','about','checkUpdate','back'")
    replace_once(settings, "${link('about','关于')}", "${link('about','关于')}${link('checkUpdate','检查更新')}")


def payload_changed(old, new):
    with zipfile.ZipFile(old) as src, zipfile.ZipFile(new) as dst:
        names = set(src.namelist()) | set(dst.namelist())
        return {name for name in names if not name.startswith('META-INF/') and
                (name not in src.NameToInfo or name not in dst.NameToInfo or src.read(name) != dst.read(name))}


def main():
    work = Path.cwd()
    if work.parent != ROOT / '测试临时':
        raise ValueError('Run inside this task’s test directory under 测试临时')
    base = work / 'baseline.apk'
    if hashlib.sha256(base.read_bytes()).hexdigest() not in (BASE_SHA, REBUILT_UI_SHA):
        raise ValueError('Wrong base APK')
    os.environ.update(TEMP=str(work), TMP=str(work))
    java = [JDK / 'java.exe', f'-Djava.io.tmpdir={work}']
    apktool = [*java, '-jar', APKTOOL]
    run(JDK / 'javac.exe', '--release', '8', '-encoding', 'UTF-8', '-classpath', ANDROID,
        '-d', 'updater-classes', HERE / 'UpdateChecker.java', HERE / 'Bindings.java')
    classes = sorted(Path('updater-classes/com/ache/replay').glob('UpdateChecker*.class'))
    run(*java, '-cp', BT / 'lib/d8.jar', 'com.android.tools.r8.D8', '--min-api', '26',
        '--lib', ANDROID, '--output', '.', *classes)
    with zipfile.ZipFile(base) as src, zipfile.ZipFile('updater.apk', 'w') as updater:
        updater.writestr('AndroidManifest.xml', src.read('AndroidManifest.xml'))
        updater.writestr('resources.arsc', src.read('resources.arsc'))
        updater.write('classes.dex')
    run(*apktool, 'd', '-r', '-o', 'updater', 'updater.apk')
    run(*apktool, 'd', '-r', '-o', 'patched', 'baseline.apk')
    target = Path('patched/smali/com/ache/replay')
    for old in target.glob('UpdateChecker*.smali'):
        old.unlink()
    for smali in Path('updater/smali/com/ache/replay').glob('UpdateChecker*.smali'):
        shutil.copyfile(smali, target / smali.name)
    wire_entries(Path('patched'))

    run(*apktool, 'b', '-o', 'patched.apk', 'patched')
    with zipfile.ZipFile('patched.apk') as patched, zipfile.ZipFile(base) as src, zipfile.ZipFile('unsigned.apk', 'x') as dst:
        replacement = {'classes.dex', 'assets/trial/settings.html'}
        for entry in src.infolist():
            name = entry.filename
            if name.startswith('META-INF/') and name.upper().endswith(('.SF', '.RSA', '.DSA', '.EC', '/MANIFEST.MF')):
                continue
            dst.writestr(entry, (patched if name in replacement else src).read(name))
    assert payload_changed(base, 'unsigned.apk') == replacement
    sign(java)
    verify(java, base, replacement)


def sign(java):
    run(BT / 'zipalign.exe', '-p', '4', 'unsigned.apk', 'aligned.apk')
    signing = ROOT / '签名'
    credentials = (signing / '签名信息与密码.txt').read_text(encoding='utf-8-sig')

    def field(label):
        return re.search(r'^\s*' + label + r'\s*[:：=]\s*(.+?)\s*$', credentials, re.M)[1]

    signer = [*java, '-jar', BT / 'lib/apksigner.jar']
    run(*signer, 'sign', '--ks', next(signing.glob('*.jks')), '--ks-key-alias', field('别名'),
        '--ks-pass', 'env:HK_STORE', '--key-pass', 'env:HK_KEY', '--v1-signing-enabled', 'false',
        '--v2-signing-enabled', 'true', '--v3-signing-enabled', 'true', '--v4-signing-enabled', 'false',
        '--out', 'signed.apk', 'aligned.apk', env=dict(os.environ, HK_STORE=field('密钥库密码'), HK_KEY=field('密钥密码')))


def verify(java, base, replacement):
    signer = [*java, '-jar', BT / 'lib/apksigner.jar']
    for apk in ('previous.apk', 'baseline.apk', 'signed.apk'):
        verdict = run(*signer, 'verify', '--verbose', '--print-certs', apk, capture_output=True, text=True)
        assert 'Number of signers: 1' in verdict and CERT_SHA in verdict
        assert all(re.search(r'Verified using v' + version + r' scheme .*: true', verdict) for version in ('2', '3'))
        manifest = run(BT / 'aapt.exe', 'dump', 'badging', apk, capture_output=True).decode('utf-8', errors='replace')
        expected = "versionCode='12' versionName='1.1.1'" if apk == 'previous.apk' else "versionCode='14' versionName='1.1.2'"
        assert "package: name='com.yshuilu.xy' " + expected in manifest
        assert "sdkVersion:'26'" in manifest and "targetSdkVersion:'34'" in manifest
        print(apk, expected, 'v2/v3', CERT_SHA)
    run(BT / 'zipalign.exe', '-c', '-p', '4', 'signed.apk')
    assert payload_changed(base, 'signed.apk') == replacement
    with zipfile.ZipFile('signed.apk') as result:
        assert result.testzip() is None
    signed = Path('signed.apk')
    print('Signed APK:', signed.stat().st_size, hashlib.sha256(signed.read_bytes()).hexdigest(), flush=True)


if __name__ == '__main__':
    main()
