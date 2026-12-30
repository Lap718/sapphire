-- actually register the plants
--- the ones that are always there
add.plant("minecraft:papyrus", "Sugarcane", terrain(73))
add.invimage("minecraft:papyrus", item(25) .."^[colorizehsl:117:40^[makealpha:0,0,0")
add.group("minecraft:papyrus", "attached_node", 1)
add.plant("minecraft:flame_ingot", "Celestial Flame", terrain(172), 1)
add.glow("minecraft:flame_ingot", 15)
add.plant("alphaver:waterlily", "Waterlily", terrain(171), 1)
add.damage("alphaver:waterlily", -1)
add.glow("alphaver:waterlily", 15)
add.plant("minecraft:spikyplant", "Low Lily", terrain(181), 1)
add.damage("minecraft:spikyplant", -1)
add.glow("minecraft:spikyplant", 5)
add.plant("minecraft:lowvine", "Low Vine", terrain(186), 1)
add.glow("minecraft:lowvine", 6)
add.plant("minecraft:fern", "Fern", terrain2(42), 1)
add.plant("alphaver:bush", "Tallgrass", terrain(111))
add.nodebox("alphaver:bush", {
	type = "fixed",
	fixed = {
		{-0.2500, -0.5000, -0.2500, 0.2500, 0.006250, 0.2500}
	}
})
add.drawtype("alphaver:bush", "plantlike")
add.plant("minecraft:flower2a", "Hydrangea", terrain2(11))
add.override("minecraft:flower2a", "on_construct", function(pos)
	if core.get_node(vector.offset(pos,0,-1,0))["param2"] == 2 then
		core.set_node(pos, {name = "minecraft:flower2b"})
	end
end)
---- liquified flame
add.item("minecraft:flame", "Liquified Flame", "liquified_flame.png")
add.override("minecraft:flame", "on_use", core.item_eat(8))
add.exchange("minecraft:flame_ingot", "minecraft:flame")

---- sp_morecrafts logic
if core.settings:get_bool("sp_morecrafts") then
core.override_item("alphaver:bush", {
	on_construct = function(pos)
	local below = core.get_node(vector.offset(pos, 0, -1, 0))["name"]
	if string.find(below, "farmland") then
	core.set_node(pos, {
		name = "minecraft:wheatblock_1", param2 = 3
	})
	end
	end
})
end
---- infused waterlilies
local ingots = {
	"Flame", "Gold", "Obsidian"
}
for num, name in ipairs(ingots)
do
add.plant("alphaver:waterlily_"..name:lower(), name.." Infused Waterlily", terrain(172 + num), 1)
add.glow("alphaver:waterlily_"..name:lower(), 15)
core.register_craft({
	recipe = {{
		"alphaver:waterlily", "minecraft:" .. name:lower() .. "_ingot"
	}},
	output = "alphaver:waterlily_" .. name:lower()
})
end
-- add the plants to mapgen via decorations
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:water_source",
	decoration = "alphaver:waterlily",
	sidelen = 16,
	fill_ratio = .08,
	y_min = -14,
	y_max = 56,
	biomes = {
		"grasslands", "beach", "sea"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:water_source",
	decoration = "alphaver:waterlily",
	sidelen = 16,
	flags = "liquid_surface",
	fill_ratio = .02,
	y_min = -14,
	y_max = 56,
	biomes = {
		"grasslands", "beach", "sea"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:grass",
	decoration = "alphaver:bush",
	sidelen = 16,
	fill_ratio = .1,
	y_min = -14,
	y_max = 56,
	biomes = {
		"grasslands", "beach", "forest", "savanna"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:sand",
	decoration = "minecraft:papyrus",
	sidelen = 16,
	height_max = 3,
	fill_ratio = .02,
	y_min = -14,
	y_max = 56,
	biomes = {
		"beach"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:grass",
	decoration = "minecraft:flower2a",
	sidelen = 16,
	fill_ratio = .02,
	y_min = -14,
	y_max = 56,
	biomes = {
		"grasslands",
		"grassyforest"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:grass",
	decoration = "minecraft:flower2b",
	sidelen = 16,
	fill_ratio = .02,
	y_min = -14,
	y_max = 56,
	biomes = {
		"savanna"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "air",
	decoration = "minecraft:flame_ingot",
	sidelen = 16,
	fill_ratio = .08,
	y_min = -14,
	y_max = 3100,
	biomes = {
		"grasslands", "beach", "sea", "frigidfields", "frigidforest"
	}
})
core.register_decoration({
	deco_type = "simple",
	place_on = "minecraft:leaves",
	decoration = "minecraft:flame_ingot",
	sidelen = 16,
	fill_ratio = .08,
	y_min = -14,
	y_max = 3100,
	biomes = {
		"grasslands", "forest"
	}
})
-- flowers
if core.settings:get_bool("sp_flowers", true) then
	add.plant("flowers:frozenlily", "Frozen Lily", "frozen_lily.png", 1)
	add.glow("flowers:frozenlily", 10)
	add.plant("flowers:frozenlily_disc", "Frozen Lily (Disonnect)", "frozen_lily_disc.png", 1)
	add.drop("flowers:frozenlily_disc", "flowers:frozenlily")
	add.glow("flowers:frozenlily_disc", 12)
	add.plant("flowers:frozenlily_connect", "Frozen Lily (Connect)", "frozen_lily_connect.png")
	add.glow("flowers:frozenlily_connect", 15)
	add.plant("flowers:ice_stem_v", "Frigid Branches", "ice_branches.png")
	add.plant("flowers:flower1s", "Moon Flower", "flower1s.png")
	add.plant("flowers:flower2s", "Sun Flower", "flower2s.png")
	add.drop("flowers:frozenlily_connect", "flowers:frozenlily")
	add.plant("flowers:bush", "Glowing Bush", "glowing_bush.png")
	add.glow("flowers:bush", 15)
	core.register_decoration({
		deco_type = "simple",
		place_on = "minecraft:grass",
		decoration = "flowers:flower1s",
		sidelen = 16,
		fill_ratio = .08,
		y_min = -14,
		y_max = 3100,
		biomes = {
			"grasslands", "forest"
		}
	})
	core.register_decoration({
		deco_type = "simple",
		place_on = "minecraft:grass",
		decoration = "flowers:flower2s",
		sidelen = 16,
		fill_ratio = .08,
		y_min = -14,
		y_max = 3100,
		biomes = "savanna"
	})
else
	local aliases = {
		["alphaver:waterlily"] = {
			"frozenlily",
			"frozenlily_connect",
			"frozenlily_disc"
		},
		["minecraft:ice_stem"] = {
			"ice_stem_v"
		},
		["alphaver:bush"] = {
			"flowers:bush"
		},
		["minecraft:flower"] = {
			"flower1s"
		},
		["minecraft:rose"] = {
			"flower2s"
		}
	}
	for to, list in pairs(aliases)
	do
		for num, name in ipairs(list)
		do
			core.register_alias("flowers:"..name, to)
		end
	end
	end