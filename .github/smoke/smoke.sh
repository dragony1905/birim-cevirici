#!/bin/bash
# Emülatörde Birim Çevirici'yi kurar, her sekmeyi açar, yazı alanlarına yazar, sonuçları kontrol eder;
# ekran görüntüsü, kontrol sonuçları ve çökme kaydı toplar.
set -u
OUT=smoke-out; mkdir -p $OUT
P=com.dragony.birimcevirici
adb root || true; sleep 4; adb wait-for-device
adb install -r -g app/build/outputs/apk/debug/app-debug.apk 2>&1 | tee $OUT/install.txt
adb logcat -c
: > $OUT/checks.txt

dump() {
  adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1
  adb pull /sdcard/ui.xml $OUT/ui.xml >/dev/null 2>&1
}

# Yazıya (text / content-desc) ya da id'ye (id:xyz) dokunur
tap() {
  dump
  local b
  b=$(python3 - "$1" <<'PY'
import re,sys
t=open('smoke-out/ui.xml',encoding='utf-8').read()
q=sys.argv[1]
nodes=[m.group(0) for m in re.finditer(r'<node [^>]*>',t)]
def ok(n):
    if q.startswith('id:'): return f'resource-id="com.dragony.birimcevirici:id/{q[3:]}"' in n
    return f'text="{q}"' in n or f'content-desc="{q}"' in n
hits=[n for n in nodes if ok(n)]
hits.sort(key=lambda n: 0 if 'clickable="true"' in n else 1)
if hits:
    b=re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',hits[0])
    x1,y1,x2,y2=map(int,b.groups()); print((x1+x2)//2,(y1+y2)//2)
PY
)
  echo "tap '$1' -> ${b:-YOK}" | tee -a $OUT/steps.txt
  [ -n "$b" ] && adb shell input tap $b
  sleep 2
}

# Ekranda (text içinde) aranan yazı var mı
check() {
  dump
  if python3 - "$1" "$2" <<'PY'
import re,sys
t=open('smoke-out/ui.xml',encoding='utf-8').read()
q=sys.argv[2]
sys.exit(0 if re.search(r'text="[^"]*'+re.escape(q)+r'[^"]*"',t) else 1)
PY
  then echo "GECTI  $1 ($2)" | tee -a $OUT/checks.txt
  else echo "KALDI  $1 ($2)" | tee -a $OUT/checks.txt; fi
}

shot() { sleep 1; adb exec-out screencap -p > $OUT/$1.png; }
clear_field() { adb shell input keyevent KEYCODE_MOVE_END; for i in $(seq 1 26); do adb shell input keyevent 67; done; }
# Klavye açıksa kapat (Geri tuşu yalnızca klavye görünürken)
hidekb() { if adb shell dumpsys input_method | grep -q "mInputShown=true"; then adb shell input keyevent 4; sleep 1; fi; }
SIZE=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); W=${SIZE%x*}; H=${SIZE#*x}
up() { adb shell input swipe $((W/2)) $((H*3/4)) $((W/2)) $((H/4)) 300; sleep 1; }
# Kategori çubuğunu başa sar (parmak sağa)
cats_start() { local y=$(python3 - <<'PY'
import re
t=open('smoke-out/ui.xml',encoding='utf-8').read()
m=re.search(r'resource-id="com.dragony.birimcevirici:id/cv_cat_scroll"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',t)
print((int(m.group(2))+int(m.group(4)))//2 if m else 0)
PY
); [ "$y" != "0" ] && for i in 1 2 3; do adb shell input swipe $((W/6)) $y $((W*5/6)) $y 200; done; sleep 1; }

# Kategoriyi bulana kadar çubuğu sola kaydırıp dokunur
tap_cat() { dump; cats_start; for i in 1 2 3 4 5 6 7; do
  dump; if grep -q "text=\"$1\"" $OUT/ui.xml; then tap "$1"; return; fi
  local y=$(python3 - <<'PY'
import re
t=open('smoke-out/ui.xml',encoding='utf-8').read()
m=re.search(r'resource-id="com.dragony.birimcevirici:id/cv_cat_scroll"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',t)
print((int(m.group(2))+int(m.group(4)))//2 if m else 0)
PY
); [ "$y" = "0" ] && break; adb shell input swipe $((W*4/5)) $y $((W/3)) $y 300; sleep 1; done
  echo "tap_cat '$1' -> YOK" | tee -a $OUT/steps.txt; }

adb shell monkey -p $P -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 8
shot 01-convert

# 1) Uzunluk: 250 cm -> inç
tap "id:cv_input"; clear_field; adb shell input text "250"; sleep 1
check "uzunluk alanina yazma" "250"
check "250 cm = 98,425 in" "98.425"
hidekb; shot 02-convert-250

# Virgüllü giriş
tap "id:cv_input"; clear_field; adb shell input text "12,5"; sleep 1
check "virgullu giris 12,5 cm" "4.9212"
hidekb

# 2) Sıcaklık
tap_cat "Temperature"; tap "id:cv_input"; clear_field; adb shell input text "100"; sleep 1
check "100 C = 212 F" "212"
hidekb; shot 03-temperature

# 3) Birim seçici + arama
tap_cat "Length"; tap "id:cv_to_unit"; sleep 2; shot 04-picker
tap "id:pk_search"; adb shell input text "mile"; sleep 2
check "seciciye arama yazma" "Mile"
shot 04b-picker-search
tap "Mile"; sleep 1; check "inc-mil secildi" "Mile"; shot 05-mile
tap "Swap"; shot 06-swapped
tap "Add to favorites"

# 4) Veri boyutu, aşağı kaydır
tap_cat "Data size"; shot 07-data
up; shot 07b-data-scrolled

# 5) Döviz (kurlar internetten iner)
tap "Currency"; sleep 10; shot 08-currency
tap "id:cu_input"; clear_field; adb shell input text "50"; sleep 1
check "doviz alanina yazma" "50"
hidekb; shot 09-currency-50
up; shot 09b-currency-scrolled
adb shell input swipe $((W/2)) $((H/3)) $((W/2)) $((H*5/6)) 300; adb shell input swipe $((W/2)) $((H/3)) $((W/2)) $((H*5/6)) 300; sleep 1
tap "id:cu_to_unit"; sleep 2; shot 10-currency-picker
tap "Euro"; sleep 1; check "euro secildi" "EUR"

# 6) Hesap makinesi: 12+3×4 = 24
tap "Calculator"; tap "AC"; tap "C"
for k in 1 2 + 3 × 4; do tap "$k"; done
tap "="; check "hesap 12+3x4=24" "24"; shot 11-calc
tap "To converter"; sleep 2; check "hesap sonucu ceviriciye" "24"; shot 12-sent-to-converter

# 7) Kayıtlılar
tap "Saved"; shot 13-saved

# 8) Ayarlar
adb shell am start -W -n $P/.ui.SettingsActivity >/dev/null 2>&1; sleep 4; shot 14-settings
up; shot 14b-settings
up; shot 14c-settings
adb shell input keyevent 4; sleep 2

# 9) Türkçe ve koyu görünüm
adb shell "cmd locale set-app-locales $P --locales tr" >/dev/null 2>&1 || true
adb shell cmd uimode night yes >/dev/null 2>&1 || true
adb shell am force-stop $P; sleep 1
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 7
tap "Çevir"; shot 15-tr-dark-convert
check "turkce birim adi" "Gigabayt"
tap "Döviz"; sleep 3; shot 16-tr-dark-currency
tap "Hesap"; shot 17-tr-dark-calc
adb shell am start -W -n $P/.ui.SettingsActivity >/dev/null 2>&1; sleep 4; up; shot 18-tr-dark-settings
adb shell am force-stop $P

adb logcat -d -b crash > $OUT/crash.txt
adb logcat -d '*:E' > $OUT/errors.txt
echo "--- checks ---"; cat $OUT/checks.txt
echo "--- crash buffer ---"; head -150 $OUT/crash.txt
grep -E "AndroidRuntime|FATAL|$P" $OUT/errors.txt | head -80
rm -f $OUT/ui.xml
