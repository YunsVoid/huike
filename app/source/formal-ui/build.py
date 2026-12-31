"""Rebuild the approved 1.1.2 UI changes over the exact earlier candidate."""
import hashlib
import os
from pathlib import Path
import shutil
import sys
import zipfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'formal-update'))
from build import ANDROID, APKTOOL, BT, JDK, ROOT, replace_once, run, sign, verify


BASE_SHA = '9b08aafeaaa45dcb756c0edcb876f81a3cbd7a74bbcc5ab4ecaa0ed15e03ca11'
UI_CLASSES = ('TrialUiAbout', 'TrialUiCaptureNotice', 'TrialUiEditor')
RELEASE_ZIP_TIME = (2026, 12, 31, 9, 18, 6)


def main():
    work = Path.cwd()
    if work.parent != ROOT / '测试临时':
        raise ValueError('Run inside a fresh task directory under 测试临时')
    base = Path('baseline.apk')
    if hashlib.sha256(base.read_bytes()).hexdigest() != BASE_SHA:
        raise ValueError('Wrong base APK')
    os.environ.update(TEMP=str(work), TMP=str(work))
    java = [JDK / 'java.exe', f'-Djava.io.tmpdir={work}']
    apktool = [*java, '-jar', APKTOOL]
    run(JDK / 'javac.exe', '--release', '8', '-encoding', 'UTF-8', '-classpath', ANDROID,
        '-d', 'ui-classes', HERE / 'Bindings.java', *(HERE.parent / f'{name}.java' for name in UI_CLASSES))
    classes = sorted(file for name in UI_CLASSES for file in
                     Path('ui-classes/com/ache/replay').glob(f'{name}*.class'))
    run(*java, '-cp', BT / 'lib/d8.jar', 'com.android.tools.r8.D8', '--min-api', '26',
        '--lib', ANDROID, '--classpath', 'ui-classes', '--output', '.', *classes)
    with zipfile.ZipFile(base) as src, zipfile.ZipFile('ui.apk', 'x') as ui:
        for name in ('AndroidManifest.xml', 'resources.arsc'):
            ui.writestr(name, src.read(name))
        ui.write('classes.dex')
    run(*apktool, 'd', '-r', '-o', 'ui', 'ui.apk')
    run(*apktool, 'd', '-r', '-o', 'patched', base)
    target = Path('patched/smali/com/ache/replay')
    for name in UI_CLASSES:
        for old in target.glob(f'{name}*.smali'):
            old.unlink()
        for new in Path('ui/smali/com/ache/replay').glob(f'{name}*.smali'):
            shutil.copyfile(new, target / new.name)
    # Keep the footer margin a float after v10 held LayoutParams.
    replace_once(target / 'SettingsActivity.smali',
                 '    .line 1130\n    const/high16 v5, 0x40c00000    # 6.0f',
                 '    const/high16 v10, 0x41200000    # 10.0f\n\n'
                 '    .line 1130\n    const/high16 v5, 0x40c00000    # 6.0f')
    run(*apktool, 'b', '-o', 'patched.apk', 'patched')
    with zipfile.ZipFile(base) as src, zipfile.ZipFile('patched.apk') as patched, \
            zipfile.ZipFile('unsigned.apk', 'x') as dst:
        for entry in src.infolist():
            name = entry.filename
            if name.startswith('META-INF/') and name.upper().endswith(('.SF', '.RSA', '.DSA', '.EC', '/MANIFEST.MF')):
                continue
            entry.date_time = RELEASE_ZIP_TIME
            dst.writestr(entry, (patched if name == 'classes.dex' else src).read(name))
    sign(java)
    verify(java, base, {'classes.dex'})


if __name__ == '__main__':
    main()
