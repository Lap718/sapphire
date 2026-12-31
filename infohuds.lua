-- chat
--- fixes
---- fix player not found errors sometimes
if (core.settings:get("debug_log_level") or "action") ~= "error" then
local oldlog = core.log
function core.log(kind, name)
if not (name:find("not found for HUD update") and kind == "error") then
oldlog(kind, name)
end
end
end
--- SYSMSGs
---- add the sysmsg hud
sysmsgbgs = {}
sysmsgs = {}
core.register_on_joinplayer(function(player)
	sysmsgbgs[player:get_player_name()] = player:hud_add({
		hud_elem_type = "image",
		position = {
			x = 0.2,
			y = 0.3
		},
		offset = {
			x = 0,y = 0
		},
		alignment = {
			x = 0,y = 0
		},
		scale = {
			x = -25,
			y = -20
		},
		text = "sysmsg_shine.png"
	})
	sysmsgs[player:get_player_name()] = player:hud_add({
		hud_elem_type = "text",
		position = {
			x = 0.2,
			y = 0.3
		},
		offset = {
			x = 0,y = 0
		},
		alignment = {
			x = 0,y = 0
		},
		size = {
			x = 1,
			y = 1
		},
		text = "Please don't read this.",
		number = 0xFFFFFF,
		style = 0
	})
	end)
add.playerstep(function(dtime, player)
	player:hud_change(sysmsgs[player:get_player_name()], "text", sysmsg)
	player:hud_change(sysmsgbgs[player:get_player_name()], "text", sysmsgbg)
	end)
--- add the /sysmsg command
sysmsg = ""
sysmsgbg = "blank.png"
send_sysmsg = function(text)
if #text > 25 then
send_sysmsg(text:sub(1,25))
core.after(5, function()
	send_sysmsg(text:sub(26))
	end)
else
	sysmsg = text
sysmsgbg = "sysmsg_shine.png"
core.after(20, function()
	send_sysmsg("")
	end)
end
if #text == 0 then
sysmsgbg = "blank.png"
end
end
core.register_chatcommand("sysmsg", {
	privs = {
		server = true
	},
	params = S("[<message>]"),
	description = S("Send or hide a SYSMSG"),
	func = function(name, param)
	send_sysmsg(param)
	end
})
-- versionstring
sp_versionum = core.settings:get("sp_versionum") or "BackToAlpha a1.0.16_05 Sapphire"
add.playerstep(function(dtime, player)
	local hudid = 0
	local all = player:hud_get_all()
	for num, hud in ipairs(all)
	do
	if all[num] then
	if hud.text == "BackToAlpha Alpha 1.0.17_04" and hud.position.y == 0.01 and hud.position.x == 0.01 then
	hudid = num
	end
	end
	end
	playername = player:get_player_name()
	if playername == "singleplayer" then
	playername = core.settings:get("name")
	end
	local placeholders = {
		["@name_lower"] = playername:lower(),
		["@name_upper"] = playername:upper(),
		["@name"] = playername,
		["@id"] = hudid
	}
	version = sp_versionum
	for ph, nm in pairs(placeholders)
	do
	version = version:gsub(ph, nm)
	end
	player:hud_change(hudid, "text", version)
	player:hud_change(hudid, "hideable", false)
	version = nil
	end)
core.register_chatcommand("versionstring", {
	privs = {
		server = true
	},
	params = S("<text>"),
	description = S("Set the versionstring displayed in the top left corner"),
	func = function(name, param)
	sp_versionum = param
	end
})
-- chunknames
--- define tables
chunknames = {
	{
		"AK","AGAS","BAR"
	},
	{
		"ESE","AN","MU"
	},
	{
		"GIR","HI","IRU"
	},
	{
		"KA","JA","LUG"
	},
	{
		"MIS","MAT","NIN"
	},
	{
		"PAH","PON","MA"
	},
	{
		"TAV","UD","USU"
	},
	{
		"NEN","TSU","YARI"
	},
	{
		"YORU","YA","YUME"
	}
}
chunknames[0] = {
	"NGI","VY","AMTU","KII","MUI","RUU","SIE","UUN","AO"
}
chunknames["%-"] = {
	"-","'"
}
chunknameids = {}
chunknametexts = {}
--- give the hud element
core.register_on_joinplayer(function(player)
	chunknameids[player:get_player_name()] = player:hud_add({
		hud_elem_type = "text",
		position = {
			x = 0.7,
			y = 0.2
		},
		alignment = {
			x = 0,
			y = 0
		},
		offset = {
			x = 0, y = 0
		},
		text = "ANO-NAMAN-ITO",
		size = {
			x = 2,
			y = 2
		},
		number = 0xFFEEEEEE,
		style = 5
	})
	chunknametexts[player:get_player_name()] = {
		"ANO-NAMAN-ITO", 0
	}
	end)
add.playerstep(function(dtime, player)
	local seed = math.random(2^31-1)
	local oldchunkname = chunknametexts[player:get_player_name()][1]
	math.randomseed(math.floor(player:get_pos().x / 16) + math.floor(player:get_pos().z / 16))
	local spwnlvl = math.floor((core.get_spawn_level(player:get_pos().x, player:get_pos().z) or 3)/28)
	if spwnlvl == 0 then
	spwnlvl = math.floor(((core.get_spawn_level(player:get_pos().x, player:get_pos().z) or 3)/10) + 0.5)
	if spwnlvl == 0 then
	spwnlvl = 2
	end
	end
	x = (math.floor(player:get_pos().x / 16) * math.random(spwnlvl*-1,spwnlvl).. ""):gsub("-", "KA")
	z = math.floor(player:get_pos().z / 16) * math.random(spwnlvl*-1,spwnlvl).. ""
	for num, syllables in pairs(chunknames)
	do
	local syllable = syllables[math.random(1, #syllables)]
	x = x:gsub(num.."", syllable)
	z = z:gsub(num.."", syllable)
	end
	math.randomseed(seed)
	player:hud_change(chunknameids[player:get_player_name()], "text", x..z)
	chunknametexts[player:get_player_name()][1] = x..z
	if chunknametexts[player:get_player_name()][1] ~= oldchunkname then
	chunknametexts[player:get_player_name()][2] = 0
	end
	chunknametexts[player:get_player_name()][2] = chunknametexts[player:get_player_name()][2] + (dtime/2)
	local number = math.floor((chunknametexts[player:get_player_name()][2] * 0xFF)+.5)
	if number > 128 then
	number = 128
	end
	local number = number * 0x01000000
	local number = 0xFFEEEEEE - number
	player:hud_change(chunknameids[player:get_player_name()], "number", number)
	x = nil
	z = nil
	end)