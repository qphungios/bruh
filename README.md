# HelloTweak - Theos co ban

Cau truc:
- Makefile        : cau hinh build (ten tweak, file nguon, framework, scheme rootless)
- control         : thong tin goi deb (ten, version, kien truc)
- HelloTweak.plist: filter, chi dinh app nao se bi inject
- Tweak.x         : code (Logos: %hook, %orig, %ctor)

Build:
  export THEOS=~/theos
  make package            # tao file .deb trong thu muc packages/
  make package install THEOS_DEVICE_IP=<ip> # cai thang len may (SSH)

Ket qua: packages/com.example.hellotweak_0.0.1_iphoneos-arm64.deb
Dylib nam trong .theos/obj/... va duoc dong goi vao deb tai
/var/jb/Library/MobileSubstrate/DynamicLibraries/
