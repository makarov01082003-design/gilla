import plistlib

p = 'ios/App/App/Info.plist'
d = plistlib.load(open(p, 'rb'))
land = ['UIInterfaceOrientationLandscapeLeft', 'UIInterfaceOrientationLandscapeRight']
d['UISupportedInterfaceOrientations'] = land
d['UISupportedInterfaceOrientations~ipad'] = land
d['NSMotionUsageDescription'] = 'Gyroscope is used to control the camera'
plistlib.dump(d, open(p, 'wb'))
print('Info.plist patched')
