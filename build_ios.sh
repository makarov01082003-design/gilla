set -e
npm i @capacitor/core@7 @capacitor/cli@7 @capacitor/ios@7
npm i -D tailwindcss@3.4.17
curl -L -f -o www/three.min.js https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js
curl -L -f -o www/peerjs.min.js https://cdn.jsdelivr.net/npm/peerjs@1.5.4/dist/peerjs.min.js
npx tailwindcss -i input.css -o www/tw.css --minify
npx cap add ios
npx cap sync ios
python3 patch_plist.py
cd ios/App
if [ -d App.xcworkspace ]; then TARGET="-workspace App.xcworkspace"; else TARGET="-project App.xcodeproj"; fi
xcodebuild $TARGET -scheme App -configuration Release -sdk iphoneos -derivedDataPath build CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY= build
mkdir -p Payload
cp -R build/Build/Products/Release-iphoneos/App.app Payload/
zip -r ../../GILLA3D-unsigned.ipa Payload
