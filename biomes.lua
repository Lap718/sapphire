-- cities
core.register_biome({
	name = "city",
	node_top = "minecraft:path",
	depth_top = 1,
	node_filler = "minecraft:dirt",
	depth_filler = 3,
	node_riverbed = "minecraft:gravel",
	depth_riverbed = 1,
	y_min = 8,
	y_max = 16,
	heat_point = 90,
	humidity_point = 10
})
--- decorations
core.register_decoration({
	deco_type = "schematic",
	place_on = "minecraft:path",
	schematic = path.."/schematics/tower.mts",
	sidelen = 16,
	fill_ratio = 0.005,
	y_min = -14,
	y_max = 36,
	biomes = {
		"city"
	}
})
-- frigid fields
--- nodes/blocks
add.snow("minecraft:snow", "Snowy Grass", {
	terrain(66), terrain(2), terrain(68)})
add.snow("minecraft:snowy_grass", "Snowy Grass (with Snow Layer)", {
	terrain(66), terrain(2), terrain(68)})
add.drop("minecraft:snow", "minecraft:dirt")
add.snow("minecraft:snow_layer", "Snow Layer", {
	terrain(66)})
add.override("minecraft:snow_layer","use_texture_alpha","opaque")
add.nodebox("minecraft:snow_layer", {
	type = "fixed",
	fixed = {
		{
			-0.5000, -0.5000, -0.5000, 0.5000, -0.3125, 0.5000
		}
	}
})
add.drop("minecraft:snow_layer", "mobs_mc:snowball")
add.group("minecraft:snow_layer", "falling_node", 1)
add.override("minecraft:snow_layer", "buildable_to", true)
add.snow("minecraft:snow_block", "Snow", {
	terrain(66)})
add.drop("minecraft:snow_block", "mobs_mc:snowball 4")
add.glass("minecraft:ice", "Ice", {
	terrain(0).."^[opacity:1^"..terrain(67)})
add.glass("minecraft:ice_layer", "Ice Layer", {
	terrain(67)})
add.nodebox("minecraft:ice_layer", {
	type = "fixed",
	fixed = {
		{
			-0.5000, -1.5000, -0.5000, 0.5000, -0.5000, 0.5000
		}
	}
})
add.drawtype("minecraft:ice_layer", "signlike")
add.override("minecraft:ice_layer", "buildable_to", true)
add.drop("minecraft:ice_layer", "minecraft:ice")
add.glass("minecraft:ice_leaves", "Frigid Leaves", {
	terrain(224)})
