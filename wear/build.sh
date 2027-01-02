#!/bin/bash
# Пересобрать части, которые нужны выпуску на Mac (там нет Android SDK):
#   wear/prebuilt/IRON-watch-unsigned.apk — приложение для часов, подписывается в release.sh;
#   apk-src/smali_classes2                 — связь с часами для телефона.
# Нужны ANDROID_HOME, gradle 8.14+, java 17+ и ~/tools/apktool.jar. Запускать после любых правок в wear/.
set -e
cd "$(dirname "$0")"
gradle -q :watch:assembleRelease :phonelink:assembleRelease
mkdir -p prebuilt && cp watch/build/outputs/apk/release/watch-release-unsigned.apk prebuilt/IRON-watch-unsigned.apk
T=$(mktemp -d)
java -jar ~/tools/apktool.jar d -q -r -f phonelink/build/outputs/apk/release/phonelink-release-unsigned.apk -o "$T/p"
rm "$T"/p/smali/com/iron/tracker/MainActivity*.smali   # заглушка, настоящая — в apk-src/smali
rm -rf ../apk-src/smali_classes2 && mv "$T/p/smali" ../apk-src/smali_classes2
# библиотека Google ссылается на свои строки по номерам: закрепляем те же номера в ресурсах телефона
java -jar ~/tools/apktool.jar d -q -s -f phonelink/build/outputs/apk/release/phonelink-release-unsigned.apk -o "$T/r"
R=../apk-src/res
grep -rhoE '0x7f0[0-9a-f]{5}' ../apk-src/smali_classes2 | sort -u > "$T/used"
{ echo '<?xml version="1.0" encoding="utf-8"?>'; echo '<resources>'
  grep -F -f "$T/used" "$T/r/res/values/public.xml"; echo '</resources>'; } > $R/values/public.xml
if grep -vE 'type="string"|name="common_full_open_on_phone"' $R/values/public.xml | grep '<public'; then echo 'Новые ресурсы библиотеки: добавь их в apk-src/res'; exit 1; fi
cp "$T/r/res/values-ru/strings.xml" $R/values/strings_gms.xml
cp $R/drawable/ic_stat.xml $R/drawable/common_full_open_on_phone.xml
rm -rf "$T"
echo "Готово: $(du -h prebuilt/IRON-watch-unsigned.apk | cut -f1) часы, $(find ../apk-src/smali_classes2 -name '*.smali' | wc -l | tr -d ' ') классов для телефона"
