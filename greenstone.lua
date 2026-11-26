-- add green stone
--- greenstone dust
add.sand("minecraft:greenstone", "Greenstone", {terrain(85).."^[transformR90", "("..terrain(84).."^(greenstone_curve.png^[makealpha:255,255,255))^[makealpha:0,0,0", "("..terrain(84).."^(greenstone_t_junction.png^[makealpha:255,255,255))^[makealpha:0,0,0", terrain(84)})
add.nodebox("minecraft:greenstone", { type = "fixed", fixed = { {-0.5, -0.5, -0.5, 0.5, -0.38, 0.5} } })
add.drawtype("minecraft:greenstone", "raillike")
add.invimage("minecraft:greenstone", item(40) .."^[colorize:green:128^[contrast:64")
add.override("minecraft:greenstone", "wield_image", item(40) .."^[colorize:green:128^[contrast:64")
add.clone("minecraft:greenstone","minecraft:greenstone_on")
add.override("minecraft:greenstone_on", "tiles", {terrain(101).."^[transformR90", "("..terrain(100).."^(greenstone_curve.png^[makealpha:255,255,255))^[makealpha:0,0,0", "("..terrain(100).."^(greenstone_t_junction.png^[makealpha:255,255,255))^[makealpha:0,0,0", terrain(100)})
add.glow("minecraft:greenstone_on", 5)
add.drop("minecraft:greenstone_on", "minecraft:greenstone")
add.ore("minecraft:greenstone", "Greenstone Ore", {terrain(51)}, "minecraft:stone", 30)
add.clone("minecraft:greenstone_ore", "minecraft:lightstone_ore")
add.drop("minecraft:lightstone_ore", "minecraft:greenstone_ore")
add.glow("minecraft:lightstone_ore", 5)
--- greenstone & lightstone ores' logic
add.override("minecraft:greenstone_ore", "on_punch", function(pos)
	core.set_node(pos, {name = "minecraft:lightstone_ore"})
	core.after(2.5, function()
		if core.get_node(pos)["name"] == "minecraft:lightstone_ore" then
			core.set_node(pos, {name = "minecraft:greenstone_ore"})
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
--- greenstone torches
add.plant("minecraft:greenstone_torch_on_floor", "Greenstone Torch", terrain(99))
add.glow("minecraft:greenstone_torch_on_floor", 7)
add.group("minecraft:greenstone_torch_on_floor", "attached_node", 1)
add.mesh("minecraft:greenstone_torch_on_floor", "mcnt_torch_floor.obj")
add.rotate("minecraft:greenstone_torch_on_floor", "wallmounted")
add.clone("minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_on_wall")
add.mesh("minecraft:greenstone_torch_on_wall", "mcnt_torch_wall.obj")
add.clone("minecraft:greenstone_torch_on_wall", "minecraft:greenstone_torch_off_wall")
add.clone("minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_off_floor")
add.override("minecraft:greenstone_torch_off_wall", "tiles", {terrain(115)})
add.override("minecraft:greenstone_torch_off_floor", "tiles", {terrain(115)})
add.drop("minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_on_wall")
add.drop("minecraft:greenstone_torch_off_floor", "minecraft:greenstone_torch_on_wall")
add.drop("minecraft:greenstone_torch_off_wall", "minecraft:greenstone_torch_on_wall")
core.register_craft({
	output = "minecraft:greenstone_torch_on_wall",
	recipe = {
		{"minecraft:greenstone"},
		{"minecraft:stick"}
	}
})
-- mesecons compatibility
add.msc.conduct("minecraft:greenstone_on", "minecraft:greenstone")
add.msc.receive("minecraft:lightstone_ore", "minecraft:greenstone_ore")
add.msc.conduct("minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_off_floor")
add.msc.conduct("minecraft:greenstone_torch_on_wall", "minecraft:greenstone_torch_off_wall")