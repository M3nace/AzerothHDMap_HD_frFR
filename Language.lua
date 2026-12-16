-- French maps for Azeroth HD Map.
-- Core with map-language support (AHD_LANG_SUPPORT): nothing to do here, the core picks
-- the French art when the map language is French (Auto on a French client).
-- Older core: this pack is a style of its own, "HD FR" (map's Style button, or /ahd style HD_FR).
-- On a French client we switch the English "hd" style to it once, the first time this pack loads.
local STYLE = "HD_FR"
local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:SetScript("OnEvent", function()
    AzerothHDMapFRDB = AzerothHDMapFRDB or {}
    local db = AzerothHDMapDB
    if AHD_LANG_SUPPORT or not db or AzerothHDMapFRDB.autoPicked then return end
    AzerothHDMapFRDB.autoPicked = true
    if GetLocale() == "frFR" and (db.style == nil or db.style == "hd") then
        db.style, db.lastStyle = STYLE, STYLE
        local btn = _G.AzerothHDMapStyleButton
        if btn and btn.Update then btn:Update() end
        print("|cff33ccffAzerothHDMap|r : cartes en français activées (bouton Style de la carte, ou /ahd style hd pour revenir à l'anglais).")
    end
end)
