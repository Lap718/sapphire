local further_rules = {
	{x=0,y=2,z=0},
	{x=0,y=-2,z=0},
	{x=-2,y=0,z=0},
	{x=2,y=0,z=0},
	{x=0,y=0,z=-2},
	{x=0,y=0,z=2},
}
-- add green stone
--- greenstone dust
add.sand("minecraft:greenstone", "Greenstone", {terrain(85).."^[transformR90", "("..terrain(84).."^(greenstone_curve.png^[makealpha:255,255,255))^[makealpha:0,0,0", "("..terrain(84).."^(greenstone_t_junction.png^[makealpha:255,255,255))^[makealpha:0,0,0", terrain(84)})
add.nodebox("minecraft:greenstone", { type = "fixed", fixed = { {-0.5, -0.5, -0.5, 0.5, -0.38, 0.5} } })
add.exchange("minecraft:greenstone", "minecraft:greenstone")
add.drawtype("minecraft:greenstone", "raillike")
add.invimage("minecraft:greenstone", item(40) .."^[colorize:green:128^[contrast:64")
add.override("minecraft:greenstone", "wield_image", item(40) .."^[colorize:green:128^[contrast:64")
add.clone("minecraft:greenstone","minecraft:greenstone_on")
add.override("minecraft:greenstone_on", "tiles", {terrain(101).."^[transformR90", "("..terrain(100).."^(greenstone_curve.png^[makealpha:255,255,255))^[makealpha:0,0,0", "("..terrain(100).."^(greenstone_t_junction.png^[makealpha:255,255,255))^[makealpha:0,0,0", terrain(100)})
add.nici("minecraft:greenstone_on")
add.glow("minecraft:greenstone_on", 5)
add.drop("minecraft:greenstone_on", "minecraft:greenstone_ore")
--- greenstone & lightstone ores
add.ore("minecraft:greenstone", "Greenstone Ore", {terrain(51)}, "minecraft:stone", -46)
add.drop("minecraft:greenstone_ore", "minecraft:greenstone")
add.group("minecraft:greenstone_ore", "greenstone")
add.clone("minecraft:greenstone_ore", "minecraft:lightstone_ore")
add.drop("minecraft:lightstone_ore", "minecraft:greenstone")
add.glow("minecraft:lightstone_ore", 5)
add.override("minecraft:greenstone_ore", "on_punch", function(pos)
	core.set_node(pos, {name = "minecraft:lightstone_ore"})
	if mesecon then
		mesecon.receptor_on(pos, mesecon.rules.default)
	end
	core.after(2.5, function()
		if core.get_node(pos)["name"] == "minecraft:lightstone_ore" then
			core.set_node(pos, {name = "minecraft:greenstone_ore"})
			if mesecon then
				mesecon.receptor_off(pos, mesecon.rules.pplate)
			end
		end
	end)
end)
luanti_utils.dofile("node_on_player_walk.lua")
add.override("minecraft:greenstone_ore", "on_player_walk_enter", function(pos)
	core.set_node(pos, {name = "minecraft:lightstone_ore"})
	if mesecon then
		mesecon.receptor_on(pos, mesecon.rules.default)
	end
end)
add.override("minecraft:lightstone_ore", "on_player_walk_leave", function(pos)
	core.set_node(pos, {name = "minecraft:greenstone_ore"})
	if mesecon then
		mesecon.receptor_off(pos, mesecon.rules.pplate)
	end
end)
add.nici("minecraft:lightstone_ore")
--- greenstone torches
add.plant("minecraft:greenstone_torch_on_floor", "Greenstone Torch", terrain(99))
add.group("minecraft:greenstone_torch_on_floor", "greentorch")
add.glow("minecraft:greenstone_torch_on_floor", 7)
add.group("minecraft:greenstone_torch_on_floor", "attached_node", 1)
add.mesh("minecraft:greenstone_torch_on_floor", "mcnt_torch_floor.obj")
add.override("minecraft:greenstone_torch_on_floor", "wield_image", terrain(99))
add.rotate("minecraft:greenstone_torch_on_floor", "wallmounted")
add.clone("minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_on_wall")
add.mesh("minecraft:greenstone_torch_on_wall", "mcnt_torch_wall.obj")
add.clone("minecraft:greenstone_torch_on_wall", "minecraft:greenstone_torch_off_wall")
add.clone("minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_off_floor")
add.override("minecraft:greenstone_torch_off_wall", "tiles", {terrain(115)})
add.override("minecraft:greenstone_torch_off_floor", "tiles", {terrain(115)})
add.drop("minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_on_wall")
add.nici("minecraft:greenstone_torch_on_floor")
add.drop("minecraft:greenstone_torch_off_floor", "minecraft:greenstone_torch_on_wall")
add.nici("minecraft:greenstone_torch_off_floor")
add.drop("minecraft:greenstone_torch_off_wall", "minecraft:greenstone_torch_on_wall")
add.nici("minecraft:greenstone_torch_off_wall")
core.register_craft({
	output = "minecraft:greenstone_torch_on_wall",
	recipe = {
		{"minecraft:greenstone"},
		{"minecraft:stick"}
	}
})
--- pressured plates
add.wood("minecraft:plate_off_wood", "Wooden Pressure Plate", {terrain(20)})
add.nodebox("minecraft:plate_off_wood", {
	type = "fixed",
	fixed = {
		{-0.4375, -0.5000, -0.4375, 0.4375, -0.4375, 0.4375}
	}
})
add.group("minecraft:plate_off_wood", "greenstone")
add.group("minecraft:plate_off_wood", "attached_node", 1)
add.clone("minecraft:plate_off_wood", "minecraft:plate_on_wood")
add.nodebox("minecraft:plate_on_wood", {
	type = "fixed",
	fixed = {
		{-0.4375, -0.5000, -0.4375, 0.4375, -0.4688, 0.4375}
	}
})
add.clone("minecraft:plate_on_wood", "minecraft:plate_on_stone")
add.override("minecraft:plate_on_stone", "tiles", {terrain(1)})
add.clone("minecraft:plate_off_wood", "minecraft:plate_off_stone")
add.override("minecraft:plate_off_stone", "tiles", {terrain(1)})
add.nici("minecraft:plate_off_stone")
add.nici("minecraft:plate_on_wood")
add.override("minecraft:plate_on_stone", "description", S("Stone Pressure Plate"))
core.register_craft({
	output = "minecraft:plate_on_stone",
	recipe = {
		{"minecraft:stone", "minecraft:stone", "minecraft:stone"}
	}
})
core.register_craft({
	output = "minecraft:plate_off_wood",
	recipe = {
		{"minecraft:oak", "minecraft:oak", "minecraft:oak"}
	}
})
--- button
add.stone("minecraft:button_off", "Stone Button", {terrain(1)})
add.group("minecraft:button_off", "greenstone")
add.nodebox("minecraft:button_off", {
	type = "fixed",
	fixed = {
		{-0.1875, -0.5000, -0.1250, 0.1875, -0.3750, 0.1250}
	}
})
add.instamine("minecraft:button_off")
add.group("minecraft:button_off", "attached_node", 1)
add.fallthrough("minecraft:button_off")
add.rotate("minecraft:button_off", "wallmounted")
add.clone("minecraft:button_off", "minecraft:button_on")
add.nodebox("minecraft:button_on", {
	type = "fixed",
	fixed = {
		{-0.1875, -0.5000, -0.1250, 0.1875, -0.4375, 0.1250}
	}
})
add.unbreaking("minecraft:button_on")
add.drop("minecraft:button_on", "minecraft:button_off")
add.override("minecraft:button_off", "on_rightclick", function(pos)
	local node = core.get_node(pos) or {param2=1}
	local ruleset = mesecon.merge_rule_sets(mesecon.rules.pplate, further_rules)
	local S = core.get_translator("sapphire")
	core.set_node(pos, {name = "minecraft:button_on", param2 = node.param2})
	core.sound_play("pplate_step_on",{
				pos = pos,
				max_hear_distance = 4,
				description = S("Button Pressed")
	}, true)
	if mesecon then
		mesecon.receptor_on(pos, ruleset)
	end
	core.after(1, function()
		if core.get_node(pos)["name"] == "minecraft:button_on" then
			core.set_node(pos, {name = "minecraft:button_off", param2 = node.param2})
			core.sound_play("pplate_step_off",{
				pos = pos,
				max_hear_distance = 4,
				description = S("Button Depressed")
			}, true)
			if mesecon then
				mesecon.receptor_off(pos, ruleset)
			end
		end
	end)
end)
add.exchange("minecraft:stone", "minecraft:button_off")
--- levers
local torches = {"minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_off_floor", "minecraft:greenstone_torch_on_wall", "minecraft:greenstone_torch_off_wall"}
for _, torch in ipairs(torches)
do
	local lever = torch:gsub("greenstone_torch", "lever")
	add.clone(torch, lever)
	add.group(lever, "greentorch", 0)
	add.group(lever, "greenstone")
	if lever:find("off") then
		add.override(lever, "tiles", {terrain(96)})
	else
		add.override(lever, "tiles", {terrain(96).."^[colorize:#1BFE58:128"})
	end
	add.override(lever, "description", "Lever")
	add.drop(lever, "minecraft:lever_on_floor")
	add.invimage(lever, terrain(96))
	add.override(lever, "wield_image", terrain(96))
	add.override(lever, "on_rightclick", function(pos, node)
		if node.name:find("on") then
			newstate = "off"
			state = "on"
		else
			newstate = "on"
			state = "off"
		end
		core.set_node(pos, {name = node.name:gsub(state, newstate), param2 = node.param2})
		core.sound_play("lever_pull",{
			pos = pos,
			max_hear_distance = 4,
			description = "Lever Pulled"
		}, true)
		if mesecon then
			mesecon["receptor_"..newstate](pos, mesecon.merge_rule_sets(mesecon.rules.pplate, further_rules))
		end
	end)
