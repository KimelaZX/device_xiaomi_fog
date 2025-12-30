# Remove Pixel kernel header
rm -rf hardware/google/pixel/kernel_headers/Android.bp

# Clone vendor tree
git clone  https://github.com/alternoegraha/vendor_xiaomi_fog  -b fifteen-qpr2 vendor/xiaomi/fog

# Clone prebuilt kernel
git clone https://github.com/alternoegraha/device_xiaomi_fog-kernel -b ksu-and-bpf  device/xiaomi/fog-kernel

# Clone LineageOS' hardware/xiaomi
git clone -b lineage-23.0 https://github.com/LineageOS/android_hardware_xiaomi hardware/xiaomi

# Clone ViperFX
git clone https://github.com/elpaablo/packages_apps_ViPER4AndroidFX -b alpha-16.1 packages/apps/ViPER4AndroidFX

