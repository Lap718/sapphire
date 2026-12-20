-- Flamewood / Firewood (AlphaVer is inconsistent with this fsr)
add.woodtype("alphaver:fire", "Flamewood", terrain(182), terrain(182), terrain(183), terrain(184), terrain(185), terrain(252), path.."/schematics/firetree.mts")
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
add.item("minecraft:lowcon_stick", "Mycon Strand", item(53))
add.woodtype("minecraft:low", "Mycon", terrain2(44), terrain2(43), terrain2(46), terrain2(45), terrain2(48), terrain2(60), path.."/schematics/mycon.mts", "minecraft:lowcon_stick", 0, "shine")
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