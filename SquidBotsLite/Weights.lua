-- SquidBots Manager: the stat weights of an alt, one window opened from its sheet (Info tab) or /sbl weights <name>.
-- The alt judges gear with the weights of its specialization; the player of the account can set each of them.
-- Addon channel SQBA, whispered to the alt: "weights ?", "weights int 1.4", "weights int reset", "weights reset".
-- Answers: WEIGHTKEYS <min> <max> <key,...>, then WEIGHTS <spec> <default|custom> <key=value,...>; a "*" after a value
-- marks one the player set; a key left out weighs next to nothing. A long line comes in
-- parts, "1/2" as its last field. A refusal: WEIGHTSERR <off|notyours|stat|value>.

local W = { ROWS = 14, WAIT = 5, rows = {}, keys = {}, values = {}, own = {}, min = -10, max = 20 }
SquidBotsLite_Weights = W

local STRINGS = {
	en = {
		TITLE = "Stat weights", BUTTON = "Stat weights", RESET = "Usual weights", REFRESH = "Refresh", CLOSE = "Close",
		RESET_ASK = "%s goes back to the usual weights of its specialization?", RESET_ONE = "Back to the usual weight",
		DEFAULT = "%s: the usual weights of its specialization.", CUSTOM = "%s: weights set by you.",
		HINT = "The higher the number, the more the alt wants the stat. Type a number, then Enter. For this specialization only. In gold: set by you. A dash: next to nothing.",
		KEEPS = "The alt keeps what it wears until its next loot, or \"Best gear\".",
		WAITING = "Asking %s...", NO_ANSWER = "No answer: the alt is offline, or this realm does not have stat weights yet.",
		ERR_off = "Stat weights are turned off on this realm.", ERR_old = "This realm does not have stat weights yet (CoA Bots 3.7 needed).", ERR_notyours = "Only the player of this character can set its weights.",
		ERR_stat = "This realm does not know that stat.", ERR_value = "Give a number from %s to %s.",
		NOT_ALT = "Stat weights are for your own alts.", SAVED = "Saved.",
		K_agi = "Agility", K_str = "Strength", K_int = "Intellect", K_spi = "Spirit", K_sta = "Stamina", K_hit = "Hit",
		K_crit = "Critical strike", K_haste = "Haste", K_sp = "Spell power", K_heal = "Healing power", K_mp5 = "Mana per 5 s",
		K_spellpen = "Spell penetration", K_ap = "Attack power", K_arp = "Armor penetration", K_exp = "Expertise",
		K_meleedps = "Melee weapon dps", K_rangeddps = "Ranged weapon dps", K_armor = "Armor", K_def = "Defense",
		K_dodge = "Dodge", K_parry = "Parry", K_block = "Block", K_blockvalue = "Block value", K_resil = "Resilience",
		K_hp5 = "Health per 5 s",
	},
	fr = {
		TITLE = "Poids des stats", BUTTON = "Poids des stats", RESET = "Poids habituels", REFRESH = "Actualiser", CLOSE = "Fermer",
		RESET_ASK = "%s reprend les poids habituels de sa spécialisation ?", RESET_ONE = "Reprendre le poids habituel",
		DEFAULT = "%s : les poids habituels de sa spécialisation.", CUSTOM = "%s : poids réglés par vous.",
		HINT = "Plus le nombre est haut, plus l'alt veut cette stat. Tapez un nombre, puis Entrée. Pour cette spécialisation seulement. En doré : réglé par vous. Un tiret : presque rien.",
		KEEPS = "L'alt garde ce qu'il porte jusqu'à son prochain butin, ou « Meilleur équipement ».",
		WAITING = "Question à %s...", NO_ANSWER = "Pas de réponse : l'alt est hors ligne, ou ce royaume n'a pas encore les poids de stats.",
		ERR_off = "Les poids de stats sont désactivés sur ce royaume.", ERR_old = "Ce royaume n'a pas encore les poids de stats (il faut CoA Bots 3.7).", ERR_notyours = "Seul le joueur de ce personnage peut régler ses poids.",
		ERR_stat = "Ce royaume ne connaît pas cette stat.", ERR_value = "Donnez un nombre de %s à %s.",
		NOT_ALT = "Les poids de stats se règlent sur vos propres alts.", SAVED = "Enregistré.",
		K_agi = "Agilité", K_str = "Force", K_int = "Intelligence", K_spi = "Esprit", K_sta = "Endurance", K_hit = "Toucher",
		K_crit = "Critique", K_haste = "Hâte", K_sp = "Puissance des sorts", K_heal = "Puissance des soins", K_mp5 = "Mana par 5 s",
		K_spellpen = "Pénétration des sorts", K_ap = "Puissance d'attaque", K_arp = "Pénétration d'armure", K_exp = "Expertise",
		K_meleedps = "DPS arme de mêlée", K_rangeddps = "DPS arme à distance", K_armor = "Armure", K_def = "Défense",
		K_dodge = "Esquive", K_parry = "Parade", K_block = "Blocage", K_blockvalue = "Valeur de blocage", K_resil = "Résilience",
		K_hp5 = "Vie par 5 s",
	},
}
local function T(key)
	local lang = SquidBotsLiteDB and SquidBotsLiteDB.lang
	return (STRINGS[lang] or STRINGS.en)[key] or STRINGS.en[key]
