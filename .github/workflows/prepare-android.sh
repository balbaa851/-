#!/usr/bin/env bash
set -e
python3 - <<'P'
p='android/app/src/main/AndroidManifest.xml'; s=open(p).read()
perms=['POST_NOTIFICATIONS','SCHEDULE_EXACT_ALARM','ACCESS_FINE_LOCATION','ACCESS_COARSE_LOCATION','VIBRATE','RECEIVE_BOOT_COMPLETED']
add=''.join('    <uses-permission android:name="android.permission.%s" />\n'%x for x in perms if x not in s)
open(p,'w').write(s.replace('</manifest>',add+'</manifest>'))
P
mkdir -p android/app/src/main/res/raw
if [ -f adhan.mp3 ]; then cp adhan.mp3 android/app/src/main/res/raw/adhan.mp3; else echo "WARNING: adhan.mp3 missing, default sound will be used"; fi
