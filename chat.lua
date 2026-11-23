-- fixes
--- fix player not found errors sometimes
if (core.settings:get("debug_log_level") or "action") ~= "error" then
local oldlog = core.log
function core.log(kind, name)
	if not (name:find("not found for HUD update") and kind == "error") then
		oldlog(kind, name)
	end
end
end
-- SYSMSGs
--- add the sysmsg hud
sysmsgbgs = {}
sysmsgs = {}
core.register_on_joinplayer(function(player)
	sysmsgbgs[player:get_player_name()] = player:hud_add({
		hud_elem_type = "image",
		position = {
			x = 0.2,
			y = 0.3
		},
		offset = {x=0,y=0},
		alignment = {x=0,y=0},
		scale = {
			x = -25,
			y = -20
		},
		text = "sysmsg_shine.png"
	})
	sysmsgs[player:get_player_name()] = player:hud_add({
		hud_elem_type = "text",
		position = {
			x = 0.2, 
			y = 0.3
		},
		offset = {x=0,y=0},
		alignment = {x=0,y=0},
		size = {
			x = 1,
			y = 1
		},
		text = "Please don't read this.",
		number = 0xFFFFFF,
		style = 0
	})
end)
add.playerstep(function(dtime, player)
	player:hud_change(sysmsgs[player:get_player_name()], "text", sysmsg)
	player:hud_change(sysmsgbgs[player:get_player_name()], "text", sysmsgbg)
end)
-- add the /sysmsg command
sysmsg = ""
sysmsgbg = "blank.png"
send_sysmsg = function(text)
	if #text > 25 then
		send_sysmsg(text:sub(1,25))
		core.after(5, function()
			send_sysmsg(text:sub(26))
		end)
	else
		sysmsg = text
		sysmsgbg = "sysmsg_shine.png"
		core.after(20, function()
			send_sysmsg("")
		end)
	end
	if #text == 0 then
		sysmsgbg = "blank.png"
	end
end
core.register_chatcommand("sysmsg", {
	privs = {
		server = true
	},
	func = function(name, param)
		send_sysmsg(param)
	end
})