end
W.T = T

-- Shown for the account's alts; not where the realm says it has no weights (HELLO's 10th field, 0).
function W.Can(name)
	local A = SquidBotsLite_Alts
	return name and A and A.Send and A.IsAlt and A.IsAlt(name) and not (A.hello and A.hello.weights == false) and true or false
end

-- No window without a list: the reason in the chat and at the top of the screen.
W.DENIED = { off = true, notyours = true, old = true }
function W.Deny(why)
	W.askedAt, W.saving, W.error, W.done = nil, nil, nil, nil
	W.spec, W.custom, W.values, W.own = nil, nil, {}, {}
	W.Drop()
	if W.frame then W.frame:Hide() end
	DEFAULT_CHAT_FRAME:AddMessage("|cff66ccffSquidBots Manager|r: " .. (W.name and W.name .. " - " or "") .. T("ERR_" .. why))
	if UIErrorsFrame then UIErrorsFrame:AddMessage(T("ERR_" .. why), 1, 0.4, 0.3) end
end

-- A realm before 3.7 says HELLO without the 10th field: known before asking.
function W.OldRealm()
	local A = SquidBotsLite_Alts
	return A and A.hello ~= nil and A.hello.weights == nil
end

-- At most two decimals: 1.4, -0.5, 2.
function W.Number(value)
	local text = string.format("%.2f", value):gsub("0+$", ""):gsub("%.$", "")
	return text == "-0" and "0" or text
end

-- What the player typed ("1,4" too) as a number within the realm's bounds, or nil.
function W.Parse(text)
	text = strtrim(text or ""):gsub(",", ".")
	if not text:find("^[+-]?%d*%.?%d*$") then return end
	local value = tonumber((text:gsub("^%+", "")))
	if value and value >= W.min and value <= W.max then return value end
end

function W.Ask(command)
	local A = SquidBotsLite_Alts
	if not (W.name and A and A.Send) then return end
	A.Handle.WEIGHTKEYS, A.Handle.WEIGHTS, A.Handle.WEIGHTSERR = W.OnKeys, W.OnWeights, W.OnError
	W.saving = command ~= "?"
	W.askedAt, W.error, W.done = GetTime(), nil, nil
	W.usageUntil = GetTime() + W.WAIT
	A.Send(W.name, "weights " .. command)
	W.Refresh()
end

-- The list of a line, whole or in parts: nil until every part is there. `at`: the list's field.
function W.Gather(f, at)
	local list, part, parts = f[at] or "", (f[at + 1] or ""):match("^(%d+)/(%d+)$")
	part, parts = tonumber(part), tonumber(parts)
	if not part then W.parts = nil return list end
	if part == 1 or not W.parts or W.parts.kind ~= f[1] or W.parts.count ~= parts then W.parts = { kind = f[1], count = parts } end
	W.parts[part] = list
	for i = 1, parts do if not W.parts[i] then return end end
	list, W.parts = table.concat(W.parts, ","), nil
	return list
end

function W.OnKeys(name, f)
	if name ~= W.name then return end
	local list = W.Gather(f, 4)
	if not list then return end
	W.min, W.max, W.keys = tonumber(f[2]) or W.min, tonumber(f[3]) or W.max, {}
	for key in list:gmatch("[^,]+") do table.insert(W.keys, key) end
end

function W.OnWeights(name, f)
	if name ~= W.name then return end
	local list = W.Gather(f, 4)
	if not list then return end
	W.spec, W.custom, W.values, W.own = f[2], f[3] == "custom", {}, {}
	for key, value, star in list:gmatch("([^,=]+)=(%-?[%d%.]+)(%*?)") do
		W.values[key] = tonumber(value)
		if star == "*" then W.own[key], W.marks = true, true end
	end
	W.done, W.askedAt, W.saving, W.error = W.saving, nil, nil, nil
	W.Refresh()
end

