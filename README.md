# Azeroth HD Map – HD style (Français)

French HD world maps for **[Azeroth HD Map](https://www.curseforge.com/wow/addons/azeroth-hd-map-core)** on World of Warcraft: Forever.

The game's own French map art (zone names such as *Hurlevent*, *Comté-de-l'Or*, *Les Tarides*), every explorable sub-zone included, upscaled 4x with [Real-ESRGAN](https://github.com/xinntao/Real-ESRGAN) (`realesrgan-x4plus`), the same way the English *HD style* pack is made.

55 maps, each in two versions (fully explored, and unexplored for the fog of war): every zone and capital of Kalimdor and the Eastern Kingdoms, the three battlegrounds, and WoW: Forever's Mount Hyjal, Zephras Isle, Riverglades, Shen'dralas and Darkspear Islands.

## Install

1. Install **Azeroth HD Map** (core). The English **HD style** pack is recommended too: other styles fall back to it.
2. Copy the `AzerothHDMap_HD_frFR` folder into `World of Warcraft\_forever_\Interface\AddOns\`.
3. In game:
   - with a core that has the *Map language* option: `/ahd` → *Map language* → *Auto* (follows your client) or *Français*, or type `/ahd lang frFR`;
   - with the current core: the map's *Style* button now has **HD FR**, or type `/ahd style HD_FR`. On a French client it is selected for you the first time.

## Rebuild it yourself

1. Extract the French maps from your client with [WoW Forever Map Extractor](https://github.com/M3nace/WoWForeverMapExtractor):
   `WoWMapExtract -g "C:\...\World of Warcraft" -l frFR -o maps`
2. Copy each `maps\<uiMapID>\layer1_full.png` to `upscale_in\<uiMapID>.png` and upscale:
   `realesrgan-ncnn-vulkan -i upscale_in -o upscale_out -n realesrgan-x4plus -f png`
3. Do the same with each `layer1_base.png` (the unexplored map) into `unexplored_out`.
4. Build the pack (Python 3 + Pillow ≥ 11.2): `python tools/build_pack.py upscale_out --unexplored unexplored_out`

The same steps work for any client language: change `-l` and the `STYLE`/`locale` in `tools/build_pack.py`.

## Credits

- **Azeroth HD Map** and its HD/Fantasy styles are by **k3nch4n**. This pack only adds French art in the format their add-on reads; it contains none of their code or images.
- Map art © Blizzard Entertainment, from the World of Warcraft client. Not affiliated with or endorsed by Blizzard.
- Upscaling: [Real-ESRGAN](https://github.com/xinntao/Real-ESRGAN) by Xintao Wang et al. (BSD-3-Clause).
- Scripts in `tools/` and `Language.lua`: MIT, see `LICENSE`.
