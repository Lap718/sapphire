-- actually register these decos
add.stone("minecraft:dbg1", "DEBUG", {terrain(150)})
add.stone("minecraft:dw", "Dimension Wall", {terrain(149)})
add.grass("minecraft:path", "Grass Path", {terrain(228), terrain(2), terrain(229)})
add.glass("minecraft:window", "Fortified Glass", {terrain(145)})
add.glass("minecraft:special1", "White Special Block", {terrain(250)})
add.glass("minecraft:special2", "Black Special Block", {terrain(251)})
add.glass("minecraft:flame_fig", "Blue Flame in Glass", {terrain(243)})
add.glow("minecraft:flame_fig", 15)
add.glass("minecraft:obsidian_fig", "Obsidian Flame in Glass", {terrain(248)})
add.glow("minecraft:obsidian_fig", 15)
add.glass("minecraft:low_fig", "Low Flame in Glass", {terrain(249)})
add.glow("minecraft:low_fig", 15)
add.glass("minecraft:gold_fig", "Gold Flame in Glass", {terrain(247)})
add.glow("minecraft:gold_fig", 15)
add.sand("minecraft:salt", "Salt Block", {terrain(170),terrain(170),terrain(169)})
add.metal("minecraft:brick_gold", "Golden Bricks", {terrain(204)})
add.metal("minecraft:brick_bedrock", "Bedrock Bricks", {terrain(244)})
add.metal("minecraft:brick_iron", "Steel Bricks", {terrain(220)})
add.metal("minecraft:brick_diamond", "Diamond Bricks", {terrain(221)})
add.metal("minecraft:brick_obsidian", "Obsidian Bricks", {terrain(236)})
add.glass("minecraft:deco1", "Decoration Block (A)", {terrain(156)})
add.glass("minecraft:deco2", "Decoration Block (B)", {terrain(157)})
add.glass("minecraft:deco3", "Decoration Block (C)", {terrain(158)})
add.stone("minecraft:saltbricks", "Salt Bricks", {terrain2(47)})
add.item("minecraft:bowl_salt", "Granular Salt", item(71).."^granular_salt.png")
add.gravel("minecraft:df", "Dimension Floor", {terrain(148)})
add.stone("minecraft:slatebricks", "Slate Bricks", {terrain2(6)})
add.stone("minecraft:slatebeacon", "Slate Beacon", {terrain2(7)})
add.stone("minecraft:stoneblock", "Smooth Stone Block", {terrain(195)})
add.stone("minecraft:slatepillar", "Slate Pillar", {terrain2(9), terrain2(9), terrain2(8)})
add.grass("minecraft:df_blue", "Blue Dimension Tile", {terrain(151)})
add.wood("minecraft:bookshelf_empty", "Shelf", {terrain(4), terrain(4), terrain(109)})
add.snow("minecraft:df_yellow", "Yellow Dimension Tile", {terrain(152)})
add.plant("minecraft:dbg2", "DEBUG (2D)", terrain(150))
add.glow("minecraft:dbg2", 15)
add.item("minecraft:paper", "Paper", "bloood_nature.png^[colorizehsl:0:0^[makealpha:0,0,0^[brighten")
add.item("minecraft:book", "Book", alphacutout("mobs_fallback.png^strip.png", item(23)))
add.wood("minecraft:pillar", "Pillar (Wooden)", {terrain(144)})
add.stone("alphaver:recruit", "Recruiter", {terrain(17) .. "^[multiply:black"})
add.nodebox("alphaver:recruit", { 	type = "fixed", 	fixed = { 		{-0.06250, -0.4375, -0.06250, 0.06250, 1.438, 0.06250} 	} })
add.mesh("alphaver:recruit", "alphaver_recruit.obj")
add.override("alphaver:recruit", "collision_box", { 	type = "fixed", 	fixed = { 		{-0.5000, -0.5000, -0.5000, 0.5000, 1.500, 0.5000} 	} })
add.override("alphaver:recruit", "on_punch", function(pos)
	core.set_node(pos, {name = "air"})
end)
--- semitrans deco blocks (this is optional)
if core.settings:get_bool("sp_smt_deco", true) then
	for num = 1, 3
	do
		add.override("minecraft:deco"..num, "tiles", {
			terrain(155 + num).."^deco_shape.png^[makealpha:0,0,0^("..terrain(155 + num).."^[opacity:200)"
		})
		add.drawtype("minecraft:deco"..num, "glasslike")
	end
end
--- dyables
for num, name in ipairs(colours)
do

	add.glass("minecraft:".. name:lower() .."_window", "Fortified "..name.." Glass", {terrain(116 + num)})
	add.cloth("minecraft:wool_"..name:lower(), "Wool", {terrain(164+num)})
	add.override("minecraft:wool_"..name:lower(), "description", S("@1 Wool", S(name)))

end
--- unbreaking
local unbreaking = {
	"minecraft:dw",
	"minecraft:df",
	"minecraft:df_blue",
	"minecraft:df_yellow",
	"alphaver:recruit"
}
for _, name in ipairs(unbreaking)
do
	add.unbreaking(name)