function W.OnError(name, f)
	if name ~= W.name then return end
	if W.DENIED[f[2] or ""] then W.Deny(f[2]) return end
	W.askedAt, W.saving, W.error = nil, nil, f[2] or "?"
	W.Refresh()
end

function W.ErrorText()
	if not W.error then return end
	if W.error == "value" then return string.format(T("ERR_value"), W.Number(W.min), W.Number(W.max)) end
	return T("ERR_" .. W.error) or W.error
end

-- A box left with another number: sent. Escape puts the old one back.
function W.Commit(row)
	local text = strtrim(row.box:GetText() or "")
	if not row.key or text == row.was or text == "" or text == "-" then W.Refresh() return end
	local value = W.Parse(text)
	if not value then
		W.error, W.done = "value", nil
		W.Refresh()
		return
	end
	W.Ask(row.key .. " " .. W.Number(value))
end

-- A number typed and not sent is dropped, or leaving its box would send it after the reset: one row, or all of them.
function W.Drop(only)
	for _, row in ipairs(W.rows) do
		if row.editing and (only == nil or only == row) then
			row.box:SetText(row.was or "")
			row.box:ClearFocus()
			row.editing = nil
		end
	end
end

StaticPopupDialogs.SQUIDBOTSLITE_WEIGHTS_RESET = {
	text = "%s", button1 = YES, button2 = NO, timeout = 0, whileDead = 1, hideOnEscape = 1,
	-- The alt named in the question, whichever the window shows by then.
	OnAccept = function(self)
		if self.bot == W.name then W.Drop() W.Ask("reset") elseif self.bot then SquidBotsLite_Alts.Send(self.bot, "weights reset") end
	end,
}

function W.Build()
	local f = CreateFrame("Frame", "SquidBotsLiteWeights", UIParent)
	f:SetWidth(500)
	f:SetHeight(116 + W.ROWS * 22 + 66)
	f:SetPoint("CENTER")
	f:SetFrameStrata("DIALOG")
	f:SetToplevel(true)
	f:SetBackdrop({ bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
		tile = true, tileSize = 16, edgeSize = 16, insets = { left = 4, right = 4, top = 4, bottom = 4 } })
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	table.insert(UISpecialFrames, "SquidBotsLiteWeights")
	local function Text(font, x, y, width)
		local t = f:CreateFontString(nil, "OVERLAY", font)
		t:SetPoint("TOPLEFT", x, y)
		t:SetWidth(width)
		t:SetJustifyH("LEFT")
		return t
	end
	f.title = Text("GameFontNormal", 16, -14, 430)
	f.state = Text("GameFontHighlightSmall", 16, -34, 466)
	f.hint = Text("GameFontDisableSmall", 16, -50, 466)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	for i = 1, 2 * W.ROWS do
		local row = CreateFrame("Frame", nil, f)
		row:SetWidth(228)
		row:SetHeight(22)
		row:SetPoint("TOPLEFT", 16 + math.floor((i - 1) / W.ROWS) * 238, -96 - ((i - 1) % W.ROWS) * 22)
		row.label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		row.label:SetPoint("LEFT", 0, 0)
		row.label:SetWidth(140)
		row.label:SetJustifyH("LEFT")
		row.box = CreateFrame("EditBox", "SquidBotsLiteWeightsBox" .. i, row, "InputBoxTemplate")
		row.box:SetWidth(46)
		row.box:SetHeight(18)
		row.box:SetPoint("LEFT", 150, 0)
		row.box:SetAutoFocus(false)
		row.box:SetMaxLetters(6)
		row.box:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
		row.box:SetScript("OnEscapePressed", function(self) self:SetText(row.was or "") self:ClearFocus() end)
		row.box:SetScript("OnTabPressed", function()
			local step = IsShiftKeyDown() and -1 or 1
			local to = W.rows[i + step]
			if to and to.key then to.box:SetFocus() else row.box:ClearFocus() end
		end)
		row.box:SetScript("OnEditFocusGained", function(self) row.editing = true self:HighlightText() end)
		row.box:SetScript("OnEditFocusLost", function(self)
			row.editing = nil
			self:HighlightText(0, 0)
			W.Commit(row)
		end)
		row.back = CreateFrame("Button", nil, row, "UIPanelCloseButton")
		row.back:SetWidth(20)
		row.back:SetHeight(20)
		row.back:SetPoint("LEFT", row.box, "RIGHT", 2, 0)
		row.back:SetScript("OnClick", function() if row.key then W.Drop(row) W.Ask(row.key .. " reset") end end)
		row.back:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(T("RESET_ONE"))
			GameTooltip:Show()
		end)
		row.back:SetScript("OnLeave", function() GameTooltip:Hide() end)
		W.rows[i] = row
	end
	f.keeps = Text("GameFontDisableSmall", 16, -100 - W.ROWS * 22, 466)
	local function Button(x, onClick)
		local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
		b:SetWidth(130)
		b:SetHeight(22)
		b:SetPoint("BOTTOMLEFT", x, 14)
		b:SetScript("OnClick", onClick)
		return b
	end
	f.reset = Button(16, function()
		local bot = W.name
		local dialog = StaticPopup_Show("SQUIDBOTSLITE_WEIGHTS_RESET", string.format(T("RESET_ASK"), bot or "?"))
		if dialog then dialog.bot = bot end
	end)
	f.refresh = Button(152, function() W.Ask("?") end)
	f:SetScript("OnUpdate", function()
		if W.askedAt and GetTime() - W.askedAt > W.WAIT then
			W.askedAt, W.saving, W.error = nil, nil, "silent"
			W.Refresh()
		end
	end)
	if SquidBotsLite_UI and SquidBotsLite_UI.FlattenAll then SquidBotsLite_UI.FlattenAll(f) end
	f:Hide()
	W.frame = f
