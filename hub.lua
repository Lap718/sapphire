-- saving the Hub links
local save = core.get_mod_storage()
-- make bedrock bottom look like dimension wall
add.override("minecraft:bedrock", "tiles", {
	terrain(17), terrain(149), terrain(17)
})
add.override("minecraft:bedrock", "description", S("Bedrock"))
-- make doors
local hubsize = core.settings:get("sp_hub_size") or 16
--- hallway doors
local ns = { "n", "s" }
local ew = { "e", "w" }
local news = {ew, ns}
local halves = {"Top", "Bottom"}
hubdoors = core.deserialize(save:get_string("hubdoors")) or {}
for num, name in ipairs(news)
do
	for nnum, nletter in ipairs(name)
	do
		for hnum, hname in ipairs(halves)
		do
			local nodename = "hub:hallway_"..nletter.."_"..hname:lower()
			add.glass(nodename, "Hub Door (Hallway "..hname..")", {terrain( (16 * (4 + hnum)) + 2 )})
			add.override(nodename, "description", S("Hub Door") .." ("..S("Hallway")..")")
			add.unbreaking(nodename)
		end
	end
end
---- hallways
local overrides = {
	{"hub:hallway_n_top", "on_rightclick", function(pos)
		if core.get_node(vector.offset(pos, 0,-2,1))["name"] == "air" then
			core.place_schematic({x = pos.x - 2, y = -66, z = pos.z + 1}, core.get_modpath("sapphire").."/schematics/hub_hallway_n.mts", "west")
			if math.random(1, 4) == 2 then
				core.place_schematic({x = pos.x - 3, y = -66, z = pos.z}, core.get_modpath("sapphire").."/schematics/hub_room_"..math.random(1, 8)..".mts", "west")
			end
		end
		core.set_node(pos, {name = "air"})
		core.set_node(vector.offset(pos, 0, -1, 0), {name = "hub:deco_b", param2 = 1})
	end},
	{"hub:hallway_s_top", "on_rightclick", function(pos)
		if core.get_node(vector.offset(pos, 0,-2,-1))["name"] == "air" then
			core.place_schematic({x = pos.x - 2, y = -66, z = pos.z - 7}, core.get_modpath("sapphire").."/schematics/hub_hallway_s.mts", "west")
			if math.random(1, 4) == 2 then
				core.place_schematic({x = pos.x - 3, y = -66, z = pos.z - 6}, core.get_modpath("sapphire").."/schematics/hub_room_"..math.random(1, 8)..".mts", "west")
			end
		end
		core.set_node(pos, {name = "air"})
		core.set_node(vector.offset(pos, 0, -1, 0), {name = "hub:deco_b", param2 = 1})
	end},
 {"hub:hallway_e_top", "on_rightclick", function(pos)
 		if core.get_node(vector.offset(pos, 1,-2,0))["name"] == "air" then
			core.place_schematic({x = pos.x + 1, y = -66, z = pos.z - 2}, core.get_modpath("sapphire").."/schematics/hub_hallway_e.mts", "west")
			if math.random(1, 4) == 2 then
				core.place_schematic({x = pos.x, y = -66, z = pos.z - 3}, core.get_modpath("sapphire").."/schematics/hub_room_"..math.random(1, 8)..".mts", "west")
			end
		end
		core.set_node(pos, {name = "air"})
		core.set_node(vector.offset(pos, 0, -1, 0), {name = "hub:deco_c"})
	end},
	{"hub:hallway_w_top", "on_rightclick", function(pos)
			if core.get_node(vector.offset(pos, -1,-2,0))["name"] == "air" then
			core.place_schematic({x = pos.x - 7, y = -66, z = pos.z - 2}, core.get_modpath("sapphire").."/schematics/hub_hallway_w.mts", "west")
			if math.random(1, 4) == 2 then
				core.place_schematic({x = pos.x - 6, y = -66, z = pos.z - 3}, core.get_modpath("sapphire").."/schematics/hub_room_"..math.random(1, 8)..".mts", "west")
			end
		end
		core.set_node(pos, {name = "air"})
		core.set_node(vector.offset(pos, 0, -1, 0), {name = "hub:deco_c"})
	end}
}
for num, ttable in ipairs(overrides)
do
	add.override(ttable[1], ttable[2], function(pos)
		local how = core.get_spawn_level(pos.x, pos.z) or 36
		math.randomseed(pos.x + pos.z % how)
		ttable[3](pos)
	end)
