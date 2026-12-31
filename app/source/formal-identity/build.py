"""Run with Python in a fresh task subdirectory under 测试临时.

Supply baseline.apk (the already signed com.yshuilu.xy updater-fix APK matching
BASE_SHA) and previous.apk (the official 1.1.1 APK for certificate comparison).
Local SDK, Apktool 3.0.3, JDK, Git and the original signing setup are required.
The updater repair is already in baseline.apk; no formal-update sources are used.
The identity and channel changes are applied to the baseline and signed.apk is
written in the task directory. Neither APK input nor signing files are modified.
"""
import hashlib
import os
from pathlib import Path
import re
import struct
import subprocess
import zipfile


HERE = Path(__file__).resolve().parent
ROOT = Path(os.environ.get('HUIKE_WORKSPACE', HERE.parents[3])).resolve()
TOOLS = ROOT.parent / '工具/迁入工具集/开发工具'
BT = TOOLS / '迁入工具集/安卓SDK/build-tools/35.0.0'
JDK = next((TOOLS / '迁入工具集/Java开发工具').glob('jdk-17*/bin/java.exe')).parent
APKTOOL = TOOLS / '构建工具/Apktool.jar'
CERT_SHA = 'b8b347828462c8eac90e0de3ba92f54a8cbd15812f13fef566ac0cc9b8b56a81'


BASE_SHA = '0d1b0dfb0824196b776474cf70c18b2226c7aa48ee637f70cf8f3fc17ed9e434'
OLD = 'com.yshuilu.xy'
APP = 'io.yunsvoid.huike'
PAYLOAD = {'AndroidManifest.xml', 'resources.arsc', 'classes.dex'}


def run(*args, **options):
    return subprocess.run([str(x) for x in args], check=True, **options).stdout


def payload_changed(old, new):
    with zipfile.ZipFile(old) as src, zipfile.ZipFile(new) as dst:
        names = set(src.namelist()) | set(dst.namelist())
        return {name for name in names if not name.startswith('META-INF/') and
                (name not in src.NameToInfo or name not in dst.NameToInfo or src.read(name) != dst.read(name))}


def chunks(data, start):
    while start < len(data):
        kind, header, size = struct.unpack_from('<HHI', data, start)
        if not 8 <= header <= size <= len(data) - start:
            raise ValueError('Invalid Android resource chunk')
        yield start, kind, header, size
        start += size


def utf16(text):
    return text.encode('utf-16le')


def rename_manifest(data):
    kind, header, size = struct.unpack_from('<HHI', data)
    assert kind == 3 and size == len(data)
    pool, kind, pool_header, pool_size = next(chunks(data, header))
    assert kind == 1
    count, styles, flags, strings_start, styles_start = struct.unpack_from('<5I', data, pool + 8)
    assert not styles and not styles_start and not flags & 0x100  # Known UTF-16, unstyled manifest pool.
    offsets = struct.unpack_from(f'<{count}I', data, pool + pool_header)
    strings_base = pool + strings_start
    old = struct.pack('<H', len(OLD)) + utf16(OLD) + b'\0\0'
    new = struct.pack('<H', len(APP)) + utf16(APP) + b'\0\0'
    matches = [offset for offset in offsets if data.startswith(old, strings_base + offset)]
    assert len(matches) == 1
    offset = matches[0]
    start = strings_base + offset
    padding = (len(old) - len(new)) % 4
    delta = len(new) + padding - len(old)
    output = bytearray(data[:start] + new + b'\0' * padding + data[start + len(old):])
    struct.pack_into('<I', output, 4, size + delta)
    struct.pack_into('<I', output, pool + 4, pool_size + delta)
    for index, previous in enumerate(offsets):
        if previous > offset:
            struct.pack_into('<I', output, pool + pool_header + 4 * index, previous + delta)
    return output


def rename_resource_package(data):
    kind, header, size, package_count = struct.unpack_from('<HHII', data)
    assert kind == 2 and size == len(data) and package_count == 1
    packages = [(offset, h) for offset, chunk, h, _ in chunks(data, header) if chunk == 0x0200]
    assert len(packages) == 1
    offset, package_header = packages[0]
    assert package_header >= 284 and struct.unpack_from('<I', data, offset + 8)[0] == 0x7f
    name = offset + 12  # ResTable_package.name[128], UTF-16.
    assert data[name:name + 256] == utf16(OLD).ljust(256, b'\0')
    return data[:name] + utf16(APP).ljust(256, b'\0') + data[name + 256:]


