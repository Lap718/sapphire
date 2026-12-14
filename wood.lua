add.woodtype("alphaver:fire", "Flamewood", terrain(182), terrain(182), terrain(183), terrain(184), terrain(185), terrain(252), path.."/schematics/firetree.mts")
if core.settings:get_bool("sp_moretiles", false) == true then
core.override_item("alphaver:firewood", {
	tiles = {
		terrain(199), terrain(199), terrain(182)}
})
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