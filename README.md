# Recovery Tree for Xiaomi Redmi Note 12R/Redmi 12 5G/POCO M6 Pro 5G (Sky/River)

![OFRP](https://i.ibb.co/4WgF7pR/banner-2.png "OFRP")

## Spec Sheet

| Feature | Specification |
| :--- | :--- |
| CPU | Octa-core<br>2X Cortex A78@ 2.2GHz<br>6X Cortex A55@ 2.0GHz |
| Chipset | Qualcomm® Snapdragon™ 4 Gen 2 Mobile Platform<br>(*Samsung* Foundry's *FinFET*  *4nm*) |
| GPU | Qualcomm® Adreno™ 619 |
| Memory | 4GB \| 6GB \| 8GB \| (LPDDR4x) |
| Shipped Android Version | 13.0 |
| Storage | 128GB \| 256GB UFS 2.2 |
| Battery | 5000mAh (typ) Li Polymer |
| Dimensions | 168.60mm x 76.28mmx 8.17mm (Weight: 199g) |
| Display | 1080P IPS LCD (6.79" FHD+ Display \| Refresh rate: 90Hz Touch sampling Rate: 240Hz Peak Brightness: 550 nits) |
| Rear Camera | 50 MP, f/1.8, (wide), PDAF<br>2 MP, f/2.4, (depth) |
| Front Camera | 8 MP, f/2.0, (wide), 1.12µm |
| Release Date | 2023, August 01 (Global) |


# How To Build

### Clone & Sync Source
Use `16.0` (latest Android 16 complete manifest), `14.1`, or `12.1`:
```bash
mkdir -p ~/OrangeFox_sync
cd ~/OrangeFox_sync
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 16.0 --path ~/fox_16.0
```
### Clone Device-tree
```bash
cd ~/fox_16.0
git clone https://github.com/AdityaMishra135/xiaomi_sky_recovery_tree.git device/xiaomi/sky
```
### BUILD!
```bash
cd ~/fox_16.0
export FOX_BUILD_DEVICE=sky
export ALLOW_MISSING_DEPENDENCIES=true
source build/envsetup.sh
# Lunch combo depends on branch:
#   fox_16.0 -> lunch twrp_sky-bp2a-eng
#   fox_14.1 -> lunch twrp_sky-ap2a-eng
#   fox_12.1 -> lunch twrp_sky-eng
lunch twrp_sky-bp2a-eng
mka adbd recoveryimage
```

## Device Picture (Redmi 12 5G)

![Redmi15_5G](https://i05.appmifile.com/964_item_it/07/10/2023/21c12381e99dc35091df4536b8fcf237!600x600!85.png)

