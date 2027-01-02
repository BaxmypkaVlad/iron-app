#!/bin/bash
# Собрать «IRON Тест» — отдельное приложение com.iron.tracker.lab, которое ставится рядом с основной IRON.
# Ветка dist, version.json и ключ основной IRON не используются. Ключ теста в репозиторий не кладём: он публичный.
# Использование: LAB_KS=путь/lab.keystore LAB_KS_PASS=пароль lab/build.sh куда-положить.apk
set -e
cd "$(dirname "$0")/.."
: "${LAB_KS:?нужен путь к ключу теста}" "${LAB_KS_PASS:?нужен пароль ключа теста}"
OUT=${1:?куда положить APK}
VER=$(sed -n "s/^const APP_VERSION = '\([^']*\)'.*/\1/p" www/app.js); LAB=$(sed -n "s/^const LAB_VER = '\([^']*\)'.*/\1/p" lab/lab.js)
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
cp -r apk-src "$T/src"; rm -rf "$T/src/assets/www"; mkdir -p "$T/src/assets"; cp -r www "$T/src/assets/www"; cp lab/lab.js "$T/src/assets/www/"
python3 - "$T/src" "$VER" "$LAB" <<'PY'
import sys
src, ver, lab = sys.argv[1:]
def sub(f, pairs):
    p = f'{src}/{f}'; s = open(p, encoding='utf8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (f, a); s = s.replace(a, b)
    open(p, 'w', encoding='utf8').write(s)
import re
sub('AndroidManifest.xml', [('package="com.iron.tracker"', 'package="com.iron.tracker.lab"'), ('android:label="IRON"', 'android:label="IRON Тест"')])
sub('res/values/colors.xml', [('<color name="icon_bg">#ff0e0f11', '<color name="icon_bg">#ff4b3a8c')])
sub('assets/www/index.html', [('<script src="motion.js"></script>', '<script src="motion.js"></script>\n  <script src="lab.js"></script>')])
p = f'{src}/apktool.yml'; s = open(p).read()
s = re.sub(r"versionCode: .*", f"versionCode: '{lab}'", s); s = re.sub(r"versionName: .*", f"versionName: '{ver}-test{lab}'", s); open(p, 'w').write(s)
PY
java -jar ~/tools/apktool.jar b "$T/src" -o "$T/u.apk"
java -jar ~/tools/signer.jar -a "$T/u.apk" -o "$T/sig" --ks "$LAB_KS" --ksAlias lab --ksPass "$LAB_KS_PASS" --ksKeyPass "$LAB_KS_PASS"
cp "$T"/sig/*.apk "$OUT"; ls -la "$OUT"
