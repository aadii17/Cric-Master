--!nocheck
--!nolint
-- The game's sounds: its own notes and hisses, prepared as short files by tools/sounds.mjs and played by Rive.
local rt = require("rt") local G = rt.G local M = {} local ctx, notes, hisses, got = nil, {}, {}, {}
local crowd, level, aim, back, hush, nextAt, live, on = nil, 0.035, 0.035, 0, 1, 0, {}, false
local function source(k) local s = got[k] if s == nil then s = ctx:audio(k) or false got[k] = s if not s then print("sound missing", k) end end return s end
local function play(k, vol, at) if not on or G.opt.mute then return end local s = source(k) if not s then return end local p = if at and at > 0 then Audio.playInTime(s, at) else Audio.play(s) if p then p.volume = math.min(1, vol * 0.7) end end
local function near(list, want) local best, bs for _, e in list do if e.type == want.type then local d = 0 for i, v in want.v do d += math.abs(math.log((e.v[i] + 1) / (v + 1))) end if not bs or d < bs then best, bs = e.k, d end end end return best end
local memo = {}
function M.init(c)
	ctx = c for _, k in string.split(buffer.tostring(c:blob("sounds").data), "\n") do local p = string.split(k, "_") if p[1] == "t" then notes[#notes + 1] = { k = k, type = p[5], v = { tonumber(p[2]), tonumber(p[3]), tonumber(p[4]) } } else hisses[#hisses + 1] = { k = k, v = { tonumber(p[2]), tonumber(p[3]), tonumber(p[4]) } } end end
	G.unlock = function() on = true end G.mute = function() end
	G.tone = function(_, a, b, len, vol, type_, at) local id = a // 8 .. "|" .. b // 8 .. "|" .. len .. (type_ or "") local k = memo[id] if not k then k = near(notes, { type = type_ or "sine", v = { a, b, len * 1000 } }) memo[id] = k end if k then play(k, vol, at) end end
	G.hiss = function(_, f, len, vol, q) local id = "h" .. f .. "|" .. len local k = memo[id] if not k then k = near(hisses, { v = { f, len * 1000, (q or 1) * 10 } }) memo[id] = k end if k then play(k, vol) end end
	G.cheer = function(_, v, len) aim = v back = len end
end
-- the crowd never stops: the next stretch starts just as the last one ends
function M.step(dt)
	if not on then return end if back > 0 then back -= dt if back <= 0 then aim = 0.035 end end level += (aim - level) * (1 - math.exp(-dt / (aim > level and 0.08 or 0.8))) local want = (G.opt.mute and 0 or 1) hush += (want - hush) * math.min(1, dt * 40)
	local t = Audio.time() if t >= nextAt - 0.5 then local s = source("crowd") if s then if nextAt < t then nextAt = t + 0.02 end local p = Audio.playAtTime(s, nextAt) if p then p.volume = 0 live[#live + 1] = p if #live > 2 then table.remove(live, 1) end end nextAt += s.duration else nextAt = math.huge end end
	for _, p in live do p.volume = math.min(1, level * 0.7 * hush) end
end
return M