end

function W.Refresh()
	local f = W.frame
	if not f or not f:IsShown() then return end
	f.title:SetText("SquidBots Manager - " .. T("TITLE") .. " : " .. (W.name or "?"))
	f.hint:SetText(T("HINT"))
	f.keeps:SetText(T("KEEPS"))
	f.reset:SetText(T("RESET"))
	f.refresh:SetText(T("REFRESH"))
	local known = W.spec ~= nil
	local state = known and string.format(T(W.custom and "CUSTOM" or "DEFAULT"), W.spec) or ""
	if W.error then state = "|cffff6060" .. (W.error == "silent" and T("NO_ANSWER") or W.ErrorText()) .. "|r"
	elseif W.askedAt then state = "|cffaaaaaa" .. string.format(T("WAITING"), W.name or "?") .. "|r"
	elseif W.done then state = state .. " |cff60ff60" .. T("SAVED") .. "|r" end
	f.state:SetText(state)
	for i, row in ipairs(W.rows) do
		local key = known and W.keys[i] or nil
		row.key = key
		if key then
			local own = W.own[key]
			row.label:SetText((own and "|cffffd100" or "") .. (T("K_" .. key) or key) .. (own and "|r" or ""))
			row.was = W.values[key] and W.Number(W.values[key]) or "-"
			if not row.editing then row.box:SetText(row.was) end
			if own then row.back:Show() else row.back:Hide() end
			row:Show()
		else
			row:Hide()
		end
	end
	if known and W.custom then f.reset:Enable() else f.reset:Disable() end
end

function W.Open(name)
	name = strtrim(name or "")
	if name == "" then name = UnitName("target") end
	-- "/sbl weights myalt": the alt whose name it is, whatever the case.
	for alt in pairs(name and SquidBotsLiteDB and SquidBotsLiteDB.alts or {}) do
		if alt:lower() == name:lower() then name = alt break end
	end
	if not W.Can(name) then
		DEFAULT_CHAT_FRAME:AddMessage("|cff66ccffSquidBots Manager|r: "
			.. T(name and SquidBotsLite_Alts and SquidBotsLite_Alts.IsAlt and SquidBotsLite_Alts.IsAlt(name) and "ERR_off" or "NOT_ALT"))
		return
	end
	if W.OldRealm() then W.name = name W.Deny("old") return end
	if not W.frame then W.Build() end
	-- A number still being typed goes to the alt it was typed for.
	for _, row in ipairs(W.rows) do row.box:ClearFocus() end
	if name ~= W.name then
		W.name, W.spec, W.custom, W.keys, W.values, W.own, W.parts = name, nil, nil, {}, {}, {}, nil
	end
	W.frame:Show()
	W.frame:Raise()
	W.Ask("?")
end

-- A realm before 3.7 whose HELLO has not come yet takes "weights ?" for an unknown "alt" command: the alt whispers how
-- "alt" is used. That line is our answer, kept out of the chat.
function W.IsUsage(message, name)
	return name == W.name and W.usageUntil ~= nil and GetTime() < W.usageUntil and message ~= nil and message:find("^Usage: alt ") ~= nil
end
ChatFrame_AddMessageEventFilter("CHAT_MSG_WHISPER", function(_, _, message, name)
	if W.IsUsage(message, name) then return true end
end)
local events = CreateFrame("Frame")
events:RegisterEvent("CHAT_MSG_WHISPER")
events:SetScript("OnEvent", function(_, _, message, name)
	if W.askedAt and W.IsUsage(message, name) then W.Deny("old") end
end)
