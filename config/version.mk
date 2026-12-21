CUSTOM_PLATFORM_VERSION := 17.2

CUSTOM_VERSION := $(CUSTOM_BUILD)-$(CUSTOM_PLATFORM_VERSION)
CUSTOM_VERSION_PROP := seventeen

# PixelOS Platform Version
# {CUSTOM_BUILD_DATE} is expanded at build.prop generation time from BUILD_DATETIME_FILE
# so product config stays stable across builds and avoids Soong/Kati regeneration.
PRODUCT_PRODUCT_PROPERTIES += \
    ro.custom.build.date={CUSTOM_BUILD_DATE} \
    ro.custom.version=PixelOS_$(CUSTOM_VERSION)-{CUSTOM_BUILD_DATE} \
    net.pixelos.version=$(CUSTOM_VERSION_PROP)

# Updater
ifeq ($(IS_OFFICIAL),true)
    PRODUCT_PRODUCT_PROPERTIES += \
        net.pixelos.build_type=ci
endif
