-- Translations. Every text the player sees is looked up here by its English wording; a language without an entry
-- shows the English text. To add a language, copy the deDE block, change the locale code and translate the right side.
local _, ns = ...
local L = setmetatable({}, { __index = function(_, k) return k end })
ns.L = L

local locale = GetLocale()
if locale == "deDE" then
  L["Will update the macro after combat."] = "Das Makro wird nach dem Kampf aktualisiert."
  L["Macro |cffffd200NPstMount|r updated."] = "Makro |cffffd200NPstMount|r aktualisiert."
  L["|cffff5555Character macro tab is full|r - free a slot, then press Enter again."] =
    "|cffff5555Der Charakter-Makroreiter ist voll|r - mach einen Platz frei und drück dann noch einmal Enter."
  L["Macro |cffffd200NPstMount|r created on the character tab - drag it to your bar."] =
    "Makro |cffffd200NPstMount|r im Charakterreiter angelegt - zieh es auf deine Leiste."
  L["No mount set for this character."] = "Für diesen Charakter ist kein Reittier eingestellt."
  L["|cffff5555Not found|r in your collected mounts."] = "|cffff5555Nicht gefunden|r unter deinen gesammelten Reittieren."
  L["|cff33ff33Found:|r %s"] = "|cff33ff33Gefunden:|r %s"
  L["Mount for this character - writes the character macro \"NPstMount\" (press Enter):"] =
    "Reittier für diesen Charakter - schreibt das Charaktermakro \"NPstMount\" (Enter drücken):"
  L["Use current mount"] = "Aktuelles Reittier"
  L["Mount up first, then click this."] = "Sitz zuerst auf, dann klick hier."
end