end
-- make these things obtainable
--- mapgen
core.register_decoration({
	deco_type = "simple",
	place_on = "group:crumbly",
	decoration = "minecraft:salt",
	sidelen = 16,
	height_max = 4,
	height_min = 2,
	fill_ratio = .002,
	y_min = -14,
	y_max = 56,
})
--- recipes
local recipes = {
	flame_fig = {
		{"minecraft:glass","minecraft:glass","minecraft:glass"},
		{"minecraft:glass","alphaver:waterlily_flame","minecraft:glass"},
		{"minecraft:glass","minecraft:glass","minecraft:glass"}
	},
	gold_fig = {
		{"minecraft:glass","minecraft:glass","minecraft:glass"},
		{"minecraft:glass","alphaver:waterlily_gold","minecraft:glass"},
		{"minecraft:glass","minecraft:glass","minecraft:glass"}
	},
	obsidian_fig = {
		{"minecraft:glass","minecraft:glass","minecraft:glass"},
		{"minecraft:glass","alphaver:waterlily_obsidiam","minecraft:glass"},
		{"minecraft:glass","minecraft:glass","minecraft:glass"}
	},
	low_fig = {
		{"minecraft:glass","minecraft:glass","minecraft:glass"},
		{"minecraft:glass","minecraft:spikyplant","minecraft:glass"},
		{"minecraft:glass","minecraft:glass","minecraft:glass"}
	},
	brick_iron = {
		{"","minecraft:iron_ingot",""},
		{"minecraft:iron_ingot","minecraft:bricks","minecraft:iron_ingot"},
		{"","minecraft:iron_ingot",""}
	},
	brick_gold = {
		{"","minecraft:gold_ingot",""},
		{"minecraft:gold_ingot","minecraft:bricks","minecraft:gold_ingot"},
		{"","minecraft:gold_ingot",""}
	},
	brick_obsidian = {
		{"","minecraft:obsidian_ingot",""},
		{"minecraft:obsidian_ingot","minecraft:bricks","minecraft:obsidian_ingot"},
		{"","minecraft:obsidian_ingot",""}
	},
	brick_diamond = {
		{"","minecraft:diamond",""},
		{"minecraft:diamond","minecraft:bricks","minecraft:diamond"},
		{"","minecraft:diamond",""}
	},
	stoneblock = {
		{"minecraft:stone", "minecraft:stone"},
		{"minecraft:stone", "minecraft:stone"}
	},
	df = {
		{"minecraft:df_yellow", "minecraft:df_blue"},
		{"minecraft:df_blue", "minecraft:df_yellow"},
	},
	pillar = {
		{"minecraft:plank", "minecraft:stick", "minecraft:plank"},
		{"minecraft:stick", "", "minecraft:stick"},
		{"minecraft:plank", "minecraft:stick", "minecraft:plank"}
	},
	["df 1"] = {
		{"minecraft:df_blue", "minecraft:df_yellow"},
		{"minecraft:df_yellow", "minecraft:df_blue"},
	},
	bookshelf_empty = {
		{"minecraft:plank", "minecraft:stick", "minecraft:plank"},
		{"", "minecraft:stick", ""},
		{"minecraft:plank", "minecraft:stick", "minecraft:plank"}
	},
	bookshelf = {
		{"minecraft:book", "minecraft:book", "minecraft:book"},
		{"", "minecraft:bookshelf_empty", ""},
		{"minecraft:book", "minecraft:book", "minecraft:book"}
	},
	["paper 3"] = {
		{"minecraft:papyrus", "minecraft:papyrus", "minecraft:papyrus"}
	},
	book = {
		{"minecraft:paper", "minecraft:paper"},
		{"minecraft:paper", "mobs:leather"}
	},
	["bowl_salt 4"] = {
		{"minecraft:salt"}
	},
	["saltbricks 4"] = {
		{"minecraft:bowl_salt", "minecraft:bowl_salt"},
		{"minecraft:bowl_salt", "minecraft:bowl_salt"}
	},
	["window 2"] = {
		{"", "minecraft:cobble", ""},
		{"minecraft:cobble", "minecraft:glass", "minecraft:cobble"},
		{"", "minecraft:cobble", ""}
	},
	["window 8"] = {
		{"minecraft:glass", "minecraft:obsidian", "minecraft:glass"},
		{"minecraft:obsidian", "minecraft:obsidian", "minecraft:obsidian"},
		{"minecraft:glass", "minecraft:obsidian", "minecraft:glass"}
	}
}
if core.settings:get_bool("sp_morecrafts", true) or core.settings:get_bool("sp_craft_paths", false) then
	recipes["path"] = {
		{"minecraft:wool"},
		{"alphaver:bush"},
		{"minecraft:dirt"}
	}
end
---- recipes for dyable items
for num, name in ipairs(colours) 
do
	recipes["wool_"..name:lower()] = {{"dyes:dye_" .. name:lower(), "minecraft:wool"}}
	recipes[name:lower() .."_window"] = {{"minecraft:window", "dyes:dye_"..name:lower()}}
end
for output, recipe in pairs(recipes)
do
	core.register_craft({
		output = "minecraft:"..output,
		recipe = recipe
	})
end
-- aliases
local aliases = {
	windowblocks = {
		"window",
		"blue_window",
		"pink_window",
		"black_window",
		"green_window"
	}
}
for old, names in pairs(aliases)
do
	for _, name in ipairs(names)
	do
		core.register_alias(old..":"..name, "minecraft:"..name)
	end
end