-- Neutze's Stable: one mount per character, kept in a character macro called "NPstMount" (was "Mount" before 0.0.2).
NeutzeStable = NeutzeStable or {}
local NS = NeutzeStable
local _, ns = ...
local L = ns.L
local PREFIX = "|cff66ccffNeutze's Stable|r: "
local MACRO = "NPstMount"          -- NP + module code, like the Pantry macros

local function DB()
  NeutzeStableDB = NeutzeStableDB or {}
  return NeutzeStableDB
end

-- Find a collected mount by (part of) its name. Returns {id, name, spellID, icon} or nil.
local function FindMount(name)
  if not name or name == "" or not C_MountJournal then return nil end
  local want, partial = name:lower(), nil
  for _, id in ipairs(C_MountJournal.GetMountIDs() or {}) do
    local mName, spellID, icon, _, _, _, _, _, _, _, isCollected = C_MountJournal.GetMountInfoByID(id)
    if mName and isCollected then
      local l = mName:lower()
      if l == want then return { id = id, name = mName, spellID = spellID, icon = icon } end
      if not partial and l:find(want, 1, true) then partial = { id = id, name = mName, spellID = spellID, icon = icon } end
    end
  end
  return partial
end

-- The mount you are sitting on right now, if any.
local function CurrentMountName()
  if not C_MountJournal or not IsMounted() then return nil end
  for _, id in ipairs(C_MountJournal.GetMountIDs() or {}) do
    local mName, _, _, isActive = C_MountJournal.GetMountInfoByID(id)
    if isActive then return mName end
  end
end

-- No #showtooltip: journal mounts aren't found by name, which left the "?" icon. The macro gets the mount's own icon instead.
-- The mount is looked up by NAME when you click, not by an ID saved in the macro: the journal's IDs/positions can
-- change during a session (new mount learned, list re-sorted), and a stale ID summoned a different mount.
local function Body(m)
  local name = m.name:gsub('[\\"]', "")
  local body = "/dismount [mounted]\n/run if IsMounted() then return end local J=C_MountJournal for _,i in ipairs(J.GetMountIDs()) do if J.GetMountInfoByID(i)==\"" .. name .. "\" then J.SummonByID(i) return end end"
  if #body > 255 then   -- macro limit; very long names fall back to the ID
    body = "/dismount [mounted]\n/run if not IsMounted() then C_MountJournal.SummonByID(" .. m.id .. ") end"
  end
  return body
end
local function Icon(m) return m.icon or 134400 end

-- Create or update the character macro. Returns a status text.
local function WriteMacro()
  local m = FindMount(DB().name)
  if not m then return nil end
  if InCombatLockdown() then NS.pending = true; return L["Will update the macro after combat."] end
  local idx = GetMacroIndexByName(MACRO)
  if idx and idx > 0 then
    EditMacro(idx, MACRO, Icon(m), Body(m))
    return L["Macro |cffffd200NPstMount|r updated."]
  end
  -- just try: the client knows its own cap (Forever allows 30 per character; MAX_CHARACTER_MACROS can say 18)
  local ok, made = pcall(CreateMacro, MACRO, Icon(m), Body(m), true)
  if not ok or not made or made == 0 then
    return L["|cffff5555Character macro tab is full|r - free a slot, then press Enter again."]
  end
  return L["Macro |cffffd200NPstMount|r created on the character tab - drag it to your bar."]
end
NS.WriteMacro = WriteMacro

local function StatusText(extra)
  local d = DB()
  if not d.name or d.name == "" then return L["No mount set for this character."] end
  local m = FindMount(d.name)
  if not m then return L["|cffff5555Not found|r in your collected mounts."] end
  return L["|cff33ff33Found:|r %s"]:format(m.name) .. (extra and ("  " .. extra) or "")
end

local function SetMount(name)
  name = name and name:gsub("^%s+", ""):gsub("%s+$", "") or ""
  local m = FindMount(name)
  DB().name = m and m.name or name
  return StatusText(m and WriteMacro() or nil)
end
NS.SetMount = SetMount

-- events: retry after combat, refresh the macro on login (mount list ready)
local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:RegisterEvent("PLAYER_REGEN_ENABLED")
f:SetScript("OnEvent", function(_, ev)
  if ev == "PLAYER_REGEN_ENABLED" and not NS.pending then return end
  NS.pending = false
  if DB().name and DB().name ~= "" then C_Timer.After(2, WriteMacro) end
end)

-- options page under Neutze's (Options > AddOns > Neutze's > Neutze's Stable)
local BF = NeutzePantry
local function FieldOpts()
  return {
    label = L["Mount for this character - writes the character macro \"NPstMount\" (press Enter):"],
    get = function() return DB().name end,
    set = SetMount,
    status = StatusText,
    button = L["Use current mount"], current = CurrentMountName, noCurrent = L["Mount up first, then click this."],
  }
end
local panel = CreateFrame("Frame")
panel.name = "Neutze's Stable"
panel:SetScript("OnShow", function(self)
  if self.built then return end
  self.built = true
  local t = self:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
  t:SetPoint("TOPLEFT", 16, -16); t:SetText("Neutze's Stable")
  BF.FieldRow(self, t, FieldOpts())
end)
local OpenPanel = BF.AddSubPage(panel)

SLASH_NEUTZESTABLE1 = "/stable"
SLASH_NEUTZESTABLE2 = "/ns"
SlashCmdList.NEUTZESTABLE = function(msg)
  msg = msg or ""
  if msg ~= "" then print(PREFIX .. SetMount(msg)); return end
  OpenPanel()
end
