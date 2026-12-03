#!/usr/bin/env bash
set -e
/usr/libexec/PlistBuddy -c "Add :NSLocationWhenInUseUsageDescription string 'نستخدم موقعك لحساب مواقيت الصلاة واتجاه القبلة'" ios/App/App/Info.plist || true
if [ -f adhan.caf ]; then
  cp adhan.caf ios/App/App/adhan.caf
  ruby -e "require 'xcodeproj'; p=Xcodeproj::Project.open('ios/App/App.xcodeproj'); t=p.targets.first; r=p.main_group['App'].new_file('adhan.caf'); t.resources_build_phase.add_file_reference(r); p.save"
else
  echo "WARNING: adhan.caf missing, default sound will be used"
fi
