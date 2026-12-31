-- recruiter stuff
core.register_abm({
	label = "recruiter vanishing",
	nodenames = "alphaver:recruit",
	interval = 5.0,
	chance = 2,
	action = function(pos)
	core.set_node(pos, {
		name = "air"
	})
	end
})
core.register_abm({
	label = "recruiter dying",
	nodenames = "alphaver:recruit",
	neighbors = {
		"minecraft:tnt", "minecraft:torch", "minecraft:torch_wall"
	},
	interval = 1.0,
	chance = 1,
	action = function(pos)
	core.set_node(pos, {
		name = "air"
	})
	end
})
core.register_abm({
	label = "recruiter spawning",
	nodenames = {
		"group:crumbly", "group:cracky"
	},
	interval = 30.0,
	chance = 2111,
	action = function(pos, node)
	if core.get_node(vector.offset(pos, 0, 1, 0))["name"] == "air" and core.registered_nodes[node.name].drawtype == "normal" and #core.get_objects_inside_radius(pos, 48) == 0 then
	core.set_node(vector.offset(pos, 0, 1, 0), {
		name = "alphaver:recruit"
	})
	end
	end
})
-- greenstone
--- placement
core.register_abm({
	label = "wallmounted greenstone placement",
	nodenames = {
		"minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_on_wall", "minecraft:greenstone_torch_off_floor", "minecraft:greenstone_torch_off_wall", "minecraft:lever_on_floor", "minecraft:lever_on_wall", "minecraft:lever_off_floor", "minecraft:lever_off_wall"
	},
	interval = 0.1,
	chance = 1,
	action = function(pos, node)
	if node.param2 == 0 then
	core.dig_node(pos)
	elseif node.param2 ~= 1 then
	core.swap_node(pos, {
		name = node.name:gsub("floor", "wall"), param2 = node.param2
	})
	else
		core.swap_node(pos, {
		name = node.name:gsub("wall", "floor"), param2 = 1
	})
	end
	end
})
--- logic
core.register_abm({
	label = "greenstone particles",
	nodenames = {
		"minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_on_wall", "minecraft:lightstone_ore"
	},
	interval = 1,
	chance = 1,
	action = function(pos, node)
	core.add_particle({
		pos = vector.offset(pos, math.random(-5,5) / 100, math.random(-10,0) / 100, math.random(-5,5) / 100),
		jitter = {
			min = vector.new(-2, 0, -2),
			max = vector.new(2, 2, 2),
			bias = 0
		},
		velocity = vector.new(math.random(1,2) * 0.5 - 1,math.random(1,2) * 0.5 - 1,math.random(1,2) * 0.5 - 1),
		expirationtime = 1,
		size = 0.3 * math.random(8, 10),
		texture = "mobs_fire_particle.png^[colorizehsl:120:100"
	})
	end
})
if mesecon then
core.register_abm({
	label = "greenstone torch logic",
	nodenames = {
		"minecraft:greenstone_torch_on_floor", "minecraft:greenstone_torch_on_wall", "minecraft:greenstone_torch_off_floor", "minecraft:greenstone_torch_off_wall"
	},
	interval = 1,
	chance = 1,
	action = function(pos, node)
	local offsets = {
		{
			x = 0.,y=-2,z = 0.
		},
		{
			x = 2.,y = 0.,z = 0.
		},
		{
			x=-2,y = 0.,z = 0.
		},
		{
			x = 0.,y = 0.,z = 2.
		},
		{
			x = 0.,y = 0.,z=-2
		}
	}
	local offset = offsets[node.param2] or {
		x = 0,y = 0,z = 0
	}
	local msc = core.registered_nodes[core.get_node({
		x = pos.x+offset.x,y = pos.y+offset.y,z = pos.z+offset.z
	}).name].mesecons or {
		conductor = {
			state = mesecon.state.off
		}}
	offset = nil
	local msctype = msc.conductor or msc.receptor or msc.effector or {
		state = mesecon.state.off
	}
	local state = msctype.state
	if state == mesecon.state.off then
	gsubs = {
		"_off",
		"_on"
	} else
		gsubs = {
		"_on",
		"_off"
	}
	end
	core.swap_node(pos, {
		name = node.name:gsub(gsubs[1], gsubs[2]), param2 = node.param2
	})
	mesecon["receptor"..gsubs[2]](pos, mesecon.rules.pplate)
	end
})
end
core.register_abm({
	label = "pressure plate logic",
	nodenames = {
		"minecraft:plate_on_wood", "minecraft:plate_off_wood", "minecraft:plate_on_stone", "minecraft:plate_off_stone"
	},
	interval = 0.002,
	chance = 1,
	action = function(pos, node)
	gsubs = {
		"_on",
		"_off"
	}
	for obj in core.objects_inside_radius(pos, 1)
	do
	if obj:is_player() or not node.name:find("stone") then
	gsubs = {
		"_off",
		"_on"
	}
	end
	end
	core.swap_node(pos, {
		name = node.name:gsub(gsubs[1], gsubs[2]), param2 = node.param2
	})
	if node.name:find(gsubs[1]) then
	local S = core.get_translator("sapphire")
	core.sound_play("pplate_step"..gsubs[2], {
		pos = pos,
		max_hear_distance = 4,
		description = S("Pressure Plate Clicks")
	}, true)
	end
	if mesecon then
	mesecon["receptor"..gsubs[2]](pos, mesecon.rules.pplate)
	end
	end
})
-- snow and grass
--- for frigidfields mapgen
core.register_abm({
	label = "snow goes on sand",
	nodenames = "minecraft:sand",
	neighbors = {
		"minecraft:snowy_grass", "minecraft:snow_layer", "minecraft:snow", "minecraft:snow_block"
	},
	interval = 0.1,
	chance = 1,
	action = function(pos)
		biomedata = core.get_biome_data(pos)
		if biomedata and core.get_biome_name(biomedata.biome):find("frigid") then
			core.set_node(pos, {
				name = "minecraft:snow_block"
			})
		end
	end
})
core.register_abm({
	label = "ice goes on water",
	nodenames = "minecraft:water_source",
	neighbors = {
		"minecraft:snowy_grass", "minecraft:snow_layer", "minecraft:snow", "minecraft:snow_block"
	},
	interval = 0.1,
	chance = 1,
	action = function(pos)
	if core.get_node(vector.offset(pos, 0, 1, 0))["name"] == "air" then
	core.set_node(vector.offset(pos, 0, 1, 0), {
		name = "minecraft:ice_layer"
	})
	end
	end
})
core.register_abm({
	label = "ice has water",
	nodenames = "minecraft:ice",
	neighbors = {
		"minecraft:ice_layer", "minecraft:water",
	},
	interval = 0.1,
	chance = 1,
	action = function(pos)
	core.set_node(pos, {
		name = "minecraft:water_source"
	})
	core.set_node(vector.offset(pos, 0, 1, 0), {
		name = "minecraft:ice_layer"
	})
	end
})
core.register_abm({
	label = "snow goes on mapgen snow",
	nodenames = "minecraft:snowy_grass",
	interval = 0.1,
	chance = 1,
	action = function(pos)
	core.set_node(pos, {
		name = "minecraft:snow"
	})
	if core.get_node(vector.offset(pos, 0, 1, 0))["name"] == "air" then
	core.set_node(vector.offset(pos, 0, 1, 0), {
		name = "minecraft:snow_layer"
	})
	end
	end
})
core.register_abm({
	label = "frigid trunk goes down",
	nodenames = "minecraft:ice_stem",
	interval = 0.1,
	chance = 1,
	action = function(pos)
	if core.get_node(vector.offset(pos, 0, -1, 0))["name"] == "minecraft:snow_layer" then
	core.set_node(vector.offset(pos, 0, -1, 0), {
		name = "minecraft:ice_stem"
	})
	end
	end
})
core.register_abm({
	label = "sugar canes freeze",
	nodenames = "minecraft:papyrus",
	neighbors = {
		"minecraft:snow_block", "minecraft:ice_stem"
	},
	interval = 0.1,
	chance = 1,
	action = function(pos)
		biomedata = core.get_biome_data(pos)
		if biomedata and core.get_biome_name(biomedata.biome):find("frigid") then
			core.set_node(pos, {
			name = "minecraft:ice_stem"
		})
		end
	end
})
core.register_abm({
	label = "frigid branches grow",
	nodenames = "minecraft:ice_stem",
	interval = 0.1,
	chance = 1,
	action = function(pos)
	if core.get_node(vector.offset(pos, 0, 1, 0))["name"] == "air" and core.get_node(pos)["param2"] == 0 then
	core.set_node(vector.offset(pos, 0, 1, 0), {
		name = "flowers:ice_stem_v",
		param2 = 1
	})
	core.swap_node(pos, {
		name = "minecraft:ice_stem",
		param2 = 1
	})
	end
	end
})
core.register_abm({
	label = "frigid leaves grow",
	nodenames = "flowers:ice_stem_v",
	interval = 0.1,
	chance = 1,
	action = function(pos)
	if core.get_node(vector.offset(pos, 0, 1, 0))["name"] == "air" then
	core.set_node(vector.offset(pos, 0, 1, 0), {
		name = "minecraft:ice_leaves"
	})
	end
	end
})
--- frozen lilies
core.register_abm({
	label = "lily freezing",
	nodenames = "alphaver:waterlily",
	neighbors = "minecraft:ice_layer",
	interval = 0.1,
	chance = 1,
	action = function(pos)
	core.set_node(pos, {
		name = "flowers:frozenlily"
	})
	end
})
core.register_abm({
	label = "lily connecting",
	nodenames = "flowers:frozenlily",
	neighbors = "minecraft:flame_ingot",
	interval = 0.1,
	chance = 1,
	action = function(pos)
	if core.get_node(vector.offset(pos, 0, 1, 0))["name"] == "minecraft:flame_ingot" then
	core.set_node(pos, {
		name = "flowers:frozenlily_connect"
	})
	end
	end
})
core.register_abm({
	label = "lily disconnecting",
	nodenames = "flowers:frozenlily_connect",
	neighbors = "air",
	interval = 0.1,
	chance = 1,
	action = function(pos)
	if not(core.get_node(vector.offset(pos, 0, 1, 0))["name"] == "minecraft:flame_ingot") then
	core.set_node(pos, {
		name = "flowers:frozenlily_disc"
	})
	end
	end
})
core.register_abm({
	label = "lily reconnecting",
	nodenames = "flowers:frozenlily_disc",
	neighbors = "minecraft:flame_ingot",
	interval = 0.1,
	chance = 1,
	action = function(pos)
	if core.get_node(vector.offset(pos, 0, 1, 0))["name"] == "minecraft:flame_ingot" then
	core.set_node(pos, {
		name = "flowers:frozenlily"
	})
	end
	end
})
--- for gameplay
core.register_abm({
	label = "particles for frigid leaves",
	nodenames = "minecraft:ice_leaves",
	interval = 1,
	chance = 2,
	action = function(pos)
	core.add_particle({
		pos = vector.offset(pos, math.random(-5,5) / 10, math.random(-10,0) / 10, math.random(-5,5) / 10),
		jitter = {
			min = vector.new(-1, 0, -1),
			max = vector.new(1, 0, 1),
			bias = 0
		},
		velocity = {
			x = 0, y = -0.05 * math.random(10, 15), z = 0
		},
		expirationtime = 0.8 * math.random(3, 10),
		size = 0.3 * math.random(8, 10),
		texture = "mobs_sand_particles.png^[hsl:0:-100:75"
	})
	end
})
core.register_abm({
	label = "snow goes on grass",
	nodenames = "minecraft:grass",
	neighbors = {
		"minecraft:snow_layer", "minecraft:snow_block"
	},
	interval = 0.1,
	chance = 1,
	action = function(pos)
	core.set_node(pos, {
		name = "minecraft:snow"
	})
	end
})
core.register_abm({
	label = "snow goes off grass",
	nodenames = "minecraft:snow",
	without_neighbors = {
		"minecraft:snow_layer", "minecraft:snow_block"
	},
	interval = 0.2,
	chance = 1,
	action = function(pos)
	core.set_node(pos, {
		name = "minecraft:grass"
	})
	end
})
-- hub stuff
core.register_abm({
	label = "hub spawns when bedrock is broken",
	nodenames = "air",
	neighbors = "minecraft:bedrock",
	min_y = -62,
	max_y = -62,
	interval = 1.0,
	chance = 1,
	action = function(pos)
	local low = vector.offset(pos, 0, -4, 0)
	if core.get_node(low)["name"] == "air" and core.get_node(vector.offset(pos, 1, 0, 1))["name"] == "minecraft:bedrock" then
	math.randomseed(pos.x + pos.z % 99)
	core.place_schematic(vector.offset(low, -3, 0, -3), core.get_modpath("sapphire").."/schematics/hub_room_"..math.random(1, 8) ..".mts")
	end
	end
})
core.register_abm({
	label = "hub doors vanish",
	nodenames = {
		"hub:deco_a","hub:deco_b","hub:deco_c","hub:deco_d"
	},
	neighbors = "minecraft:dw",
	interval = 1,
	chance = 1,
	max_y = -63,
	action = function(pos)
	local offsets = {
		{
			-1,0
		},
		{
			-1,1
		},
		{
			-1,2
		},
		{
			0.,2
		},
		{
			1.,2
		},
		{
			1.,1
		},
		{
			1.,0
		},
		{
			0.,0
		}
	}
	for _, nums in ipairs(offsets)
	do
	local offset = {}
	if core.get_node(vector.offset(pos, 0,0,1))["name"] ~= "air" then
	offset = {
		z = nums[1],x = 0.0
	} else
		offset = {
		x = nums[1],z = 0.0
	}
	end
	local airpos = vector.offset(pos, offset.x,nums[2],offset.z)
	core.set_node(airpos, {
		name = "air"
	})
	end
	end
})
core.register_abm({
	label = "hub doors cleanup",
	nodenames = "hub:exit",
	interval = 1,
	chance = 1,
	max_y = -63,
	action = function(pos)
	local where = {
		["minecraft:df"] = {
			-1
		},
		air = {
			1,
			2
		}
	}
	for the_node, nums in pairs(where)
	do
	for _, height in ipairs(nums)
	do
	local nodename = core.get_node(vector.offset(pos,0,height,0)).name
	if core.get_item_group(nodename, "unbreaking") == 0 and nodename ~= "air" then
	core.dig_node(vector.offset(pos,0,height,0))
	end
	core.set_node(vector.offset(pos,0,height,0), {
		name = the_node
	})
	end
	end
	end
})
core.register_abm({
	label = "hub doors auto-open",
	nodenames = {
		"hub:hallway_n_top","hub:hallway_e_top","hub:hallway_w_top","hub:hallway_s_top"
	},
	neighbors = "minecraft:dw",
	interval = 1,
	chance = 1,
	max_y = -63,
	action = function(pos, node)
	core.registered_nodes[node.name].on_rightclick(pos)
	end
})
-- plants
core.register_abm({
	label = "mushroom conversion",
	nodenames = "minecraft:mushroom2",
	interval = 2,
	chance = 1,
	action = function(pos, node)
		biomedata = core.get_biome_data(pos)
		if biomedata and core.get_biome_name(biomedata.biome) == "savanna" and node.param2 == 0 then
			core.set_node(pos, {name = "air"})
			core.set_node(vector.offset(pos,0,-1,0), {name = "minecraft:savanna_bush"})
		else
			core.set_node(pos, {name = node.name, param2 == "air"})
		end
	end
})
core.register_abm({
	label = "papyrus growing",
	nodenames = "minecraft:papyrus",
	interval = 6.25,
	chance = 11,
	action = function(pos)
	if core.get_node(vector.offset(pos, 0, 1, 0))["name"] == "air" then
	core.set_node(vector.offset(pos, 0, 1, 0), {
		name = "minecraft:papyrus"
	})
	end
	end
})
core.register_abm({
	label = "savanna grass lods",
	nodenames = {"minecraft:grass", "minecraft:savanna_grass"},
	neighbors = {"minecraft:svng_top", "minecraft:svng_side", "minecraft:svng"},
	interval = 0.1,
	chance = 1,
	action = function(pos, node)
		if node.param2 == 2 then
			local offset_checks = {
				vector.new(0.,1,0.),
				vector.new(1.,0,0.),
				vector.new(-1,0,0.),
				vector.new(0.,0,1.),
				vector.new(0.,0,-1)
			}
			local occluded = 0
			for _, c in ipairs(offset_checks)
			do
				if core.get_node(vector.offset(pos,c.x,c.y,c.z))["name"] ~= "air" then
					occluded = (occluded or 0) + 1
				end
			end
			if node.name == "minecraft:grass" and #core.get_objects_inside_radius(pos, 10) == 0 then
				name = "minecraft:savanna_grass"
			elseif node.name == "minecraft:savanna_grass" and #core.get_objects_inside_radius(pos, 10) > 0 and occluded ~= 5 then
				name = "minecraft:grass"
				if core.get_node(vector.offset(pos,0,1,0))["name"] == "air" or core.get_node(vector.offset(pos,0,1,0))["name"]:find("svng") then
					core.set_node(vector.offset(pos,0,1,0), {
						name = "minecraft:svng"
					})
				else
					local offsets = {
						{
							x = 0.,y = 1.,z = 0.
						},
						{
							x = -1,y = 0.,z = 0.
						},
						{
							x = 1.,y = 0.,z = 0.
						},
						{
							x = 0.,y = 0.,z = -1
						},
						{
							x = 0.,y = 0.,z = 1.
						}
					}
					for other_param2, offset in ipairs(offsets)
					do
						local other_pos = vector.offset(pos,offset.x,offset.y,offset.z)
						if core.get_node(other_pos)["name"] == "air" then
							core.set_node(other_pos, {name = "minecraft:svng_side", param2 = other_param2})
						end
					end
				end
			else
				name = node.name
			end
			core.set_node(pos, {name = name, param2 = 2})
		end
	end
})
core.register_abm({
	label = "savanna grass cleanup",
	without_neighbors = "minecraft:grass",
	nodenames = {"minecraft:svng_top", "minecraft:svng_side", "minecraft:svng"},
	interval = 0.1,
	chance = 1,
	action = function(pos, node)
		core.set_node(pos, {name = "air"})
	end
})
core.register_abm({
	label = "savanna tallgrass",
	neighbors = "minecraft:grass",
	nodenames = {"alphaver:bush", "minecraft:savanna_bush"},
	interval = 0.1,
	chance = 1,
	action = function(pos, node)
		if core.get_node(vector.offset(pos,0,-1,0)).name:find("grass") and core.get_node(vector.offset(pos,0,-1,0)).param2 == 2 and node.name:find("ver") then
			core.set_node(pos, {name = "air"})
			core.set_node(vector.offset(pos,0,-1,0), {name = "minecraft:savanna_bush"})
		elseif node.name == "minecraft:savanna_bush" and not (core.get_node(vector.offset(pos,0,1,0)).name == "air" or core.get_node(vector.offset(pos,0,1,0)).name:find("svng")) then
			core.dig_node(vector.offset(pos,0,1,0))
		end
	end
})
core.register_abm({
	label = "savanna grass shortcuts",
	nodenames = "minecraft:grass",
	without_neighbors = "air",
	neighbors = "minecraft:svng",
	interval = 0.1,
	chance = 1,
	action = function(pos, node)
		if node.param2 == 2 and core.get_node(vector.offset(pos,0,1,0)).name == "minecraft:svng" then
			core.set_node(vector.offset(pos,0,1,0), {name = "minecraft:svng_top"})
		end
	end
})
core.register_abm({
	label = "grass & svng",
	nodenames = "minecraft:grass",
	interval = 0.2,
	chance = 1,
	action = function(pos, node)
	biomedata = core.get_biome_data(pos)
	if biomedata and core.get_biome_name(biomedata.biome) == "savanna" then
		param2 = 2
		if core.get_node(vector.offset(pos,0,1,0))["name"] == "air" or core.get_node(vector.offset(pos,0,1,0))["name"]:find("svng") then
			core.set_node(vector.offset(pos,0,1,0), {
				name = "minecraft:svng"
			})
		else
			local offsets = {
				{
					x = 0.,y = 1.,z = 0.
				},
				{
					x = -1,y = 0.,z = 0.
				},
				{
					x = 1.,y = 0.,z = 0.
				},
				{
					x = 0.,y = 0.,z = -1
				},
				{
					x = 0.,y = 0.,z = 1.
				}
			}
			for other_param2, offset in ipairs(offsets)
			do
				local other_pos = vector.offset(pos,offset.x,offset.y,offset.z)
				if core.get_node(other_pos)["name"] == "air" then
					core.set_node(other_pos, {name = "minecraft:svng_side", param2 = other_param2})
				end
			end
		end
	else
		param2 = 1
	end
	core.set_node(pos, {
		name = node.name, param2 = param2
	})
	end
})
-- lowriver things
core.register_abm({
	label = "the obsidian thing",
	nodenames = "minecraft:water_source",
	neighbors = "minecraft:lava_flowing",
	interval = 1,
	chance = 1,
	min_y = -61,
	max_y = -61,
	action = function(pos, node)
	if core.get_node(vector.offset(pos,0,1,0))["name"]:find("lava") then
	core.set_node(pos, {
		name = "minecraft:obsidian"
	})
	end
	end
})
core.register_abm({
	label = "stone replacement for lowriver",
	nodenames = {
		"group:cracky", "group:crumbly"
	},
	interval = 1,
	chance = 1,
	min_y = -61,
	max_y = -52,
	action = function(pos, node)
	if node.param2 >= 1 or not (node.name:find("stone") or node.name:find("deep") or node.name:find("dirt") or node.name:find("gravel") or node.name:find("cobble")) then
	return
	end
	local name = ""
	local np = {
		spread = vector.new(4,4,4),seed = core.get_mapgen_setting("seed") % 65535,octaves = 3
	}
	local stopcheck = 1
	if pos.y == -61 then
	if core.get_value_noise(np):get_2d({
		x = pos.x / 16,y = pos.z / 16
	}) > 0.3 and not node.name:find("ore") then
	name = "minecraft:lowmycon"
	elseif not node.name:find("ore") then
	name = "minecraft:deepcobble"
	end
	stopcheck = 2
	elseif pos.y == -60 then
	name = "air"
	elseif pos.y == -52 then
	if PcgRandom(pos.x * pos.z / pos.y):rand_normal_dist(0, 2) == 0 then
	name = "minecraft:stone"
	else
		name = "minecraft:deepslate"
	end
	elseif pos.y == -54 and core.get_value_noise(np):get_2d({
		x = pos.x,y = pos.z
	}) < -0.8 then
	if core.get_value_noise(np):get_2d({
		x = pos.x / 16,y = pos.z / 16
	}) > 0.3 then
	name = "minecraft:lava_source"
	else
		name = "alphaver:waterlily"
	end
	elseif pos.y == -54 and core.get_value_noise(np):get_2d({
		x = pos.x,y = pos.z
	}) > 0.9 then
	if PcgRandom(pos.x * pos.z):rand_normal_dist(0, 1) == 0 or core.get_value_noise(np):get_2d({
		x = pos.x / 16,y = pos.z / 16
	}) < 0.3 then
	name = "minecraft:spikyplant"
	else
		name = "minecraft:lowvine"
	end
	elseif pos.y == -54 and core.get_value_noise(np):get_2d({
		x = pos.x,y = pos.z
	}) > 0.8 then
	name = "minecraft:lowwood_sapling"
	stopcheck = 0
	elseif pos.y < -54 then
	name = "air"
	elseif pos.y == -54 and core.get_spawn_level(pos.x,pos.z) then
	name = "air"
	end
	if name == "" then
	name = node.name:gsub(":stone",":deepslate")
	if name == node.name or not core.registered_nodes[name] then
	if node.name:find("ore") and not node.name:find("deepslate") then
	name = name:gsub("lightstone", "greenstone")
	name = name:gsub(":",":deepslate_")
	else
		core.spawn_falling_node(pos)
	end
	end
	end
	if core.registered_nodes[name] and (core.registered_nodes[name].drawtype or "normal") == "plantlike" then
	core.set_node(pos, {
		name = "air", param2 = 1
	})
	pos.y = -60
	end
	core.set_node(pos, {
		name = name, param2 = stopcheck
	})
	if name == "air" then
	core.add_particle({
		pos = pos,
		vertical = true,
		velocity = vector.new(0,-5,0),
		jitter = {
			min = vector.new(-10, 0, -10),
			max = vector.new(10, 0, 10),
			bias = 0
		},
		expirationtime = 5,
		size = 20,
		texture = core.registered_nodes[node.name].tiles[1].."^[colorize:black:"..(core.get_node_light(pos) - 15) * -17,
	})
	end
	end
})
core.register_abm({
	label = "lowriver islands",
	nodenames = {
		"group:cracky","air"
	},
	neighbors = "air",
	interval = 0.1,
	chance = 1,
	min_y = -61,
	max_y = -61,
	action = function(pos, node)
	if node.param2 <= 1 or not (node.name:find("stone") or node.name:find("deep") or node.name:find("low")) then
	return
	end
	local np = {
		spread = vector.new(4,4,4),seed = (core.get_mapgen_setting("seed") % 65535),octaves = 1
	}
	local vnoise = core.get_value_noise(np):get_2d({
		x = pos.x,y = pos.z
	})
	local name = ""
	if node.name == "minecraft:stone" then
	if core.get_value_noise(np):get_2d({
		x = pos.x / 16,y = pos.z / 16
	}) > 0.3 then
	name = "minecraft:lowmycon"
	else
		name = "minecraft:deepcobble"
	end
	end
	if vnoise > 0.3 then
	if node.name == "air" then
	if core.get_value_noise(np):get_2d({
		x = pos.x / 16,y = pos.z / 16
	}) > 0.3 then
	name = "minecraft:lowmycon"
	else
		name = "minecraft:deepcobble"
	end
	else
		name = node.name
	end
	else
		name = "minecraft:water_source"
	end
	core.set_node(pos, {
		name = name, param2 = 1
	})
	end
})
core.register_abm({
	label = "lowriver ore cleanup",
	nodenames = {
		"minecraft:coal_ore","minecraft:iron_ore","minecraft:gold_ore","minecraft:diamond_ore","minecraft:greenstone_ore"
	},
	interval = 1,
	chance = 1,
	min_y = -60,
	max_y = -55,
	action = function(pos, node)
	if node.param2 == 0 then
	core.set_node(pos, {
		name = "air"
	})
	end
	end
})
core.register_abm({
	label = "falling gravel",
	nodenames = {
		"group:falling_node","group:attached_node"
	},
	interval = 1,
	chance = 1,
	min_y = -54,
	max_y = -50,
	action = function(pos, node)
	if core.get_node(vector.offset(pos,0,-1,0))["name"] == "air" then
	core.spawn_falling_node(pos)
	end
	end
})
core.register_abm({
	label = "Mycon gen",
	nodenames = "minecraft:lowwood_sapling",
	interval = 1,
	chance = 1,
	min_y = -60,
	max_y = -60,
	action = function(pos, node)
	if node.param2 == 0 then
	if core.get_value_noise({
		spread = vector.new(4,4,4),seed = core.get_mapgen_setting("seed") % 65535,octaves = 3
	}):get_2d({
		x = pos.x / 16,y = pos.z / 16
	}) > 0.3 then
	if PcgRandom(pos.x * pos.z):rand_normal_dist(0, 1) == 0 and core.settings:get_bool("sp_flowers", true) then
	core.set_node(pos, {
		name = "minecraft:fern", param2 = 1
	})
	core.set_node(vector.offset(pos,0,6,0), {
		name = core.get_node(vector.offset(pos,0,6,0)).name, param2 = 1
	})
	else
		core.place_schematic(vector.offset(pos, -2, 0, -2), core.get_modpath("sapphire").."/schematics/mycon.mts")
	end
	else
		core.set_node(pos, {
		name = "air", param2 = 1
	})
	core.set_node(vector.offset(pos,0,6,0), {
		name = core.get_node(vector.offset(pos,0,6,0)).name, param2 = 1
	})
	end
	end
	end
})
-- mobs
core.register_abm({
	label = "mob spawning",
	nodenames = {"minecraft:sand", "minecraft:savanna_grass", "minecraft:svng", "minecraft:grass", "minecraft:snow_block"},
	interval = 60,
	chance = 5,
	min_y = -1,
	max_y = 30,
	action = function(pos, node)
		local mobnames = {
			"pig",
			"chicken",
			"sheep",
			"cow"
		}
		if core.get_node(vector.offset(pos,0,1,0))["name"] == "air" then
			mobs:add_mob(pos, {
				name = "mobs_mc:"..mobnames[math.random(1,4)],
				child = false,
				ignore_count = true
			})
		end
	end
})