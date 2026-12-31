add.override("minecraft:plank_slab", "tiles", {
	terrain(138), terrain(138), terrain(137)})
add.wood("minecraft:plank_slab_block", "tile.woodSlab", {
	terrain(138), terrain(138), terrain(137)})
add.drop("minecraft:plank_slab_block", "minecraft:plank_slab")
local slabs = {
	cobble = "cobble",
	stone = "stone_slab_block",
	plank = "plank_slab_block"
}
for name, full in pairs(slabs)
do
add.override("minecraft:"..name.."_slab", "on_construct", function(pos)
	connect_slab(pos, "minecraft:"..name.."_slab", "minecraft:"..full)
	end)
end
core.register_craft({
	output = "minecraft:plank_slab",
	recipe = {{
		"minecraft:plank","minecraft:plank","minecraft:plank"
	}}
})
-- make the dyed glass recipe (this is optional)
if core.settings:get_bool("sp_morecrafts", true) or core.settings:get_bool("sp_dyed_glass", true) then
	for _, name in ipairs(colours)
	do
		core.register_craft({
			output = "minecraft:glass_" .. name:lower(),
			recipe = {
				{"minecraft:glass", "dyes:dye_" .. name:lower() },
					}
			})
	end
end
add.waving("minecraft:lava_flowing","0")
add.override("minecraft:apple", "stack_max", 64)
add.override("minecraft:door", "stack_max", 16)
-- flaming sword as flameberge
core.register_craft({
	output = "ethereal_bosses:flaming_sword",
	recipe = {
		{
			"minecraft:lava_bucket"
		},
		{
			"ethereal_bosses:sword_obsidian"
		},
	},
	replacements = {{
		"minecraft:lava_bucket", "minecraft:bucket"
	}}
})
local function flameberge_ability(_, player)
	if player and player:is_valid() then
		core.spawn_tree(player:get_pos(), {
			axiom = "---GGGGGG+++&&&AAAAAAAAAAA",
			rules_a = "[^^^FF]FGG+",
			trunk = "fire:basic_flame",
			leaves = "air",
			angle = 30,
			iterations = 2,
			random_level = 0,
			trunk_type = "double",
			thin_branches = true,
		})
	end
	core.sound_play("useflame", {
		object = player,
		max_hear_distance = 10,
		description = core.get_translator("Sapphire")("Special Attack")
	}, true)
end
add.override("ethereal_bosses:flaming_sword", "on_place", flameberge_ability)
add.override("ethereal_bosses:flaming_sword", "on_secondary_use", flameberge_ability)
add.glass("minecraft:glass", "Glass Block", {terrain(49), "glass.png"})
core.override_item("minecraft:water_source", {
	inventory_image = terrain(207),
	wield_image = terrain(207)
})
core.override_item("minecraft:lava_source", {
	inventory_image = terrain(255),
	wield_image = terrain(255)
})
local mushroomColours = {
	mushroom = "Red",
	mushroom2 = "Pink"
}
for mushroom, colour in pairs(mushroomColours)
do
core.override_item("minecraft:"..mushroom, {
	description = colour.." Mushroom"
})
end
local flowerColours = {
	rose = "Flower",
	flower = "Rose"
}
add.exchange("mobs:leather", "minecraft:string 5")
add.plant("minecraft:sign", "Sign", "mcla_signs_icon.png")
add.override("minecraft:sign", "on_construct", function(pos)
	core.set_node(pos, {
		name = "mcla_signs:wall_sign"
	})
	end)
for old, new in pairs(flowerColours)
do
core.override_item("minecraft:"..old, {
	description = new
})
end
for num, name in ipairs({
	"", "_wall"
})
do
core.override_item("minecraft:torch"..name, {
	use_texture_alpha = true
})
end
core.override_item("minecraft:bookshelf", {
	tiles = {
		terrain(4), terrain(4), terrain(108)
	}})
