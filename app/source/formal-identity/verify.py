"""Verify the signed identity build in the same task directory as build.py."""
import os
import re
import sys
import zipfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from build import APKTOOL, APP, BT, JDK, OLD, run


def check_identity_dump(args, *members):
    aapt = BT / 'aapt.exe'
    old = run(aapt, 'dump', *args, 'baseline.apk', *members, capture_output=True)
    new = run(aapt, 'dump', *args, 'signed.apk', *members, capture_output=True)
    assert old.replace(OLD.encode(), APP.encode()) == new


def main():
    check_identity_dump(('xmltree',), 'AndroidManifest.xml')
    check_identity_dump(('--values', 'resources'))
    work = Path.cwd()
    os.environ.update(TEMP=str(work), TMP=str(work))
    java = [JDK / 'java.exe', f'-Djava.io.tmpdir={work}', '-jar', APKTOOL]
    for apk, folder in [('baseline.apk', 'verify-base'), ('signed.apk', 'verify-result')]:
        run(*java, 'd', '-r', '-o', folder, apk)

    before = Path('verify-base/smali')
    after = Path('verify-result/smali')
    classes = {p.relative_to(before) for p in before.rglob('*.smali')}
    assert classes == {p.relative_to(after) for p in after.rglob('*.smali')}
    updater_files = {'UpdateChecker.smali', 'UpdateChecker$1.smali', 'UpdateChecker$Notice.smali'}
    for name in classes:
        old = (before / name).read_text(encoding='utf8')
        new = (after / name).read_text(encoding='utf8')
        if name.name not in updater_files:
            assert new == old.replace(OLD, APP), name

    app = after / 'com/ache/replay'
    checker = (app / 'UpdateChecker.smali').read_text(encoding='utf8')
    for required in ('version-io.yunsvoid.huike.json', 'announcement.json', 'applicationId',
                     'https://github.com/YunsVoid/huike/releases/download/', '->newer(', 'enabled', 'title', 'content'):
        assert required in checker, required
    assert not re.search(r'"version\.json"|game-replay-updates', checker)
    for name, call in [('MainActivity', 'checkOnLaunch'), ('TrialSettings', 'checkNow'),
                       ('TrialRecord', 'manualAction'), ('TrialHome', 'showAnnouncement')]:
        code = (app / f'{name}.smali').read_text(encoding='utf8')
        assert f'UpdateChecker;->{call}(' in code
    with zipfile.ZipFile('baseline.apk') as source, zipfile.ZipFile('signed.apk') as signed:
        assert signed.read('assets/trial/settings.html') == source.read('assets/trial/settings.html')
    print(f'PASS: manifest/resources identity, {len(classes)} DEX classes, custom actions and update entry points')


if __name__ == '__main__':
    main()
