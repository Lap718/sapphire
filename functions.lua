-- functions for certain atlases
upper = terrain
function lower(id)
return atlas_id("terrain2", id)
end
terrain2 = lower
function item(id)
return atlas_id("items", id)
end
function door(tex)
return "[combine:256x256:16,80="..tex
end
-- remove the build limit by making layer_to_y(128) return 3100
local old_to_y = layer_to_y
function layer_to_y(height)
if height == 128 then
height = 3162
end
return old_to_y(height)
end
-- function to escape texture modifiers
function texcape(tex)
tex = tex:gsub("%^", [[\^]])
tex = tex:gsub("%[", [[\[]])
tex = tex:gsub("([%(%)])", [[\%1]])
return tex
end
-- function to apply(, assuming it doesn't have invisible color,) another texture's alpha onto a texture
function alphacutout(source, destination)
return "("..source.."^[screen:#010101)^("..destination.."^[invert:a)^[makealpha:0,0,0"
end
--function for making slabs connect
function connect_slab(pos, name, full)
local below = vector.offset(pos, 0, -1, 0)
if core.get_node(below)["name"] == name then
core.set_node(below, {
	name = full
})
core.set_node(pos, {
	name = "air"
})
end
end
-- make the functions to easily make nodes
local materials = {
	cloth = "crumbly",
	sand = "crumbly",
	snow = "crumbly",
	wood = "choppy",
	gravel = "crumbly",
	metal = "cracky",
	grass = "crumbly",
	stone = "cracky",
	ladder = "choppy"
}
add = {}
--- iterate over the local table
for material, group in pairs(materials)
do
add[material] = function(name, description, tiles)
local groups = {}
groups[group] = 2
if group == "crumbly" then
	groups.dirt = 1
elseif group == "cracky" then
	groups.stone = 1
end
core.register_node(":"..name, {
	description = S(description),
	sounds = block_sound(material),
	groups = groups,
	tiles = tiles
})
end
end
--- add a few extra add functions
---- basic overrides to be used later
add.override = function(name, key, value)
core.override_item(name, {
	[key] = value
})
end
add.tool = function(modif, num, stick)
return item(stick) .."^("..alphacutout(item(16 * (num + 3) + 2).."^"..modif, "tool_negate_"..num..".png^[invert:a")..")"
end
local simple_overrides = {
	invimage = "inventory_image",
	damage = "damage_per_second",
	glow = "light_source",
	waving = "waving",
	rotate = "paramtype2",
	drop = "drop",
	timer = "on_timer",
	drawtype = "drawtype",
	special = "special_tiles"
}

for short, long in pairs(simple_overrides)
do
add[short] = function(name, value)
core.override_item(name, {
	[long] = value
})
end
end
add.light = function(name)
add.override(name, "paramtype", "light")
add.override(name, "sunlight_propagates", true)
add.override(name, "use_texture_alpha", true)
end
add.instamine = function(name)
add.group(name, "dig_immediate")
end
add.group = function(name, group, value)
if not value then
value = 2
end
add.dropchance = function(name, item, rarity)
	local drop = core.registered_nodes[name].drop or {max_items = 1, items = {}}
	table.insert(drop.items, math.floor((#drop.items / 2) + 0.5) + 1, {rarity=rarity,items=item})
	add.drop(name, drop)
end
local node = core.registered_nodes[name] or {
	groups = {}}
local groups = node.groups
groups[group] = value
core.override_item(name, {
	groups = groups
})
value = nil
end
add.nici = function(name)
add.group(name, "not_in_creative_inventory", 1)
end
add.fallthrough = function(name)
add.override(name, "walkable", false)
end
add.nodebox = function(name, nodebox)
add.drawtype(name, "nodebox")
add.light(name)
add.override(name, "node_box", nodebox)
add.override(name, "selection_box", nodebox)
end
add.unbreaking = function(name)
local digroups = {
	"cracky", "crumbly", "choppy"
}
for num, gname in ipairs(digroups)
do
add.group(name, gname, 0)
end
add.group(name, "unbreaking", 1)
end
add.mesh = function(name, mesh)
add.drawtype(name, "mesh")
add.light(name)
add.override(name, "mesh", mesh)
end
----- for mesecons!!
local msctypes = {
	conduct = "conductor",
	receive = "receptor"
}
add.msc = {}
for short, long in pairs(msctypes)
do
add.msc[short] = function(on, off, rules)
local states = {
	on = on,
	off = off
}
if mesecon then
ruleset = mesecon.rules[rules] or mesecon.rules.default
if type(rules) == "table" then
ruleset = rules
end
local oldruleset = ruleset
ruleset = {}
for num, rule in ipairs(oldruleset)
do
ruleset[num] = rule
end
for state, node in pairs(states)
do
local msctable = core.registered_nodes[node].mesecons or {}
msctable[long] = msctable[long] or {}
msctable[long].state = mesecon.state[state]
msctable[long].onstate = on
msctable[long].offstate = off
msctable[long].rules = ruleset
ruleset = nil
add.override(node, "mesecons", msctable)
end
end
end
end
---- functions that register new items with some special properties
add.clone = function(name, newname)
local def = {}
for key, value in pairs(core.registered_nodes[name]) do
def[key] = value
end
core.register_node(":"..newname, def)
end
add.glass = function(name, description, tiles)
add.stone(name, description, tiles)
add.light(name)
add.drawtype (name, "glasslike_framed_optional")
add.group(name, "oddly_breakable_by_hand")
add.override(name, "sounds", {
	footstep = "glass.step",
	dug = "glass"..math.random(1,3),
	dig = "glass.step",
	place = "glass.step"
})
end
add.item = function(name, description, invimage)
core.register_craftitem(":"..name, {})
add.override(name, "description", S(description))
add.invimage(name, invimage)
end
add.plant = function(name, description, tile, waving)
add.grass(name, description, {
	tile, tile.."^[transformFX"
})
add.group(name, "fleshy")
add.light(name)
add.fallthrough(name)
add.invimage(name, tile)
add.waving(name, waving)
add.drawtype(name, "plantlike")
end
add.leaves = function(name, description, fancy, simple, sapling, particle, waving)
waving = waving or 2
particle = particle or "leaf"
add.grass(name, description, {
	"("..fancy..")^("..simple.."^[opacity:1)"
})
add.dropchance(name, {"minecraft:pear"}, 3)
add.dropchance(name, {sapling}, 2)
add.group(name, "fleshy")
add.light(name)
add.waving(name, waving)
add.drawtype(name, "allfaces_optional")
core.register_abm({
	label = "particles for "..description:lower(),
	nodenames = name,
	interval = 10,
	chance = 4,
	action = function(pos)
		pnum = math.random(1, 3)
		if #core.get_objects_inside_radius(pos, 20) > 0 then
			core.add_particle({
				pos = vector.offset(pos, math.random(-5,5) / 10, math.random(-10,0) / 10, math.random(-5,5) / 10),
				velocity = {
					x = 0, y = -5 * math.random(2, 15) / 100, z = 0
				},
				collisiondetection = true,
				expirationtime = 10,
				size = 0.3 * math.random(8, 10),
				jitter = {
					min = vector.new(-1, 0, -1),
					max = vector.new(1, 0, 1),
					bias = 0
				},
				texture = "("..simple.."^[resize:1x1)^[contrast:0:-64^[overlay:"..particle.."_"..pnum..".png^[makealpha:0,0,0"
			})
		end
	end
})
end
add.exchange = function(old, new)
core.register_craft({
	recipe = {{
		old
	}},
	output = new
})
end
add.stairs = function(name, description, tiles, material, full, base)
base = base or full
local desc = core.translate("sapphire", description)
add[material](name.."_slab", S("@1 Slab", desc), tiles)
add.nodebox(name.."_slab", {
	type = "fixed", fixed = {
		{
			-0.5000, -0.5000, -0.5000, 0.5000, 0.000, 0.5000
		}
	}
})
core.register_craft({
	output = name.."_slab",
	recipe = {
		{
			base,base,base
		}
	}
})
add.override(name.."_slab", "on_construct", function(pos)
	connect_slab(pos, name.."_slab", full)
	end)
add[material](name.."_stair", S("@1 Stairs", desc), tiles)
add.rotate(name.."_stair", "facedir")
add.nodebox(name.."_stair", {
	type = "fixed", fixed = {
		{
			-0.5000, -0.5000, -0.5000, 0.5000, 0.000, 0.5000
		}, {
			-0.5000, 0.000, 0.000, 0.5000, 0.5000, 0.5000
		}
	}
})
core.register_craft({
	output = name.."_stair",
	recipe = {
		{
			base,"",""
		},
		{
			base,base,""
		},
		{
			base,base,base
		}
	}
})
end
add.ore = function(material, description, tiles, wherein, y_max, drop, scarcity, size, num)
scarcity = scarcity or 8 ^ 32
size = size or 8
num = num or 16
drop = drop or material
add.stone(material.."_ore", description, tiles)
add.drop(material.."_ore", drop)
core.register_ore({
	ore_type = "scatter",
	ore = material.."_ore",
	wherein = wherein,
	clust_scarcity = scarcity,
	clust_size = size,
	clust_num_ores = num,
	y_min = -3100,
	y_max = y_max,
})
end
add.door = function(name, description, sheet, invimage, base, material)
doors.register(name, {
	description = S(description),
	tiles = {{
		name = sheet, backface_culling = true
	}},
	inventory_image = invimage,
	groups = {
		[material] = 1
	},
	recipe = {
		{
			base, base
		},
		{
			base, base
		},
		{
			base, base
		}
	}
})
add.override(name, "stack_max", 16)
end
add.woodtype = function(name, description, bark, treetop, fancy, simple, planks, pillar, wb, tree, stick, waving, particle)
waving = waving or 2
particle = particle or "leaf"
stick = stick or "minecraft:stick"
add.plant(name.."wood_sapling", S("@1 Sapling", description), "sapling_"..description:lower()..".png", waving)
add.wood(name.."wood", S("@1 Log", description), {
	treetop, treetop, bark
})
add.wood(name.."pillar", S("Pillar (@1)", description), {
	pillar
})
add.wood(name.."planks", S("@1 Planks", description), {
	planks
})
add.wood(name.."_crafting_table", "Workbench", {
	terrain2(wb[1]),
	planks,
	terrain2(wb[2]),
	terrain2(wb[2]),
	terrain2(wb[3])
})
add.override(name.."_crafting_table", "description", S("@1 Crafting Table", S(description)))
add.override(name.."_crafting_table", "on_rightclick", function(pos, node, player, itemstack)
	core.registered_nodes["minecraft:crafting_table"].on_rightclick(pos, node, player, itemstack)
end)
add.stairs(name.."plank", description, {
	planks
}, "wood", name.."planks")
add.door(name.."door", S("@1 Door", description), door(description:lower() .."_door.png"), description:lower().."_door_inv.png", name.."planks", "choppy")
add.exchange(name.."wood", name.."planks 4")
core.register_craft({
	output = stick.." 4",
	recipe = {
		{
			name.."planks"
		},
		{
			name.."planks"
		}
	}
})
core.register_craft({
	output = name.."_crafting_table",
	recipe = {
		{
			name.."planks", name.."planks"
		},
		{
			name.."planks", name.."planks"
		}
	}
})
core.register_craft({
	output = name.."pillar",
	recipe = {
		{
			name.."planks", stick, name.."planks"
		},
		{
			stick, "", stick
		},
		{
			name.."planks", stick, name.."planks"
		}
	}
})
if core.settings:get_bool("sp_saplings", true) == true then
core.register_abm({
	label = description:lower() .." sapling growing",
	nodenames = name.."wood_sapling",
	interval = 12.5,
	chance = 32,
	action = function(pos)
		if can_grow(pos) then
			if type(tree) == "string" then
				core.place_schematic(vector.offset(pos, -2, 0, -2), tree)
			else
				core.spawn_tree(pos, tree)
			end
		end
	end
})
add.leaves(name.."leaves", S("@1 Leaves", description), fancy, simple, name.."wood_sapling", particle, waving)
else
add.leaves(name.."leaves", S("@1 Leaves", description), fancy, simple, waving)
end
end
---- misc
add.playerstep = function(action)
core.register_globalstep(function(dtime)
	for num, player in pairs(core.get_connected_players())
	do
	if player:is_valid() then
	action(dtime, player)
	end
	end
	end)
end