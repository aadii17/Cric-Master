--!nocheck
--!nolint
-- Scripted play for tests: "step action" lines from data/dev.bin; does nothing when that file is absent.
local rt = require("rt")
local page = require("page")
local dev = { at = {} }
function dev.load(ctx) local b = ctx:blob("dev") if not b then return end for n, a in string.gmatch(buffer.tostring(b.data), "(%d+) ([^\n]+)") do n = tonumber(n) dev.at[n] = dev.at[n] or {} table.insert(dev.at[n], a) end dev.on = true end
function dev.step(i) local l = dev.at[i] if not l then return end local G = rt.G for _, a in l do local k, v = string.match(a, "^(%S+)%s*(.*)$") if k == "act" then G.act(nil, v) elseif k == "down" or k == "up" then page.fire(page.body, "key" .. k, { code = v, ctrlKey = false }) elseif k == "say" then local s = G.sim print(i, "screen", G.screen, "mode", G.mode, "state", s.state, "inn", s.inn and (s.inn.runs .. "-" .. s.inn.wkts .. " b" .. s.inn.balls), "ball", s.ball and s.ball.x, "clock", G.clock) elseif k == "raw" then require("gpu").raw = tonumber(v) elseif k == "auto" then dev.auto = v == "1" end end end
function dev.play(i) if dev.auto and rt.G.sim.state == "ball" and rt.G.sim.humans[rt.G.sim.bat] then local s = rt.G.sim if not s.shot and (s.tc - s.bt) < 0.2 then rt.G.tapped:add("KeyS") end end end
-- the rules on their own, to compare with the web version line by line
function dev.sim(ctx) local b = ctx:blob("simref") if not b then return end local ref, at, bad = string.split(buffer.tostring(b.data), "\n"), 0, 0
	local function run(o, seed) o.seed = seed local s, q = rt.NEW(rt.G.Sim, o), 7 local function r() q = q * 16807 % 2147483647 return q / 2147483647 end local first = true
		for i = 0, 5999 do local P = rt.A({ [0] = rt.G.blankInput(nil), rt.G.blankInput(nil) }, 2) for j = 0, 1 do local x, v = P[j], r() if v < .02 then x.a = true elseif v < .03 then x.b = true elseif v < .04 then x.run = true end x.mx = if r() < .3 then r() * 2 - 1 else 0 x.mz = if r() < .3 then r() * 2 - 1 else 0 end s:step(1 / 60, P) s.events = rt.A({}, 0) if s.state == "break" then s:second() end
			if i % 40 == 0 then at += 1 local f = 0 for _, p in rt.ITER(s.fielders) do f += p.x + p.z end local l = string.format("%d %s %d %d %d %.6f %.6f %.6f %.5f", i, s.state, s.inn.runs, s.inn.wkts, s.inn.balls, s.ball.x, s.ball.y, s.ball.z, f) if string.gsub(l, "%-0%.0+ ", "0.000000 ") ~= string.gsub(ref[at], "%-0%.0+ ", "0.000000 ") then bad += 1 if first then first = false print("differs: rive " .. l .. "  web " .. ref[at]) end end end end end
	local ok, e = pcall(function() run({ level = 1, overs = 2, humans = rt.A({ [0] = true, true }, 2), first = 0 }, 11) run({ level = 0, overs = 2, humans = rt.A({ [0] = true, false }, 2), first = 0 }, 5) run({ level = 2, overs = 2, humans = rt.A({ [0] = false, false }, 2), first = 1 }, 9) run({ level = 2, overs = 2, humans = rt.A({ [0] = true, false }, 2), net = "bat", first = 0 }, 4) end) print("rules: " .. at .. " moments, " .. bad .. " differ " .. tostring(ok) .. " " .. tostring(e)) end
return dev
