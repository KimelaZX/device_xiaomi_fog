# Remove Pixel kernel header
rm -rf hardware/google/pixel/kernel_headers/Android.bp

# Clone vendor tree
git clone -b alpha-16.1 https://github.com/AlphaDroid-devices/vendor_xiaomi_fog vendor/xiaomi/fog

# Clone prebuilt kernel
git clone https://github.com/alternoegraha/device_xiaomi_fog-kernel -b ksu-and-bpf  device/xiaomi/fog-kernel

# Clone LineageOS' hardware/xiaomi
git clone -b lineage-23.0 https://github.com/LineageOS/android_hardware_xiaomi hardware/xiaomi

# Clone Leica Camera
git clone https://gitlab.com/ItzDFPlayer/vendor_xiaomi_miuicamera -b leica-5.0 vendor/xiaomi/miuicamera