add.plant("minecraft:ice_stem", "Frigid Trunk", terrain(131))
add.override("minecraft:ice_stem", "place_param2", 1)
add.item("minecraft:ice_nuggets", "Frigid Bits", "ice_nuggets.png")
add.exchange("minecraft:ice_stem", "minecraft:ice_nuggets 3")
--- decorations
if flowers then
core.register_biome({
	name = "frigidfields",
	node_top = "minecraft:snowy_grass",
	depth_top = 1,
	node_filler = "minecraft:dirt",
	depth_filler = 3,
	node_riverbed = "minecraft:snow",
	depth_riverbed = 3,
	y_max = 2000,
	y_min = 40,
	heat_point = 21,
	humidity_point = 52
})
core.register_biome({
	name = "frigidforest",
	node_top = "minecraft:snowy_grass",
	depth_top = 1,
	node_filler = "minecraft:dirt",
	depth_filler = 3,
	node_riverbed = "minecraft:snow",
	depth_riverbed = 3,
	y_max = 2,
	y_min = 1,
	heat_point = 48,
	humidity_point = 28
})
core.register_biome({
	name = "grassyforest",
	node_top = "minecraft:grass",
	depth_top = 1,
	node_filler = "minecraft:dirt",
	depth_filler = 3,
	node_riverbed = "minecraft:gravel",
	depth_riverbed = 3,
	y_max = 20,
	y_min = 4,
	heat_point = 52,
	humidity_point = 14
})
core.register_decoration({
	deco_type = "schematic",
	place_on = "minecraft:grass",
	schematic = core.get_modpath("mcnt_trees").."/schematics/tree_large.mts",
	sidelen = 16,
	fill_ratio = .04,
	y_min = 4,
	y_max = 6,
	biomes = {
		"forest"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:grass",
	decoration = "minecraft:mushroom",
	sidelen = 16,
	fill_ratio = 0.09,
	y_min = 4,
	y_max = 6,
	biomes = {
		"forest"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:grass",
	decoration = "flowers:bush",
	sidelen = 16,
	fill_ratio = 0.01,
	y_min = 4,
	y_max = 6,
	biomes = {
		"forest"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:grass",
	decoration = "minecraft:mushroom2",
	sidelen = 16,
	fill_ratio = 0.09,
	y_min = 0,
	y_max = 15,
	biomes = {
		"forest"
	}
})
else
	core.register_biome({
	name = "frigidfields",
	node_top = "minecraft:snowy_grass",
	depth_top = 1,
	node_filler = "minecraft:dirt",
	depth_filler = 3,
	node_riverbed = "minecraft:snow",
	depth_riverbed = 3,
	y_max = 2000,
	y_min = 40,
	heat_point = 21,
	humidity_point = 52
})
end
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:snowy_grass",
	decoration = "minecraft:ice_stem",
	sidelen = 16,
	fill_ratio = 0.12,
	y_min = 0,
	y_max = 85,
	height_max = 5,
	height_min = 2,
	biomes = {
		"frigidforest"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:snowy_grass",
	decoration = "minecraft:ice_stem",
	sidelen = 16,
	fill_ratio = 0.02,
	y_min = 0,
	y_max = 85,
	height_max = 3,
	height_min = 2,
	biomes = {
		"frigidfields"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:water_source",
	decoration = "minecraft:ice_layer",
	flags = "liquid_surface",
	sidelen = 1,
	fill_ratio = 1,
	y_min = -4,
	y_max = 85,
	biomes = {
		"frigidforest", "frigidfields"
	}
})
-- low river
local to_detect = {
	"stone",
	"deepslate",
	"deepcobble",
	"dirt",
	"iron_ore",
	"gold_ore",
	"mushroom2", -- just here for quickness, actually used in savanna
	"gravel",
	"lowwood_sapling",
	"cobble",
	"mossycobble"
}
add.stone("minecraft:deepcobble", "Low River Bed", {
	terrain(180)})
add.stone("minecraft:deepslate", "Low River Stone", {
	terrain(187)})
add.stone("minecraft:lowmycon", "Low Mycon", {
	terrain2(39),terrain(187),terrain2(40)})
local ores = {
	{
		"Gold", "gold_ore"
	},
	{
		"Iron", "iron_ore"
	},
	{
		"Coal", "coal"
	},
	{
		"Diamond", "diamond"
	},
	{
		"Greenstone", "greenstone"
	}
}
for num, names in ipairs(ores)
do
add.ore("minecraft:deepslate_"..names[1]:lower(), names[1], {
	terrain(187 + num)}, "minecraft:"..names[1]:lower().."_ore", -52, "minecraft:"..names[2], 1, 1, 1)
to_detect[#to_detect + 1] = "deepslate_"..names[1]:lower().."_ore"
end
for _, namepart in ipairs(to_detect)
do
add.override("minecraft:"..namepart, "place_param2", 1)
end
-- savanna
--- nodes/blocks
add.plant("minecraft:flower2b", "Savanna Hydrangea", terrain2(13))
add.drop("minecraft:flower2b", "minecraft:flower2a")
add.gravel("minecraft:savanna_bush", "Savanna Tallgrass", terrain2(80))
add.override("minecraft:savanna_bush", "selection_box", {
	type = "fixed",
	fixed = {
		{-0.5000, -0.5000, -0.5000, 0.5000, 0.4938, 0.5000},
		{-0.2500, 0.4938, -0.2500, 0.2500, 1.006, 0.2500}
	}
})
add.drawtype("minecraft:savanna_bush", "plantlike_rooted")
add.special("minecraft:savanna_bush", {terrain2(80)})
add.override("minecraft:savanna_bush", "tiles", {terrain(215).."^[transformR180", terrain(2), terrain(214)})
add.drop("minecraft:savanna_bush", "alphaver:bush")
add.override("minecraft:savanna_bush", "after_destruct", function(pos)
	core.set_node(pos, {name = "minecraft:grass", param2 = 2})
	core.set_node(vector.offset(pos,0,1,0), {name = "minecraft:svng"})
end)
add.gravel("minecraft:savanna_grass", "Far Savanna Grass", {terrain(215).."^[transformR180", terrain(2), terrain(214)})
add.drop("minecraft:savanna_grass", "minecraft:dirt")
add.gravel("minecraft:svng_top", "Savanna Grass Face", {
	terrain(215).."^[transformR180"})
add.override("minecraft:svng_top", "sunlight_propagates", false)
add.drop("minecraft:svng_top", "")
add.group("minecraft:svng_top", "attached_node", 1)
add.override("minecraft:svng_top", "buildable_to", true)
add.nodebox("minecraft:svng_top", {
	type = "fixed",
	fixed = {
		{
			-0.5000, -0.5000, -0.5000, 0.5000, -0.4990, 0.5000
		}
	}
})
add.override("minecraft:svng_top", "pointable", false)
add.clone("minecraft:svng_top", "minecraft:svng_side")
add.light("minecraft:svng_side")
add.rotate("minecraft:svng_side", "wallmounted")
add.override("minecraft:svng_side", "tiles", {terrain(214)})
add.gravel("minecraft:svng", "Savanna Grass", {
	"terrain.png"
})
add.override("minecraft:svng", "pointable", false)
add.override("minecraft:svng", "sunlight_propagates", false)
add.group("minecraft:svng", "attached_node", 1)
add.drop("minecraft:svng", "")
add.override("minecraft:svng", "buildable_to", true)
add.mesh("minecraft:svng", "svng.obj")
add.fallthrough("minecraft:svng")
--- just make the biome already
core.register_biome({
	name = "savanna",
	node_top = "minecraft:grass", -- we will change this later via abm 
	depth_top = 1,
	node_filler = "minecraft:dirt",
	depth_filler = 3,
	node_riverbed = "minecraft:gravel",
	depth_riverbed = 3,
	y_max = 25,
	y_min = 0,
	heat_point = 51,
	humidity_point = 13
})