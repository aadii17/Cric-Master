--!nocheck
--!nolint
-- Cric Master in Rive. Starts the game where the recording left off and keeps it running.
local rt = require("rt")
local page = require("page")
require("code")
local dev = require("dev")
local G, W = rt.G, rt.W
local gpu = require("gpu")
local ui = require("ui")
local input = require("input")
local sound = require("sound")
local R = gpu.R
gpu.name = function(T) local p, w = gpu.painter, gpu.world return T == p.rt and "scene" or T == p.lo and "lo" or w and T == w.pano and "pano" or "screen" end
local function init(self, context)
	local t = os.clock() rt.patch() rt.seal()
	page.parse(page.body, buffer.tostring(context:blob("page").data)) local ls, n = rt.wake(context:blob("heap").data, function(s) return page.node(s, R) end) page.listeners = ls
	for _, v in G do if type(v) == "table" then local c = getmetatable(v) if c and c == G.Paint then gpu.painter = v elseif c and c == G.World then gpu.world = v end end end
	print("state", n, os.clock() - t) rt.now = (tonumber(G.t0) or 0) / 1000 W.requestAnimationFrame(nil, G.loop) print("screen", G.screen, "mode", G.mode, "intro", G.intro) dev.load(context) dev.sim(context) gpu.shared = {} local sh = G.shade if sh then gpu.shared = { uBend = sh.bend, uShadeP = sh.p, uLaneV = sh.lane } end sound.init(context) ui.init(context) ui.debug = dev.on t = os.clock() gpu.init(context) print("graphics", os.clock() - t) self.list = {} for _, x in gpu.texs do table.insert(self.list, x) end self.next = 1 return true
end
local function trace(m) local t = { tostring(m) } if debug and debug.info then for l = 2, 14 do local s, n, f = debug.info(l, "sln") if not s then break end t[#t + 1] = tostring(s) .. ":" .. tostring(n) .. " " .. tostring(f) end end return table.concat(t, " < ") end
local steps = 0
local function loading(self) -- pictures arrive a moment after the start
	if not self.arrived then for _, t in self.list do if t.img.width == 0 or (t.alp and t.alp.width == 0) then self.wait = (self.wait or 0) + 1 return end end self.arrived = true print("pictures here after", self.wait or 0) end
end
local function advance(self, s)
	if not gpu.ready then loading(self) if not dev.on then return true end end gpu.begin() local g0 = os.clock()
	rt.now += s steps += 1 sound.step(s) local t = os.clock() rt.timers() if dev.on then local ok, e = xpcall(dev.step, trace, steps) if not ok then print(e) end dev.play(steps) end local f = rt.frame rt.frame = nil if f then local ok, e = xpcall(f, trace, nil, rt.now * 1000) if not ok then self.errs = (self.errs or 0) + 1 if e ~= self.last and self.errs < 60 then self.last = e print("at step " .. steps .. " " .. tostring(e)) end W.requestAnimationFrame(nil, G.loop) end end if steps % 300 == 1 then print("step", steps, "ms", (os.clock() - t) * 1000) end return true
end
local function draw(self, r)
	if not gpu.ready then self.drawn = (self.drawn or 0) + (self.arrived and 1 or 0) if self.drawn == 1 then r:save() r:transform(Mat2D.withScale(0.001, 0.001)) for _, t in self.list do r:drawImage(t.img, ImageSampler("clamp", "clamp", "bilinear"), "srcOver", 1) if t.alp then r:drawImage(t.alp, ImageSampler("clamp", "clamp", "bilinear"), "srcOver", 1) end end r:restore() elseif self.drawn > 1 then local lim = dev.on and 9 or 0.05 local t = os.clock() while self.next <= #self.list and os.clock() - t < lim do gpu.picture(gpu.canvas, self.list[self.next]) self.next += 1 end if self.next > #self.list then local a = os.clock() if gpu.warm(lim * 1000) then gpu.ready = true gpu.world.skyDirty = true print("ready", rt.now, os.clock() - t) end end end if not gpu.ready then ui.loading(r, self.w, self.h, os.clock()) end if not (dev.on and gpu.ready) then return end advance(self, 1 / 60) end
	gpu.board() gpu.paint() local c = gpu.canvas if c.width < 100 then return end r:save() r:transform(Mat2D.withScale(self.w / c.width, self.h / c.height)) r:drawImage(c.image, ImageSampler("clamp", "clamp", "bilinear"), "srcOver", 1) r:restore() if not dev.noui then ui.draw(r, self.w, self.h, rt.now) end
end
local function resize(self, size) self.w, self.h = size.x, size.y W.innerWidth, W.innerHeight = size.x, size.y page.fire(W, "resize", {}) end
return function(context: Context): Layout<any> return { init = init, advance = advance, draw = draw, resize = resize, w = 1750, h = 899,
	keyboardEvent = function(_, e) if dev.on then print("key", e.key, e.phase) end return input.key(e) end, pointerDown = function(_, e) input.down(e) e:hit() end, pointerMove = function(_, e) input.move(e) end, pointerUp = function(_, e) input.up(e) end, pointerExit = function(_, e) input.exit(e) end, gamepadConnected = function(_, e) input.pad(e) end, gamepadEvent = function(_, e) input.pad(e) end, gamepadDisconnected = function() input.unpad() end } end
