--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
G.dyed = function(_, g, c_, gl)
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
end
G.inkOf = function(_, g)
return __NEW(G.Mesh, g, G.ink)
end
G.add = function(_, p, g, m, x, y, z, cast, recv)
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
end
G.rnd3 = function(_)
G.seed3 = math.fmod((G.seed3 * 16807), 2147483647)
do
return (G.seed3 / 2147483647)
end
end
G.toon = function(_, color, o)
if o == nil then
o = {}
end
return __NEW(G.MeshToonMaterial, __ASSIGN({}, {color = color, gradientMap = G.grad}, o))
end
G.canvas = function(_, w, h, draw, rep)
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
end
G.box2 = function(_, w, h, d)
return __NEW(G.BoxGeometry, w, h, d)
end
G.season = function(self, i)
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
end
G.rimLight = function(_, v, c_)
G.look.uRim.value = v
G.look.uRimC.value:set(c_.r, c_.g, c_.b)
end
G.paintBoard = function(self, c_, _p1)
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
end
G.btnAt = function(_, x, y)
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
end
G.choose = function(self, s)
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
end
G.SRGBToLinear = function(self, c_)
do
return (if ((c_ < 0.04045)) then (c_ * 0.0773993808) else (((c_ * 0.9478672986) + 0.0521327014) ^ 2.4))
end
end
G.LinearToSRGB = function(self, c_)
do
return (if ((c_ < 0.0031308)) then (c_ * 12.92) else ((1.055 * (c_ ^ 0.41666)) - 0.055))
end
end
G.warnOnce = function(self, message)
if ((G._cache[message] ~= nil)) then
do return end
end
__SET(G._cache, message, true)
W.console:warn(message)
end
G.frontPage = function(_, logo, how, version)
return ("<section class=\"front\" aria-label=\"Title screen\"><div class=\"f-mid\"><i class=\"f-dusk\"></i><h1><img src=\"" .. __S(logo) .. "\" alt=\"Cric Master\" width=\"870\" height=\"440\" draggable=\"false\"></h1>\n<svg class=\"f-art\" viewBox=\"0 0 1785 881\" aria-hidden=\"true\"><path d=\"" .. __S(G.TAG) .. "\" transform=\"translate(1.500 4.500)\" fill=\"#131a4c\" opacity=\".6\"/><path d=\"" .. __S(G.TAG) .. "\" fill=\"#fdf4e1\"/><text class=\"f-hand\" transform=\"translate(956 505.500) rotate(-3.700)\" textLength=\"302\" lengthAdjust=\"spacingAndGlyphs\">A 3D Anime Cricket Game</text></svg>\n<ul><li style=\"left:810px;width:102px\"><button data-a=\"solo?\"><svg viewBox=\"814 562 90 36\" aria-hidden=\"true\"><g fill=\"#fff\">" .. __S(G.ICON.bat) .. "</g><text x=\"857\" y=\"590.300\" textLength=\"45\" lengthAdjust=\"spacingAndGlyphs\">Play</text></svg><span>Play</span></button></li><li style=\"left:984px;width:108px\"><button data-a=\"train\"><svg viewBox=\"988 562 96 36\" aria-hidden=\"true\"><g fill=\"#fff\">" .. __S(G.ICON.chart) .. "</g><text x=\"1031\" y=\"590.300\" textLength=\"51\" lengthAdjust=\"spacingAndGlyphs\">Train</text></svg><span>Train</span></button></li><li style=\"left:1163px;width:144px\"><button data-a=\"duo?\"><svg viewBox=\"1167 562 132 36\" aria-hidden=\"true\"><g fill=\"#fff\">" .. __S(G.ICON.cup) .. "</g><text x=\"1211\" y=\"590.300\" textLength=\"87\" lengthAdjust=\"spacingAndGlyphs\">Compete</text></svg><span>Compete, two players</span></button></li></ul><i class=\"f-bar\" style=\"left:945.200px\"></i><i class=\"f-bar\" style=\"left:1124.200px\"></i>\n<button class=\"f-go\" data-a=\"go\"><svg viewBox=\"736 618 642 144\" aria-hidden=\"true\"><g class=\"f-sparks\">" .. __S(__CM(G.SPARKS:map(function(_, p)
return ("<g><path d=\"" .. __S(p) .. "\" transform=\"translate(1.300 2)\" fill=\"#151b4b\"/><path d=\"" .. __S(p) .. "\" fill=\"#fccb2c\" stroke=\"#1a1f4e\" stroke-width=\"1.300\" stroke-linejoin=\"round\"/></g>")
end), "join", "")) .. "</g><g class=\"f-plate\"><path d=\"" .. __S(G.PLATE) .. "\" transform=\"translate(3.500 6.500)\" fill=\"#11173f\"/><path d=\"" .. __S(G.PLATE) .. "\" fill=\"#fef5e2\"/><path d=\"M853.500 680q0-3.600 3.600-2.200L885.500 693.400q3.200 2 0 4L857.500 714.200q-3.800 1.800-3.900-2z\" fill=\"#0f1a50\"/><text x=\"900\" y=\"712.500\" textLength=\"362\" lengthAdjust=\"spacingAndGlyphs\">" .. __S(how) .. "</text></g></svg><span>" .. __S(__CM(how, "replace", __RE("<[^>]*>", "g"), "")) .. "</span></button></div>\n<div class=\"f-top\"><button data-a=\"help\"><svg viewBox=\"1632 16 62 62\" aria-hidden=\"true\"><path d=\"" .. __S(G.CARD(nil, 1637.5)) .. "\" transform=\"translate(1.500 5)\" fill=\"#141a44\" opacity=\".75\"/><path d=\"" .. __S(G.CARD(nil, 1637.5)) .. "\" fill=\"#fef5e2\"/><path d=\"" .. __S(G.gear) .. "\" fill=\"none\" stroke=\"#10205a\" stroke-width=\"2.300\" stroke-linejoin=\"round\"/><circle cx=\"1663.200\" cy=\"45.400\" r=\"2.800\" fill=\"#e4691c\" stroke=\"#5a2418\" stroke-width=\"1.500\"/></svg><span>Controls</span></button><button data-a=\"power\"><svg viewBox=\"1704 16 62 62\" aria-hidden=\"true\"><path d=\"" .. __S(G.CARD(nil, 1709.5)) .. "\" transform=\"translate(1.500 5)\" fill=\"#141a44\" opacity=\".75\"/><path d=\"" .. __S(G.CARD(nil, 1709.5)) .. "\" fill=\"#fef5e2\"/><path d=\"M1727.200 38.200a10.400 10.400 0 1 0 12 0\" fill=\"none\" stroke=\"#f1430f\" stroke-width=\"3.500\" stroke-linecap=\"round\"/><path d=\"M1733.200 34.200v8.600\" stroke=\"#cf3a14\" stroke-width=\"3.500\" stroke-linecap=\"round\"/></svg><span>Exit</span></button></div><p class=\"f-ver\">v" .. __S(version) .. "</p><p class=\"f-bye\" role=\"status\" hidden>You can close this tab now.</p></section>")
end
G.bar = function(_)
return ("<div class=\"bar\"><span class=\"chip\"><button data-k=\"KeyK\"><kbd>K</kbd>Controls</button></span><span class=\"chip\"><button data-k=\"KeyG\" aria-label=\"Graphics " .. __S(G.GFX[G.opt.gfx]) .. ", change\"><kbd>G</kbd>" .. __S(G.GFX[G.opt.gfx]) .. " detail</button><button data-k=\"KeyV\" aria-label=\"Camera " .. __S(G.CAMS[G.opt.cam]) .. ", change\"><kbd>V</kbd>" .. __S(G.CAMS[G.opt.cam]) .. "</button><button data-k=\"KeyN\" aria-label=\"" .. __S((if __T(G.opt.night) then "Night" else "Day")) .. ", change\"><kbd>N</kbd>" .. __S((if __T(G.opt.night) then G.SUN2 else G.MOON)) .. "</button><button data-k=\"KeyM\" aria-label=\"Sound " .. __S((if __T(G.opt.mute) then "off" else "on")) .. ", change\"><kbd>M</kbd>" .. __S(G.SND(nil, (not __T(G.opt.mute)))) .. "</button></span></div>")
end
G.teams = function(_, duo)
return ("<div class=\"versus\">" .. __S(G.club(nil, 0, (if __T(duo) then "Player 1" else "You"))) .. "<em>vs</em>" .. __S(G.club(nil, 1, (if __T(duo) then "Player 2" else "Computer"))) .. "</div><button class=\"opt pick\" data-a=\"star\"><b>Opens the batting</b><span><i data-d=\"-1\">‹</i><em>" .. __S(G.CLUBS[G.opt.clubs[0]].players[G.opt.star]) .. "</em><i data-d=\"1\">›</i></span></button>")
end
G.rows = function(_, duo)
return (__S((__S((__S((__S(G.groundRow(nil)) .. "<div class=\"pair\">")) .. __S(G.pickRow(nil, "overs", __A({[0]=__A({[0]=2, "2 overs"}, 2), __A({[0]=5, "5 overs"}, 2), __A({[0]=10, "10 overs"}, 2)}, 3))))) .. __S(G.pickRow(nil, "first", (if __T(duo) then __A({[0]=__A({[0]="bat", (__S(G.nameOf(nil, 0)) .. " bat first")}, 2), __A({[0]="bowl", (__S(G.nameOf(nil, 1)) .. " bat first")}, 2)}, 2) else __A({[0]=__A({[0]="bat", "Bat first"}, 2), __A({[0]="bowl", "Bowl first"}, 2)}, 2)))))) .. "</div>")
end
G.card = function(_, id, t, s)
if s == nil then
s = ""
end
return ("<li><button class=\"opt\" data-a=\"" .. __S(id) .. "\"><span><b>" .. __S(t) .. "</b>" .. __S((if __T(s) then ("<small>" .. __S(s) .. "</small>") else "")) .. "</span></button></li>")
end
G.back = function(_)
return ("<ul class=\"list\" style=\"margin-top:12px\">" .. __S(G.card(nil, "back", "Back")) .. "</ul>")
end
G.groundRow = function(_)
return G.pickRow(nil, "ground", G.GROUNDS:map(function(_, g, i)
return __A({[0]=i, g.name}, 2)
end))
end
G.controls = function(self)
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
end
G.banner = function(_)
return ("<div class=\"versus cards\">" .. __S(__CM(G.sim.inns:map(function(_, n)
return ("<div class=\"club\" style=\"--c:" .. __S(G.TEAMS[n.team].css) .. "\">" .. __S(G.TEAMS[n.team].crest) .. "<b>" .. __S(G.flip(nil, n.runs)) .. "<u>/</u>" .. __S(G.flip(nil, n.wkts)) .. "</b></div>")
end), "join", "<em>vs</em>")) .. "</div>")
end
G.sheetOf = function(_, n)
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
end
G.bowl = function(_, d)
return __NEW(G.Sim, {level = 0, humans = __A({[0]=true, false}, 2), net = "bowl", first = 1, drill = __ASSIGN({}, {safe = true}, d)})
end
G.bat = function(_, d)
return __NEW(G.Sim, {level = 0, humans = __A({[0]=true, false}, 2), net = "bat", first = 0, drill = __ASSIGN({}, {easy = true, safe = true, kind = "standard", curl = 0, mark = {x = 4.4, z = (-0.22)}}, d)})
end
G.hit = function(_, ev, f)
return ev:some(function(_, e)
local _1 = (e.type == "hit")
return (if _1 then f(nil, e) else _1)
end)
end
G.tone = function(self, f0, f1, len, vol, type_, at2)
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
end
G.hiss = function(self, freq, len, vol, q)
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
end
G.cheer = function(self, v, len)
if not __T(G.ac) then
do return end
end
local g = G.crowd.gain
local t = G.now(nil)
g:cancelScheduledValues(t)
g:setTargetAtTime(v, t, 0.08)
g:setTargetAtTime(0.035, (t + len), 0.8)
end
G.whistle = function(_, len, at2)
if at2 == nil then
at2 = 0
end
G.tone(nil, 2350, 2300, len, 0.12, "square", at2)
G.tone(nil, 2420, 2380, len, 0.08, "sine", at2)
end
G.arrayNeedsUint32 = function(self, array)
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
end
G.clamp1 = function(_, v)
return math.max((-1), math.min(1, v))
end
G.E01 = function(_, v)
v = G.clamp01(nil, v)
do
return ((v * v) * (3 - (2 * v)))
end
end
G.mix2 = function(_, a, b, t)
return (a + ((b - a) * t))
end
G.removeDupEndPts = function(self, points)
local l = __L(points)
if (((l > 2)) and __T(points[(l - 1)]:equals(points[0]))) then
points:pop()
end
end
G.addContour = function(self, vertices, contour)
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
end
G.clamp3 = function(_, v, a, b)
if a == nil then
a = 0
end
if b == nil then
b = 1
end
return math.min(b, math.max(a, v))
end
G.mixHex = function(_, a, b, k)
return G.hexLin(nil, a):map(function(_, v, i)
return G.mix3(nil, v, G.hexLin(nil, b)[i], k)
end)
end
G.mergeAttributes = function(self, attributes)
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
end
G.paintHex = function(_, hex, n, dof)
return ("#" .. __S(__CM(G.want(nil, hex, n, dof):map(function(_, v)
return __CM(__CM(__ROUND((255 * math.min(1, (if ((v <= 0.0031308)) then (v * 12.92) else ((1.055 * (v ^ (1 / 2.4))) - 0.055))))), "toString", 16), "padStart", 2, "0")
end), "join", "")))
end
G.CARD = function(_, x)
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
end
G.club = function(_, i, who)
local q = G.CLUBS[G.opt.clubs[i]]
do
return ("<button class=\"opt pick club\" data-a=\"club" .. __S(i) .. "\" style=\"--c:" .. __S(q.css) .. "\"><small>" .. __S(who) .. "</small>" .. __S(q.crest) .. "<b>" .. __S(q.name) .. "</b><span><i data-d=\"-1\">‹</i><i data-d=\"1\">›</i></span></button>")
end
end
G.pickRow = function(_, name, list)
return ("<div class=\"row\">" .. __S(__CM(list:map(function(_, _p0)
local v = _p0[0]
local t = _p0[1]
return ("<button class=\"opt " .. __S((if ((G.opt[name] == v)) then "on" else "")) .. "\" data-s=\"" .. __S(name) .. ":" .. __S(v) .. "\" aria-pressed=\"" .. __S((G.opt[name] == v)) .. "\"><b>" .. __S(t) .. "</b></button>")
end), "join", "")) .. "</div>")
end
G.nameOf = function(_, i)
return G.CLUBS[G.opt.clubs[i]].name
end
G.made = function(_, n)
return (__S(G.TEAMS[n.team].name) .. " " .. __S(n.runs) .. " for " .. __S(n.wkts))
end
G.edge = function(_, x)
return G.along(nil, G.EDGE2, x)
end
G.depth = function(_, x, y)
local e = G.edge(nil, x)
local k = ((y - e) / (G.PH - e))
do
return (1 / G.mix3(nil, (1 / G.far(nil, x)), (1 / 2.7), k))
end
end
G.earcut = function(self, data, holeIndices, dim)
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
end
G.rough = function(_, P3, _p1)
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
end
G.QuadraticBezier = function(self, t, p0, p1, p2)
do
return ((G.QuadraticBezierP0(nil, t, p0) + G.QuadraticBezierP1(nil, t, p1)) + G.QuadraticBezierP2(nil, t, p2))
end
end
G.along = function(_, T, x)
local i = 0
while (((i < (__L(T) - 2))) and ((x > T[(i + 1)][0]))) do
i += 1
end
local a = T[i]
local b = T[(i + 1)]
do
return (a[1] + (((b[1] - a[1]) * (x - a[0])) / (b[0] - a[0])))
end
end
G.far = function(_, x)
return G.along(nil, G.FAR3, x)
end
G.linkedList = function(self, data, start2, end_, dim, clockwise)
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
end
G.eliminateHoles = function(self, data, holeIndices, outerNode, dim)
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
end
G.earcutLinked = function(self, ear, triangles, dim, minX, minY, invSize, pass)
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
end
G.QuadraticBezierP0 = function(self, t, p)
local k = (1 - t)
do
return ((k * k) * p)
end
end
G.QuadraticBezierP1 = function(self, t, p)
do
return (((2 * (1 - t)) * t) * p)
end
end
G.QuadraticBezierP2 = function(self, t, p)
do
return ((t * t) * p)
end
end
G.signedArea = function(self, data, start2, end_, dim)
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
end
G.insertNode = function(self, i, x, y, last2)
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
end
G.equals = function(self, p1, p2)
do
return (((p1.x == p2.x)) and ((p1.y == p2.y)))
end
end
G.removeNode = function(self, p)
p.next.prev = p.prev
p.prev.next = p.next
if __T(p.prevZ) then
p.prevZ.nextZ = p.nextZ
end
if __T(p.nextZ) then
p.nextZ.prevZ = p.prevZ
end
end
G.getLeftmost = function(self, start2)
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
end
G.compareXYSlope = function(self, a, b)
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
end
G.eliminateHole = function(self, hole, outerNode)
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
end
G.indexCurve = function(self, start2, minX, minY, invSize)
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
end
G.isEarHashed = function(self, ear, minX, minY, invSize)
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
end
G.isEar = function(self, ear)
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
local p = c_.next
while ((p ~= a)) do
if (((((((p.x >= x03)) and ((p.x <= x1))) and ((p.y >= y0))) and ((p.y <= y1))) and __T(G.pointInTriangleExceptFirst(nil, ax2, ay, bx, by, cx, cy, p.x, p.y))) and ((G.area(nil, p.prev, p, p.next) >= 0))) then
do
return false
end
end
p = p.next
end
do
return true
end
end
G.filterPoints = function(self, start2, end_)
if not __T(start2) then
do
return start2
end
end
if not __T(end_) then
end_ = start2
end
local p = start2
local again
do
local _1 = false
while true do
if _1 then
if not (__T(again) or ((p ~= end_))) then break end
end
_1 = true
again = false
if (not __T(p.steiner) and (__T(G.equals(nil, p, p.next)) or ((G.area(nil, p.prev, p, p.next) == 0)))) then
G.removeNode(nil, p)
end_ = p.prev
p = end_
if ((p == p.next)) then
do break end
end
again = true
else
p = p.next
end
end
end
do
return end_
end
end
G.cureLocalIntersections = function(self, start2, triangles)
local p = start2
do
local _1 = false
while true do
if _1 then
if not ((p ~= start2)) then break end
end
_1 = true
local a = p.prev
local b = p.next.next
if (((not __T(G.equals(nil, a, b)) and __T(G.intersects(nil, a, p, p.next, b))) and __T(G.locallyInside(nil, a, b))) and __T(G.locallyInside(nil, b, a))) then
triangles:push(a.i, p.i, b.i)
G.removeNode(nil, p)
G.removeNode(nil, p.next)
start2 = b
p = start2
end
p = p.next
end
end
do
return G.filterPoints(nil, p)
end
end
G.splitEarcut = function(self, start2, triangles, dim, minX, minY, invSize)
local a = start2
do
local _1 = false
while true do
if _1 then
if not ((a ~= start2)) then break end
end
_1 = true
local b = a.next.next
while ((b ~= a.prev)) do
do
if (((a.i ~= b.i)) and __T(G.isValidDiagonal(nil, a, b))) then
local c_ = G.splitPolygon(nil, a, b)
a = G.filterPoints(nil, a, a.next)
c_ = G.filterPoints(nil, c_, c_.next)
G.earcutLinked(nil, a, triangles, dim, minX, minY, invSize, 0)
G.earcutLinked(nil, c_, triangles, dim, minX, minY, invSize, 0)
do return end
end
end
b = b.next
end
a = a.next
end
end
end
G.createNode = function(self, i, x, y)
do
return {i = i, x = x, y = y, prev = nil, next = nil, z = 0, prevZ = nil, nextZ = nil, steiner = false}
end
end
G.findHoleBridge = function(self, hole, outerNode)
local p = outerNode
local hx = hole.x
local hy = hole.y
local qx = (-math.huge)
local m
if __T(G.equals(nil, hole, p)) then
do
return p
end
end
do
local _1 = false
while true do
if _1 then
if not ((p ~= outerNode)) then break end
end
_1 = true
do
if __T(G.equals(nil, hole, p.next)) then
do
return p.next
end
else
do
if ((((hy <= p.y)) and ((hy >= p.next.y))) and ((p.next.y ~= p.y))) then
local x = (p.x + (((hy - p.y) * (p.next.x - p.x)) / (p.next.y - p.y)))
if (((x <= hx)) and ((x > qx))) then
qx = x
m = (if ((p.x < p.next.x)) then p else p.next)
if ((x == hx)) then
do
return m
end
end
end
end
end
end
end
p = p.next
end
end
if not __T(m) then
do
return nil
end
end
local stop = m
local mx = m.x
local my = m.y
local tanMin = math.huge
p = m
do
local _2 = false
while true do
if _2 then
if not ((p ~= stop)) then break end
end
_2 = true
do
if (((((hx >= p.x)) and ((p.x >= mx))) and ((hx ~= p.x))) and __T(G.pointInTriangle(nil, (if ((hy < my)) then hx else qx), hy, mx, my, (if ((hy < my)) then qx else hx), hy, p.x, p.y))) then
local tan2 = (math.abs((hy - p.y)) / (hx - p.x))
if (__T(G.locallyInside(nil, p, hole)) and (((tan2 < tanMin)) or (((tan2 == tanMin)) and (((p.x > m.x)) or (((p.x == m.x)) and __T(G.sectorContainsSector(nil, m, p))))))) then
m = p
tanMin = tan2
end
end
end
p = p.next
end
end
do
return m
end
end
G.splitPolygon = function(self, a, b)
local a2 = G.createNode(nil, a.i, a.x, a.y)
local b2 = G.createNode(nil, b.i, b.x, b.y)
local an = a.next
local bp = b.prev
a.next = b
b.prev = a
a2.next = an
an.prev = a2
b2.next = a2
a2.prev = b2
bp.next = b2
b2.prev = bp
do
return b2
end
end
G.zOrder = function(self, x, y, minX, minY, invSize)
x = __TRUNC(((x - minX) * invSize))
y = __TRUNC(((y - minY) * invSize))
x = __BAND(__BOR(x, __SHL(x, 8)), 16711935)
x = __BAND(__BOR(x, __SHL(x, 4)), 252645135)
x = __BAND(__BOR(x, __SHL(x, 2)), 858993459)
x = __BAND(__BOR(x, __SHL(x, 1)), 1431655765)
y = __BAND(__BOR(y, __SHL(y, 8)), 16711935)
y = __BAND(__BOR(y, __SHL(y, 4)), 252645135)
y = __BAND(__BOR(y, __SHL(y, 2)), 858993459)
y = __BAND(__BOR(y, __SHL(y, 1)), 1431655765)
do
return __BOR(x, __SHL(y, 1))
end
end
G.sortLinked = function(self, list)
local numMerges
local inSize = 1
do
local _1 = false
while true do
if _1 then
if not ((numMerges > 1)) then break end
end
_1 = true
local p = list
local e
list = nil
local tail = nil
numMerges = 0
while __T(p) do
numMerges += 1
local q = p
local pSize = 0
do
local i = 0
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i < inSize)) then break end
pSize += 1
q = q.nextZ
if not __T(q) then
do break end
end
end
end
local qSize = inSize
while (((pSize > 0)) or (((qSize > 0)) and __T(q))) do
if (((pSize ~= 0)) and ((((qSize == 0)) or not __T(q)) or ((p.z <= q.z)))) then
e = p
p = p.nextZ
pSize -= 1
else
e = q
q = q.nextZ
qSize -= 1
end
if __T(tail) then
tail.nextZ = e
else
list = e
end
e.prevZ = tail
tail = e
end
p = q
end
tail.nextZ = nil
inSize *= 2
end
end
do
return list
end
end
G.area = function(self, p, q, r)
do
return (((q.y - p.y) * (r.x - q.x)) - ((q.x - p.x) * (r.y - q.y)))
end
end
G.pointInTriangleExceptFirst = function(self, ax2, ay, bx, by, cx, cy, px2, py2)
do
local _1 = (not (((ax2 == px2)) and ((ay == py2))))
return (if _1 then G.pointInTriangle(nil, ax2, ay, bx, by, cx, cy, px2, py2) else _1)
end
end
G.intersects = function(self, p1, q1, p2, q2)
local o1 = G.sign(nil, G.area(nil, p1, q1, p2))
local o2 = G.sign(nil, G.area(nil, p1, q1, q2))
local o3 = G.sign(nil, G.area(nil, p2, q2, p1))
local o4 = G.sign(nil, G.area(nil, p2, q2, q1))
if (((o1 ~= o2)) and ((o3 ~= o4))) then
do
return true
end
end
if (((o1 == 0)) and __T(G.onSegment(nil, p1, p2, q1))) then
do
return true
end
end
if (((o2 == 0)) and __T(G.onSegment(nil, p1, q2, q1))) then
do
return true
end
end
if (((o3 == 0)) and __T(G.onSegment(nil, p2, p1, q2))) then
do
return true
end
end
if (((o4 == 0)) and __T(G.onSegment(nil, p2, q1, q2))) then
do
return true
end
end
do
return false
end
end
G.locallyInside = function(self, a, b)
do
return (if ((G.area(nil, a.prev, a, a.next) < 0)) then (((G.area(nil, a, b, a.next) >= 0)) and ((G.area(nil, a, a.prev, b) >= 0))) else (((G.area(nil, a, b, a.prev) < 0)) or ((G.area(nil, a, a.next, b) < 0))))
end
end
G.isValidDiagonal = function(self, a, b)
do
local _9 = ((((a.next.i ~= b.i)) and ((a.prev.i ~= b.i))) and not __T(G.intersectsPolygon(nil, a, b)))
local _10
if _9 then
local _4 = G.locallyInside(nil, a, b)
local _5 = (if __T(_4) then G.locallyInside(nil, b, a) else _4)
local _6 = (if __T(_5) then G.middleInside(nil, a, b) else _5)
local _7
if __T(_6) then
local _3 = G.area(nil, a.prev, a, b.prev)
_7 = (if __T(_3) then _3 else G.area(nil, a, b.prev, b))
else
_7 = _6
end
local _8
if __T(_7) then
_8 = _7
else
local _1 = G.equals(nil, a, b)
local _2 = (if __T(_1) then (G.area(nil, a.prev, a, a.next) > 0) else _1)
_8 = (if __T(_2) then (G.area(nil, b.prev, b, b.next) > 0) else _2)
end
_10 = _8
else
_10 = _9
end
return _10
end
end
G.pointInTriangle = function(self, ax2, ay, bx, by, cx, cy, px2, py2)
do
return ((((((cx - px2) * (ay - py2)) >= ((ax2 - px2) * (cy - py2)))) and ((((ax2 - px2) * (by - py2)) >= ((bx - px2) * (ay - py2))))) and ((((bx - px2) * (cy - py2)) >= ((cx - px2) * (by - py2)))))
end
end
G.sectorContainsSector = function(self, m, p)
do
return (((G.area(nil, m.prev, m, p.prev) < 0)) and ((G.area(nil, p.next, m, m.next) < 0)))
end
end
G.sign = function(self, num)
do
return (if ((num > 0)) then 1 else (if ((num < 0)) then (-1) else 0))
end
end
G.onSegment = function(self, p, q, r)
do
return (((((q.x <= math.max(p.x, r.x))) and ((q.x >= math.min(p.x, r.x)))) and ((q.y <= math.max(p.y, r.y)))) and ((q.y >= math.min(p.y, r.y))))
end
end
G.middleInside = function(self, a, b)
local p = a
local inside = false
local px2 = ((a.x + b.x) / 2)
local py2 = ((a.y + b.y) / 2)
do
local _1 = false
while true do
if _1 then
if not ((p ~= a)) then break end
end
_1 = true
if (((((p.y > py2) ~= (p.next.y > py2))) and ((p.next.y ~= p.y))) and ((px2 < ((((p.next.x - p.x) * (py2 - p.y)) / (p.next.y - p.y)) + p.x)))) then
inside = (not __T(inside))
end
p = p.next
end
end
do
return inside
end
end
G.intersectsPolygon = function(self, a, b)
local p = a
do
local _1 = false
while true do
if _1 then
if not ((p ~= a)) then break end
end
_1 = true
if ((((((p.i ~= a.i)) and ((p.next.i ~= a.i))) and ((p.i ~= b.i))) and ((p.next.i ~= b.i))) and __T(G.intersects(nil, p, p.next, a, b))) then
do
return true
end
end
p = p.next
end
end
do
return false
end
end
G.H3 = function(_, h, k)
if k == nil then
k = 1
end
return G.G32(nil, G.dusk(nil, h), k)
end
G.box = function(_, w, h, d)
return __NEW(G.BoxGeometry, w, h, d)
end
G.hip = function(self, w, d, h)
local r = math.max(0.6, (((w - d) / 2) + 0.6))
local A3 = __A({[0]=((-w) / 2), 0, (d / 2)}, 3)
local B2 = __A({[0]=(w / 2), 0, (d / 2)}, 3)
local F2 = __A({[0]=(w / 2), 0, ((-d) / 2)}, 3)
local D = __A({[0]=((-w) / 2), 0, ((-d) / 2)}, 3)
local R1 = __A({[0]=(-r), h, 0}, 3)
local R22 = __A({[0]=r, h, 0}, 3)
local pos = __A({}, 0)
local uv = __A({}, 0)
local sl = __HYPOT((d / 2), h)
local se = __HYPOT(((w / 2) - r), h)
local tri = function(_, l, u)
for _1, v in __ITER(l) do
pos:push(__UNP(v))
end
uv:push(__UNP(u))
end
do
for _1, _2 in __ITER(__A({[0]=__A({[0]=A3, B2, R22, R1}, 4), __A({[0]=F2, D, R1, R22}, 4)}, 2)) do
local p = _2[0]
local q = _2[1]
local t = _2[2]
local s = _2[3]
tri(nil, __A({[0]=p, q, t}, 3), __A({[0]=0, 0, w, 0, ((w / 2) + r), sl}, 6))
tri(nil, __A({[0]=p, t, s}, 3), __A({[0]=0, 0, ((w / 2) + r), sl, ((w / 2) - r), sl}, 6))
end
end
tri(nil, __A({[0]=B2, F2, R22}, 3), __A({[0]=0, 0, d, 0, (d / 2), se}, 6))
tri(nil, __A({[0]=D, A3, R1}, 3), __A({[0]=0, 0, d, 0, (d / 2), se}, 6))
local g = __NEW(G.BufferGeometry)
g:setAttribute("position", __NEW(G.Float32BufferAttribute, pos, 3))
g:setAttribute("uv", __NEW(G.Float32BufferAttribute, uv:map(function(_, v)
return (v * 0.45)
end), 2))
g:computeVertexNormals()
do
return g
end
end
G.G32 = function(_, l, k)
if k == nil then
k = 1
end
return ("vec3(" .. __S(__CM(l:map(function(_, v)
return __CM((v * k), "toFixed", 4)
end), "join")) .. ")")
end
G.dusk = function(_, h)
return G.want(nil, h, 0.3, 1)
end
F[2946] = function(c) return function(self, t)
W.requestAnimationFrame(nil, G.loop)
if __T(G.hold) then
G.t0 = t
do return end
end
local dt
do
local _1 = ((t - G.t0) / 1000)
dt = math.min(0.1, (if __T(_1) then _1 else 0.016))
end
G.t0 = t
do
if not __T(G.paused) then
G.slow = math.max(0, (G.slow - dt))
G.acc += ((dt * (if ((G.slow > 0)) then G.slowTo else 1)) * W.window.__hk.speed)
local n = 0
while true do
local _3 = ((G.acc >= (1 / 60)))
if _3 then
local _2 = n
n = _2 + 1
_3 = ((_2 < (6 * W.window.__hk.speed)))
end
if not _3 then break end
G.tick2(nil)
G.acc -= (1 / 60)
end
if ((n > (6 * W.window.__hk.speed))) then
G.acc = 0
end
end
end
G.pads(nil)
do
local _4 = ((__T(G.wait2) and not __T(G.replay)) and not __T(G.screen))
if _4 then
G.wait2 += dt
_4 = ((G.wait2 > 1.9))
end
if _4 then
G.wait2 = 0
G.show(nil, (if ((G.sim.state == "over")) then "result" else "break"))
end
end
if ((not __T(W.document.hidden) and __T(G.ready.done)) and ((G.paint2:watch(dt) ~= nil))) then
G.detail(nil)
end
G.frame(nil, dt)
end end
F[1978] = function(c) return function(_, c_)
local k = (if ((__TYPE(c_) == "string")) then c_ else ("#" .. __S(__NEW(G.Color, c_):getHexString())))
if not (G.cache:has(k)) then
G.cache:set(k, (if ((k[0] == "~")) then G.want(nil, __CM(k, "slice", 1), 0.3, 1) else G.want(nil, k)))
end
do
return G.cache:get(k)
end
end end
F[2813] = function(c) return function(self)
if (((__T(G.replay) or ((G.mode == "demo"))) or ((G.sim.state == "over"))) or ((G.sim.state == "break"))) then
do return end
end
local keep = G.buf
do
repeat
local _1 = W.window.__hk
local _2 = _1["bot"]
if _2 == nil then break end
_2(_1, G.sim)
until true
end
G.sim:step((1 / 60), G.sim.humans:map(function(_, x, i)
return (if __T(x) then G.read(nil, i) else G.blankInput(nil))
end))
G.tapped:clear()
local ev = G.sim.events:splice(0)
local v = G.sim:snap()
do
if (((((ev:some(function(_, e)
return (e.type == "dead")
end)) and __T(G.want2)) and not __T(G.lesson)) and not __T(G.sim.net)) and (keep:some(function(_, q)
return q.ev:some(function(_, e)
return (e.type == "release")
end)
end))) then
local i = keep:findIndex(function(_, q)
return q.ev:some(function(_, e)
return (e.type == "release")
end)
end)
local j = keep:findIndex(function(_, q)
return q.ev:some(function(_, e)
return (((e.type == "six")) or ((e.type == "wicket")))
end)
end)
G.replay = {a = keep, i = i, ["end"] = math.min((__L(keep) - 1), (j + 70)), key = keep:findIndex(function(_, q)
return q.ev:some(function(_, e)
return __RE("^(hit|stumps|edge)$", ""):test(e.type)
end)
end), kind = G.want2, at = (i - 1), late = ev}
G.want2 = nil
G.follow = nil
G.world:fixStumps()
G.fx:reset()
do
local _3 = G._S2(nil, "rep")
_3.hidden = false
end
G.snap = true
G.wipe(nil)
do return end
end
end
G.want2 = (if (ev:some(function(_, e)
return (e.type == "dead")
end)) then nil else G.want2)
ev:forEach(function(_, e)
return G.onEvent(nil, e, v)
end)
G.buf:push({v = v, ev = ev:filter(function(_, e)
return __RE("^(release|bounce|hit|edge|stumps|field1|drop|six|four|wicket)$", ""):test(e.type)
end)})
if ((__L(G.buf) > 900)) then
G.buf:shift()
end
if ((G.shown ~= __L(G.sim.inns))) then
G.setKits(nil)
end
if (((((G.sim.state == "runup")) and __T(G.sim.humans[G.sim.bowl])) and not __T(G.graded)) and ((G.sim.meter >= G.sim:green()[0]))) then
G.graded = true
G.sfx2:green()
end
do
if __T(G.lesson) then
local s = G.lesson
local l = G.LESSONS[s.i]
do
if __T(s.won) then
s.won += (1 / 60)
if ((s.won > 1.9)) then
G.wipe(nil)
if (((s.i + 1) < __L(G.LESSONS))) then
G.startLesson(nil, (s.i + 1))
else
G.lesson = nil
G.show(nil, "trained")
end
end
else
do
if __T(l:done(G.sim, ev)) then
s.won = 0.01
do
local _4 = G._S2(nil, "lesson")
_4.className = "win"
end
do
local _5 = G._S2(nil, "lt")
_5.textContent = "Got it!"
end
G.sfx2:star()
G.opt.done = math.max(G.opt.done, (s.i + 1))
G.save(nil)
end
end
end
end
end
end
end end
F[2940] = function(c) return function(self)
local p = G.padList(nil)[0]
if not __T(p) then
do return end
end
do
local _5 = ((G.input ~= "pad"))
if _5 then
local _4 = (p.buttons:some(function(_, b)
return b.pressed
end))
if not _4 then
local _1 = p.axes[0]
local _3 = (if __T(_1) then _1 else 0)
local _2 = p.axes[1]
_4 = ((__HYPOT(_3, (if __T(_2) then _2 else 0)) > 0.5))
end
_5 = _4
end
if _5 then
G.input = "pad"
if __T(G.lesson) then
G.prompt(nil)
end
end
end
local B2 = function(_, k)
local _1
repeat
local _2 = p.buttons[k]
if _2 == nil then break end
_1 = _2.pressed
until true
return (not not __T(_1))
end
local hit2 = function(_, k)
return ((B2(nil, k)) and not __T(G.padPrev[k]))
end
local P3 = G.binds.pad
do
if (__T(G.wait) and ((G.TABS[G.tab][0] == "pad"))) then
local k = p.buttons:findIndex(function(_, b, i)
return (if __T(b.pressed) then (not __T(G.padPrev[i])) else b.pressed)
end)
if ((k >= 0)) then
G.rebind(nil, k)
end
else
if (((G.screen == "help")) and ((hit2(nil, 4)) or (hit2(nil, 5)))) then
G.setTab(nil, (G.tab + (if (hit2(nil, 5)) then 1 else (-1))))
else
if (((G.screen == "help")) and (__A({[0]=12, 13, 14, 15}, 4):some(hit2))) then
G.spatial(nil, (if (hit2(nil, 12)) then "ArrowUp" else (if (hit2(nil, 13)) then "ArrowDown" else (if (hit2(nil, 14)) then "ArrowLeft" else "ArrowRight"))))
else
if ((((G.screen == "title")) or ((G.screen == "front"))) and ((hit2(nil, 14)) or (hit2(nil, 15)))) then
G.focus(nil, math.fmod(((G.sel + __L(G.items)) + (if (hit2(nil, 15)) then 1 else (-1))), __L(G.items)))
else
if __T(G.screen) then
if (hit2(nil, 13)) then
G.focus(nil, math.fmod((G.sel + 1), __L(G.items)))
end
if (hit2(nil, 12)) then
G.focus(nil, math.fmod(((G.sel + __L(G.items)) - 1), __L(G.items)))
end
if (hit2(nil, 0)) then
G.act(nil, G.items[G.sel].dataset.a)
end
else
if (hit2(nil, 9)) then
G.pause(nil)
else
if (__T(G.replay) and ((hit2(nil, 0)) or (hit2(nil, P3.skip)))) then
G.endReplay(nil)
else
if (hit2(nil, P3.cam)) then
G.toggle(nil, "KeyV")
else
if (__T(G.lesson) and (hit2(nil, P3.skip))) then
G.skipLesson(nil)
end
end
end
end
end
end
end
end
end
end
G.padPrev = p.buttons:map(function(_, b)
return b.pressed
end)
end end
F[2919] = function(c) return function(self, s, keep)
if (__T(G.intro) and ((s == "title"))) then
s = "front"
end
G.screen = s
if ((s ~= "help")) then
G.wait = nil
end
if (((s == "title")) and ((G.mode ~= "demo"))) then
G.demo(nil)
end
do
local _1 = G._S2(nil, "ui")
local _4
if __T(s) then
local _2 = G.screens
local _3 = _2[s]
_4 = _3(_2)
else
_4 = ""
end
_1.innerHTML = _4
end
G.items = __CAT(__LIST(G._S2(nil, "ui"):querySelectorAll("[data-a]")))
if ((s == "front")) then
G.items:sort(function(_, a, b)
return (__N((b.dataset.a == "go")) - __N((a.dataset.a == "go")))
end)
G.placePage(nil, G._S2(nil, "ui").firstElementChild, G.front:fit(G.cam))
end
G.focus(nil, (if __T(keep) then math.min(G.sel, (__L(G.items) - 1)) else (if ((s == "solo")) then (3 + G.opt.level) else (if ((s == "duo")) then 3 else (if ((s == "title")) then 2 else 0)))))
G.held:clear()
G.tapped:clear()
end end
F[2926] = function(c) return function(_)
local l = G.paint2.level
G.lane.blades.geometry.instanceCount = __A({[0]=9000, 18000, 32000, 52000}, 4)[l]
G.world.blades.geometry.instanceCount = __A({[0]=8000, 17000, 30000, 56000}, 4)[l]
G.fx.motesOn = (l > 0)
G.world.sun.castShadow = true
end end
F[2832] = function(c) return function(self, dt)
if __T(G.intro) then
G.clock += dt
G.front:update((if __T(G.paused) then 0 else dt), (if (((G.input == "mouse")) or ((G.input == "keys"))) then G.mouse else nil))
G.front:aimLens(G.cam)
G.paint2.dof = 1
G.paint2.flash = 0
G.paint2.lines = 0
G.paint2:render(G.scene, G.cam, 2.5, 0, 1)
G.drawHud(nil, false)
do return end
end
G.clock += dt
local v
local rate = (if ((G.slow > 0)) then G.slowTo else 1)
do
if __T(G.replay) then
local r = G.replay
local near = math.abs((r.i - r.key))
rate = (if ((near < 14)) then 0.16 else (if ((near < 40)) then 0.42 else 0.8))
r.i += ((dt * 60) * rate)
do
local _1 = false
while true do
if _1 then
r.at += 1
end
_1 = true
if not ((r.at < math.min(__TRUNC(r.i), r["end"]))) then break end
do
repeat
local _2 = r.a[(r.at + 1)]
if _2 == nil then break end
_2.ev:forEach(function(_, e)
return G.visual(nil, e, r.a[(r.at + 1)].v)
end)
until true
end
end
end
do
if ((r.i >= r["end"])) then
G.endReplay(nil)
v = G.sim:snap()
else
local i = __TRUNC(r.i)
v = G.glide(nil, r.a[i].v, (if (((i + 1) < __L(r.a))) then r.a[(i + 1)].v else nil), (r.i - i))
end
end
else
local n = __L(G.buf)
v = (if ((n > 1)) then G.glide(nil, G.buf[(n - 2)].v, G.buf[(n - 1)].v, G.clamp4(nil, (G.acc * 60), 0, 1)) else (if __T(n) then G.buf[0].v else G.sim:snap()))
end
end
local adt = (if __T(G.paused) then 0 else (dt * rate))
local walk = (G.mode == "demo")
G.focusX = (if __T(walk) then G.lane.x else 0)
G.avatars:forEach(function(_, a)
local _1 = (not __T(walk))
a.root.visible = _1
return _1
end)
G.lane.root.visible = walk
G.world.scene.visible = (not __T(walk))
__SET(G.shade.lane.value, 0, (if __T(walk) then 1 else 0))
if not __T(walk) then
__SET(G.shade.bend.value, 1, 0)
G.look.uLit.value:setScalar(1)
G.look.uShd.value:setScalar(1)
end
__SET(G.shade.lane.value, 1, (if (__T(walk) or ((G.sim.view > 0))) then 0 else 1))
do
local d = __N((if __T(walk) then (not __T(G.opt.night)) else walk))
if ((G.world.walk ~= walk)) then
G.world.walk = walk
G.world.dusk = d
G.world:setNight((if __T(walk) then walk else G.opt.night), true)
else
if ((G.world.dusk ~= d)) then
G.world.dusk = d
G.world:applyLight()
end
end
end
if __T(walk) then
G.lane:update(dt, G.clock, G.world.night)
end
G.paint2.dof += (((if __T(walk) then 1 else 0) - G.paint2.dof) * (if __T(G.snap) then 1 else 0.2))
local early = ((((v.st == "ready")) or ((v.st == "runup"))) or ((v.st == "ball")))
G.lift += (((if (((v.st == "ball")) or (((v.st == "runup")) and ((G.sim.meter > 0.72)))) then 1 else 0) - G.lift) * math.min(1, (dt * 7)))
G.low += (((if (((G.sim.view < 0)) and ((v.st == "ready"))) then 1 else 0) - G.low) * (if __T(G.snap) then 1 else math.min(1, (dt * 5))))
if not __T(walk) then
v.p:forEach(function(_, p, i)
local q = p
if (((((i == 1)) and __T(early)) and ((p[3] < 0.6))) and (not __T(p[4]) or ((p[4] == "ready")))) then
q = __A({[0]=p[0], p[1], p[2], 0, "squat", G.clock, 9, 1, 0}, 9)
else
if (((((((i > 10)) and ((i < 13))) and not __T(G.replay)) and (not __T(p[4]) or ((p[4] == "held")))) and ((p[3] < 1.5))) and (((G.clock - (if ((i == 11)) then math.max(G.gloom, G.joy) else G.joy)) < 3))) then
q = (if (((i == 11)) and ((G.gloom > G.joy))) then __A({[0]=p[0], p[1], p[2], p[3], "sad", (G.clock - G.gloom), 9, 1, 0}, 9) else __A({[0]=p[0], p[1], p[2], p[3], "cheer", (G.clock - G.joy), 9, 1, 0}, 9))
else
if (((i == 11)) and ((p[4] == "stance"))) then
q = __CAT(__LIST(__CM(p, "slice", 0, 8)), __A({[0]={lift = G.lift, low = G.low}}, 1))
else
if ((((((i == 12)) and not __T(G.replay)) and (((v.st == "ready")) or ((v.st == "runup")))) and ((p[3] < 0.4))) and (not __T(p[4]) or ((p[4] == "held")))) then
q = __A({[0]=p[0], p[1], p[2], p[3], (if ((G.sim.view > 0)) then "lean" else "wait"), G.clock, 9, 1, 0}, 9)
end
end
end
end
G.avatars[i]:pose(q, adt, G.clock)
end)
end
do
if not __T(walk) then
local std = (not __T(G.replay) and not __T(G.follow))
local k = math.min(1, (dt * 11))
local set2 = function(_, n, on)
G.stage[n] += (((if __T(on) then 1 else 0) - G.stage[n]) * (if __T(G.snap) then 1 else k))
return G.stage[n]
end
do
local _3 = (if __T(std) then (G.sim.view > 0) else std)
set2(nil, 0, (if __T(_3) then (v.p[11][4] == "stance") else _3))
end
do
local _4 = (if __T(std) then (G.sim.view < 0) else std)
set2(nil, 1, (if __T(_4) then (v.st == "ready") else _4))
end
do
local _5 = G.avatars[11].root.position
_5.x += (0.4 * G.stage[0])
end
G.avatars[11].root.scale:setScalar((G.KITS[G.sim.bat].scale * (1 - (0.055 * G.stage[0]))))
do
local _6 = G.avatars[12].root.position
_6.x -= (2 * G.stage[1])
end
do
local _7 = G.avatars[12].root.position
_7.z -= (0.41 * G.stage[1])
end
do
if (((__T(std) and ((G.sim.view < 0))) and ((G.opt.bcam == 1))) and __T(early)) then
do
local _8 = G.avatars[13].root
_8.visible = false
end
end
end
end
end
local _9 = v.b
local bx = _9[0]
local by = _9[1]
local bz = _9[2]
do
if (((v.held ~= nil)) and not __T(walk)) then
local a = G.avatars[v.held]
a.root:updateMatrixWorld(true)
a.arms[1][3]:localToWorld(G.hand:set(0.045, (-0.085), 0))
G.bAt:copy(G.hand)
else
G.bAt:set(bx, (by + 0.02), bz)
end
end
local dist = G.cam.position:distanceTo(G.bAt)
local size2 = G.clamp4(nil, (dist * 0.0052), 0.06, (if ((v.held ~= nil)) then 0.07 else 0.21))
G.ball.visible = (not __T(walk))
G.ball.scale:setScalar(size2)
G.ballInk.scale:setScalar(1)
G.V22:subVectors(G.bAt, G.bPrev)
local spd = (G.V22:length() / math.max(dt, 0.004))
local h = __HYPOT(G.V22.x, G.V22.z)
if (((h > 0.0001)) and not __T(G.paused)) then
G.ball.quaternion:premultiply(G.Q4:setFromAxisAngle(G.V5:set((G.V22.z / h), 0, ((-G.V22.x) / h)), math.min(0.5, (h * 3))))
end
G.ball.position:copy(G.bAt)
G.bPrev:copy(G.bAt)
G.drop.visible = (not __T(walk) and ((v.held == nil)))
G.drop.position:set(bx, 0.016, bz)
G.drop.scale:setScalar((size2 * (1.1 + (math.min(3, by) * 0.25))))
G.drop.material.opacity = (0.45 / (1 + (by * 0.35)))
G.fx:update((if __T(G.paused) then 0 else (dt * (if (__T(G.replay) or ((G.slow > 0))) then math.max(0.35, rate) else 1))), G.clock, G.cam, G.bAt, (((not __T(walk) and ((v.held == nil))) and not __T(G.paused)) and ((spd > (4 * rate)))))
local live = ((not __T(G.replay) and not __T(walk)) and not __T(G.screen))
local st = G.sim.state
local hb = G.sim.humans[G.sim.bat]
local hw = G.sim.humans[G.sim.bowl]
do
local _12 = (not __T(G.replay) and not __T(walk))
local _13
if _12 then
local _10 = (if __T(hw) then (((st == "ready")) or ((st == "runup"))) else hw)
local _11 = (if __T(_10) then _10 else (((st == "runup")) and ((G.sim.meter > 0.3))))
_13 = (if __T(_11) then _11 else (((st == "ball")) and not __T(G.sim.bounced)))
else
_13 = _12
end
G.marker.visible = _13
end
do
if __T(G.marker.visible) then
local p = (if ((st == "ball")) then G.sim.pitchAt else G.sim.mark)
G.marker.position:set(p.x, 0.02, p.z)
G.marker.rotation.y = 0
G.marker.scale:setScalar((1 + (math.sin((G.clock * 6)) * 0.05)))
G.marker.userData.f.material.color:set((if ((p.x > 8.2)) then 7330032 else (if ((p.x < 1)) then 16747068 else 3790963)))
end
end
do
local me = (if (not __T(live) or ((G.mode == "duo"))) then (-1) else (if __T(hb) then 11 else (if (__T(hw) and (((st == "ready")) or ((st == "runup")))) then 0 else (-1))))
local a
do
local _14
repeat
local _15 = G.avatars[me]
if _15 == nil then break end
_14 = _15.root
until true
a = _14
end
do
local _16 = (not not __T(a))
G.you.ring.visible = (if _16 then a.visible else _16)
end
do
local _17 = (not not __T(a))
local _18 = (if _17 then a.visible else _17)
local _19 = (if __T(_18) then (not __T((if ((G.sim.view > 0)) then (G.opt.cam == 0) else (G.opt.bcam == 1)))) else _18)
G.you.arrow.visible = (if __T(_19) then ((((st == "ready")) or ((st == "runup"))) or ((st == "play"))) else _19)
end
do
if __T(a) then
local _20 = (if (((G.sim.state == "ready")) and ((me == 11))) then G.sim:snap().p[11] else __A({[0]=a.position.x, a.position.z}, 2))
local sx2 = _20[0]
local sz = _20[1]
local p = G.V5:set(sx2, 0, sz)
local d = G.cam.position:distanceTo(p)
G.you.ring.position:set(p.x, 0.024, p.z)
G.you.ring.rotation.z = (G.clock * 0.5)
G.avatars[me].head:getWorldPosition(G.you.arrow.position)
G.you.arrow.position.y += ((0.4 + (d * 0.012)) + (math.abs(math.sin((G.clock * 4))) * 0.07))
G.you.arrow.scale:setScalar((0.16 + (d * 0.016)))
end
end
end
do
local _21 = (if __T(live) then (not not __T(G.lesson)) else live)
G.goalRing.visible = (if __T(_21) then (not not __T(G.LESSONS[G.lesson.i].ring)) else _21)
end
do
if __T(G.goalRing.visible) then
local _22 = G.LESSONS[G.lesson.i].ring
local x = _22[0]
local z = _22[1]
G.goalRing.position:set(x, 0.03, z)
G.goalRing.scale:set(1.1, 0.6, 1):multiplyScalar((1 + (math.sin((G.clock * 5)) * 0.06)))
end
end
do
local _25 = (if __T(live) then (st == "play") else live)
local _26
if __T(_25) then
local _23
repeat
local _24 = G.sim.plan
if _24 == nil then break end
_23 = _24.air
until true
_26 = (not not __T(_23))
else
_26 = _25
end
local _27 = (if __T(_26) then (not __T(G.sim.plan.done)) else _26)
G.landing.visible = (if __T(_27) then (by > 0.4) else _27)
end
if __T(G.landing.visible) then
G.landing.position:set(G.sim.plan.x, 0.05, G.sim.plan.z)
G.landing.scale:setScalar((0.8 + math.max(0, (G.sim.plan.t - G.sim.hit.t))))
end
local left = (if ((st == "ball")) then (((G.sim.tc - G.sim.bt) / G.TS) - G.LEAD) else 9)
do
local _28 = (if __T(live) then (st == "ball") else live)
local _29 = (if __T(_28) then hb else _28)
local _30 = (if __T(_29) then (not __T(G.sim.shot)) else _29)
local _31 = (if __T(_30) then (((G.mode ~= "solo")) or ((G.opt.level < 2))) else _30)
G.timer.visible = (if __T(_31) then (left > (-0.16)) else _31)
end
do
if __T(G.timer.visible) then
local win = (0.09 * G.sim.level.win)
G.timer.position:copy(G.bAt)
G.timer.quaternion:copy(G.cam.quaternion)
G.timer.scale:setScalar(((size2 * 1.75) + ((math.max(0, left) * dist) * 0.055)))
G.timer.material.color:set((if ((math.abs(left) < win)) then 16761390 else (if ((left < 0)) then 16734780 else 16775920)))
G.timer.material.opacity = G.clamp4(nil, (1.5 - left), 0.25, 1)
end
end
G.punch = math.max(0, (G.punch - (dt * 2.6)))
local fast
do
local _32 = (not __T(walk) and not __T(G.paused))
fast = (if _32 then (if __T(G.replay) then (((math.abs((G.replay.i - G.replay.key)) < 14)) and ((G.replay.key > 0))) else false) else _32)
end
G.paint2.lines += (((if (((G.punch > 0.1)) or __T(fast)) then 0.75 else (if (((((st == "ball")) and not __T(G.replay)) and ((G.sim.kind == "effort"))) and __T(live)) then 0.13 else 0)) - G.paint2.lines) * math.min(1, (dt * 12)))
G.paint2.flash = (math.max(0, (G.punch - 0.86)) * 1.2)
G.camera(nil, dt, v, rate)
G.world:update((if __T(G.paused) then 0 else dt), G.clock, (if __T(walk) then G.V5:set(G.focusX, 0, 0.5) else (if __T(v.hit) then G.V5:set(bx, 0, bz) else G.V5:set((if ((G.sim.view > 0)) then 3 else (-3)), 0, 0))))
G.cam:getWorldDirection(G.V5)
do
local k = (15 / math.max(0.3, __HYPOT(G.V5.x, G.V5.z)))
G.lawn.c.value:set((G.cam.position.x + (G.V5.x * k)), (G.cam.position.z + (G.V5.z * k)))
G.lawn.o.value:set(G.cam.position.x, G.cam.position.z)
local d = G.V5:setY(0):normalize()
if (__T(G.snapped) or ((((G.lawn.d.value.x * d.x) + (G.lawn.d.value.y * d.z)) < 0.86))) then
G.lawn.d.value:set(d.x, d.z)
end
end
G.world:paintSky(G.R2)
do
local _33 = ((G.paint2.level > 2))
if not _33 then
G.beat = (not __T(G.beat))
_33 = __T(G.beat)
end
if (_33 or __T(G.snapped)) then
G.R2.shadowMap.needsUpdate = true
end
end
G.paint2:render(G.scene, G.cam, (if __T(walk) then (__HYPOT((G.eye.x - G.lane.x), G.eye.z) * 0.98) else (G.eye:distanceTo(G.look2) + (if (((v.st == "ready")) or __T(early)) then 14 else 4))), (G.world.night * (if __T(walk) then 0.3 else 1)))
do
local n = G.sim.inn
if __T(n) then
G.world:board((if __T(G.sim.net) then __A({[0]="Nets", __S(n.balls), (if ((n.balls == 1)) then "ball" else "balls"), "", G.TEAMS[G.sim.bat].css}, 5) else __A({[0]=G.TEAMS[G.sim.bat].name, (__S(n.runs) .. "-" .. __S(n.wkts)), (__S(G.overs(nil, n.balls)) .. " overs"), (if __T(G.sim.target) then ("Target " .. __S(G.sim.target)) else ""), G.TEAMS[G.sim.bat].css}, 5)))
end
end
G.drawHud(nil, live)
end end
return {}
