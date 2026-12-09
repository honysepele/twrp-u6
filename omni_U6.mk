$(call inherit-product, $(SRC_TARGET_DIR)/product/embedded.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/omni/config/common.mk)

PRODUCT_COPY_FILES += $(LOCAL_PATH)/prebuilt/zImage:kernel

PRODUCT_DEVICE := U6
PRODUCT_NAME := omni_U6
PRODUCT_BRAND := EVERCOSS
PRODUCT_MODEL := U6 Xtrem 1 Plus
PRODUCT_MANUFACTURER := EVERCOSS
