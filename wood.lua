-- Flamewood / Firewood (AlphaVer is inconsistent with this fsr)
add.woodtype("alphaver:fire", "Flamewood", terrain(182), terrain(182), terrain(183), terrain(184), terrain(185), terrain(252), {5,21,22}, path.."/schematics/firetree.mts")
if core.settings:get_bool("sp_moretiles", false) == true then
add.override("alphaver:firewood", tiles, {terrain(199), terrain(199), terrain(182)})
end
core.register_decoration({
	deco_type = "schematic",
	place_on = "minecraft:grass",
	schematic = path.."/schematics/firetree.mts",
	sidelen = 16,
	fill_ratio = .005,
	y_min = -14,
	y_max = 56,
	biomes = {
		"grasslands", "beach", "sea", "forest"
	}
})
-- Mycon
add.item("minecraft:lowcon_stick", "Mycon Strand", item(53).."^[colorizehsl:-160:25")
add.woodtype("minecraft:low", "Mycon", terrain2(44), terrain2(43), terrain2(46), terrain2(45), terrain2(48), terrain2(60),{49,50,51}, path.."/schematics/mycon.mts", "minecraft:lowcon_stick", 0, "shine")
add.glow("minecraft:lowleaves", 10)
local descs = {
	wood_sapling = "Mycon",
	leaves = "Mycon Cap",
	wood = "Mycon Stem",
}
for node, desc in pairs(descs)
do
	add.override("minecraft:low"..node, "description", S(desc))
end
--- Mushroom tool recipes because they exist
local stickline = {"", "minecraft:lowcon_stick", ""}
local mushroom_tool_recipes = {
	{
		{"minecraft:lowplanks"}, {"minecraft:lowplanks"}, {"minecraft:lowcon_stick"}
	},
	{
		{"minecraft:lowplanks"}, {"minecraft:lowcon_stick"}, {"minecraft:lowcon_stick"}
	},
	{
		{"minecraft:lowplanks","minecraft:lowplanks","minecraft:lowplanks"},
		stickline,
		stickline
	},
	{
		{"minecraft:lowplanks","minecraft:lowplanks",""},
		{"minecraft:lowplanks","minecraft:lowcon_stick",""},
		stickline
	},
	{
		{"minecraft:lowplanks","minecraft:lowplanks",""},
		stickline,
		stickline
	}
}
for num, recipe in ipairs(mushroom_tool_recipes)
do
	core.register_craft({
		output = "ethereal_bosses:"..tools[num]:lower().."_mushroom",
		recipe = recipe
	})
end
-- High Wood
add.wood("minecraft:highwood_roots", "Highwood Roots", {terrain(213)})
add.woodtype("minecraft:high", "Highwood", terrain(208), terrain(209), terrain(211), terrain(212), terrain(225), terrain(253), {52,53,54}, {
	axiom = "[C]FFFFFFFFFFFFFA",
	rules_a = "////////F[&&aD]///////F[&&aD]/////T[&&aD]///////[&&aD]",
	rules_b = "[FFFRRRR]^^^^^",
	rules_c = "+++++++bbbbbbbbbbbbb",
	rules_d = "TTTTTTTTTTFF[a]",
	trunk = "minecraft:highwood",
	leaves = "minecraft:highleaves",
	angle = 12,
	iterations = 3,
	random_level = 0,
	trunk_type = "crossed",
	thin_branches = true,
	fruit = "minecraft:highwood_roots",
	fruit_chance = 0,
	seed = 660242999,
})

core.register_decoration({
	deco_type = "lsystem",
	place_on = "minecraft:grass",
	sidelen = 20,
	y_min = 15,
	y_max = 38,
	biomes = "savanna",
	fill_ratio = 0.002,
	treedef = {
	axiom = "[C]FFFFFFFFFFFFFA",
	rules_a = "////////F[&&aD]///////F[&&aD]/////T[&&aD]///////[&&aD]",
	rules_b = "[FFFRRRR]^^^^^",
	rules_c = "+++++++bbbbbbbbbbbbb",
	rules_d = "TTTTTTTTTTFF[a]",
	trunk = "minecraft:highwood",
	leaves = "minecraft:highleaves",
	angle = 12,
	iterations = 3,
	random_level = 0,
	trunk_type = "crossed",
	thin_branches = true,
	fruit = "minecraft:highwood_roots",
	fruit_chance = 0,
	seed = 660242999,
}
})

core.register_decoration({
	deco_type = "lsystem",
	place_on = "minecraft:grass",
	sidelen = 20,
	y_min = -14,
	y_max = 15,
	biomes = "savanna",
	fill_ratio = 0.002,
	treedef = {
		axiom = "[C]FFFFFFFFFFFFFFFFFFFFFFA",
		rules_a = "////////[&&aD]///////F[&&aD]/////T[&&aD]///////[&&aD]",
		rules_b = "^^^^^[FFFRRRR]",
		rules_c = "+++++++bbbbbbbbbbbbb",
		rules_d = "TTTTTTTTTTFF[a]",
		trunk = "minecraft:highwood",
		leaves = "minecraft:highleaves",
		angle = 12,
		iterations = 6,
		random_level = 2,
		trunk_type = "crossed",
		thin_branches = true,
		fruit = "minecraft:highwood_roots",
		fruit_chance = 0
	}
})
-- Teawood
add.woodtype("minecraft:tea", "Teawood", terrain2(69), terrain2(70), terrain2(67), terrain2(68), terrain2(71), terrain2(73), {74,75,76}, {
	axiom = "[F]F[F]+++^^^AAAAAA",
	rules_a = "F[F]++",
	trunk = "minecraft:teawood",
	leaves = "minecraft:tealeaves",
	angle = 30,
	iterations = 2,
	random_level = 0,
	trunk_type = "single",
	thin_branches = true,
})
core.register_decoration({
	deco_type = "lsystem",
	place_on = "minecraft:grass",
	sidelen = 20,
	y_min = -14,
	y_max = 15,
	biomes = {"grasslands", "grassyforest"},
	fill_ratio = 0.002,
	treedef = {
		axiom = "[F]F[F]+++^^^AAAAAA",
		rules_a = "F[F]++",
		trunk = "minecraft:teawood",
		leaves = "minecraft:tealeaves",
		angle = 30,
		iterations = 2,
		random_level = 0,
		trunk_type = "single",
		thin_branches = true,
		}
})