end
core.register_craft({
	output = "minecraft:lever_on_floor",
	recipe = {
		{"minecraft:stick"},
		{"minecraft:cobble"}
	}
})
-- mesecons compatibility
if mesecon then
	add.msc.receive("minecraft:plate_on_wood", "minecraft:plate_off_wood", "pplate")
	add.msc.receive("minecraft:plate_on_stone", "minecraft:plate_off_stone", "pplate")
	add.msc.conduct("minecraft:greenstone_on", "minecraft:greenstone", mesecon.merge_rule_sets(mesecon.rules.default, further_rules))
	add.msc.receive("minecraft:lightstone_ore", "minecraft:greenstone_ore")
	add.msc.receive("minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_off_floor")
	add.msc.receive("minecraft:greenstone_torch_on_wall", "minecraft:greenstone_torch_off_wall")
	add.msc.receive("minecraft:lever_on_floor", "minecraft:lever_off_floor", mesecon.merge_rule_sets(mesecon.rules.pplate, further_rules))
	add.msc.receive("minecraft:lever_on_wall", "minecraft:lever_off_wall", mesecon.merge_rule_sets(mesecon.rules.pplate, further_rules))
	add.msc.receive("minecraft:button_on", "minecraft:button_off", mesecon.merge_rule_sets(mesecon.rules.pplate, further_rules))
end