end
--- entrance door
add.door("hub:entrance", "Hub Door", door("iron_door.png"),"iron_door_inv.png", "minecraft:iron_ingot", "cracky")
add.group("hub:entrance_a", "falling_node", 1)
---- entrance rooms
add.override("hub:entrance_a", "on_rightclick", function(pos, node, clicker)
	local privs = core.get_player_privs(clicker:get_player_name())
	privs.shout = false
	core.set_player_privs(clicker:get_player_name(), privs)
	local how = core.get_spawn_level(pos.x, pos.z) or 36
	if core.get_node({x = math.floor(pos.x / hubsize) - 3, y = -66, z = math.floor(pos.z / hubsize) - 3})["name"] == "air" then
		math.randomseed((pos.x / hubsize) + (pos.z / hubsize) % how)
		core.place_schematic({x = math.floor(pos.x / hubsize) - 3, y = -66, z = math.floor(pos.z / hubsize) - 3}, core.get_modpath("sapphire").."/schematics/hub_room_"..math.random(1, 8) ..".mts")
	end
	clicker:set_pos({x = pos.x / hubsize, y = -64, z = pos.z / hubsize})
	core.after(5, function()
		core.set_node({x = math.floor(pos.x / hubsize), y = -65, z = math.floor(pos.z / hubsize)}, {name = "hub:exit", param2 = (core.get_node({x = math.floor(pos.x / hubsize), y = -65, z = math.floor(pos.z / hubsize)}).param2 + 1) % 4})
		hubdoors[(math.floor(pos.x / hubsize) * hubsize)..(math.floor(pos.z / hubsize) * hubsize)] = pos
	end)
end)
add.override("hub:entrance", "stack_max", 64)
--- decoration door (for mapmakers)
add.door("hub:deco", "Hub Door (Decoration)", door("iron_door.png"), "iron_door_inv.png", "unknown", "unbreaking")
--- exit door
add.metal("hub:exit", "Hub Door (Exit)", {{name=door("iron_door.png"),backface_culling=true}})
add.rotate("hub:exit","4dir")
add.nodebox("hub:exit", core.registered_nodes["minecraft:door_a"].selection_box)
add.mesh("hub:exit", "mcnt_door_a.obj")
add.unbreaking("hub:exit")
add.override("hub:exit", "on_rightclick", function(pos, node, clicker)
	local privs = core.get_player_privs(clicker:get_player_name())
	privs.shout = true
	core.set_player_privs(clicker:get_player_name(), privs)
	local ppos = hubdoors[math.floor(pos.x * hubsize)..math.floor(pos.z * hubsize)] or {x = math.floor(pos.x * hubsize), y = core.get_spawn_level(math.floor(pos.x * hubsize), math.floor(pos.z * hubsize)), z = math.floor(pos.z * hubsize)}
	if not(core.get_spawn_level(math.floor(pos.x * hubsize), math.floor(pos.z * hubsize)) or hubdoors[math.floor(pos.x * hubsize)..math.floor(pos.z * hubsize)]) then
		core.set_node(pos, {name = "air"})
	else
		clicker:set_pos(ppos)
		core.after(5, function()
			core.set_node(ppos, {name = "hub:entrance_a"})
		core.check_for_falling(ppos)
		end)
		core.set_node(pos, {name = node.name, param2 = (node.param2 + 1) % 4})
	end
end)
-- hub logic playerstep
add.playerstep(function(dtime, player)
	-- save the hub door connections
	save:set_string("hubdoors", core.serialize(hubdoors))
	--- skybox
	if player:get_pos()["y"] < -62 then
		player:set_sky("chartreuse", "plain", {}, true)
		player:hud_set_flags({
			healthbar = false,
			chat = false,
			minimap = false
		})
		--- fix missing hub
		if player:get_pos()["y"] < -67 then
			local pos = player:get_pos()
			core.place_schematic({x = pos.x - 3, y = -66, z = pos.z - 3}, core.get_modpath("sapphire").."/schematics/hub_room_"..math.random(1, 8) ..".mts")
			player:set_pos({x = pos.x, y = -64, z = pos.z})
		end
	else
		player:set_sky({
			type = "regular"
		})
		player:hud_set_flags({
			healthbar = true,
			chat = false,
			minimap = true
		})
	end
end)