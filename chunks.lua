-- define tables
chunknames = {
	{"B","C","AE§"},
	{"D","F","EA§"},
	{"G","H","IE§"},
	{"J","K","L"},
	{"M","N","OE§"},
	{"P","Q","R"},
	{"S","T","YU§"},
	{"V","W","X"},
	{"Y","Z","UE§"}
}
chunknames[0] = {"BL","CH","CL","FL","FR","GL","GY","KL","KR","BR","BL","PR","RL","ST","SL","VY","XY","ZY","MR"}
local vowels = {"A","E","I","O","U"}
chunknames["%-"] = {"-§","'§"}
chunknameids = {}
chunknametexts = {}
-- give the hud element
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
	chunknametexts[player:get_player_name()] = {"ANO-NAMAN-ITO", 0}
	end)
add.playerstep(function(dtime, player)
	local seed = math.random(0, 65535)
	local oldchunkname = chunknametexts[player:get_player_name()][1]
	math.randomseed(math.floor(player:get_pos().x / 16) + math.floor(player:get_pos().z / 16))
	local spwnlvl = math.floor(((core.get_spawn_level(player:get_pos().x, player:get_pos().z) or 3)/28) + 0.5)
	if spwnlvl == 0 then
		spwnlvl = math.floor(((core.get_spawn_level(player:get_pos().x, player:get_pos().z) or 3)/10) + 0.5)
		if spwnlvl == 0 then
			spwnlvl= 2
		end
	end
	x = (math.floor(player:get_pos().x / 16) * math.random(spwnlvl*-1,spwnlvl).. ""):gsub("-", "KA")
	z = math.floor(player:get_pos().z / 16) * math.random(spwnlvl*-1,spwnlvl).. ""
	for num, syllables in pairs(chunknames)
	do
	local syllable = syllables[math.random(1, #syllables)]
	if not syllable:find("§") then
		syllable = syllable..vowels[math.random(1,5)]
	else
		syllable = syllable:gsub("§", "")
	end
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