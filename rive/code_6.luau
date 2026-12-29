--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
G.startLesson = function(self, i)
G.dress(nil, G.opt.clubs, G.opt.star)
G.lesson = {i = i, won = 0}
G.load(nil, G.LESSONS[i]:setup())
G.show(nil, nil)
G.prompt(nil)
do
local _1 = G._S2(nil, "lesson")
_1.className = ""
end
end
G.save = function(_)
do
W.localStorage:setItem("cric-master", W.JSON:stringify(G.opt))
end
end
G.padList = function(_)
local _1
repeat
local _2 = W.navigator
local _3 = _2["getGamepads"]
if _3 == nil then break end
_1 = _3(_2)
until true
return __CAT(__LIST((if __T(_1) then _1 else __A({}, 0)))):filter(W.Boolean)
end
G.prompt = function(self)
local l = G.LESSONS[G.lesson.i]
local m = G.map(nil, 0)
local k = G.label
local p = G.pointer(nil)
local mv = (if __T(p) then "Drag" else G.moveLabel(nil, m))
do
local _1 = G._S2(nil, "ln")
_1.textContent = (__S((G.lesson.i + 1)) .. " of " .. __S(__L(G.LESSONS)))
end
do
local _2 = G._S2(nil, "lt")
_2.textContent = l.title
end
do
local _3 = G._S2(nil, "lp")
_3.textContent = l.tip
end
do
local _4 = G._S2(nil, "lk")
_4.textContent = ({a = (if __T(p) then "Attack" else k(nil, "a")), offA = (if __T(p) then "Drag right, Place" else (__S(k(nil, "r")) .. " + " .. __S(k(nil, "x")))), y = (if __T(p) then "Block" else k(nil, "y")), b = (if __T(p) then "Loft" else k(nil, "b")), aRun = (if __T(p) then "Attack, Run" else (__S(k(nil, "a")) .. ", " .. __S(k(nil, "run")))), moveA = (if __T(p) then "Drag, hold Standard" else (__S(mv) .. ", hold " .. __S(k(nil, "a")))), holdA = (if __T(p) then "Hold Standard" else ("Hold " .. __S(k(nil, "a")))), curl = (if __T(p) then "Hold and slide" else ("Hold " .. __S(k(nil, "a")) .. " + " .. __S(k(nil, "l")) .. __S(k(nil, "r"))))})[l.act]
end
do
local _5 = G._S2(nil, "dots")
_5.innerHTML = __CM(G.LESSONS:map(function(_, _, q)
return ("<i class=\"" .. __S((if ((q <= G.lesson.i)) then "d" else "")) .. "\"></i>")
end), "join", "")
end
end
G.rebind = function(self, v)
local id = G.TABS[G.tab][0]
local b = G.binds[id]
local old = b[G.wait]
for _1, k in __KEYS(b) do
if ((b[k] == v)) then
__SET(b, k, old)
end
end
do
if (((id == "p1")) or ((id == "p2"))) then
local o = G.binds[(if ((id == "p1")) then "p2" else "p1")]
for _2, k in __KEYS(o) do
if ((o[k] == v)) then
__SET(o, k, old)
end
end
end
end
__SET(b, G.wait, v)
G.wait = nil
G.save(nil)
G.sfx2:ok()
G.show(nil, "help", true)
end
G.setTab = function(self, i)
G.tab = math.fmod((i + __L(G.TABS)), __L(G.TABS))
G.wait = nil
G.sfx2:move()
G.show(nil, "help")
end
G.spatial = function(self, c_)
local r = G.items[G.sel]:getBoundingClientRect()
local x = (r.left + (r.width / 2))
local y = (r.top + (r.height / 2))
local h = (((c_ == "ArrowLeft")) or ((c_ == "ArrowRight")))
local s = (if (((c_ == "ArrowLeft")) or ((c_ == "ArrowUp"))) then (-1) else 1)
local best = (-1)
local bs = 1000000000
G.items:forEach(function(_, e, i)
local q = e:getBoundingClientRect()
local dx = ((q.left + (q.width / 2)) - x)
local dy = ((q.top + (q.height / 2)) - y)
local a = ((if __T(h) then dx else dy) * s)
local o = math.abs((if __T(h) then dy else dx))
if ((((a > 4)) and (not __T(h) or ((o < 20)))) and (((a + (o * 0.4)) < bs))) then
bs = (a + (o * 0.4))
best = i
end
end)
if ((best >= 0)) then
G.focus(nil, best)
G.items[best]:scrollIntoView({block = "nearest"})
G.sfx2:move()
end
end
G.focus = function(self, i)
G.sel = i
G.items:forEach(function(_, e, k)
return e.classList:toggle("on", (k == i))
end)
do
if ((G.screen == "title")) then
do
local _1 = G._S2(nil, "dh")
_1.textContent = G.items[i].dataset.h
end
do
local _2 = G._S2(nil, "dk")
_2.textContent = (if ((G.input == "touch")) then "Tap" else (if ((G.input == "mouse")) then "Click" else (if ((G.input == "pad")) then "A" else "Enter")))
end
end
end
end
G.act = function(self, a, d)
if d == nil then
d = 1
end
G.unlock(nil)
G.sfx2:ok()
if ((a == "power")) then
W.window:close()
W.setTimeout(nil, function(_)
local q = W.document:querySelector(".f-bye")
if __T(q) then
q.hidden = false
end
end, 250)
do return end
end
if ((__T(G.intro) and ((a ~= "help"))) and ((G.screen == "front"))) then
do
return G.enter(nil, (if ((a == "go")) then nil else a))
end
end
if ((a == "solo?")) then
do
return G.show(nil, "solo")
end
end
if ((a == "duo?")) then
do
return G.show(nil, "duo")
end
end
if ((a == "nets")) then
do
return G.show(nil, "nets")
end
end
if (__RE("^lv", ""):test(a)) then
G.opt.level = __N(__CM(a, "charAt", 2))
G.save(nil)
do
return G.start(nil, "solo")
end
end
if ((a == "help")) then
G.from = (if __T(G.screen) then G.screen else "pause")
G.tab = 0
do
return G.show(nil, "help")
end
end
if (__CM(a, "startsWith", "b:")) then
G.wait = __CM(a, "slice", 2)
do
return G.show(nil, "help", true)
end
end
do
if (((a == "club0")) or ((a == "club1"))) then
local i = __N(__CM(a, "charAt", 4))
local n = __L(G.CLUBS)
local c_ = __CAT(__LIST(G.opt.clubs))
__SET(c_, i, math.fmod(((c_[i] + n) + d), n))
if ((c_[i] == c_[(1 - i)])) then
__SET(c_, i, math.fmod(((c_[i] + n) + d), n))
end
G.opt.clubs = c_
if not __T(i) then
G.opt.star = 0
end
G.save(nil)
do
return G.show(nil, G.screen, true)
end
end
end
if ((a == "star")) then
G.opt.star = math.fmod(((G.opt.star + 5) + d), 5)
G.save(nil)
do
return G.show(nil, G.screen, true)
end
end
if ((a == "scheme")) then
G.swapScheme(nil)
do
return G.show(nil, "help", true)
end
end
do
if ((a == "reset")) then
local id = G.TABS[G.tab][0]
if ((id == "touch")) then
G.opt.touch = {side = "left", size = 1}
else
__SET(G.binds, id, __ASSIGN({}, G.DEF[id]))
end
G.save(nil)
do
return G.show(nil, "help", true)
end
end
end
if ((a == "reset2")) then
G.binds.p1 = __ASSIGN({}, G.DEF.p1)
G.binds.p2 = __ASSIGN({}, G.DEF.p2)
G.save(nil)
do
return G.show(nil, "help", true)
end
end
if ((a == "side")) then
G.opt.touch.side = (if (G.lefty(nil)) then "right" else "left")
G.save(nil)
do
return G.show(nil, "help", true)
end
end
if ((a == "bsize")) then
G.opt.touch.size = math.fmod(((G.opt.touch.size + 3) + d), 3)
G.save(nil)
do
return G.show(nil, "help", true)
end
end
if ((a == "back")) then
do
return G.show(nil, (if ((G.screen == "help")) then G.from else "title"))
end
end
if ((a == "resume")) then
G.paused = false
do
return G.show(nil, nil)
end
end
if ((a == "again")) then
G.paused = false
do
return (if __T(G.lesson) then G.startLesson(nil, G.lesson.i) else G.start(nil, G.mode))
end
end
if ((a == "skip")) then
G.paused = false
do
return G.skipLesson(nil)
end
end
if ((a == "quit")) then
G.paused = false
do
return G.show(nil, "title")
end
end
if ((a == "chase")) then
G.sim:second()
G.setKits(nil)
G.buf = __A({}, 0)
G.snap = true
G.follow = nil
G.kmh = 0
G.wipe(nil)
G.show(nil, nil)
do
return G.say(nil, ("Target " .. __S(G.sim.target)), 1.3)
end
end
G.start(nil, a)
end
G.pause = function(_)
if (((((G.mode ~= "demo")) and not __T(G.screen)) and ((G.sim.state ~= "over"))) and ((G.sim.state ~= "break"))) then
G.paused = true
G.show(nil, "pause")
end
end
G.endReplay = function(self)
local late = G.replay.late
G.replay = nil
do
local _1 = G._S2(nil, "rep")
_1.hidden = true
end
G.buf = __A({}, 0)
G.snap = true
G.follow = nil
G.fx:reset()
G.world:fixStumps()
G.wipe(nil)
local v = G.sim:snap()
late:forEach(function(_, e)
return G.onEvent(nil, e, v)
end)
end
G.toggle = function(self, c_)
if ((((c_ == "KeyK")) and __T(G.screen)) and ((G.screen ~= "help"))) then
G.act(nil, "help")
do
return true
end
end
do
if ((((c_ == "KeyG")) and __T(G.screen)) and ((G.screen ~= "help"))) then
G.opt.gfx = math.fmod((G.opt.gfx + 1), 5)
if not __T(G.opt.gfx) then
G.paint2:set(G.paint2.best, false)
end
G.setGfx(nil)
G.sfx2:move()
else
do
if ((((c_ == "KeyC")) and not __T(G.screen)) and ((G.mode ~= "duo"))) then
G.swapScheme(nil)
if __T(G.lesson) then
G.prompt(nil)
end
G.say(nil, ("Aim with " .. __S(G.moveName(nil, G.binds.solo))), 1.1, true)
else
do
if ((c_ == "KeyN")) then
G.opt.night = (not __T(G.opt.night))
G.night(nil)
else
do
if ((c_ == "KeyM")) then
G.opt.mute = (not __T(G.opt.mute))
G.mute(nil, G.opt.mute)
else
do
if ((c_ == "KeyV")) then
local q = G.camKey(nil)
__SET(G.opt, q, math.fmod((G.opt[q] + 1), 3))
if ((G.mode ~= "demo")) then
G.say(nil, (__S(G.CAMS[G.opt[q]]) .. " camera"), 0.8, true)
end
else
do
return false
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
end
G.save(nil)
if __T(G.screen) then
G.show(nil, G.screen, true)
end
do
return true
end
end
G.skipLesson = function(_)
if (((G.lesson.i + 1) < __L(G.LESSONS))) then
do
return G.startLesson(nil, (G.lesson.i + 1))
end
end
G.lesson = nil
G.show(nil, "trained")
end
G.demo = function(_)
G.mode = "demo"
G.lesson = nil
G.dress(nil, G.opt.clubs, G.opt.star)
G.load(nil, __NEW(G.Sim, {level = 1, humans = __A({[0]=false, false}, 2), net = "bat"}))
end
G.placePage = function(_, el, _p1)
local s = _p1.s
local ox = _p1.ox
local oy = _p1.oy
local tall = _p1.tall
local q = function(_, c_)
return el:querySelector(c_)
end
local T = function(_, n, v)
do
local _1 = q(nil, n).style
_1.transform = v
end
end
el.classList:toggle("tall", tall)
do
if not __T(tall) then
local v = ("translate(" .. __S(ox) .. "px," .. __S(oy) .. "px) scale(" .. __S(s) .. ")")
for _1, n in __ITER(__A({[0]=".f-mid", ".f-ver"}, 2)) do
T(nil, n, v)
end
T(nil, ".f-top", ("translate(" .. __S(ox) .. "px," .. __S(math.min(oy, 0)) .. "px) scale(" .. __S(s) .. ")"))
do return end
end
end
local u = (W.innerWidth / 700)
local k = (u * math.min(1, ((W.innerHeight / u) / 1180)))
T(nil, ".f-mid", ("translate(" .. __S((W.innerWidth / 2)) .. "px," .. __S((W.innerHeight * 0.075)) .. "px) scale(" .. __S((k * 0.76)) .. ") translate(-1085px,-96px)"))
T(nil, ".f-top", ("translate(" .. __S((W.innerWidth - (14 * u))) .. "px,0) scale(" .. __S((u * 0.98)) .. ") translate(-1766px,-12px)"))
T(nil, ".f-ver", ("translate(" .. __S((W.innerWidth - (16 * u))) .. "px," .. __S((W.innerHeight - (14 * u))) .. "px) scale(" .. __S(u) .. ") translate(-1766px,-858px)"))
end
G.drawHud = function(self, live)
local demo_ = (G.mode == "demo")
do
local _1 = G._S2(nil, "strip")
local _2 = (if __T(demo_) then demo_ else (not not __T(G.screen)))
_1.hidden = (if __T(_2) then _2 else (not not __T(G.replay)))
end
W.document.body.classList:toggle("film", (not not __T(G.replay)))
W.document.body.classList:toggle("vbowl", (not __T(demo_) and ((G.sim.view < 0))))
G.talk(nil, (if __T(live) then (not __T(demo_)) else live))
do
local _3 = G._S2(nil, "hud")
local _4 = (if __T(demo_) then demo_ else (G.screen == "result"))
local _5 = (if __T(_4) then _4 else (G.screen == "trained"))
_3.hidden = (if __T(_5) then _5 else (G.screen == "break"))
end
do
local _6 = G._S2(nil, "lesson")
_6.hidden = (not __T(G.lesson) or not not __T(G.screen))
end
W.document.body.classList:toggle("lesson", (not not __T(G.lesson)))
W.document.body.classList:toggle("ptr", ((G.pointer(nil)) and ((G.mode ~= "duo"))))
W.document.body.classList:toggle("lefty", (not (G.lefty(nil))))
if __T(demo_) then
G.touchUI(nil, false)
do return end
end
if __T(G.sim.inn) then
G.scoreboard(nil, G.sim, (if (((G.sim.state == "ready")) and ((G.kmh == 0))) then 0 else G.kmh))
end
local ph2 = G.phase(nil)
local duo = (G.mode == "duo")
do
local _11 = G.sim
local _10
if (((__T(live) and __T(G.sim.humans[G.sim.bat])) and not __T(G.sim.hit)) and (((ph2 == "bat")) or __T(duo))) then
local _7
repeat
local _8 = G.sim.shot
if _8 == nil then break end
_7 = _8.aim
until true
local _9 = (if _7 ~= nil then _7 else G.sim.aim)
_10 = {ang = (if _9 ~= nil then _9 else 0), auto = ((if __T(G.sim.shot) then G.sim.shot.aim else G.sim.aim) == nil)}
else
_10 = nil
end
G.radar(nil, _11, _10)
end
do
local _12 = G._S2(nil, "radar")
_12.hidden = (not not __T(G.screen) or not not __T(G.replay))
end
do
local _15 = G.sim
local _13 = (if __T(live) then (not __T(G.replay)) else live)
local _14 = (if __T(_13) then G.sim.humans[G.sim.bowl] else _13)
G.bowling(nil, _15, (if __T(_14) then ((((G.sim.state == "ready")) or ((G.sim.state == "runup"))) or (((G.sim.state == "ball")) and ((G.sim.st < 0.7)))) else _14))
end
local m = G.map(nil, 0)
local key = W.JSON:stringify(__A({[0]=ph2, m, G.sim.field, G.input, G.mode, G.sim.bat}, 6))
do
if ((key ~= G.lastPhase)) then
G.lastPhase = key
local row = function(_, k, t)
return ("<li>" .. __S(t) .. "<kbd>" .. __S(k) .. "</kbd></li>")
end
do
local _16 = G._S2(nil, "legend")
local _18
if __T(duo) then
_18 = (__S((__S((__S(row(nil, G.moveName(nil, G.binds[(if __T(G.sim.bat) then "p2" else "p1")]), (__S(G.TEAMS[G.sim.bat].name) .. " aim"))) .. __S(row(nil, __CM(__A({[0]="a", "b", "x", "y"}, 4):map(function(_, k)
return G.keyName(nil, G.binds[(if __T(G.sim.bat) then "p2" else "p1")][k])
end), "join", " "), "Shots")))) .. __S(row(nil, G.keyName(nil, G.binds[(if __T(G.sim.bat) then "p2" else "p1")].run), "Run")))) .. __S(row(nil, __CM(__A({[0]="a", "b", "x", "y"}, 4):map(function(_, k)
return G.keyName(nil, G.binds[(if __T(G.sim.bowl) then "p2" else "p1")][k])
end), "join", " "), (__S(G.TEAMS[G.sim.bowl].name) .. " bowl"))))
else
local _17 = G.NAMES2[ph2]
_18 = (__S(__CM((if __T(_17) then _17 else __A({}, 0)):map(function(_, _p0)
local k = _p0[0]
local t = _p0[1]
return row(nil, G.label(nil, k), t)
end), "join", "")) .. __S((if ((ph2 == "bat")) then row(nil, G.moveLabel(nil, m), "Aim") else (if ((ph2 == "field")) then (__S(row(nil, G.moveLabel(nil, m), "Marker")) .. __S(row(nil, G.label(nil, "back"), (__S(G.fieldName(nil, G.sim)) .. " field")))) else (if ((ph2 == "bowl")) then row(nil, (__S((__S(G.label(nil, "l")) .. " ")) .. __S(G.label(nil, "r"))), "Aftertouch") else "")))))
end
_16.innerHTML = _18
end
end
end
do
local _19 = G._S2(nil, "legend")
_19.hidden = (((not not __T(G.screen) or not not __T(G.replay)) or ((G.pointer(nil)) and not __T(duo))) or not __T(G._S2(nil, "legend").innerHTML))
end
do
local _20 = G._S2(nil, "score")
_20.hidden = (not not __T(G.lesson) and not not __T(G.screen))
end
do
local _21 = (if __T(live) then (not __T(duo)) else live)
G.touchUI(nil, (if __T(_21) then (not __T(G.replay)) else _21))
end
G.strip2(nil)
end
G.visual = function(self, e, v)
local _1 = v.b
local bx = _1[0]
local by = _1[1]
local bz = _1[2]
if ((e.type == "release")) then
G.fx.colour:set(G.COLOURS[e.kind])
G.fx:cut()
G.fx:puff((-8.1), 0.05, (-0.3), 6, 1.1, 16047280)
end
do
if ((e.type == "bounce")) then
local h = math.min(1, ((if __T(e.v) then e.v else 3) / 6))
local pitch = (not __T(v.hit))
if ((h > 0.2)) then
G.fx:puff(((if e.x ~= nil then e.x else bx) - (if __T(pitch) then 0.35 else 0)), 0.05, (if e.z ~= nil then e.z else bz), (if __T(pitch) then 4 else __TRUNC((3 + (h * 5)))), (if __T(pitch) then 0.6 else (0.7 + (h * 0.6))), (if (((math.abs(bz) < 1.8)) and ((math.abs(bx) < 12))) then 16777215 else 13624992))
end
if (((h > 0.3)) and ((math.abs(bz) > 2.1))) then
G.fx:clip((if e.x ~= nil then e.x else bx), (if e.z ~= nil then e.z else bz), __TRUNC((5 + (h * 7))), (0.6 + (h * 0.6)))
end
end
end
do
if ((e.type == "hit")) then
local p = (if ((e.kind == "defend")) then 0.2 else G.clamp4(nil, (e.q * (0.45 + (e.power * 0.7))), 0.25, 1))
G.fx:impact(bx, by, bz, p, (-math.cos(e.ang)), math.sin(e.ang))
G.fx.colour:set((if ((e.grade == "Perfect")) then 16761390 else 16774364))
G.fx:puff(8.7, 0.05, 0.3, __TRUNC((4 + (p * 5))), (0.8 + (p * 0.5)))
G.follow = {x = (-math.cos(e.ang)), z = math.sin(e.ang), t = 0, soft = (e.kind == "defend")}
if ((p > 0.6)) then
G.shake = (0.16 * p)
G.punch = p
end
end
end
if ((e.type == "edge")) then
G.fx:impact(bx, by, bz, 0.25)
G.follow = {x = (-math.cos(e.ang)), z = math.sin(e.ang), t = 0}
end
do
if ((e.type == "stumps")) then
local s
do
local _2 = math.sign(bx)
s = (if __T(_2) then _2 else 1)
end
G.world:shatter(s, s, e.clean)
G.fx:impact((s * G.END), 0.5, 0, 0.8, s)
G.fx:puff((s * G.END), 0.1, 0, 8, 1.1)
G.shake = 0.3
end
end
if (((e.type == "field1")) or ((e.type == "drop"))) then
G.fx:puff(bx, 0.05, bz, 5, 0.9, 13624992)
G.fx:clip(bx, bz, 14, 1)
end
if (((e.type == "six")) or ((e.type == "four"))) then
G.fx:confetti(e.x, e.z)
G.fx:clip(e.x, e.z, 16, 1.2)
end
do
if ((e.type == "six")) then
local d
do
local _3 = __HYPOT(e.x, e.z)
d = (if __T(_3) then _3 else 1)
end
local ux = (e.x / d)
local uz = (e.z / d)
__A({[0]=__A({[0]=0, 16761390}, 2), __A({[0]=9, 15226157}, 2), __A({[0]=(-8), 6279368}, 2), __A({[0]=3, 16761390}, 2)}, 4):forEach(function(_, _p0, i)
local s = _p0[0]
local c_ = _p0[1]
return G.fx:firework(((ux * 66) - (uz * s)), (15 + (math.fmod(i, 2) * 5)), ((uz * 66) + (ux * s)), (0.05 + (i * 0.28)), c_)
end)
end
end
end
G.clamp4 = function(_, v, a, b)
return math.max(a, math.min(b, v))
end
G.camera = function(self, dt, v, rate)
G.snapped = G.snap
local wide = G.cam.aspect
local e = G.V5
local l = G.V22
local _1 = v.b
local bx = _1[0]
local by = _1[1]
local bz = _1[2]
local side = G.sim.view
local fov2 = 38
local k = 5
local base2 = function(_)
do
if ((side > 0)) then
local m = G.opt.cam
e:set(__UNP(__A({[0]=G.LENS.bat.eye, __A({[0]=18.5, 5.2, 0}, 3), __A({[0]=14.2, 1.25, (-0.25)}, 3)}, 3)[m]))
l:set(__UNP(__A({[0]=G.LENS.bat.at, __A({[0]=0, 0.1, 0}, 3), __A({[0]=(-4), 0.7, 0}, 3)}, 3)[m]))
fov2 = __A({[0]=G.LENS.bat.fov, 34, 44}, 3)[m]
else
local m = G.opt.bcam
e:set(__UNP(__A({[0]=__A({[0]=(-18.6), 3.4, 0.7}, 3), G.LENS.bowl.eye, __A({[0]=(-16.4), 2.1, 1}, 3)}, 3)[m]))
l:set(__UNP(__A({[0]=__A({[0]=6, 0.7, 0.1}, 3), G.LENS.bowl.at, __A({[0]=6, 0.9, 0.1}, 3)}, 3)[m]))
fov2 = __A({[0]=27, G.LENS.bowl.fov, 32}, 3)[m]
end
end
end
do
if ((G.mode == "demo")) then
G.menuT += (((if ((G.screen == "title")) then 0 else 1) - G.menuT) * (if __T(G.snap) then 1 else (1 - math.exp(((-dt) * 3.2)))))
local x = G.lane.x
local q = G.menuT
local o = (x - 8)
local d = (math.sin((o * 0.37)) * 0.1)
e:set((((x - 5.8) - (q * 1.1)) + (d * 0.5)), ((1.1 + (q * 0.34)) + (math.sin((o * 0.47)) * 0.02)), (((-4.3) - (q * 0.5)) + (d * 0.25)))
l:set(((x + 0.87) + (q * 0.9)), (0.68 + (q * 0.24)), (0.115 - (q * 1.4)))
fov2 = (34 - (q * 2))
k = 60
else
do
local _2 = (__T(G.follow) and not __T(G.follow.soft))
if _2 then
G.follow.t += (dt * rate)
_2 = ((G.follow.t > (if __T(G.replay) then 0.42 else 0.28)))
end
if _2 then
local f = G.follow
local far2 = __HYPOT((bx - 8.4), bz)
local up = ((6.2 + math.min(9, (by * 0.42))) + (far2 * 0.04))
do
if not __T(f.cut) then
f.cut = 1
local fw = l:copy(G.look2):sub(G.eye):setY(0):normalize()
if ((((fw.x * f.x) + (fw.z * f.z)) < 0.25)) then
G.snap = true
end
end
end
e:set((bx - (f.x * 16.5)), up, (bz - (f.z * 16.5)))
l:set((bx + (f.x * 2)), ((by * 0.72) + 0.5), (bz + (f.z * 2)))
fov2 = 40
k = 6
else
do
if __T(G.replay) then
if (((G.replay.kind == "six")) or ((G.replay.key < 0))) then
e:set(3.4, 1.1, 4.4)
l:set(8.6, 1, 0.1)
fov2 = 36
else
e:set(13.2, 0.75, (-2.3))
l:set(8.2, 0.8, 0.1)
fov2 = 42
end
local q = (G.replay.i / math.max(1, G.replay.key))
e.x -= (q * 0.6)
k = 20
else
base2(nil)
end
end
end
end
end
end
if __T(G.world.bough) then
G.world.bough.visible = ((((((G.mode ~= "demo")) and ((side > 0))) and ((G.opt.cam == 0))) and not __T(G.follow)) and not __T(G.replay))
G.world.bough.position.z = ((wide - 2.023) * 2.11)
end
if ((wide < 1.4)) then
fov2 *= (((1.4 / wide) * 0.85) + 0.15)
end
k = (if __T(G.snap) then 1 else (1 - math.exp(((-dt) * k))))
G.eye:lerp(e, k)
G.look2:lerp(l, k)
G.snap = false
G.cam.position:copy(G.eye)
if ((G.mode ~= "demo")) then
G.cam.position.x += (math.sin((G.clock * 0.7)) * 0.02)
G.cam.position.y += (math.sin((G.clock * 0.9)) * 0.015)
end
G.shake = math.max(0, (G.shake - dt))
if __T(G.shake) then
G.cam.position.x += ((math.sin((G.clock * 70)) * G.shake) * 0.2)
G.cam.position.y += ((math.cos((G.clock * 83)) * G.shake) * 0.18)
end
G.cam:lookAt(G.look2)
fov2 = (math.min(fov2, 75) * (1 - (G.punch * 0.13)))
if ((math.abs((G.cam.fov - fov2)) > 0.05)) then
G.cam.fov = fov2
G.cam:updateProjectionMatrix()
end
if ((G.mode ~= "demo")) then
G.avatars:forEach(function(_, a, i)
if (((i == 11)) or ((i == 12))) then
do return end
end
local p = a.root.position
if (((((((side > 0)) and not __T(G.replay)) and not __T(G.follow)) and ((p.x > 10.2))) and ((math.abs(p.z) < 2.6))) or ((__HYPOT((p.x - G.eye.x), (p.z - G.eye.z)) < 1.3))) then
a.root.visible = false
end
end)
end
end
G.overs = function(_, b)
return (__S(__TRUNC((b / 6))) .. "." .. __S(math.fmod(b, 6)))
end
G.hexLin = function(_, h)
local n = W.parseInt(nil, __CM(h, "slice", 1), 16)
do
return __A({[0]=__SHR(n, 16), __BAND(__SHR(n, 8), 255), __BAND(n, 255)}, 3):map(function(_, v)
return G.lin(nil, (v / 255))
end)
end
end
G.grade = function(self, q, n, dof)
local p = G.mix(nil, G.mix(nil, 0.96, 0.79, dof), 1, n)
local c_ = q:map(function(_, v)
return (math.max(v, 0) ^ p)
end)
local l = G.lum(nil, c_)
local gn = G.step(nil, (-0.16), 0, (c_[1] - c_[0]))
c_[2] += ((math.max((math.min(c_[0], c_[1]) - c_[2]), 0) * gn) * G.mix(nil, G.mix(nil, 0.17, 0.12, dof), 0.03, n))
local sat = G.mix(nil, 1.2, 1.16, math.max((dof * 0.6), n))
c_ = c_:map(function(_, v)
return (l + ((v - l) * sat))
end)
local w = G.step(nil, 0.04, 0.42, l)
local cool = __A({[0]=G.mix(nil, 0.82, 0.76, dof), G.mix(nil, 0.98, 0.84, dof), G.mix(nil, 1.2, 1.36, dof)}, 3)
local warm = __A({[0]=1.04, 1.01, 0.955}, 3)
c_ = c_:map(function(_, v, i)
v *= G.mix(nil, G.mix(nil, cool[i], warm[i], w), 1, (n * 0.6))
do
return (v / (1 + (math.max((v - 0.7), 0) * 0.6)))
end
end)
local s = math.sqrt(math.min(1, math.max(0.0001, G.lum(nil, c_))))
local k = G.mix(nil, s, ((s * s) * (3 - (2 * s))), G.mix(nil, 0.5, 0.25, math.max(n, (dof * 0.7))))
local m = (math.min(((k * k) / (s * s)), 1.35) * 1.03)
do
return c_:map(function(_, v)
return math.max(0, (v * m))
end)
end
end
G.euclideanModulo = function(self, n, m)
do
return math.fmod((math.fmod(n, m) + m), m)
end
end
G.clamp = function(self, value, min8, max11)
do
return math.max(min8, math.min(max11, value))
end
end
G.hue2rgb = function(self, p, q, t)
if ((t < 0)) then
t += 1
end
if ((t > 1)) then
t -= 1
end
if ((t < (1 / 6))) then
do
return (p + (((q - p) * 6) * t))
end
end
if ((t < (1 / 2))) then
do
return q
end
end
if ((t < (2 / 3))) then
do
return (p + (((q - p) * 6) * ((2 / 3) - t)))
end
end
do
return p
end
end
G.map = function(_, i)
return (if ((G.mode == "duo")) then (if __T(i) then G.binds.p2 else G.binds.p1) else G.binds.solo)
end
G.phase = function(self)
local s = G.sim.state
local hb = G.sim.humans[G.sim.bat]
if ((G.mode == "duo")) then
do
return (if ((s == "play")) then "run" else "both")
end
end
if __T(hb) then
do
return (if ((s == "play")) then (if (__T(G.sim.hit) and not __T(G.sim.counted)) then "run" else "wait") else (if ((s == "through")) then "wait" else "bat"))
end
end
do
return (if ((s == "ready")) then "field" else (if ((s == "runup")) then "bowl" else "wait"))
end
end
G.pair = function(self)
if ((G.mode == "demo")) then
do return end
end
local t = G.TEAMS[G.sim.bat]
local get = function(_, i)
do
if not (G.squad:has(i)) then
local n = t.look[i]
local a = G.FIGS[("b" .. __S(n))]
G.squad:set(i, a)
G.scene:add(a.root)
end
end
do
return G.squad:get(i)
end
end
for _1, a in __ITER(G.squad:values()) do
a.root.visible = false
end
__SET(G.avatars, 11, get(nil, G.sim.inn.s))
__SET(G.avatars, 12, get(nil, G.sim.inn.ns))
end
G.say = function(self, t, d, small, cls)
if d == nil then
d = 1.3
end
if cls == nil then
cls = ""
end
local c_ = G._S2(nil, "call")
c_.textContent = t
c_.className = ""
do
do
local _ = c_.offsetWidth
end
end
c_.style:setProperty("--d", (__S(d) .. "s"))
c_.className = (__S(("show " .. __S((if __T(small) then "small " else "")))) .. __S(cls))
W.clearTimeout(nil, G.sayT)
G.sayT = W.setTimeout(nil, function(_)
c_.className = ""
return ""
end, (d * 1000))
end
G.dress = function(self, _p0, star)
local a = _p0[0]
local b = _p0[1]
if star == nil then
star = 0
end
__A({[0]=a, b}, 2):forEach(function(_, c_, i)
local q = G.CLUBS[c_]
local p = __CAT(__LIST(q.players))
local look3 = p:map(function(_, _, k)
return ((c_ * 100) + k)
end)
if (not __T(i) and __T(star)) then
p:unshift(__UNP(p:splice(star, 1)))
look3:unshift(__UNP(look3:splice(star, 1)))
end
do
local _1 = G.TEAMS[i]
_1.name = q.name
_1.short = q.short
_1.players = p
_1.css = q.css
_1.crest = q.crest
_1.look = look3
end
W.Object:assign(G.KITS[i], {hoop = false, field = nil}, q.kit)
end)
end
G.load = function(self, s)
G.paint2.slow = (-4)
G.sim = s
G.setKits(nil)
G.buf = __A({}, 0)
G.replay = nil
G.follow = nil
G.want2 = G.follow
do
local _1 = G._S2(nil, "rep")
_1.hidden = true
end
G.snap = true
G.slow = 0
G.acc = G.slow
G.kmh = 0
G.aimHold = nil
G.wait2 = 0
do
repeat
local _2 = G.fx
if _2 == nil then break end
_2:reset()
until true
end
do
repeat
local _3 = G.world
if _3 == nil then break end
_3:fixStumps()
until true
end
end
G.label = function(_, a)
return (if ((G.input == "pad")) then (if ((G.binds.pad[a] == nil)) then ({u = "↑", d = "↓", l = "←", r = "→"})[a] else G.padName(nil, G.binds.pad[a])) else G.keyName(nil, G.map(nil, 0)[a]))
end
G.pointer = function(_)
return (((G.input == "mouse")) or ((G.input == "touch")))
end
G.moveLabel = function(_, m)
return (if ((G.input == "pad")) then "Stick" else G.moveName(nil, m))
end
G.unlock = function(self)
if __T(G.ac) then
G.ac:resume()
do return end
end
local A3 = (if __T(W.window.AudioContext) then W.window.AudioContext else W.window.webkitAudioContext)
if not __T(A3) then
do return end
end
G.ac = __NEW(A3)
G.out = G.ac:createGain()
G.out.gain.value = (if __T(G.muted) then 0 else 0.7)
G.out:connect(G.ac.destination)
local src = G.ac:createBufferSource()
local f = G.ac:createBiquadFilter()
local f2 = G.ac:createBiquadFilter()
src.buffer = G.noise(nil, 3)
src.loop = true
f.type = "bandpass"
f.frequency.value = 620
f.Q.value = 0.6
f2.type = "lowpass"
f2.frequency.value = 1500
G.crowd = G.ac:createGain()
G.crowd.gain.value = 0.035
src:connect(f):connect(f2):connect(G.crowd):connect(G.out)
src:start()
end
G.enter = function(self, next)
G.unlock(nil)
G.sfx2:bat(1)
G.sfx2:swish()
local go = function(_)
G.title(nil, false)
G.wipe(nil)
G.show(nil, "title")
if __T(next) then
G.act(nil, next)
end
end
if __T(G.ready.walk) then
do
return go(nil)
end
end
G.hold = true
G.ready.hurry = G.hold
do
local _1 = G._S2(nil, "load")
_1.className = ""
end
do
local _2 = G.ready.open
local _3 = _2["then"]
_3(_2, function(_)
G.ready.hurry = false
G.hold = false
do
local _1 = G._S2(nil, "load")
_1.className = "gone"
end
go(nil)
end)
end
end
G.start = function(self, m)
do
if not __T(G.ready.done) then
G.hold = true
G.ready.hurry = G.hold
do
local _1 = G._S2(nil, "load")
_1.className = ""
end
do
local _2 = G.work
local _3 = _2["then"]
_3(_2, function(_)
G.hold = false
do
local _1 = G._S2(nil, "load")
_1.className = "gone"
end
end)
end
end
end
G.mode = m
G.paused = false
G.unlock(nil)
G.lesson = nil
G.wipe(nil)
G.dress(nil, G.opt.clubs, G.opt.star)
G.balls = 0
if ((m == "solo")) then
G.load(nil, __NEW(G.Sim, {level = G.opt.level, overs = G.opt.overs, humans = __A({[0]=true, false}, 2), first = (if ((G.opt.first == "bat")) then 0 else 1)}))
end
if ((m == "duo")) then
G.load(nil, __NEW(G.Sim, {level = 1, overs = G.opt.overs, humans = __A({[0]=true, true}, 2), first = (if ((G.opt.first == "bat")) then 0 else 1)}))
end
if ((m == "netbat")) then
G.load(nil, __NEW(G.Sim, {level = G.opt.level, humans = __A({[0]=true, false}, 2), net = "bat", first = 0}))
end
if ((m == "netbowl")) then
G.load(nil, __NEW(G.Sim, {level = G.opt.level, humans = __A({[0]=true, false}, 2), net = "bowl", first = 1}))
end
if ((m == "train")) then
do
return G.startLesson(nil, 0)
end
end
G.show(nil, nil)
G.say(nil, (if ((m == "solo")) then (if ((G.opt.first == "bat")) then "Bat first" else "Bowl first") else (if ((m == "duo")) then "Play!" else "Nets")), 1.1)
end
G.swapScheme = function(_)
G.binds.solo = __ASSIGN({}, (if ((G.binds.solo.u == "KeyW")) then G.ARROWS else G.WASD))
G.save(nil)
end
G.lefty = function(_)
return (G.opt.touch.side == "left")
end
G.setGfx = function(_)
local l = G.LEVEL_OF[G.opt.gfx]
if ((l == nil)) then
G.paint2.lock = false
else
G.paint2:set(l, true)
end
G.detail(nil)
end
G.moveName = function(_, m)
return (if (G.same(nil, m, G.ARROWS)) then "Arrows" else (if (G.same(nil, m, G.WASD)) then "WASD" else __CM(G.MOVES:map(function(_, k)
return G.keyName(nil, m[k])
end), "join", " ")))
end
G.night = function(_, now2)
do
local _2 = G.world
local _1 = (G.mode == "demo")
_2:setNight((if _1 then _1 else G.opt.night), now2)
end
G.ballMat.color:set((if __T(G.opt.night) then 16776170 else 14826286))
G.ballMat.emissive:set((if __T(G.opt.night) then 6974048 else 5902092))
end
G.mute = function(self, m)
G.muted = m
if __T(G.out) then
G.out.gain:setTargetAtTime((if __T(m) then 0 else 0.7), G.now(nil), 0.02)
end
end
G.camKey = function(_)
return (if ((((G.mode ~= "demo")) and __T(G.sim)) and not ((G.sim.view > 0))) then "bcam" else "cam")
end
G.talk = function(self, live)
local ph2 = (if ((((__T(live) and __T(G.sim.inn)) and not __T(G.lesson)) and ((G.mode ~= "duo"))) and ((G.balls <= 4))) then G.phase(nil) else "")
local t
do
local _1
repeat
local _2 = G.COACH
local _3 = _2[ph2]
if _3 == nil then break end
_1 = _3(_2)
until true
t = (if __T(_1) then _1 else "")
end
do
if ((t ~= G.hinted)) then
G.hinted = t
do
local _4 = G._S2(nil, "hint")
_4.innerHTML = t
end
do
local _5 = G._S2(nil, "hint")
_5.hidden = (not __T(t))
end
end
end
local b = G._S2(nil, "bubble")
local h = G.sim.hit
local on
do
local _6 = (if __T(live) then (G.mode ~= "duo") else live)
local _7 = (if __T(_6) then (G.phase(nil) == "run") else _6)
local _8 = (if __T(_7) then h else _7)
local _9 = (if __T(_8) then G.sim.plan else _8)
local _10 = (if __T(_9) then (h.t > 0.12) else _9)
local _11 = (if __T(_10) then (h.t < 3.2) else _10)
on = (if __T(_11) then (not __T(G.sim.run.on)) else _11)
end
local s = ""
if __T(on) then
s = (if (((h.t + 2.6) < G.sim.plan.back)) then "RUN!" else "WAIT!")
end
if ((s ~= G.called)) then
G.called = s
b.hidden = (not __T(s))
b.firstChild.textContent = s
b.className = (if ((s == "RUN!")) then "go" else "")
end
do
if __T(s) then
local p = G.avatars[12].root.position
G.V5:set(p.x, 2.1, p.z):project(G.cam)
local out2 = ((((G.V5.z > 1)) or ((math.abs(G.V5.x) > 0.85))) or ((math.abs(G.V5.y) > 0.8)))
b.style.left = (__S((if __T(out2) then 50 else ((G.V5.x + 1) * 50))) .. "%")
b.style.top = (__S((if __T(out2) then 66 else ((1 - G.V5.y) * 50))) .. "%")
end
end
end
G.touchUI = function(self, on)
if ((G.pad.hidden == on)) then
G.pad.hidden = (not __T(on))
G.dropAll(nil)
G.layout(nil)
end
if not __T(on) then
do return end
end
local p = G.phase(nil)
if ((p ~= G.tph)) then
G.tph = p
G.tbs:forEach(function(_, b, i)
local t
do
local _1
repeat
local _2 = G.LABEL[p]
if _2 == nil then break end
_1 = _2[G.TB[i][0]]
until true
t = _1
end
b.textContent = (if __T(t) then t else "")
b.classList:toggle("off", (not __T(t)))
end)
end
local cls = (__S(G.opt.touch.side) .. " " .. __S(G.input))
if ((G.pad.className ~= cls)) then
G.pad.className = cls
G.layout(nil)
end
end
G.scoreboard = function(self, sim2, speed)
local n = sim2.inn
local bt = G.TEAMS[sim2.bat]
local s = n.cards[n.s]
local o = n.cards[n.ns]
local b = sim2.bowlerCard
local net = sim2.net
local pair2 = __MOD(bt.name, G.TEAMS[sim2.bowl].name)
do
if ((G.last.bat ~= pair2)) then
G.last.bat = pair2
do
local _1 = G._S(nil, "crestA")
_1.innerHTML = G.crest(nil, sim2.bat)
end
do
local _2 = G._S(nil, "crestB")
_2.innerHTML = G.crest(nil, sim2.bowl)
end
G._S(nil, "score").style:setProperty("--a", G.TEAMS[sim2.bat].css)
G._S(nil, "score").style:setProperty("--b", G.TEAMS[sim2.bowl].css)
end
end
G.html(nil, "bat1", ("<i>▸</i>" .. __S(s.name) .. "<b>" .. __S(s.r) .. "</b><small>" .. __S(s.b) .. "</small>"))
G.html(nil, "bat2", ("<i></i>" .. __S(o.name) .. "<b>" .. __S(o.r) .. "</b><small>" .. __S(o.b) .. "</small>"))
G.html(nil, "total", (if __T(net) then "<em>Nets</em>" else ("<em>" .. __S(bt.short) .. "</em>" .. __S(G.flip(nil, n.runs)) .. "<u>/</u>" .. __S(G.flip(nil, n.wkts)))))
G.set(nil, "ovs", (if __T(net) then (__S(n.balls) .. " ball" .. __S((if ((n.balls == 1)) then "" else "s"))) else (__S(G.overs(nil, n.balls)) .. " overs")))
local left = ((sim2.overs * 6) - n.balls)
local need = (sim2.target - n.runs)
G.set(nil, "rate", (if __T(net) then "" else (if __T(sim2.target) then (if ((need > 0)) then ("Need " .. __S(need) .. " from " .. __S(left)) else "Target reached") else (if __T(n.balls) then ("Run rate " .. __S(__CM(((n.runs / n.balls) * 6), "toFixed", 1))) else (__S(sim2.overs) .. " overs a side")))))
G.html(nil, "bowl1", (__S(b.name) .. "<b>" .. __S(b.w) .. "-" .. __S(b.runs) .. "</b><small>" .. __S(G.overs(nil, b.balls)) .. "</small>"))
G.set(nil, "speed", (if __T(speed) then ("Delivery speed " .. __S(__CM(speed, "toFixed", 1)) .. " km/h") else (if ((b.kind == "spin")) then "Slow bowler" else "Fast bowler")))
local log = __CM(n.log, "slice", (-9))
G.html(nil, "this", ("<span>This over</span>" .. __S(__CM(__CM(log, "concat", W.Array(nil, math.max(0, (6 - __L(log)))):fill("")):map(function(_, x)
return ("<i class=\"" .. __S((if ((x == "W")) then "w" else (if (((x == "4")) or ((x == "6"))) then ("x" .. __S(x)) else ""))) .. "\">" .. __S((if ((x == "0")) then "•" else x)) .. "</i>")
end), "join", ""))))
end
G.radar = function(self, sim2, wedge)
do
local _1 = G.tick
G.tick = _1 + 1
if __T(math.fmod(_1, 3)) then
do return end
end
end
local c_ = G._S(nil, "radar")
local g = c_:getContext("2d")
local W2 = 300
local r = 138
local k = (r / G.R)
local up = (if ((sim2.view > 0)) then (-1) else 1)
local X = function(_, x, z)
return ((W2 / 2) + ((z * up) * k))
end
local Y = function(_, x)
return ((W2 / 2) - ((x * up) * k))
end
g:clearRect(0, 0, W2, W2)
do
for _2, _3 in __ITER(__A({[0]=__A({[0]=150, "#16233f"}, 2), __A({[0]=146, "#fffaf0"}, 2), __A({[0]=141.5, "#16233f"}, 2)}, 3)) do
local q = _3[0]
local c2 = _3[1]
g.fillStyle = c2
g:beginPath()
g:arc((W2 / 2), (W2 / 2), q, 0, 7)
g:fill()
end
end
g.fillStyle = "#5f9630"
g:beginPath()
g:arc((W2 / 2), (W2 / 2), r, 0, 7)
g:fill()
g:save()
g:clip()
g.fillStyle = "#76a83a"
for i = 0, 6 do
g:fillRect(((i * 48) - 8), 0, 24, W2)
end
g:restore()
g.strokeStyle = "#fff4dc88"
g:setLineDash(__A({[0]=6, 6}, 2))
g.lineWidth = 2
g:beginPath()
g:ellipse((W2 / 2), (W2 / 2), (27 * k), (33 * k), 0, 0, 7)
g:stroke()
g:setLineDash(__A({}, 0))
do
if __T(wedge) then
local cx = X(nil, 8.4, 0)
local cy = Y(nil, 8.4)
local th = math.atan2((math.cos(wedge.ang) * up), (math.sin(wedge.ang) * up))
g:save()
g:beginPath()
g:arc((W2 / 2), (W2 / 2), r, 0, 7)
g:clip()
g.fillStyle = (if __T(wedge.auto) then "#ffc22e55" else "#ffc22ecc")
g:beginPath()
g:moveTo(cx, cy)
g:arc(cx, cy, 300, (th - 0.24), (th + 0.24))
g:fill()
g:restore()
end
end
g.fillStyle = "#ecd59c"
g:fillRect(((W2 / 2) - 5), (((W2 / 2) - (G.END * k)) - 2), 10, (((G.END * 2) * k) + 4))
local dot = function(_, x, z, q, col4, ring)
g:beginPath()
g:arc(X(nil, x, z), Y(nil, x), q, 0, 7)
g.fillStyle = col4
g:fill()
g.lineWidth = 2.5
g.strokeStyle = ring
g:stroke()
end
for _4, f in __ITER(sim2.fielders) do
dot(nil, f.x, f.z, 7, G.TEAMS[sim2.bowl].css, "#16233f")
end
for _5, b2 in __ITER(sim2.batters) do
dot(nil, b2.x, b2.z, 5, "#fff4dc", "#16233f")
end
local b = sim2.ball
if ((b.held == nil)) then
dot(nil, b.x, b.z, 5, "#ff3b2a", "#fff")
end
end
G.bowling = function(self, sim2, on)
do
local _1 = G._S(nil, "dials")
_1.hidden = (not __T(on))
end
if not __T(on) then
do return end
end
local g = G._S(nil, "dial"):getContext("2d")
local c_ = sim2.curl
g:clearRect(0, 0, 160, 160)
g.lineWidth = 6
g.fillStyle = "#fff4dc"
g.strokeStyle = "#16233f"
g.lineWidth = 4
g:beginPath()
g:arc(80, 80, 77, 0, 7)
g:fill()
g:stroke()
g.lineWidth = 3.5
g:beginPath()
g:arc(80, 80, 70, 0, 7)
g:stroke()
g.strokeStyle = "#16233f44"
g.lineWidth = 2
g:beginPath()
g:moveTo(80, 18)
g:lineTo(80, 142)
g:moveTo(18, 80)
g:lineTo(142, 80)
g:stroke()
local x = (80 + ((c_ * sim2.view) * (-52)))
g.lineCap = "round"
do
for _2, _3 in __ITER(__A({[0]=__A({[0]="#5a4116", 15}, 2), __A({[0]="#f7c02c", 10.5}, 2)}, 2)) do
local c2 = _3[0]
local w = _3[1]
g.fillStyle = c2
g.strokeStyle = c2
g.lineWidth = w
g:beginPath()
g:moveTo(80, 128)
g:quadraticCurveTo(80, 80, x, 42)
g:stroke()
g:beginPath()
g:arc(x, 42, (6 + (w / 1.9)), 0, 7)
g:fill()
end
end
g.fillStyle = "#ffe9a0"
g:beginPath()
g:arc((x - 3), 39, 4, 0, 7)
g:fill()
local _4 = sim2:green()
local a = _4[0]
local b = _4[1]
local key = (__S(a) .. "")
do
if ((G.DIAL.cur ~= key)) then
G.DIAL.cur = key
local p = function(_, v)
return (__S(__CM((v * 100), "toFixed", 1)) .. "%")
end
do
local _5 = G._S(nil, "timing").style
_5.background = ("linear-gradient(0deg,#f43c20 0 " .. __S(p(nil, G.OKAY)) .. ",#fcc224 " .. __S(p(nil, G.OKAY)) .. " " .. __S(p(nil, a)) .. ",#22b861 " .. __S(p(nil, a)) .. " " .. __S(p(nil, b)) .. ",#d8362a " .. __S(p(nil, b)) .. ")")
end
end
end
local m = (if sim2.rel ~= nil then sim2.rel else sim2.meter)
do
local _6 = G._S(nil, "needle").style
_6.bottom = (__S((math.min(1, (if (((sim2.state == "runup")) or ((sim2.state == "ball"))) then m else 0)) * 100)) .. "%")
end
G._S(nil, "timing").classList:toggle("good", ((((sim2.rel ~= nil)) and ((sim2.rel >= a))) and ((sim2.rel <= b))))
end
G.keyName = function(_, c_)
local _1 = ({Space = "Space", ShiftLeft = "Shift", ShiftRight = "R Shift", ControlLeft = "Ctrl", ArrowUp = "↑", ArrowDown = "↓", ArrowLeft = "←", ArrowRight = "→", Slash = "/", Comma = ",", Period = ".", Semicolon = ";", Quote = "'", BracketLeft = "[", BracketRight = "]", Backquote = "`", Minus = "-", Equal = "=", Backslash = "\\"})[c_]
return (if __T(_1) then _1 else __CM(__CM(c_, "replace", __RE("^(Key|Digit)", ""), ""), "replace", "Numpad", "Num "))
end
G.fieldName = function(_, sim2)
return G.FIELDS[sim2.field].name
end
G.strip2 = function(self)
local cam2 = G.opt[G.camKey(nil)]
local split = (if ((G.sim.view > 0)) then "</span><span class=\"paper\">" else "")
local k = __CM(__A({[0]=cam2, G.opt.night, G.opt.mute, (G.input == "pad"), split}, 5), "join")
if ((k == G.stripKey)) then
do return end
end
G.stripKey = k
do
local _1 = G._S2(nil, "strip")
_1.innerHTML = ("<span class=\"paper\"><button data-k=\"KeyV\" aria-label=\"Camera " .. __S(G.CAMS[cam2]) .. ", change\">" .. __S(G.CAM) .. __S(G.CAMS[cam2]) .. "</button>" .. __S(split) .. "<button data-k=\"KeyN\" aria-label=\"" .. __S((if __T(G.opt.night) then "Night" else "Day")) .. ", change\">" .. __S((if __T(G.opt.night) then G.SUN2 else G.MOON)) .. "</button><button data-k=\"KeyM\" aria-label=\"Sound " .. __S((if __T(G.opt.mute) then "off" else "on")) .. ", change\">" .. __S(G.SND(nil, (not __T(G.opt.mute)))) .. "</button><button data-k=\"menu\" aria-label=\"Pause and menu\"><svg viewBox=\"0 0 28 28\"><path d=\"M4 7.500q10-2 20 0M4 14q10 1.500 20 0M4 20.500q10-1.500 20 .5\" stroke=\"#16233f\" stroke-width=\"3\" stroke-linecap=\"round\" fill=\"none\"/></svg></button></span>")
end
end
G.lin = function(_, v)
return (if ((v <= 0.04045)) then (v / 12.92) else (((v + 0.055) / 1.055) ^ 2.4))
end
G.mix = function(_, a, b, k)
return (a + ((b - a) * k))
end
G.lum = function(_, c_)
return (((0.3 * c_[0]) + (0.59 * c_[1])) + (0.11 * c_[2]))
end
G.step = function(_, a, b, v)
v = math.min(1, math.max(0, ((v - a) / (b - a))))
do
return ((v * v) * (3 - (2 * v)))
end
end
G.padName = function(_, b)
local _1 = __A({[0]="A", "B", "X", "Y", "LB", "RB", "LT", "RT", "View", "Menu", "LS", "RS", "Up", "Down", "Left", "Right", "Home"}, 17)[b]
return (if _1 ~= nil then _1 else ("B" .. __S(b)))
end
G.noise = function(self, s)
local b = G.ac:createBuffer(1, (G.ac.sampleRate * s), G.ac.sampleRate)
local d = b:getChannelData(0)
for i = 0, math.ceil(__L(d)) - 1 do
__SET(d, i, ((math.random() * 2) - 1))
end
do
return b
end
end
G.title = function(_, on)
if __T(on) then
G.intro = true
G.hid = G.scene.children:filter(function(_, o)
local _1 = (((o ~= G.front.root)) and not __T(__PROP(o, "isLight")))
return (if _1 then o.visible else _1)
end)
G.hid:forEach(function(_, o)
o.visible = false
return false
end)
G.front.root.visible = true
else
G.intro = false
G.front.root.visible = false
G.hid:forEach(function(_, o)
o.visible = true
return true
end)
G.cam:clearViewOffset()
G.cam.rotation:set(0, 0, 0)
G.cam.fov = 34
G.snap = true
end
G.size(nil)
end
G.same = function(_, m, q)
return G.MOVES:every(function(_, k)
return (m[k] == q[k])
end)
end
G.now = function(_)
return G.ac.currentTime
end
G.clamp2 = function(_, v, a, b)
return math.max(a, math.min(b, v))
end
G.dropAll = function(self)
G.stickId = nil
G.dropStick(nil)
G.press(nil, (-1))
G.actId = nil
end
G.layout = function(self)
G.tbs:forEach(function(_, b, i)
local q = G.spot(nil, i)
b.style.cssText = ("left:" .. __S(q.x) .. "px;top:" .. __S(q.y) .. "px;width:" .. __S((q.r * 2)) .. "px;height:" .. __S((q.r * 2)) .. "px;font-size:" .. __S((q.r * 0.44)) .. "px")
end)
end
G._S = function(_, id)
return W.document:getElementById(id)
end
G.crest = function(_, t)
return G.TEAMS[t].crest
end
G.html = function(_, id, t)
do
if ((G.last[id] ~= t)) then
__SET(G.last, id, t)
do
local _1 = G._S(nil, id)
_1.innerHTML = t
end
end
end
end
G.flip = function(_, v)
return __CM(__CAT(__LIST(__S(v))):map(function(_, c_)
return ("<s>" .. __S(c_) .. "</s>")
end), "join", "")
end
G.set = function(_, id, t)
do
if ((G.last[id] ~= t)) then
__SET(G.last, id, t)
do
local _1 = G._S(nil, id)
_1.textContent = t
end
end
end
end
G.SND = function(_, on)
return ("<svg viewBox=\"0 0 28 28\"><path d=\"M3 10.500h5l6-5v17l-6-5H3z\" fill=\"#16233f\"/><path d=\"" .. __S((if __T(on) then "M18 10v8M22.500 7v14" else "M18 10.500l7 7M25 10.500l-7 7")) .. "\" stroke=\"#16233f\" stroke-width=\"2.400\" stroke-linecap=\"round\"/></svg>")
end
G.wrap = function(_, a)
return math.atan2(math.sin(a), math.cos(a))
end
G.size = function(_)
G.paint2:size()
do
if (__T(G.intro) and __T(G.front)) then
local f = G.front:fit(G.cam)
local el = W.document:querySelector(".front")
if __T(el) then
G.placePage(nil, el, f)
end
else
G.cam.aspect = (W.innerWidth / W.innerHeight)
G.cam:updateProjectionMatrix()
end
end
G.layout(nil)
end
G.dropStick = function(self)
if (((G.stickId ~= nil)) and ((__HYPOT(G.stick.x, G.stick.y) > 0.3))) then
G.aimHold = {x = G.stick.x, y = G.stick.y}
end
G.stickId = nil
G.stick.y = 0
G.stick.x = 0
G.base.style.cssText = ""
G.knob.style.transform = ""
G.base.classList:remove("live")
end
G.press = function(self, i)
if ((G.cur >= 0)) then
G.held:delete(("t:" .. __S(G.curAct)))
G.tbs[G.cur].classList:remove("on")
end
G.cur = i
G.curlX = 0
if ((i >= 0)) then
G.curAct = G.SEND(nil, G.tph, G.TB[i][0])
G.held:add(("t:" .. __S(G.curAct)))
G.tapped:add(("t:" .. __S(G.curAct)))
G.tbs[i].classList:add("on")
end
end
G.spot = function(_, i)
local k = G.scaleT(nil)
local f = (if (G.lefty(nil)) then 1 else (-1))
local x = (if (G.lefty(nil)) then (W.innerWidth - (168 * k)) else (168 * k))
local y = (W.innerHeight - (200 * k))
do
return {x = (x + ((G.TB[i][1] * k) * f)), y = (y + (G.TB[i][2] * k)), r = ((if ((i == 3)) then 48 else (if ((i == 4)) then 31 else 38)) * k)}
end
end
G.SEND = function(_, p, a)
return (if ((p == "run")) then (if ((a == "a")) then "run" else "back") else (if (((p == "field")) and ((a == "run"))) then "back" else a))
end
G.scaleT = function(_)
return (__A({[0]=0.84, 1, 1.18}, 3)[G.opt.touch.size] * (if ((W.innerHeight < 480)) then 0.76 else 1))
end
G.cloneUniforms = function(self, src)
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
end
G.cloneUniformsGroups = function(self, src)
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
end
G.generateUUID = function(self)
local d0 = __TRUNC((math.random() * 4294967295))
local d1 = __TRUNC((math.random() * 4294967295))
local d2 = __TRUNC((math.random() * 4294967295))
local d3 = __TRUNC((math.random() * 4294967295))
local uuid = (__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((__S((((G._lut[__BAND(d0, 255)] + G._lut[__BAND(__SHR(d0, 8), 255)]) + G._lut[__BAND(__SHR(d0, 16), 255)]) + G._lut[__BAND(__SHR(d0, 24), 255)])) .. "-")) .. __S(G._lut[__BAND(d1, 255)]))) .. __S(G._lut[__BAND(__SHR(d1, 8), 255)]))) .. "-")) .. __S(G._lut[__BOR(__BAND(__SHR(d1, 16), 15), 64)]))) .. __S(G._lut[__BAND(__SHR(d1, 24), 255)]))) .. "-")) .. __S(G._lut[__BOR(__BAND(d2, 63), 128)]))) .. __S(G._lut[__BAND(__SHR(d2, 8), 255)]))) .. "-")) .. __S(G._lut[__BAND(__SHR(d2, 16), 255)]))) .. __S(G._lut[__BAND(__SHR(d2, 24), 255)]))) .. __S(G._lut[__BAND(d3, 255)]))) .. __S(G._lut[__BAND(__SHR(d3, 8), 255)]))) .. __S(G._lut[__BAND(__SHR(d3, 16), 255)]))) .. __S(G._lut[__BAND(__SHR(d3, 24), 255)]))
do
return __CM(uuid, "toLowerCase")
end
end
G.normalize = function(self, value, array)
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
end
G.denormalize = function(self, value, array)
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
end
G.V2 = function(_, x, y, z)
return __NEW(G.Vector3, x, y, z)
end
G.clamp01 = function(_, v)
return math.max(0, math.min(1, v))
end
G.mixK = function(_, a, b, t)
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
end
G.geom = function(_, at2, index, inst)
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
end
G.mat = function(_, vs, fs, o, uniforms)
if o == nil then
o = {}
end
if uniforms == nil then
uniforms = {}
end
return __NEW(G.ShaderMaterial, __ASSIGN({}, {fog = false, side = G.DoubleSide, uniforms = __ASSIGN({}, G.U, uniforms), vertexShader = (__S(G.HEAD) .. __S(vs)), fragmentShader = (__S(G.HEAD) .. __S(fs))}, o))
end
G.G7 = function(_, h)
return ("vec3(" .. __S(__CM(G.hexLin(nil, h):map(function(_, v)
return __CM(v, "toFixed", 4)
end), "join")) .. ")")
end
G.drawing = function(_, w, h, f, o)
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
end
G.mix2 = function(_, a, b, k)
return (a + ((b - a) * k))
end
G.strip = function(self, L3, d, cols, n)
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
return (if ((e == 2)) then G.mix2(nil, b, u, ((k * k) * (3 - (2 * k)))) else (0.5 * ((((2 * b) + ((u - a) * k)) + ((((((2 * a) - (5 * b)) + (4 * u)) - v) * k) * k)) + (((((((3 * b) - a) - (3 * u)) + v) * k) * k) * k))))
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
end
G.rnd4 = function(_)
G.seed4 = math.fmod((G.seed4 * 16807), 2147483647)
return (G.seed4 / 2147483647)
end
G.pick2 = function(_, l)
return l[math.floor((G.rnd4(nil) * __L(l)))]
end
G.mergeGeometries = function(self, geometries, useGroups)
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
end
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
return {}
