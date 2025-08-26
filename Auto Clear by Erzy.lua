-- Auto Move Script by Erzy.sh
-- More script join my discord server 
-- https://discord.gg/Wy4XYcTcSP

delay = 200 -- Delay break (ms)

function pos() return{x=GetLocal().posX//32,y=GetLocal().posY//32}end function log(...) return LogToConsole("`c[`9Erzy.sh Script``]`9>> `0"..table.concat({...}, " : ")) end local function spr(t,v,x,y) SendPacketRaw(false,{type = t, value = v, px = x, py = y, x = GetLocal().posX, y = GetLocal().posY}) end function rs(n) local a = math.random(n, n+50) Sleep(a) return a end function fs(x,y) local dx, dy = math.abs(pos().x - x), math.abs(pos().y - y) if dx > 2 or dy > 2 then FindPath(x,y) Sleep(math.random(55, 70)) end end  function clear() for y = 0, 53 do for x = 0, 99 do local h = GetTile(x,y) if not h.extra and (h.bg ~= 0 or h.fg % 2 == 1) and h.fg ~= 8 then fs(x,y-1) while GetTile(x,y).fg ~= 0 or GetTile(x,y).bg ~= 0 do spr(3, 18, x, y) rs(delay) end end end end end  log("Script By Erzy.sh") log("`2Starting script") clear() log("Script finished")