--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
F[2845] = function(c) return function(_)
return (if (G.pointer(nil)) then "Drag to aim, then press <b>Attack</b> as the ring closes" else ("Aim with <b>" .. __S(G.moveLabel(nil, G.map(nil, 0))) .. "</b>, press <b>" .. __S(G.label(nil, "a")) .. "</b> as the ring closes"))
end end
F[2846] = function(c) return function(_)
return (if (G.pointer(nil)) then "Drag the marker, then hold <b>Standard</b>" else ("Move the marker, then hold <b>" .. __S(G.label(nil, "a")) .. "</b>"))
end end
F[2847] = function(c) return function(_)
return "Let go in the <b>green</b>"
end end
F[2848] = function(c) return function(_)
return (if (G.pointer(nil)) then "Press <b>Run</b> if there is time" else ("<b>" .. __S(G.label(nil, "run")) .. "</b> to run, <b>" .. __S(G.label(nil, "back")) .. "</b> to send back"))
end end
F[218] = function(c) return function(self, color, sourceColorSpace, targetColorSpace)
if (((((self.enabled == false)) or ((sourceColorSpace == targetColorSpace))) or not __T(sourceColorSpace)) or not __T(targetColorSpace)) then
do
return color
end
end
if ((self.spaces[sourceColorSpace].transfer == G.SRGBTransfer)) then
color.r = G.SRGBToLinear(nil, color.r)
color.g = G.SRGBToLinear(nil, color.g)
color.b = G.SRGBToLinear(nil, color.b)
end
if ((self.spaces[sourceColorSpace].primaries ~= self.spaces[targetColorSpace].primaries)) then
color:applyMatrix3(self.spaces[sourceColorSpace].toXYZ)
color:applyMatrix3(self.spaces[targetColorSpace].fromXYZ)
end
if ((self.spaces[targetColorSpace].transfer == G.SRGBTransfer)) then
color.r = G.LinearToSRGB(nil, color.r)
color.g = G.LinearToSRGB(nil, color.g)
color.b = G.LinearToSRGB(nil, color.b)
end
do
return color
end
end end
F[219] = function(c) return function(self, color, targetColorSpace)
do
return self:convert(color, self.workingColorSpace, targetColorSpace)
end
end end
F[220] = function(c) return function(self, color, sourceColorSpace)
do
return self:convert(color, sourceColorSpace, self.workingColorSpace)
end
end end
F[221] = function(c) return function(self, colorSpace)
do
return self.spaces[colorSpace].primaries
end
end end
F[222] = function(c) return function(self, colorSpace)
if ((colorSpace == G.NoColorSpace)) then
do
return G.LinearTransfer
end
end
do
return self.spaces[colorSpace].transfer
end
end end
F[223] = function(c) return function(self, colorSpace)
do
local _1 = self.spaces[colorSpace].outputColorSpaceConfig.toneMappingMode
return (if __T(_1) then _1 else "standard")
end
end end
F[224] = function(c) return function(self, target, colorSpace)
if colorSpace == nil then
colorSpace = self.workingColorSpace
end
do
return target:fromArray(self.spaces[colorSpace].luminanceCoefficients)
end
end end
F[225] = function(c) return function(self, colorSpaces)
W.Object:assign(self.spaces, colorSpaces)
end end
F[226] = function(c) return function(self, targetMatrix, sourceColorSpace, targetColorSpace)
do
return targetMatrix:copy(self.spaces[sourceColorSpace].toXYZ):multiply(self.spaces[targetColorSpace].fromXYZ)
end
end end
F[227] = function(c) return function(self, colorSpace)
do
return self.spaces[colorSpace].outputColorSpaceConfig.drawingBufferColorSpace
end
end end
F[228] = function(c) return function(self, colorSpace)
if colorSpace == nil then
colorSpace = self.workingColorSpace
end
do
return self.spaces[colorSpace].workingColorSpaceConfig.unpackColorSpace
end
end end
F[229] = function(c) return function(self, color, targetColorSpace)
G.warnOnce(nil, "THREE.ColorManagement: .fromWorkingColorSpace() has been renamed to .workingToColorSpace().")
do
return c.ColorManagement2:workingToColorSpace(color, targetColorSpace)
end
end end
F[230] = function(c) return function(self, color, sourceColorSpace)
G.warnOnce(nil, "THREE.ColorManagement: .toWorkingColorSpace() has been renamed to .colorSpaceToWorking().")
do
return c.ColorManagement2:colorSpaceToWorking(color, sourceColorSpace)
end
end end
F[2890] = function(c) return function(_)
return G.frontPage(nil, G.LOGO, (if ((G.input == "touch")) then "TAP <tspan fill=\"#ff5a0c\">HERE</tspan> TO START" else "PRESS <tspan fill=\"#ff5a0c\">ENTER</tspan> TO START"), "1.0.0")
end end
F[2891] = function(c) return function(_)
return ("<h1 class=\"logo\"><img src=\"" .. __S(G.LOGO) .. "\" alt=\"Cric Master\"></h1>" .. __S(G.bar(nil)) .. "<nav class=\"dock\"><ul>" .. __S(__CM(__A({[0]=__A({[0]="solo?", "Quick match", "You against the computer"}, 3), __A({[0]="duo?", "Two players", "One keyboard, or add a gamepad"}, 3), __A({[0]="train", "Training", (if __T(G.opt.done) then (__S((__S((__S(G.opt.done) .. " of ")) .. __S(__L(G.LESSONS)))) .. " lessons done") else (__S(__L(G.LESSONS)) .. " guided lessons"))}, 3), __A({[0]="nets", "Nets", "Bat or bowl for as long as you like"}, 3)}, 4):map(function(_, _p0)
local a = _p0[0]
local t = _p0[1]
local h = _p0[2]
return ("<li>" .. __S((if (((a == "train")) and ((G.opt.done < __L(G.LESSONS)))) then "<span class=\"tag\"><i>start here</i></span>" else "")) .. "<button data-a=\"" .. __S(a) .. "\" data-h=\"" .. __S(h) .. "\">" .. __S(G.BALL2) .. __S(t) .. "</button></li>")
end), "join", "")) .. "</ul><p><kbd id=\"dk\">Enter</kbd><span id=\"dh\" role=\"status\"></span></p></nav>")
end end
F[2893] = function(c) return function(_)
return ("<section class=\"sheet wide\"><h1>Quick match</h1>" .. __S(G.teams(nil)) .. __S(G.rows(nil)) .. "<p style=\"margin-top:10px\">Pick how hard they play to start.</p><ul class=\"list tri\">" .. __S(__CM(G.LEVELS:map(function(_, l, i)
return G.card(nil, ("lv" .. __S(i)), l.name, l.note)
end), "join", "")) .. "</ul>" .. __S(G.back(nil)) .. "</section>")
end end
F[2895] = function(c) return function(_)
return ("<section class=\"sheet wide\"><h1>Two players</h1>" .. __S(G.teams(nil, true)) .. "<p style=\"margin-top:10px\">Player 1 uses " .. __S(G.moveName(nil, G.binds.p1)) .. " with " .. __S(__CM(__A({[0]="a", "b", "x", "y", "run"}, 5):map(function(_, k)
return G.keyName(nil, G.binds.p1[k])
end), "join", " ")) .. ". Player 2 uses " .. __S(G.moveName(nil, G.binds.p2)) .. " with " .. __S(__CM(__A({[0]="a", "b", "x", "y", "run"}, 5):map(function(_, k)
return G.keyName(nil, G.binds.p2[k])
end), "join", " ")) .. ".</p>" .. __S(G.rows(nil, true)) .. "<ul class=\"list\" style=\"margin-top:14px\">" .. __S(G.card(nil, "duo", "Start match")) .. "</ul>" .. __S(G.back(nil)) .. "</section>")
end end
F[2898] = function(c) return function(_)
return ("<section class=\"sheet\"><h1>Nets</h1><p>No score, no wickets lost.</p>" .. __S(G.groundRow(nil)) .. "<ul class=\"list\">" .. __S(G.card(nil, "netbat", "Batting", "Face every kind of ball")) .. __S(G.card(nil, "netbowl", "Bowling", "Bowl at a batter who hits back")) .. "</ul>" .. __S(G.back(nil)) .. "</section>")
end end
F[2899] = function(c) return function(_)
return G.controls(nil)
end end
F[2900] = function(c) return function(_)
return ("<section class=\"sheet\"><h1>Paused</h1><ul class=\"list\">" .. __S(G.card(nil, "resume", "Resume")) .. __S(G.card(nil, "again", (if __T(G.lesson) then "Restart lesson" else "Restart"))) .. __S((if __T(G.lesson) then G.card(nil, "skip", "Skip lesson") else "")) .. __S(G.card(nil, "help", "Controls")) .. __S(G.card(nil, "quit", "Quit to menu")) .. "</ul></section>" .. __S(G.bar(nil)))
end end
F[2901] = function(c) return function(_)
local n = G.sim.inn
do
return ("<section class=\"sheet\"><h1>Innings break</h1><p>" .. __S(G.TEAMS[(1 - n.team)].name) .. " need " .. __S((n.runs + 1)) .. " from " .. __S((G.sim.overs * 6)) .. " balls.</p>" .. __S(G.banner(nil)) .. __S(G.sheetOf(nil, n)) .. "<ul class=\"list\" style=\"margin-top:14px\">" .. __S(G.card(nil, "chase", "Start the chase")) .. "</ul></section>")
end
end end
F[2902] = function(c) return function(_)
local w = G.sim:winner()
local _1 = G.sim.inns
local a = _1[0]
local b = _1[1]
local by = (if ((w < 0)) then "Scores level" else (if ((w == b.team)) then (__S(G.TEAMS[w].name) .. " won by " .. __S((10 - b.wkts)) .. " wicket" .. __S((if ((b.wkts == 9)) then "" else "s"))) else (__S(G.TEAMS[w].name) .. " won by " .. __S((a.runs - b.runs)) .. " run" .. __S((if (((a.runs - b.runs) == 1)) then "" else "s")))))
do
return ("<section class=\"sheet\"><h1>" .. __S((if ((w < 0)) then "A tie!" else (if ((G.mode == "duo")) then (__S(G.TEAMS[w].name) .. " win") else (if ((w == 0)) then "You win!" else "They win this one")))) .. "</h1><p>" .. __S(by) .. "</p>" .. __S(G.banner(nil)) .. __S(G.sheetOf(nil, a)) .. __S(G.sheetOf(nil, b)) .. "<ul class=\"list\" style=\"margin-top:14px\">" .. __S(G.card(nil, "again", "Play again")) .. __S(G.card(nil, "quit", "Back to menu")) .. "</ul></section>")
end
end end
F[2903] = function(c) return function(_)
return ("<section class=\"sheet\"><h1>All nine done</h1><p>You know every shot and every ball. Go and use them.</p><ul class=\"list\">" .. __S(G.card(nil, "lv0", "Play a match", G.LEVELS[0].name)) .. __S(G.card(nil, "quit", "Back to menu")) .. "</ul></section>")
end end
F[1974] = function(c) return function(_)
return G.bowl(nil, {safe = false, leave = true, easy = true, mark = {x = 5.6, z = (-0.14)}})
end end
F[1975] = function(c) return function(_, s, e)
return e:some(function(_, x)
return (x.type == "stumps")
end)
end end
F[1971] = function(c) return function(_)
return G.bowl(nil, {})
end end
F[1972] = function(c) return function(_, s, e)
return ((e:some(function(_, x)
return (x.type == "release")
end)) and ((math.abs(s.curl) > 0.6)))
end end
F[1968] = function(c) return function(_)
return G.bowl(nil, {})
end end
F[1969] = function(c) return function(_, s, e)
return e:some(function(_, x)
return (((x.type == "release")) and ((x.grade == "perfect")))
end)
end end
F[1965] = function(c) return function(_)
return G.bowl(nil, {})
end end
F[1966] = function(c) return function(_, s, e)
return ((e:some(function(_, x)
return (x.type == "release")
end)) and ((__HYPOT((s.mark.x - 6.4), ((s.mark.z + 0.1) * 2)) < 0.95)))
end end
F[1962] = function(c) return function(_)
return G.bat(nil, {field = 2})
end end
F[1963] = function(c) return function(_, s, e)
return e:some(function(_, x)
return (x.type == "ran")
end)
end end
F[1959] = function(c) return function(_)
return G.bat(nil, {mark = {x = 5.2, z = (-0.15)}})
end end
F[1960] = function(c) return function(_, s, e)
return G.hit(nil, e, function(_, h)
return (((h.kind == "loft")) and ((h.q > 0.45)))
end)
end end
F[1956] = function(c) return function(_)
return G.bat(nil, {mark = {x = 5.4, z = (-0.02)}})
end end
F[1957] = function(c) return function(_, s, e)
return G.hit(nil, e, function(_, h)
return (h.kind == "defend")
end)
end end
F[1953] = function(c) return function(_)
return G.bat(nil, {mark = {x = 4, z = (-0.5)}})
end end
F[1954] = function(c) return function(_, s, e)
return G.hit(nil, e, function(_, h)
return (((h.kind == "place")) and ((s.hit.ang < (-0.5))))
end)
end end
F[1950] = function(c) return function(_)
return G.bat(nil, {})
end end
F[1951] = function(c) return function(_, s, e)
return G.hit(nil, e, function(_, h)
return (h.q > 0.3)
end)
end end
F[2514] = function(c) return function(_, p)
G.tone(nil, (170 + (p * 60)), 55, 0.13, (0.35 + (p * 0.4)))
G.hiss(nil, 1800, 0.05, (0.15 + (p * 0.2)))
end end
F[2515] = function(c) return function(_, v)
return G.tone(nil, 130, 60, 0.09, math.min(0.35, (v * 0.04)))
end end
F[2516] = function(c) return function(_, v)
G.tone(nil, 210, 90, 0.1, math.min(0.35, (v * 0.05)), "triangle")
G.hiss(nil, 700, 0.08, 0.12)
end end
F[2517] = function(c) return function(_)
G.tone(nil, 880, 860, 0.5, 0.3, "triangle")
G.tone(nil, 1320, 1300, 0.35, 0.15)
G.cheer(nil, 0.16, 0.5)
end end
F[2518] = function(c) return function(_)
G.hiss(nil, 900, 0.12, 0.3)
G.tone(nil, 240, 120, 0.1, 0.3, "triangle")
end end
F[2519] = function(c) return function(_)
return G.hiss(nil, 1400, 0.35, 0.22, 0.7)
end end
F[2520] = function(c) return function(_)
G.hiss(nil, 500, 0.12, 0.5)
G.cheer(nil, 0.17, 0.7)
end end
F[2521] = function(c) return function(_)
G.hiss(nil, 3200, 0.4, 0.2, 0.6)
G.cheer(nil, 0.42, 2.4)
__A({[0]=523, 659, 784, 1047}, 4):forEach(function(_, f, i)
return G.tone(nil, f, f, 0.24, 0.16, "triangle", (0.1 + (i * 0.1)))
end)
end end
F[2523] = function(c) return function(_)
G.hiss(nil, 3200, 0.4, 0.2, 0.6)
G.cheer(nil, 0.2, 1)
G.tone(nil, 330, 220, 0.5, 0.15, "triangle")
end end
F[2524] = function(c) return function(_, p)
G.hiss(nil, 2600, 0.045, (0.25 + (p * 0.45)), 0.8)
G.tone(nil, (520 + (p * 260)), 170, 0.09, (0.3 + (p * 0.35)), "triangle")
G.tone(nil, 150, 70, 0.1, (0.2 + (p * 0.25)))
end end
F[2525] = function(c) return function(_)
G.hiss(nil, 4200, 0.03, 0.3)
G.tone(nil, 900, 500, 0.04, 0.2, "triangle")
end end
F[2526] = function(c) return function(_)
G.hiss(nil, 1500, 0.08, 0.5)
__A({[0]=410, 560, 330, 690}, 4):forEach(function(_, f, i)
return G.tone(nil, f, (f * 0.6), 0.12, 0.28, "triangle", (i * 0.045))
end)
end end
F[2528] = function(c) return function(_)
G.hiss(nil, 420, 0.07, 0.35)
G.tone(nil, 120, 70, 0.07, 0.2)
end end
F[2529] = function(c) return function(_)
return G.hiss(nil, 1100, 0.16, 0.16, 0.6)
end end
F[2530] = function(c) return function(_)
G.cheer(nil, 0.32, 1.8)
__A({[0]=523, 659, 784}, 3):forEach(function(_, f, i)
return G.tone(nil, f, f, 0.2, 0.14, "triangle", (0.1 + (i * 0.09)))
end)
end end
F[2532] = function(c) return function(_)
G.cheer(nil, 0.4, 2.2)
__A({[0]=784, 659, 523}, 3):forEach(function(_, f, i)
return G.tone(nil, f, f, 0.22, 0.14, "triangle", (0.15 + (i * 0.11)))
end)
end end
F[2534] = function(c) return function(_)
return G.tone(nil, 990, 1240, 0.08, 0.14, "triangle")
end end
F[2535] = function(c) return function(_)
return G.whistle(nil, 0.28)
end end
F[2536] = function(c) return function(_)
G.whistle(nil, 0.2)
G.whistle(nil, 0.2, 0.3)
G.whistle(nil, 0.6, 0.6)
G.cheer(nil, 0.3, 2)
end end
F[2537] = function(c) return function(_)
return G.tone(nil, 520, 560, 0.05, 0.1, "triangle")
end end
F[2538] = function(c) return function(_)
G.tone(nil, 620, 640, 0.07, 0.14, "triangle")
G.tone(nil, 930, 940, 0.1, 0.12, "triangle", 0.06)
end end
F[2539] = function(c) return function(_)
return __A({[0]=784, 988, 1319}, 3):forEach(function(_, f, i)
return G.tone(nil, f, f, 0.2, 0.16, "triangle", (i * 0.08))
end)
end end
F[680] = function(c) return function(self, src)
local dst = {}
do
for _1, u in __KEYS(src) do
__SET(dst, u, {})
do
for _2, p in __KEYS(src[u]) do
local property = src[u][p]
do
if (__T(property) and (((((((__T(__PROP(property, "isColor")) or __T(__PROP(property, "isMatrix3"))) or __T(__PROP(property, "isMatrix4"))) or __T(__PROP(property, "isVector2"))) or __T(__PROP(property, "isVector3"))) or __T(__PROP(property, "isVector4"))) or __T(__PROP(property, "isTexture"))) or __T(__PROP(property, "isQuaternion")))) then
do
if __T(__PROP(property, "isRenderTargetTexture")) then
W.console:warn("UniformsUtils: Textures of render targets cannot be cloned via cloneUniforms() or mergeUniforms().")
do
local _3 = dst[u]
__SET(_3, p, nil)
end
else
do
local _4 = dst[u]
__SET(_4, p, property:clone())
end
end
end
else
do
if __T(W.Array:isArray(property)) then
do
local _5 = dst[u]
__SET(_5, p, __CM(property, "slice"))
end
else
do
local _6 = dst[u]
__SET(_6, p, property)
end
end
end
end
end
end
end
end
end
do
return dst
end
end end
F[682] = function(c) return function(self, src)
local dst = __A({}, 0)
do
local u = 0
local _1 = false
while true do
if _1 then
u += 1
end
_1 = true
if not ((u < __L(src))) then break end
dst:push(src[u]:clone())
end
end
do
return dst
end
end end
F[6] = function(c) return function(self)
local d0 = __TRUNC((math.random() * 4294967295))
local d1 = __TRUNC((math.random() * 4294967295))
local d2 = __TRUNC((math.random() * 4294967295))
local d3 = __TRUNC((math.random() * 4294967295))
local uuid = (__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((((G._lut[__BAND(d0, 255)] + G._lut[__BAND(__SHR(d0, 8), 255)]) + G._lut[__BAND(__SHR(d0, 16), 255)]) + G._lut[__BAND(__SHR(d0, 24), 255)])) .. "-")) .. __S(G._lut[__BAND(d1, 255)]))) .. __S(G._lut[__BAND(__SHR(d1, 8), 255)]))) .. "-")) .. __S(G._lut[__BOR(__BAND(__SHR(d1, 16), 15), 64)]))) .. __S(G._lut[__BAND(__SHR(d1, 24), 255)]))) .. "-")) .. __S(G._lut[__BOR(__BAND(d2, 63), 128)]))) .. __S(G._lut[__BAND(__SHR(d2, 8), 255)]))) .. "-")) .. __S(G._lut[__BAND(__SHR(d2, 16), 255)]))) .. __S(G._lut[__BAND(__SHR(d2, 24), 255)]))) .. __S(G._lut[__BAND(d3, 255)]))) .. __S(G._lut[__BAND(__SHR(d3, 8), 255)]))) .. __S(G._lut[__BAND(__SHR(d3, 16), 255)]))) .. __S(G._lut[__BAND(__SHR(d3, 24), 255)]))
do
return __CM(uuid, "toLowerCase")
end
end end
F[11] = function(c) return function(self, value, array)
do
local _1 = false
repeat
if _1 or __CTOR(array) == W.Float32Array then
_1 = true
do
return value
end
end
if _1 or __CTOR(array) == W.Uint32Array then
_1 = true
do
return __ROUND((value * 4294967295))
end
end
if _1 or __CTOR(array) == W.Uint16Array then
_1 = true
do
return __ROUND((value * 65535))
end
end
if _1 or __CTOR(array) == W.Uint8Array then
_1 = true
do
return __ROUND((value * 255))
end
end
if _1 or __CTOR(array) == W.Int32Array then
_1 = true
do
return __ROUND((value * 2147483647))
end
end
if _1 or __CTOR(array) == W.Int16Array then
_1 = true
do
return __ROUND((value * 32767))
end
end
if _1 or __CTOR(array) == W.Int8Array then
_1 = true
do
return __ROUND((value * 127))
end
end
do
error("thrown")
end
until true
end
end end
F[10] = function(c) return function(self, value, array)
do
local _1 = false
repeat
if _1 or __CTOR(array) == W.Float32Array then
_1 = true
do
return value
end
end
if _1 or __CTOR(array) == W.Uint32Array then
_1 = true
do
return (value / 4294967295)
end
end
if _1 or __CTOR(array) == W.Uint16Array then
_1 = true
do
return (value / 65535)
end
end
if _1 or __CTOR(array) == W.Uint8Array then
_1 = true
do
return (value / 255)
end
end
if _1 or __CTOR(array) == W.Int32Array then
_1 = true
do
return math.max((value / 2147483647), (-1))
end
end
if _1 or __CTOR(array) == W.Int16Array then
_1 = true
do
return math.max((value / 32767), (-1))
end
end
if _1 or __CTOR(array) == W.Int8Array then
_1 = true
do
return math.max((value / 127), (-1))
end
end
do
error("thrown")
end
until true
end
end end
F[2020] = function(c) return function(_, x, y, z)
return __NEW(G.Vector3, x, y, z)
end end
F[2021] = function(c) return function(_, v)
return math.max(0, math.min(1, v))
end end
F[2037] = function(c) return function(_, a, b, t)
t = ((t * t) * (3 - (2 * t)))
for i = 0, 2 do
G.tmpK[i]:copy(G.KF[a][i]):lerp(G.KF[b][i], t)
end
do
if ((G.tmpK[1]:lengthSq() < 0.05)) then
do
local _1 = G.tmpK[1]
_1.x += 0.4
end
end
end
do
return G.tmpK
end
end end
F[2038] = function(c) return function(_, kind, t)
local q = G.SWING[kind]
local n = (__L(q) + 2)
local soft = (kind == "block")
local T = function(_, i2)
return (if ((i2 == 0)) then 0 else (if ((i2 == 1)) then 0.075 else (if ((i2 == 2)) then 0.145 else (if ((i2 == 3)) then 0.2 else (if ((i2 == 4)) then (if __T(soft) then 0.3 else 0.262) else (if ((i2 == (n - 1))) then (if __T(soft) then 0.6 else 0.5) else 0.35))))))
end
local P3 = function(_, i2)
return G.KF[(if ((i2 == 0)) then "lift" else (if ((i2 == 1)) then "top" else q[(i2 - 2)]))]
end
local i = 0
while (((i < (n - 2))) and ((t > T(nil, (i + 1))))) do
i += 1
end
local a = T(nil, i)
local d = (T(nil, (i + 1)) - a)
local u = G.clamp01(nil, ((t - a) / d))
local u2 = (u * u)
local u3 = (u2 * u)
local A3 = P3(nil, i)
local B2 = P3(nil, (i + 1))
local a0 = (if ((i > 0)) then P3(nil, (i - 1)) else nil)
local b1 = (if (((i + 2) < n)) then P3(nil, (i + 2)) else nil)
local sa = (if __T(a0) then (d / (T(nil, (i + 1)) - T(nil, (i - 1)))) else 0)
local sb = (if __T(b1) then (d / (T(nil, (i + 2)) - a)) else 0)
do
for j = 0, 2 do
local o = G.tmpK[j]
o:copy(A3[j]):multiplyScalar((((2 * u3) - (3 * u2)) + 1)):addScaledVector(B2[j], ((3 * u2) - (2 * u3)))
if __T(a0) then
o:addScaledVector(B2[j], (((u3 - (2 * u2)) + u) * sa)):addScaledVector(a0[j], ((-((u3 - (2 * u2)) + u)) * sa))
end
if __T(b1) then
o:addScaledVector(b1[j], ((u3 - u2) * sb)):addScaledVector(A3[j], ((-(u3 - u2)) * sb))
end
end
end
do
return G.tmpK
end
end end
F[2580] = function(c) return function(_, at2, index, inst)
local g = (if __T(inst) then __NEW(G.InstancedBufferGeometry) else __NEW(G.BufferGeometry))
for _1, k in __KEYS(at2) do
g:setAttribute(k, __NEW(G.Float32BufferAttribute, at2[k][0], at2[k][1]))
end
if __T(index) then
g:setIndex(index)
end
do
if __T(inst) then
do
for _2, k in __KEYS(inst) do
local a = __NEW(G.InstancedBufferAttribute, __NEW(W.Float32Array, inst[k][0]), inst[k][1])
g:setAttribute(k, a)
g.instanceCount = a.count
end
end
end
end
do
return g
end
end end
F[2579] = function(c) return function(_, vs, fs, o, uniforms)
if o == nil then
o = {}
end
if uniforms == nil then
uniforms = {}
end
return __NEW(G.ShaderMaterial, __ASSIGN({}, {fog = false, side = G.DoubleSide, uniforms = __ASSIGN({}, G.U, uniforms), vertexShader = (__S(G.HEAD) .. __S(vs)), fragmentShader = (__S(G.HEAD) .. __S(fs))}, o))
end end
F[2570] = function(c) return function(_, h)
return ("vec3(" .. __S(__CM(G.hexLin(nil, h):map(function(_, v)
return __CM(v, "toFixed", 4)
end), "join")) .. ")")
end end
F[2591] = function(c) return function(self, L3, d, cols, n)
if n == nil then
n = 26
end
local P3 = __A({}, 0)
local Q5 = __A({}, 0)
local C4 = __A({}, 0)
local I = __A({}, 0)
local at2 = function(_, t, e)
local q = (t * (__L(L3) - 1))
local i = math.min((__L(L3) - 2), math.floor(q))
local k = (q - i)
local p = function(_, j)
return L3[G.clamp3(nil, j, 0, (__L(L3) - 1))][e]
end
local a = p(nil, (i - 1))
local b = p(nil, i)
local u = p(nil, (i + 1))
local v = p(nil, (i + 2))
do
return (if ((e == 2)) then G.mix3(nil, b, u, ((k * k) * (3 - (2 * k)))) else (0.5 * ((((2 * b) + ((u - a) * k)) + ((((((2 * a) - (5 * b)) + (4 * u)) - v) * k) * k)) + (((((((3 * b) - a) - (3 * u)) + v) * k) * k) * k))))
end
end
do
for i = 0, n do
local t = (i / n)
local x = at2(nil, t, 0)
local y = at2(nil, t, 1)
local w = at2(nil, t, 2)
local e = 0.01
local dx = (at2(nil, math.min(1, (t + e)), 0) - at2(nil, math.max(0, (t - e)), 0))
local dy = (at2(nil, math.min(1, (t + e)), 1) - at2(nil, math.max(0, (t - e)), 1))
local l
do
local _1 = __HYPOT(dx, dy)
l = (if __T(_1) then _1 else 1)
end
local q = (t * (__L(cols) - 1))
local c_ = math.min((__L(cols) - 2), math.floor(q))
local col4 = G.mixHex(nil, cols[c_], cols[(c_ + 1)], (q - c_))
for _2, s in __ITER(__A({[0]=(-1), 1}, 2)) do
P3:push((x - (((dy / l) * w) * s)), (y + (((dx / l) * w) * s)), d)
Q5:push(s, t, w)
C4:push(__UNP(col4))
end
if ((i < n)) then
I:push((i * 2), ((i * 2) + 1), ((i * 2) + 2), ((i * 2) + 1), ((i * 2) + 3), ((i * 2) + 2))
end
end
end
do
return G.geom(nil, {position = __A({[0]=P3, 3}, 2), q = __A({[0]=Q5, 3}, 2), col = __A({[0]=C4, 3}, 2)}, I)
end
end end
F[2576] = function(c) return function(_)
G.seed4 = math.fmod((G.seed4 * 16807), 2147483647)
return (G.seed4 / 2147483647)
end end
F[2581] = function(c) return function(_, w, h, f, o)
if o == nil then
o = {}
end
local c_ = W.document:createElement("canvas")
c_.width = w
c_.height = h
f(nil, c_:getContext("2d", {willReadFrequently = true}))
local t = __NEW(G.CanvasTexture, c_)
t.flipY = false
t.colorSpace = (if __T(o.plain) then G.NoColorSpace else G.SRGBColorSpace)
t.anisotropy = 4
t.premultiplyAlpha = false
do
return t
end
end end
F[2573] = function(c) return function(_, a, b, k)
return (a + ((b - a) * k))
end end
F[2577] = function(c) return function(_, l)
return l[math.floor((G.rnd4(nil) * __L(l)))]
end end
F[1778] = function(c) return function(self, geometries, useGroups)
if useGroups == nil then
useGroups = false
end
local isIndexed = (geometries[0].index ~= nil)
local attributesUsed = __NEW(W.Set, W.Object:keys(geometries[0].attributes))
local morphAttributesUsed = __NEW(W.Set, W.Object:keys(geometries[0].morphAttributes))
local attributes = {}
local morphAttributes = {}
local morphTargetsRelative = geometries[0].morphTargetsRelative
local mergedGeometry = __NEW(G.BufferGeometry)
local offset = 0
do
local i = 0
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < __L(geometries))) then break end
local geometry = geometries[i]
local attributesCount = 0
if ((isIndexed ~= (geometry.index ~= nil))) then
W.console:error((__S(("THREE.BufferGeometryUtils: .mergeGeometries() failed with geometry at index " .. __S(i))) .. ". All geometries must have compatible attributes; make sure index attribute exists among all geometries, or in none of them."))
do
return nil
end
end
do
for _2, name in __KEYS(geometry.attributes) do
if not (attributesUsed:has(name)) then
W.console:error((__S((__S((__S(("THREE.BufferGeometryUtils: .mergeGeometries() failed with geometry at index " .. __S(i))) .. ". All geometries must have compatible attributes; make sure \"")) .. __S(name))) .. "\" attribute exists among all geometries, or in none of them."))
do
return nil
end
end
do
local _4 = attributes[name]
local _3 = 0
if ((_4 == nil)) then
__SET(attributes, name, __A({}, 0))
end
end
attributes[name]:push(geometry.attributes[name])
attributesCount += 1
end
end
if ((attributesCount ~= attributesUsed.size)) then
W.console:error((__S(("THREE.BufferGeometryUtils: .mergeGeometries() failed with geometry at index " .. __S(i))) .. ". Make sure all geometries have the same number of attributes."))
do
return nil
end
end
if ((morphTargetsRelative ~= geometry.morphTargetsRelative)) then
W.console:error((__S(("THREE.BufferGeometryUtils: .mergeGeometries() failed with geometry at index " .. __S(i))) .. ". .morphTargetsRelative must be consistent throughout all geometries."))
do
return nil
end
end
do
for _5, name in __KEYS(geometry.morphAttributes) do
if not (morphAttributesUsed:has(name)) then
W.console:error((__S(("THREE.BufferGeometryUtils: .mergeGeometries() failed with geometry at index " .. __S(i))) .. ".  .morphAttributes must be consistent throughout all geometries."))
do
return nil
end
end
do
local _7 = morphAttributes[name]
local _6 = 0
if ((_7 == nil)) then
__SET(morphAttributes, name, __A({}, 0))
end
end
morphAttributes[name]:push(geometry.morphAttributes[name])
end
end
do
if __T(useGroups) then
local count
do
if __T(isIndexed) then
count = geometry.index.count
else
do
local _9 = geometry.attributes.position
local _8 = 0
if ((_9 ~= nil)) then
count = geometry.attributes.position.count
else
W.console:error((__S(("THREE.BufferGeometryUtils: .mergeGeometries() failed with geometry at index " .. __S(i))) .. ". The geometry must have either an index or a position attribute"))
do
return nil
end
end
end
end
end
mergedGeometry:addGroup(offset, count, i)
offset += count
end
end
end
end
do
if __T(isIndexed) then
local indexOffset = 0
local mergedIndex = __A({}, 0)
do
local i = 0
local _10 = false
while true do
if _10 then
i += 1
end
_10 = true
if not ((i < __L(geometries))) then break end
local index = geometries[i].index
do
local j = 0
local _11 = false
while true do
if _11 then
j += 1
end
_11 = true
if not ((j < index.count)) then break end
mergedIndex:push((index:getX(j) + indexOffset))
end
end
indexOffset += geometries[i].attributes.position.count
end
end
mergedGeometry:setIndex(mergedIndex)
end
end
do
for _12, name in __KEYS(attributes) do
local mergedAttribute = G.mergeAttributes(nil, attributes[name])
if not __T(mergedAttribute) then
W.console:error((__S(("THREE.BufferGeometryUtils: .mergeGeometries() failed while trying to merge the " .. __S(name))) .. " attribute."))
do
return nil
end
end
mergedGeometry:setAttribute(name, mergedAttribute)
end
end
do
for _13, name in __KEYS(morphAttributes) do
local numMorphTargets = __L(morphAttributes[name][0])
if ((numMorphTargets == 0)) then
do break end
end
mergedGeometry.morphAttributes = (if __T(mergedGeometry.morphAttributes) then mergedGeometry.morphAttributes else {})
__SET(mergedGeometry.morphAttributes, name, __A({}, 0))
do
for i = 0, math.ceil(numMorphTargets) - 1 do
local morphAttributesToMerge = __A({}, 0)
do
local j = 0
local _14 = false
while true do
if _14 then
j += 1
end
_14 = true
if not ((j < __L(morphAttributes[name]))) then break end
morphAttributesToMerge:push(morphAttributes[name][j][i])
end
end
local mergedMorphAttribute = G.mergeAttributes(nil, morphAttributesToMerge)
if not __T(mergedMorphAttribute) then
W.console:error((__S(("THREE.BufferGeometryUtils: .mergeGeometries() failed while trying to merge the " .. __S(name))) .. " morphAttribute."))
do
return nil
end
end
mergedGeometry.morphAttributes[name]:push(mergedMorphAttribute)
end
end
end
end
do
return mergedGeometry
end
end end
F[1981] = function(c) return function(_, g, c_, gl)
if gl == nil then
gl = 0
end
local n = g.attributes.position.count
local v = G.paint(nil, c_)
local A3 = __NEW(W.Float32Array, (n * 3))
local X = __NEW(W.Float32Array, (n * 4))
for i = 0, math.ceil(n) - 1 do
A3:set(v, (i * 3))
X:set(__A({[0]=1, (-0.06), gl, 0}, 4), (i * 4))
end
g:setAttribute("cA", __NEW(G.BufferAttribute, A3, 3))
g:setAttribute("cB", g.attributes.cA)
g:setAttribute("aux", __NEW(G.BufferAttribute, X, 4))
do
return g
end
end end
F[1980] = function(c) return function(_, g)
return __NEW(G.Mesh, g, G.ink)
end end
F[2242] = function(c) return function(_, p, g, m, x, y, z, cast, recv)
if x == nil then
x = 0
end
if y == nil then
y = 0
end
if z == nil then
z = 0
end
if cast == nil then
cast = true
end
if recv == nil then
recv = true
end
local o = __NEW(G.Mesh, g, m)
o.position:set(x, y, z)
o.castShadow = cast
o.receiveShadow = recv
p:add(o)
do
return o
end
end end
F[2240] = function(c) return function(_)
G.seed3 = math.fmod((G.seed3 * 16807), 2147483647)
do
return (G.seed3 / 2147483647)
end
end end
F[1977] = function(c) return function(_, color, o)
if o == nil then
o = {}
end
return __NEW(G.MeshToonMaterial, __ASSIGN({}, {color = color, gradientMap = G.grad}, o))
end end
F[2241] = function(c) return function(_, w, h, draw, rep)
local c_ = W.document:createElement("canvas")
c_.width = w
c_.height = h
draw(nil, c_:getContext("2d", {willReadFrequently = true}), w, h)
local t = __NEW(G.CanvasTexture, c_)
t.colorSpace = G.SRGBColorSpace
t.anisotropy = 8
if __T(rep) then
t.wrapT = G.RepeatWrapping
t.wrapS = G.RepeatWrapping
t["repeat"]:set(__UNP(rep))
end
do
return t
end
end end
F[2243] = function(c) return function(_, w, h, d)
return __NEW(G.BoxGeometry, w, h, d)
end end
F[1842] = function(c) return function(self, i)
local L3
do
local _1 = __A({[0]={pink = G.summer, plum = G.summer}, {}, {pink = G.copper, plum = G.copper, green = G.amber}}, 3)[i]
L3 = (if __T(_1) then _1 else {})
end
do
for _2, k in __KEYS(G.own) do
do
local _3 = L3[k]
local _4 = (if __T(_3) then _3 else G.own[k])
local _5 = G.LEAF[k]
_5.day = _4[0]
local _6 = G.LEAF[k]
_6.night = _4[1]
end
do
local _7 = G.LEAF[k]
_7.dusk = G.LEAF[k].night
end
end
end
end end
F[2090] = function(c) return function(_, v, c_)
G.look.uRim.value = v
G.look.uRimC.value:set(c_.r, c_.g, c_.b)
end end
F[2125] = function(c) return function(self, c_, _p1)
local team = _p1[0]
local score = _p1[1]
local ov = _p1[2]
local note = _p1[3]
local colour = _p1[4]
local g = c_:getContext("2d", {willReadFrequently = true})
local W2 = c_.width
local H2 = c_.height
local K2 = G.paintHex
g.fillStyle = K2(nil, "#1f3646")
g:fillRect(0, 0, W2, H2)
local q = g:createLinearGradient(0, 0, W2, H2)
q:addColorStop(0, "rgba(120,160,190,.1)")
q:addColorStop(1, "rgba(0,0,30,.2)")
g.fillStyle = q
g:fillRect(0, 0, W2, H2)
g.fillStyle = K2(nil, (if ((colour == "#2b8a8c")) then "#067f8d" else colour))
g:fillRect(10, 10, (W2 - 20), 98)
g.strokeStyle = K2(nil, "#cdd8dc")
g.lineWidth = 5
g:strokeRect(9, 9, (W2 - 18), (H2 - 18))
g.fillStyle = K2(nil, "#fdf6ee")
g.textAlign = "center"
g.textBaseline = "middle"
g.font = "italic 700 88px \"Barlow Condensed\",Arial Narrow"
g:fillText(__CM(team, "toUpperCase"), (W2 / 2), 64)
local w = math.min(104, (((W2 - 80) / __L(score)) - 6))
local x03 = (((W2 - (__L(score) * (w + 6))) + 6) / 2)
__CAT(__LIST(score)):forEach(function(_, ch, i)
local x = (x03 + (i * (w + 6)))
local y = 134
local h = 134
g.fillStyle = K2(nil, "#f6ece4")
g:beginPath()
g:roundRect(x, y, w, h, 12)
g:fill()
g.fillStyle = "rgba(120,90,110,.22)"
g:fillRect((x + 4), ((y + h) - 16), (w - 8), 10)
g.fillStyle = K2(nil, "#14283e")
g.font = ("400 " .. __S((h * 0.8)) .. "px \"Lilita One\",Impact")
g:fillText(ch, (x + (w / 2)), ((y + (h / 2)) + 4))
end)
g.fillStyle = K2(nil, "#fcc81e")
g.font = "italic 700 64px \"Barlow Condensed\",Arial Narrow"
g:fillText(__CM(__CM(__A({[0]=ov, note}, 2):filter(W.Boolean), "join", "   "), "toUpperCase"), (W2 / 2), 326, (W2 - 70))
end end
F[2857] = function(c) return function(_, x, y)
return G.TB:findIndex(function(_, t, i)
local q = G.spot(nil, i)
do
local _1
repeat
local _2 = G.LABEL[G.tph]
if _2 == nil then break end
_1 = _2[t[0]]
until true
return (if __T(_1) then (__HYPOT((x - q.x), (y - q.y)) <= q.r) else _1)
end
end)
end end
F[2923] = function(c) return function(self, s)
local _1 = __CM(s, "split", ":")
local n = _1[0]
local v = _1[1]
__SET(G.opt, n, (if __T(W.isNaN(nil, __N(v))) then v else __N(v)))
if ((n == "ground")) then
G.world:setGround(G.opt.ground)
end
G.save(nil)
G.sfx2:move()
G.show(nil, G.screen, true)
end end
F[231] = function(c) return function(self, c_)
do
return (if ((c_ < 0.04045)) then (c_ * 0.0773993808) else (((c_ * 0.9478672986) + 0.0521327014) ^ 2.4))
end
end end
F[232] = function(c) return function(self, c_)
do
return (if ((c_ < 0.0031308)) then (c_ * 12.92) else ((1.055 * (c_ ^ 0.41666)) - 0.055))
end
end end
F[213] = function(c) return function(self, message)
if ((G._cache[message] ~= nil)) then
do return end
end
__SET(G._cache, message, true)
W.console:warn(message)
end end
F[2700] = function(c) return function(_, logo, how, version)
return ("<section class=\"front\" aria-label=\"Title screen\"><div class=\"f-mid\"><i class=\"f-dusk\"></i><h1><img src=\"" .. __S(logo) .. "\" alt=\"Cric Master\" width=\"870\" height=\"440\" draggable=\"false\"></h1>\n<svg class=\"f-art\" viewBox=\"0 0 1785 881\" aria-hidden=\"true\"><path d=\"" .. __S(G.TAG) .. "\" transform=\"translate(1.500 4.500)\" fill=\"#131a4c\" opacity=\".6\"/><path d=\"" .. __S(G.TAG) .. "\" fill=\"#fdf4e1\"/><text class=\"f-hand\" transform=\"translate(956 505.500) rotate(-3.700)\" textLength=\"302\" lengthAdjust=\"spacingAndGlyphs\">A 3D Anime Cricket Game</text></svg>\n<ul><li style=\"left:810px;width:102px\"><button data-a=\"solo?\"><svg viewBox=\"814 562 90 36\" aria-hidden=\"true\"><g fill=\"#fff\">" .. __S(G.ICON.bat) .. "</g><text x=\"857\" y=\"590.300\" textLength=\"45\" lengthAdjust=\"spacingAndGlyphs\">Play</text></svg><span>Play</span></button></li><li style=\"left:984px;width:108px\"><button data-a=\"train\"><svg viewBox=\"988 562 96 36\" aria-hidden=\"true\"><g fill=\"#fff\">" .. __S(G.ICON.chart) .. "</g><text x=\"1031\" y=\"590.300\" textLength=\"51\" lengthAdjust=\"spacingAndGlyphs\">Train</text></svg><span>Train</span></button></li><li style=\"left:1163px;width:144px\"><button data-a=\"duo?\"><svg viewBox=\"1167 562 132 36\" aria-hidden=\"true\"><g fill=\"#fff\">" .. __S(G.ICON.cup) .. "</g><text x=\"1211\" y=\"590.300\" textLength=\"87\" lengthAdjust=\"spacingAndGlyphs\">Compete</text></svg><span>Compete, two players</span></button></li></ul><i class=\"f-bar\" style=\"left:945.200px\"></i><i class=\"f-bar\" style=\"left:1124.200px\"></i>\n<button class=\"f-go\" data-a=\"go\"><svg viewBox=\"736 618 642 144\" aria-hidden=\"true\"><g class=\"f-sparks\">" .. __S(__CM(G.SPARKS:map(function(_, p)
return ("<g><path d=\"" .. __S(p) .. "\" transform=\"translate(1.300 2)\" fill=\"#151b4b\"/><path d=\"" .. __S(p) .. "\" fill=\"#fccb2c\" stroke=\"#1a1f4e\" stroke-width=\"1.300\" stroke-linejoin=\"round\"/></g>")
end), "join", "")) .. "</g><g class=\"f-plate\"><path d=\"" .. __S(G.PLATE) .. "\" transform=\"translate(3.500 6.500)\" fill=\"#11173f\"/><path d=\"" .. __S(G.PLATE) .. "\" fill=\"#fef5e2\"/><path d=\"M853.500 680q0-3.600 3.600-2.200L885.500 693.400q3.200 2 0 4L857.500 714.200q-3.800 1.800-3.900-2z\" fill=\"#0f1a50\"/><text x=\"900\" y=\"712.500\" textLength=\"362\" lengthAdjust=\"spacingAndGlyphs\">" .. __S(how) .. "</text></g></svg><span>" .. __S(__CM(how, "replace", __RE("<[^>]*>", "g"), "")) .. "</span></button></div>\n<div class=\"f-top\"><button data-a=\"help\"><svg viewBox=\"1632 16 62 62\" aria-hidden=\"true\"><path d=\"" .. __S(G.CARD(nil, 1637.5)) .. "\" transform=\"translate(1.500 5)\" fill=\"#141a44\" opacity=\".75\"/><path d=\"" .. __S(G.CARD(nil, 1637.5)) .. "\" fill=\"#fef5e2\"/><path d=\"" .. __S(G.gear) .. "\" fill=\"none\" stroke=\"#10205a\" stroke-width=\"2.300\" stroke-linejoin=\"round\"/><circle cx=\"1663.200\" cy=\"45.400\" r=\"2.800\" fill=\"#e4691c\" stroke=\"#5a2418\" stroke-width=\"1.500\"/></svg><span>Controls</span></button><button data-a=\"power\"><svg viewBox=\"1704 16 62 62\" aria-hidden=\"true\"><path d=\"" .. __S(G.CARD(nil, 1709.5)) .. "\" transform=\"translate(1.500 5)\" fill=\"#141a44\" opacity=\".75\"/><path d=\"" .. __S(G.CARD(nil, 1709.5)) .. "\" fill=\"#fef5e2\"/><path d=\"M1727.200 38.200a10.400 10.400 0 1 0 12 0\" fill=\"none\" stroke=\"#f1430f\" stroke-width=\"3.500\" stroke-linecap=\"round\"/><path d=\"M1733.200 34.200v8.600\" stroke=\"#cf3a14\" stroke-width=\"3.500\" stroke-linecap=\"round\"/></svg><span>Exit</span></button></div><p class=\"f-ver\">v" .. __S(version) .. "</p><p class=\"f-bye\" role=\"status\" hidden>You can close this tab now.</p></section>")
end end
F[2905] = function(c) return function(_)
return ("<div class=\"bar\"><span class=\"chip\"><button data-k=\"KeyK\"><kbd>K</kbd>Controls</button></span><span class=\"chip\"><button data-k=\"KeyG\" aria-label=\"Graphics " .. __S(G.GFX[G.opt.gfx]) .. ", change\"><kbd>G</kbd>" .. __S(G.GFX[G.opt.gfx]) .. " detail</button><button data-k=\"KeyV\" aria-label=\"Camera " .. __S(G.CAMS[G.opt.cam]) .. ", change\"><kbd>V</kbd>" .. __S(G.CAMS[G.opt.cam]) .. "</button><button data-k=\"KeyN\" aria-label=\"" .. __S((if __T(G.opt.night) then "Night" else "Day")) .. ", change\"><kbd>N</kbd>" .. __S((if __T(G.opt.night) then G.SUN2 else G.MOON)) .. "</button><button data-k=\"KeyM\" aria-label=\"Sound " .. __S((if __T(G.opt.mute) then "off" else "on")) .. ", change\"><kbd>M</kbd>" .. __S(G.SND(nil, (not __T(G.opt.mute)))) .. "</button></span></div>")
end end
F[2875] = function(c) return function(_, duo)
return ("<div class=\"versus\">" .. __S(G.club(nil, 0, (if __T(duo) then "Player 1" else "You"))) .. "<em>vs</em>" .. __S(G.club(nil, 1, (if __T(duo) then "Player 2" else "Computer"))) .. "</div><button class=\"opt pick\" data-a=\"star\"><b>Opens the batting</b><span><i data-d=\"-1\">‹</i><em>" .. __S(G.CLUBS[G.opt.clubs[0]].players[G.opt.star]) .. "</em><i data-d=\"1\">›</i></span></button>")
end end
F[2881] = function(c) return function(_, duo)
return (__S((__S((__S((__S(G.groundRow(nil)) .. "<div class=\"pair\">")) .. __S(G.pickRow(nil, "overs", __A({[0]=__A({[0]=2, "2 overs"}, 2), __A({[0]=5, "5 overs"}, 2), __A({[0]=10, "10 overs"}, 2)}, 3))))) .. __S(G.pickRow(nil, "first", (if __T(duo) then __A({[0]=__A({[0]="bat", (__S(G.nameOf(nil, 0)) .. " bat first")}, 2), __A({[0]="bowl", (__S(G.nameOf(nil, 1)) .. " bat first")}, 2)}, 2) else __A({[0]=__A({[0]="bat", "Bat first"}, 2), __A({[0]="bowl", "Bowl first"}, 2)}, 2)))))) .. "</div>")
end end
F[2870] = function(c) return function(_, id, t, s)
if s == nil then
s = ""
end
return ("<li><button class=\"opt\" data-a=\"" .. __S(id) .. "\"><span><b>" .. __S(t) .. "</b>" .. __S((if __T(s) then ("<small>" .. __S(s) .. "</small>") else "")) .. "</span></button></li>")
end end
F[2873] = function(c) return function(_)
return ("<ul class=\"list\" style=\"margin-top:12px\">" .. __S(G.card(nil, "back", "Back")) .. "</ul>")
end end
F[2879] = function(c) return function(_)
return G.pickRow(nil, "ground", G.GROUNDS:map(function(_, g, i)
return __A({[0]=i, g.name}, 2)
end))
end end
F[2909] = function(c) return function(self)
local id = G.TABS[G.tab][0]
local b = G.binds[id]
local isPad = (id == "pad")
local n = (if __T(isPad) then G.padName else G.keyName)
local btn = function(_, a, t, c_)
if c_ == nil then
c_ = ""
end
return ("<button class=\"opt " .. __S(c_) .. "\" data-a=\"" .. __S(a) .. "\"><b>" .. __S(t) .. "</b></button>")
end
local two = (((id == "p1")) or ((id == "p2")))
local pick3 = function(_, a, t, v)
return ("<button class=\"opt pick\" data-a=\"" .. __S(a) .. "\"><b>" .. __S(t) .. "</b><span><i data-d=\"-1\">‹</i><em>" .. __S(v) .. "</em><i data-d=\"1\">›</i></span></button>")
end
local L0 = (G.opt.touch.side == "left")
local k = (G.scaleT(nil) * 0.44)
local px2 = (if __T(L0) then 76 else 24)
local mini = ("<div class=\"mini\" aria-hidden=\"true\"><u style=\"left:" .. __S((100 - px2)) .. "%\"></u>" .. __S(__CM(__CM(G.TB, "slice", 0, 4):map(function(_, _p0, i)
local a = _p0[0]
local x = _p0[1]
local y = _p0[2]
return ("<s class=\"" .. __S(a) .. "\" style=\"left:calc(" .. __S(px2) .. "% + " .. __S(((x * k) * (if __T(L0) then 1 else (-1)))) .. "px);top:calc(50% + " .. __S(((y + 14) * k)) .. "px);width:" .. __S(((if ((i == 3)) then 96 else 78) * k)) .. "px;height:" .. __S(((if ((i == 3)) then 96 else 78) * k)) .. "px;font-size:" .. __S(((if ((i == 3)) then 23 else 19) * k)) .. "px\">" .. __S(G.LABEL.bat[a]) .. "</s>")
end), "join", "")) .. "</div>")
local hint = (if ((id == "touch")) then "Choose your stick side and button size" else (if __T(G.wait) then (if __T(isPad) then "Press a button. Esc cancels." else "Press a key. Esc cancels.") else (if ((G.input == "keys")) then "<span>Tab</span> Change tab <span>Enter</span> Rebind" else "Tap a control to change it")))
local body = (if ((id == "touch")) then ("<div class=\"picks\">" .. __S(pick3(nil, "side", "Stick side", (if __T(L0) then "Left" else "Right"))) .. __S(pick3(nil, "bsize", "Button size", __A({[0]="Small", "Regular", "Large"}, 3)[G.opt.touch.size])) .. "</div>" .. __S(mini) .. "<p class=\"hint sm\">Works with a mouse too: drag on the stick side to aim, then click a shot. To bowl, hold the button and let go in the green.</p>") else ("<div class=\"grid\">" .. __S(__CM((if __T(isPad) then __CM(G.ROWS, "slice", 0, 6) else G.ROWS):map(function(_, _p0)
local k2 = _p0[0]
local t = _p0[1]
return ("<button class=\"opt bind " .. __S((if ((G.wait == k2)) then "wait" else "")) .. "\" data-a=\"b:" .. __S(k2) .. "\"><span>" .. __S(t) .. "</span><kbd>" .. __S((if ((G.wait == k2)) then "..." else n(nil, b[k2]))) .. "</kbd></button>")
end), "join", "")) .. "</div>" .. __S((if __T(isPad) then ("<p class=\"hint\">Aim with the left stick or D-pad</p><p class=\"fixed\"><span>" .. __S(n(nil, b.cam)) .. "</span>Camera<span>" .. __S(n(nil, b.skip)) .. "</span>Skip</p>") else ""))))
do
return ("<section class=\"sheet wide\"><header><h1>Controls</h1><p class=\"hand\">Saved on this device</p></header><div class=\"tabs\" role=\"tablist\">" .. __S(__CM(G.TABS:map(function(_, t, i)
return ("<button role=\"tab\" aria-selected=\"" .. __S((i == G.tab)) .. "\" data-tab=\"" .. __S(i) .. "\">" .. __S(t[1]) .. "</button>")
end), "join", "")) .. "</div><p class=\"hint\" role=\"status\">" .. __S(hint) .. "</p>" .. __S(body) .. "<div class=\"foot\">" .. __S((if ((id == "solo")) then btn(nil, "scheme", (if ((G.binds.solo.u == "KeyW")) then "Use arrows" else "Use WASD")) else "")) .. __S(btn(nil, (if __T(two) then "reset2" else "reset"), (if __T(two) then "Reset both" else "Reset"))) .. __S(btn(nil, "back", "Done", "done")) .. "</div></section>")
end
end end
F[2877] = function(c) return function(_)
return ("<div class=\"versus cards\">" .. __S(__CM(G.sim.inns:map(function(_, n)
return ("<div class=\"club\" style=\"--c:" .. __S(G.TEAMS[n.team].css) .. "\">" .. __S(G.TEAMS[n.team].crest) .. "<b>" .. __S(G.flip(nil, n.runs)) .. "<u>/</u>" .. __S(G.flip(nil, n.wkts)) .. "</b></div>")
end), "join", "<em>vs</em>")) .. "</div>")
end end
F[2883] = function(c) return function(_, n)
return ("<table><tr><th>" .. __S(G.made(nil, n)) .. " <small>(" .. __S(G.overs(nil, n.balls)) .. ")</small><th>Runs<th>Balls<th>4s<th>6s</tr>" .. __S(__CM(__CM(n.cards:filter(function(_, c_)
return (if __T(c_.b) then c_.b else c_.out)
end):sort(function(_, a, b)
return (b.r - a.r)
end), "slice", 0, 3):map(function(_, c_)
return ("<tr><td>" .. __S(c_.name) .. __S((if __T(c_.out) then "" else "*")) .. "<td>" .. __S(c_.r) .. "<td>" .. __S(c_.b) .. "<td>" .. __S(c_.f) .. "<td>" .. __S(c_.x) .. "</tr>")
end), "join", "")) .. __S(__CM(__CM(n.bowlers:filter(function(_, b)
return b.balls
end):sort(function(_, a, b)
local _1 = (b.w - a.w)
return (if __T(_1) then _1 else (a.runs - b.runs))
end), "slice", 0, 1):map(function(_, b)
return ("<tr><td colspan=\"5\">Best bowler: " .. __S(b.name) .. " " .. __S(b.w) .. "-" .. __S(b.runs) .. "</tr>")
end), "join", "")) .. "</table>")
end end
F[1947] = function(c) return function(_, d)
return __NEW(G.Sim, {level = 0, humans = __A({[0]=true, false}, 2), net = "bowl", first = 1, drill = __ASSIGN({}, {safe = true}, d)})
end end
F[1946] = function(c) return function(_, d)
return __NEW(G.Sim, {level = 0, humans = __A({[0]=true, false}, 2), net = "bat", first = 0, drill = __ASSIGN({}, {easy = true, safe = true, kind = "standard", curl = 0, mark = {x = 4.4, z = (-0.22)}}, d)})
end end
F[1948] = function(c) return function(_, ev, f)
return ev:some(function(_, e)
local _1 = (e.type == "hit")
return (if _1 then f(nil, e) else _1)
end)
end end
F[2510] = function(c) return function(self, f0, f1, len, vol, type_, at2)
if type_ == nil then
type_ = "sine"
end
if at2 == nil then
at2 = 0
end
if not __T(G.ac) then
do return end
end
local o = G.ac:createOscillator()
local g = G.ac:createGain()
local t = (G.now(nil) + at2)
o.type = type_
o.frequency:setValueAtTime(f0, t)
o.frequency:exponentialRampToValueAtTime(f1, (t + len))
g.gain:setValueAtTime(0.0001, t)
g.gain:exponentialRampToValueAtTime(vol, (t + 0.006))
g.gain:exponentialRampToValueAtTime(0.0001, (t + len))
o:connect(g):connect(G.out)
o:start(t)
o:stop(((t + len) + 0.02))
end end
F[2511] = function(c) return function(self, freq, len, vol, q)
if q == nil then
q = 1
end
if not __T(G.ac) then
do return end
end
local s = G.ac:createBufferSource()
local f = G.ac:createBiquadFilter()
local g = G.ac:createGain()
local t = G.now(nil)
s.buffer = G.noise(nil, len)
f.type = "bandpass"
f.frequency.value = freq
f.Q.value = q
g.gain:setValueAtTime(vol, t)
g.gain:exponentialRampToValueAtTime(0.0001, (t + len))
s:connect(f):connect(g):connect(G.out)
s:start()
end end
F[2512] = function(c) return function(self, v, len)
if not __T(G.ac) then
do return end
end
local g = G.crowd.gain
local t = G.now(nil)
g:cancelScheduledValues(t)
g:setTargetAtTime(v, t, 0.08)
g:setTargetAtTime(0.035, (t + len), 0.8)
end end
F[2513] = function(c) return function(_, len, at2)
if at2 == nil then
at2 = 0
end
G.tone(nil, 2350, 2300, len, 0.12, "square", at2)
G.tone(nil, 2420, 2380, len, 0.08, "sine", at2)
end end
F[210] = function(c) return function(self, array)
do
local i = (__L(array) - 1)
local _1 = false
while true do
if _1 then
i -= 1
end
_1 = true
if not ((i >= 0)) then break end
if ((array[i] >= 65535)) then
do
return true
end
end
end
end
do
return false
end
end end
F[2042] = function(c) return function(_, v)
return math.max((-1), math.min(1, v))
end end
F[2041] = function(c) return function(_, v)
v = G.clamp01(nil, v)
do
return ((v * v) * (3 - (2 * v)))
end
end end
F[2043] = function(c) return function(_, a, b, t)
return (a + ((b - a) * t))
end end
F[1030] = function(c) return function(self, points)
local l = __L(points)
if (((l > 2)) and __T(points[(l - 1)]:equals(points[0]))) then
points:pop()
end
end end
F[1031] = function(c) return function(self, vertices, contour)
do
local i = 0
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < __L(contour))) then break end
vertices:push(contour[i].x)
vertices:push(contour[i].y)
end
end
end end
F[2572] = function(c) return function(_, v, a, b)
if a == nil then
a = 0
end
if b == nil then
b = 1
end
return math.min(b, math.max(a, v))
end end
F[2574] = function(c) return function(_, a, b, k)
return G.hexLin(nil, a):map(function(_, v, i)
return G.mix3(nil, v, G.hexLin(nil, b)[i], k)
end)
end end
F[1779] = function(c) return function(self, attributes)
local TypedArray
local itemSize
local normalized
local gpuType = (-1)
local arrayLength = 0
do
for i = 0, math.ceil(__L(attributes)) - 1 do
local attribute = attributes[i]
do
local _2 = TypedArray
local _1 = 0
if ((_2 == nil)) then
TypedArray = __CTOR(attribute.array)
end
end
if ((TypedArray ~= __CTOR(attribute.array))) then
W.console:error("THREE.BufferGeometryUtils: .mergeAttributes() failed. BufferAttribute.array must be of consistent array types across matching attributes.")
do
return nil
end
end
do
local _4 = itemSize
local _3 = 0
if ((_4 == nil)) then
itemSize = attribute.itemSize
end
end
if ((itemSize ~= attribute.itemSize)) then
W.console:error("THREE.BufferGeometryUtils: .mergeAttributes() failed. BufferAttribute.itemSize must be consistent across matching attributes.")
do
return nil
end
end
do
local _6 = normalized
local _5 = 0
if ((_6 == nil)) then
normalized = attribute.normalized
end
end
if ((normalized ~= attribute.normalized)) then
W.console:error("THREE.BufferGeometryUtils: .mergeAttributes() failed. BufferAttribute.normalized must be consistent across matching attributes.")
do
return nil
end
end
if ((gpuType == (-1))) then
gpuType = attribute.gpuType
end
if ((gpuType ~= attribute.gpuType)) then
W.console:error("THREE.BufferGeometryUtils: .mergeAttributes() failed. BufferAttribute.gpuType must be consistent across matching attributes.")
do
return nil
end
end
arrayLength += (attribute.count * itemSize)
end
end
local array = __NEW(TypedArray, arrayLength)
local result = __NEW(G.BufferAttribute, array, itemSize, normalized)
local offset = 0
do
for i = 0, math.ceil(__L(attributes)) - 1 do
local attribute = attributes[i]
do
if __T(__PROP(attribute, "isInterleavedBufferAttribute")) then
local tupleOffset = (offset / itemSize)
do
local j = 0
local l = attribute.count
local _7 = false
while true do
if _7 then
j += 1
end
_7 = true
if not ((j < l)) then break end
do
local c_ = 0
local _8 = false
while true do
if _8 then
c_ += 1
end
_8 = true
if not ((c_ < itemSize)) then break end
local value = attribute:getComponent(j, c_)
result:setComponent((j + tupleOffset), c_, value)
end
end
end
end
else
array:set(attribute.array, offset)
end
end
offset += (attribute.count * itemSize)
end
end
do
local _10 = gpuType
local _9 = 0
if ((_10 ~= nil)) then
result.gpuType = gpuType
end
end
do
return result
end
end end
F[1741] = function(c) return function(_, hex, n, dof)
return ("#" .. __S(__CM(G.want(nil, hex, n, dof):map(function(_, v)
return __CM(__CM(__ROUND((255 * math.min(1, (if ((v <= 0.0031308)) then (v * 12.92) else ((1.055 * (v ^ (1 / 2.4))) - 0.055))))), "toString", 16), "padStart", 2, "0")
end), "join", "")))
end end
F[2695] = function(c) return function(_, x)
return G.rough(nil, __A({[0]=__A({[0]=40.6, 31.6, 0}, 3), __A({[0]=40.6, 58.6, 1}, 3), __A({[0]=10.2, 58.6, 2}, 3), __A({[0]=10.2, 31.6, 3}, 3)}, 4):flatMap(function(_, _p0)
local a = _p0[0]
local b = _p0[1]
local q = _p0[2]
return __A({[0]=0, 1, 2, 3, 4}, 5):map(function(_, i)
local v = ((((q - 1) + (i / 4)) * math.pi) / 2)
do
return __A({[0]=((x + a) + (math.cos(v) * 9.6)), (b + (math.sin(v) * 9.4))}, 2)
end
end)
end), {step = 9, amp = 0.45, seed = __TRUNC(x)})
end end
F[2874] = function(c) return function(_, i, who)
local q = G.CLUBS[G.opt.clubs[i]]
do
return ("<button class=\"opt pick club\" data-a=\"club" .. __S(i) .. "\" style=\"--c:" .. __S(q.css) .. "\"><small>" .. __S(who) .. "</small>" .. __S(q.crest) .. "<b>" .. __S(q.name) .. "</b><span><i data-d=\"-1\">‹</i><i data-d=\"1\">›</i></span></button>")
end
end end
F[2871] = function(c) return function(_, name, list)
return ("<div class=\"row\">" .. __S(__CM(list:map(function(_, _p0)
local v = _p0[0]
local t = _p0[1]
return ("<button class=\"opt " .. __S((if ((G.opt[name] == v)) then "on" else "")) .. "\" data-s=\"" .. __S(name) .. ":" .. __S(v) .. "\" aria-pressed=\"" .. __S((G.opt[name] == v)) .. "\"><b>" .. __S(t) .. "</b></button>")
end), "join", "")) .. "</div>")
end end
F[2876] = function(c) return function(_, i)
return G.CLUBS[G.opt.clubs[i]].name
end end
F[2882] = function(c) return function(_, n)
return (__S(G.TEAMS[n.team].name) .. " " .. __S(n.runs) .. " for " .. __S(n.wkts))
end end
F[2582] = function(c) return function(_, x)
return G.along(nil, G.EDGE2, x)
end end
F[2584] = function(c) return function(_, x, y)
local e = G.edge(nil, x)
local k = ((y - e) / (G.PH - e))
do
return (1 / G.mix3(nil, (1 / G.far(nil, x)), (1 / 2.7), k))
end
end end
F[993] = function(c) return function(self, data, holeIndices, dim)
if dim == nil then
dim = 2
end
local hasHoles = (if __T(holeIndices) then __L(holeIndices) else holeIndices)
local outerLen = (if __T(hasHoles) then (holeIndices[0] * dim) else __L(data))
local outerNode = G.linkedList(nil, data, 0, outerLen, dim, true)
local triangles = __A({}, 0)
if (not __T(outerNode) or ((outerNode.next == outerNode.prev))) then
do
return triangles
end
end
local minX
local minY
local invSize
if __T(hasHoles) then
outerNode = G.eliminateHoles(nil, data, holeIndices, outerNode, dim)
end
do
if ((__L(data) > (80 * dim))) then
minX = math.huge
minY = math.huge
local maxX = (-math.huge)
local maxY = (-math.huge)
do
local i = dim
local _1 = false
while true do
if _1 then
i += dim
end
_1 = true
if not ((i < outerLen)) then break end
local x = data[i]
local y = data[(i + 1)]
if ((x < minX)) then
minX = x
end
if ((y < minY)) then
minY = y
end
if ((x > maxX)) then
maxX = x
end
if ((y > maxY)) then
maxY = y
end
end
end
invSize = math.max((maxX - minX), (maxY - minY))
invSize = (if ((invSize ~= 0)) then (32767 / invSize) else 0)
end
end
G.earcutLinked(nil, outerNode, triangles, dim, minX, minY, invSize, 0)
do
return triangles
end
end end
F[2692] = function(c) return function(_, P3, _p1)
if _p1 == nil then
_p1 = {}
end
local st = _p1.step
if st == nil then
st = 13
end
local amp = _p1.amp
if amp == nil then
amp = 1.1
end
local s = _p1.seed
if s == nil then
s = 3
end
local r = function(_)
s = math.fmod((s * 16807), 2147483647)
return (s / 2147483647)
end
local o = __A({}, 0)
P3:forEach(function(_, a, i)
local b = P3[math.fmod((i + 1), __L(P3))]
local l = __HYPOT((b[0] - a[0]), (b[1] - a[1]))
local n = math.max(1, __ROUND((l / st)))
do
for k = 0, math.ceil(n) - 1 do
local t = (k / n)
local j = (if __T(k) then (((r(nil) - 0.5) * 2) * amp) else 0)
o:push(__CM(__A({[0]=__CM(((a[0] + ((b[0] - a[0]) * t)) - (((b[1] - a[1]) / l) * j)), "toFixed", 1), __CM(((a[1] + ((b[1] - a[1]) * t)) + (((b[0] - a[0]) / l) * j)), "toFixed", 1)}, 2), "join", " "))
end
end
end)
do
return (__S(("M" .. __S(__CM(o, "join", "L")))) .. "z")
end
end end
F[914] = function(c) return function(self, t, p0, p1, p2)
do
return ((G.QuadraticBezierP0(nil, t, p0) + G.QuadraticBezierP1(nil, t, p1)) + G.QuadraticBezierP2(nil, t, p2))
end
end end
F[2578] = function(c) return function(_, T, x)
local i = 0
while (((i < (__L(T) - 2))) and ((x > T[(i + 1)][0]))) do
i += 1
end
local a = T[i]
local b = T[(i + 1)]
do
return (a[1] + (((b[1] - a[1]) * (x - a[0])) / (b[0] - a[0])))
end
end end
F[2583] = function(c) return function(_, x)
return G.along(nil, G.FAR3, x)
end end
F[994] = function(c) return function(self, data, start2, end_, dim, clockwise)
local last2
do
if ((clockwise == (G.signedArea(nil, data, start2, end_, dim) > 0))) then
do
local i = start2
local _1 = false
while true do
if _1 then
i += dim
end
_1 = true
if not ((i < end_)) then break end
last2 = G.insertNode(nil, __TRUNC((i / dim)), data[i], data[(i + 1)], last2)
end
end
else
do
local i = (end_ - dim)
local _2 = false
while true do
if _2 then
i -= dim
end
_2 = true
if not ((i >= start2)) then break end
last2 = G.insertNode(nil, __TRUNC((i / dim)), data[i], data[(i + 1)], last2)
end
end
end
end
if (__T(last2) and __T(G.equals(nil, last2, last2.next))) then
G.removeNode(nil, last2)
last2 = last2.next
end
do
return last2
end
end end
F[1001] = function(c) return function(self, data, holeIndices, outerNode, dim)
local queue = __A({}, 0)
do
local i = 0
local len = __L(holeIndices)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < len)) then break end
local start2 = (holeIndices[i] * dim)
local end_ = (if ((i < (len - 1))) then (holeIndices[(i + 1)] * dim) else __L(data))
local list = G.linkedList(nil, data, start2, end_, dim, false)
if ((list == list.next)) then
list.steiner = true
end
queue:push(G.getLeftmost(nil, list))
end
end
queue:sort(G.compareXYSlope)
for i = 0, math.ceil(__L(queue)) - 1 do
outerNode = G.eliminateHole(nil, queue[i], outerNode)
end
do
return outerNode
end
end end
F[996] = function(c) return function(self, ear, triangles, dim, minX, minY, invSize, pass)
if not __T(ear) then
do return end
end
if (not __T(pass) and __T(invSize)) then
G.indexCurve(nil, ear, minX, minY, invSize)
end
local stop = ear
while ((ear.prev ~= ear.next)) do
local prev = ear.prev
local next = ear.next
if __T((if __T(invSize) then G.isEarHashed(nil, ear, minX, minY, invSize) else G.isEar(nil, ear))) then
triangles:push(prev.i, ear.i, next.i)
G.removeNode(nil, ear)
ear = next.next
stop = next.next
do continue end
end
ear = next
if ((ear == stop)) then
if not __T(pass) then
G.earcutLinked(nil, G.filterPoints(nil, ear), triangles, dim, minX, minY, invSize, 1)
else
if ((pass == 1)) then
ear = G.cureLocalIntersections(nil, G.filterPoints(nil, ear), triangles)
G.earcutLinked(nil, ear, triangles, dim, minX, minY, invSize, 2)
else
if ((pass == 2)) then
G.splitEarcut(nil, ear, triangles, dim, minX, minY, invSize)
end
end
end
do break end
end
end
end end
F[911] = function(c) return function(self, t, p)
local k = (1 - t)
do
return ((k * k) * p)
end
end end
F[912] = function(c) return function(self, t, p)
do
return (((2 * (1 - t)) * t) * p)
end
end end
F[913] = function(c) return function(self, t, p)
do
return ((t * t) * p)
end
end end
F[1025] = function(c) return function(self, data, start2, end_, dim)
local sum = 0
do
local i = start2
local j = (end_ - dim)
local _1 = false
while true do
if _1 then
i += dim
end
_1 = true
if not ((i < end_)) then break end
sum += ((data[j] - data[i]) * (data[(i + 1)] + data[(j + 1)]))
j = i
end
end
do
return sum
end
end end
F[1022] = function(c) return function(self, i, x, y, last2)
local p = G.createNode(nil, i, x, y)
if not __T(last2) then
p.prev = p
p.next = p
else
p.next = last2.next
p.prev = last2
last2.next.prev = p
last2.next = p
end
do
return p
end
end end
F[1014] = function(c) return function(self, p1, p2)
do
return (((p1.x == p2.x)) and ((p1.y == p2.y)))
end
end end
F[1023] = function(c) return function(self, p)
p.next.prev = p.prev
p.prev.next = p.next
if __T(p.prevZ) then
p.prevZ.nextZ = p.nextZ
end
if __T(p.nextZ) then
p.nextZ.prevZ = p.prevZ
end
end end
F[1009] = function(c) return function(self, start2)
local p = start2
local leftmost = start2
do
local _1 = false
while true do
if _1 then
if not ((p ~= start2)) then break end
end
_1 = true
if (((p.x < leftmost.x)) or (((p.x == leftmost.x)) and ((p.y < leftmost.y)))) then
leftmost = p
end
p = p.next
end
end
do
return leftmost
end
end end
F[1002] = function(c) return function(self, a, b)
local result = (a.x - b.x)
do
if ((result == 0)) then
result = (a.y - b.y)
do
if ((result == 0)) then
local aSlope = ((a.next.y - a.y) / (a.next.x - a.x))
local bSlope = ((b.next.y - b.y) / (b.next.x - b.x))
result = (aSlope - bSlope)
end
end
end
end
do
return result
end
end end
F[1003] = function(c) return function(self, hole, outerNode)
local bridge = G.findHoleBridge(nil, hole, outerNode)
if not __T(bridge) then
do
return outerNode
end
end
local bridgeReverse = G.splitPolygon(nil, bridge, hole)
G.filterPoints(nil, bridgeReverse, bridgeReverse.next)
do
return G.filterPoints(nil, bridge, bridge.next)
end
end end
F[1006] = function(c) return function(self, start2, minX, minY, invSize)
local p = start2
do
local _1 = false
while true do
if _1 then
if not ((p ~= start2)) then break end
end
_1 = true
if ((p.z == 0)) then
p.z = G.zOrder(nil, p.x, p.y, minX, minY, invSize)
end
p.prevZ = p.prev
p.nextZ = p.next
p = p.next
end
end
p.prevZ.nextZ = nil
p.prevZ = nil
G.sortLinked(nil, p)
end end
F[998] = function(c) return function(self, ear, minX, minY, invSize)
local a = ear.prev
local b = ear
local c_ = ear.next
if ((G.area(nil, a, b, c_) >= 0)) then
do
return false
end
end
local ax2 = a.x
local bx = b.x
local cx = c_.x
local ay = a.y
local by = b.y
local cy = c_.y
local x03 = math.min(ax2, bx, cx)
local y0 = math.min(ay, by, cy)
local x1 = math.max(ax2, bx, cx)
local y1 = math.max(ay, by, cy)
local minZ = G.zOrder(nil, x03, y0, minX, minY, invSize)
local maxZ = G.zOrder(nil, x1, y1, minX, minY, invSize)
local p = ear.prevZ
local n = ear.nextZ
while (((__T(p) and ((p.z >= minZ))) and __T(n)) and ((n.z <= maxZ))) do
if (((((((((p.x >= x03)) and ((p.x <= x1))) and ((p.y >= y0))) and ((p.y <= y1))) and ((p ~= a))) and ((p ~= c_))) and __T(G.pointInTriangleExceptFirst(nil, ax2, ay, bx, by, cx, cy, p.x, p.y))) and ((G.area(nil, p.prev, p, p.next) >= 0))) then
do
return false
end
end
p = p.prevZ
if (((((((((n.x >= x03)) and ((n.x <= x1))) and ((n.y >= y0))) and ((n.y <= y1))) and ((n ~= a))) and ((n ~= c_))) and __T(G.pointInTriangleExceptFirst(nil, ax2, ay, bx, by, cx, cy, n.x, n.y))) and ((G.area(nil, n.prev, n, n.next) >= 0))) then
do
return false
end
end
n = n.nextZ
end
while (__T(p) and ((p.z >= minZ))) do
if (((((((((p.x >= x03)) and ((p.x <= x1))) and ((p.y >= y0))) and ((p.y <= y1))) and ((p ~= a))) and ((p ~= c_))) and __T(G.pointInTriangleExceptFirst(nil, ax2, ay, bx, by, cx, cy, p.x, p.y))) and ((G.area(nil, p.prev, p, p.next) >= 0))) then
do
return false
end
end
p = p.prevZ
end
while (__T(n) and ((n.z <= maxZ))) do
if (((((((((n.x >= x03)) and ((n.x <= x1))) and ((n.y >= y0))) and ((n.y <= y1))) and ((n ~= a))) and ((n ~= c_))) and __T(G.pointInTriangleExceptFirst(nil, ax2, ay, bx, by, cx, cy, n.x, n.y))) and ((G.area(nil, n.prev, n, n.next) >= 0))) then
do
return false
end
end
n = n.nextZ
end
do
return true
end
end end
return {}
