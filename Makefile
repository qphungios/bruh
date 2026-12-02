export THEOS_PACKAGE_SCHEME = rootless
ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:14.0

# Chỉ inject vào app Cài đặt (Settings) để thử
INSTALL_TARGET_PROCESSES = Preferences

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = HelloTweak

HelloTweak_FILES = Tweak.x
HelloTweak_FRAMEWORKS = UIKit Foundation
HelloTweak_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