def rewrite_identity(directory):
    allowed = {
        'AutoRecordActivity', 'BootReceiver', 'GameWatchService', 'MainActivity', 'MainActivity$13',
        'QuickClipButton', 'ReplayService', 'TrialFiles', 'TrialFiles$ExportRow', 'TrialHome', 'TrialSettings',
    }
    written = set()
    for file in directory.rglob('*.smali'):
        original = file.read_text(encoding='utf-8')
        if OLD in original:
            assert file.stem in allowed, file
            file.write_text(original.replace(OLD, APP), encoding='utf-8', newline='\n')
            written.add(file.stem)
    assert written == allowed


def sign_and_verify(java):
    signer = [*java, '-jar', BT / 'lib/apksigner.jar']
    signing = ROOT / '签名'
    credentials = (signing / '签名信息与密码.txt').read_text(encoding='utf-8-sig')

    def field(label):
        return re.search(r'^\s*' + label + r'\s*[:：=]\s*(.+?)\s*$', credentials, re.M)[1]

    run(BT / 'zipalign.exe', '-p', '4', 'unsigned.apk', 'aligned.apk')
    run(*signer, 'sign', '--ks', next(signing.glob('*.jks')), '--ks-key-alias', field('别名'),
        '--ks-pass', 'env:HK_STORE', '--key-pass', 'env:HK_KEY', '--v1-signing-enabled', 'false',
        '--v2-signing-enabled', 'true', '--v3-signing-enabled', 'true', '--v4-signing-enabled', 'false',
        '--out', 'signed.apk', 'aligned.apk', env=dict(os.environ, HK_STORE=field('密钥库密码'), HK_KEY=field('密钥密码')))
    for apk, package, code, version in [('previous.apk', OLD, 12, '1.1.1'), ('baseline.apk', OLD, 14, '1.1.2'),
                                        ('signed.apk', APP, 14, '1.1.2')]:
        verdict = run(*signer, 'verify', '--verbose', '--print-certs', apk, capture_output=True, text=True)
        assert 'Number of signers: 1' in verdict and CERT_SHA in verdict
        assert all(re.search(r'Verified using v' + v + r' scheme .*: true', verdict) for v in ('2', '3'))
        badging = run(BT / 'aapt.exe', 'dump', 'badging', apk, capture_output=True).decode('utf-8', errors='replace')
        assert f"package: name='{package}' versionCode='{code}' versionName='{version}'" in badging
        assert "sdkVersion:'26'" in badging and "targetSdkVersion:'34'" in badging
        assert "launchable-activity: name='com.ache.replay.SplashActivity'" in badging
        print(apk, package, version, code, 'v2/v3', CERT_SHA, flush=True)
    run(BT / 'zipalign.exe', '-c', '-p', '4', 'signed.apk')
    assert payload_changed('baseline.apk', 'signed.apk') == PAYLOAD
    with zipfile.ZipFile('signed.apk') as signed:
        assert signed.testzip() is None
        for name in signed.namelist():
            data = signed.read(name)
            assert OLD.encode() not in data and utf16(OLD) not in data, name
    asset = Path('signed.apk').read_bytes()
    print('Signed APK:', len(asset), hashlib.sha256(asset).hexdigest(), flush=True)


def main():
    work = Path.cwd()
    if work.parent != ROOT / '测试临时':
        raise ValueError('Run inside the task directory under 测试临时')
    base = Path('baseline.apk')
    if hashlib.sha256(base.read_bytes()).hexdigest() != BASE_SHA:
        raise ValueError('Wrong base APK')
    os.environ.update(TEMP=str(work), TMP=str(work))
    java = [JDK / 'java.exe', f'-Djava.io.tmpdir={work}']
    apktool = [*java, '-jar', APKTOOL]
    run(*apktool, 'd', '-r', '-o', 'patched', base)
    target = Path('patched/smali/com/ache/replay')
    rewrite_identity(target)
    patch = HERE / 'update-channel.patch'
    # The exact base APK digest above pins the context-free patch's input.
    run('git', 'apply', '--unidiff-zero', '--check', patch, cwd=target)
    run('git', 'apply', '--unidiff-zero', patch, cwd=target)
    run(*apktool, 'b', '-o', 'patched.apk', 'patched')
    with zipfile.ZipFile(base) as source, zipfile.ZipFile('patched.apk') as patched, \
            zipfile.ZipFile('unsigned.apk', 'x') as output:
        replacements = {
            'AndroidManifest.xml': rename_manifest(source.read('AndroidManifest.xml')),
            'resources.arsc': rename_resource_package(source.read('resources.arsc')),
            'classes.dex': patched.read('classes.dex'),
        }
        for entry in source.infolist():
            name = entry.filename
            if name.startswith('META-INF/') and name.upper().endswith(('.SF', '.RSA', '.DSA', '.EC', '/MANIFEST.MF')):
                continue
            output.writestr(entry, replacements[name] if name in replacements else source.read(name))
    sign_and_verify(java)


if __name__ == '__main__':
    main()