add.leaves("minecraft:leaves", "Oak Leaves", terrain(52), terrain(53), "minecraft:sapling", "leaf")
add.dropchance("minecraft:leaves", {"minecraft:apple"}, 3)
add.override("minecraft:ladder", "climbable", true)
add.override("minecraft:ladder", "sounds", block_sound("ladder"))
if not core.settings:get_bool("sp_items", false) then
dtimes = {}
add.playerstep(function(dtime, player)
	dtimes[#dtimes +1] = dtime
	for num, obj in ipairs(core.get_objects_inside_radius(player:get_pos(), 37)) do
	local item = obj:get_luaentity()
	if item and item.itemstring and core.registered_items[item.itemstring] and core.registered_items[item.itemstring].inventory_image and (item.name == "__builtin:item") and core.registered_items[item.itemstring].inventory_image:find(".") and not core.get_node({
		x = math.floor(obj:get_pos().x),y = math.floor(obj:get_pos().y+.5),z = math.floor(obj:get_pos().z)})["name"]:find("water") then
	the_dtime = 0
	for num, the_time in pairs(dtimes)
	do
	the_dtime = the_dtime + the_time + (#dtimes)
	end
	imagetable = {
		"blank.png"
	}
	image = "("..core.registered_items[item.itemstring].inventory_image..")"
	item_drop_y_size = 0.5
	visual = "mesh"
	if not image:find("sheet") then
	visual = "upright_sprite"
	image = texcape(image)
	image = "^[combine:16x24:0,".. ((os.time() or 2) % 2) * 2 .."="..image
	item_drop_y_size = 0.75
	end
	mesh = ((os.time() or 2) % 2)
	imagetable = {
		image
	}
	shadow = "shadow.png"
	if player:get_look_vertical() > 1 or player:get_look_vertical() < -1 then
	shadow = "object_marker_red.png^[colorize:black:255"
	end
	shadowtex = shadow.."^[opacity:80^"
	shadow = core.get_spawn_level(math.floor(obj:get_pos().x), math.floor(obj:get_pos().z)) or math.floor(obj:get_pos().y+.5) - 1
	expirationtime = the_dtime +.2
	shadow = shadow + 1
	repeat
	shadow = shadow - 1
	until shadow < obj:get_pos().y and core.get_node({
		x = math.floor(obj:get_pos().x), y = shadow,z = math.floor(obj:get_pos().z)})["name"] ~= "air" and core.get_node({
		x = math.floor(obj:get_pos().x), y = shadow+1,z = math.floor(obj:get_pos().z)})["name"] == "air"
	if obj:get_velocity() ~= {
		x = 0, y = 0, z = 0
	} then
	expirationtime = 0.01
	velocity = {
		x = 0,y = 0,z = 0
	}
	end
	core.add_particle({
		pos = {
			x = obj:get_pos().x, y = shadow+0.7, z = obj:get_pos().z
		},
		velocity = {
			x = velocity.x, y = 0, z = velocity.z
		},
		expirationtime = expirationtime,
		size = 5,
		texture = shadowtex
	})
	obj:set_properties({
		visual = visual,
		mesh = "item_"..mesh..".obj",
		textures = imagetable,
		visual_size = {
			x = 0.5,y = item_drop_y_size
		},
		automatic_rotate = 0
	})
	obj:set_rotation({
		x = 0,y = player:get_look_horizontal(),z = 0
	}, false)
	image = nil
	shadow = nil
	expirationtime = nil
	end
	end
	end)
end
local mobnames = {
	"pig",
	"chicken",
	"sheep",
	"cow"
}
for _, mobname in ipairs(mobnames)
do
	mobs:spawn({
		name = "mobs_mc:"..mobname,
		nodes = {"minecraft:grass"},
		max_light = 15
	})
end
core.register_alias("default:dirt", "minecraft:dirt")
add.override("mobs_mc:mutton_raw", "on_pickup", function(itemstack, picker)
	local colour = ""
	if picker and picker:is_valid() then
		local colours = {
			"",
			"_black",
			"_blue",
			"_green",
			"_pink"
		}
		local reseed = math.random(2^31-1)
		math.randomseed(picker:get_pos().x + picker:get_pos().y - picker:get_pos().z)
		colour = colours[math.random(1,5)]
		math.randomseed(reseed)
	end
	return core.item_pickup(ItemStack("minecraft:wool"..colour.." "..math.random(1, 4)), picker)
end)