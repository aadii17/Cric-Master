--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
G.Color = __CLASS("Color")
G.Sim = __CLASS("Sim")
G.Points = __CLASS("Points")
G.ShaderMaterial = __CLASS("ShaderMaterial")
G.Vector3 = __CLASS("Vector3")
G.BufferGeometry = __CLASS("BufferGeometry")
G.Sphere = __CLASS("Sphere")
G.BufferAttribute = __CLASS("BufferAttribute")
G.Layers = __CLASS("Layers")
G.Matrix4 = __CLASS("Matrix4")
G.Quaternion = __CLASS("Quaternion")
G.Euler = __CLASS("Euler")
G.InstancedMesh = __CLASS("InstancedMesh")
G.InstancedBufferAttribute = __CLASS("InstancedBufferAttribute")
G.MeshBasicMaterial = __CLASS("MeshBasicMaterial")
G.PlaneGeometry = __CLASS("PlaneGeometry")
G.Float32BufferAttribute = __CLASS("Float32BufferAttribute")
G.Uint16BufferAttribute = __CLASS("Uint16BufferAttribute")
G.Matrix3 = __CLASS("Matrix3")
G.CanvasTexture = __CLASS("CanvasTexture")
G.Vector2 = __CLASS("Vector2")
G.Mesh = __CLASS("Mesh")
G.Group = __CLASS("Group")
G.SkinnedMesh = __CLASS("SkinnedMesh")
G.Skeleton = __CLASS("Skeleton")
G.DataTexture = __CLASS("DataTexture")
G.MeshToonMaterial = __CLASS("MeshToonMaterial")
G.Texture = __CLASS("Texture")
G.MeshDepthMaterial = __CLASS("MeshDepthMaterial")
G.TorusGeometry = __CLASS("TorusGeometry")
G.SphereGeometry = __CLASS("SphereGeometry")
G.InstancedBufferGeometry = __CLASS("InstancedBufferGeometry")
G.Vector4 = __CLASS("Vector4")
G.MeshLambertMaterial = __CLASS("MeshLambertMaterial")
G.Object3D = __CLASS("Object3D")
G.Sprite = __CLASS("Sprite")
G.SpriteMaterial = __CLASS("SpriteMaterial")
G.InterleavedBufferAttribute = __CLASS("InterleavedBufferAttribute")
G.ConeGeometry = __CLASS("ConeGeometry")
G.ShapeGeometry = __CLASS("ShapeGeometry")
G.CylinderGeometry = __CLASS("CylinderGeometry")
G.BoxGeometry = __CLASS("BoxGeometry")
G.CapsuleGeometry = __CLASS("CapsuleGeometry")
G.LineSegments = __CLASS("LineSegments")
G.LineBasicMaterial = __CLASS("LineBasicMaterial")
G.RingGeometry = __CLASS("RingGeometry")
G.TubeGeometry = __CLASS("TubeGeometry")
G.LatheGeometry = __CLASS("LatheGeometry")
G.Avatar = __CLASS("Avatar")
G.CircleGeometry = __CLASS("CircleGeometry")
G.Paint = __CLASS("Paint")
G.OrthographicCamera = __CLASS("OrthographicCamera")
G.Scene = __CLASS("Scene")
G.Ready = __CLASS("Ready")
G.Fx = __CLASS("Fx")
G.Front = __CLASS("Front")
G.Lane = __CLASS("Lane")
G.World = __CLASS("World")
G.DirectionalLight = __CLASS("DirectionalLight")
G.DirectionalLightShadow = __CLASS("DirectionalLightShadow")
G.WebGLRenderTarget = __CLASS("WebGLRenderTarget")
G.PerspectiveCamera = __CLASS("PerspectiveCamera")
G.Fog = __CLASS("Fog")
G.HemisphereLight = __CLASS("HemisphereLight")
G.PointsMaterial = __CLASS("PointsMaterial")
G.Material = __CLASS("Material")
G.EventDispatcher = __CLASS("EventDispatcher")
G.Box3 = __CLASS("Box3")
G.Source = __CLASS("Source")
G.InterleavedBuffer = __CLASS("InterleavedBuffer")
G.Shape = __CLASS("Shape")
G.ShapeUtils = __CLASS("ShapeUtils")
G.Line = __CLASS("Line")
G.QuadraticBezierCurve3 = __CLASS("QuadraticBezierCurve3")
G.Camera = __CLASS("Camera")
G.Ramp = __CLASS("Ramp")
G.Light = __CLASS("Light")
G.LightShadow = __CLASS("LightShadow")
G.RenderTarget = __CLASS("RenderTarget")
G.Uint32BufferAttribute = __CLASS("Uint32BufferAttribute")
G.Path = __CLASS("Path")
G.Earcut = __CLASS("Earcut")
G.Curve = __CLASS("Curve")
G.Frustum = __CLASS("Frustum")
G.CurvePath = __CLASS("CurvePath")
G.LineCurve = __CLASS("LineCurve")
G.QuadraticBezierCurve = __CLASS("QuadraticBezierCurve")
G.EllipseCurve = __CLASS("EllipseCurve")
G.Plane = __CLASS("Plane")
G.CatmullRomCurve3 = __CLASS("CatmullRomCurve3")
G.DepthTexture = __CLASS("DepthTexture")
G.Swarm = __CLASS("Swarm")
__EXT(G.Points, G.Object3D)
__EXT(G.ShaderMaterial, G.Material)
__EXT(G.BufferGeometry, G.EventDispatcher)
__EXT(G.InstancedMesh, G.Mesh)
__EXT(G.InstancedBufferAttribute, G.BufferAttribute)
__EXT(G.MeshBasicMaterial, G.Material)
__EXT(G.PlaneGeometry, G.BufferGeometry)
__EXT(G.Float32BufferAttribute, G.BufferAttribute)
__EXT(G.Uint16BufferAttribute, G.BufferAttribute)
__EXT(G.CanvasTexture, G.Texture)
__EXT(G.Mesh, G.Object3D)
__EXT(G.Group, G.Object3D)
__EXT(G.SkinnedMesh, G.Mesh)
__EXT(G.DataTexture, G.Texture)
__EXT(G.MeshToonMaterial, G.Material)
__EXT(G.Texture, G.EventDispatcher)
__EXT(G.MeshDepthMaterial, G.Material)
__EXT(G.TorusGeometry, G.BufferGeometry)
__EXT(G.SphereGeometry, G.BufferGeometry)
__EXT(G.InstancedBufferGeometry, G.BufferGeometry)
__EXT(G.MeshLambertMaterial, G.Material)
__EXT(G.Object3D, G.EventDispatcher)
__EXT(G.Sprite, G.Object3D)
__EXT(G.SpriteMaterial, G.Material)
__EXT(G.ConeGeometry, G.CylinderGeometry)
__EXT(G.ShapeGeometry, G.BufferGeometry)
__EXT(G.CylinderGeometry, G.BufferGeometry)
__EXT(G.BoxGeometry, G.BufferGeometry)
__EXT(G.CapsuleGeometry, G.BufferGeometry)
__EXT(G.LineSegments, G.Line)
__EXT(G.LineBasicMaterial, G.Material)
__EXT(G.RingGeometry, G.BufferGeometry)
__EXT(G.TubeGeometry, G.BufferGeometry)
__EXT(G.LatheGeometry, G.BufferGeometry)
__EXT(G.CircleGeometry, G.BufferGeometry)
__EXT(G.OrthographicCamera, G.Camera)
__EXT(G.Scene, G.Object3D)
__EXT(G.DirectionalLight, G.Light)
__EXT(G.DirectionalLightShadow, G.LightShadow)
__EXT(G.WebGLRenderTarget, G.RenderTarget)
__EXT(G.PerspectiveCamera, G.Camera)
__EXT(G.HemisphereLight, G.Light)
__EXT(G.PointsMaterial, G.Material)
__EXT(G.Material, G.EventDispatcher)
__EXT(G.Shape, G.Path)
__EXT(G.Line, G.Object3D)
__EXT(G.QuadraticBezierCurve3, G.Curve)
__EXT(G.Camera, G.Object3D)
__EXT(G.Light, G.Object3D)
__EXT(G.RenderTarget, G.EventDispatcher)
__EXT(G.Uint32BufferAttribute, G.BufferAttribute)
__EXT(G.Path, G.CurvePath)
__EXT(G.CurvePath, G.Curve)
__EXT(G.LineCurve, G.Curve)
__EXT(G.QuadraticBezierCurve, G.Curve)
__EXT(G.EllipseCurve, G.Curve)
__EXT(G.CatmullRomCurve3, G.Curve)
__EXT(G.DepthTexture, G.Texture)
G.Color.__ctor = function(self, r, g, b)
self.isColor = true
self.r = 1
self.g = 1
self.b = 1
do
return self:set(r, g, b)
end
end
G.Color.set = function(self, r, g, b)
do
local _1 = 0
local _3 = ((g == nil))
if _3 then
local _2 = 0
_3 = ((b == nil))
end
if _3 then
local value = r
if (__T(value) and __T(__PROP(value, "isColor"))) then
self:copy(value)
else
if ((__TYPE(value) == "number")) then
self:setHex(value)
else
if ((__TYPE(value) == "string")) then
self:setStyle(value)
end
end
end
else
self:setRGB(r, g, b)
end
end
do
return self
end
end
G.Color.setScalar = function(self, scalar)
self.r = scalar
self.g = scalar
self.b = scalar
do
return self
end
end
G.Color.setHex = function(self, hex, colorSpace)
if colorSpace == nil then
colorSpace = G.SRGBColorSpace
end
hex = math.floor(hex)
self.r = (__BAND(__SHR(hex, 16), 255) / 255)
self.g = (__BAND(__SHR(hex, 8), 255) / 255)
self.b = (__BAND(hex, 255) / 255)
G.ColorManagement:colorSpaceToWorking(self, colorSpace)
do
return self
end
end
G.Color.setRGB = function(self, r, g, b, colorSpace)
if colorSpace == nil then
colorSpace = G.ColorManagement.workingColorSpace
end
self.r = r
self.g = g
self.b = b
G.ColorManagement:colorSpaceToWorking(self, colorSpace)
do
return self
end
end
G.Color.setStyle = function(self, style, colorSpace)
if colorSpace == nil then
colorSpace = G.SRGBColorSpace
end
local handleAlpha
handleAlpha = function(self, string_)
do
local _1 = 0
if ((string_ == nil)) then
do return end
end
end
if ((W.parseFloat(nil, string_) < 1)) then
W.console:warn((__S(("THREE.Color: Alpha component of " .. __S(style))) .. " will be ignored."))
end
end
local m
do
m = __RE("^(\\w+)\\(([^\\)]*)\\)", ""):exec(style)
if __T(m) then
local color
local name = m[1]
local components = m[2]
do
local _1 = false
repeat
if _1 or name == "rgb" then
_1 = true
end
if _1 or name == "rgba" then
_1 = true
color = __RE("^\\s*(\\d+)\\s*,\\s*(\\d+)\\s*,\\s*(\\d+)\\s*(?:,\\s*(\\d*\\.?\\d+)\\s*)?$", ""):exec(components)
if __T(color) then
handleAlpha(nil, color[4])
do
return self:setRGB((math.min(255, W.parseInt(nil, color[1], 10)) / 255), (math.min(255, W.parseInt(nil, color[2], 10)) / 255), (math.min(255, W.parseInt(nil, color[3], 10)) / 255), colorSpace)
end
end
color = __RE("^\\s*(\\d+)\\%\\s*,\\s*(\\d+)\\%\\s*,\\s*(\\d+)\\%\\s*(?:,\\s*(\\d*\\.?\\d+)\\s*)?$", ""):exec(components)
if __T(color) then
handleAlpha(nil, color[4])
do
return self:setRGB((math.min(100, W.parseInt(nil, color[1], 10)) / 100), (math.min(100, W.parseInt(nil, color[2], 10)) / 100), (math.min(100, W.parseInt(nil, color[3], 10)) / 100), colorSpace)
end
end
do break end
end
if _1 or name == "hsl" then
_1 = true
end
if _1 or name == "hsla" then
_1 = true
color = __RE("^\\s*(\\d*\\.?\\d+)\\s*,\\s*(\\d*\\.?\\d+)\\%\\s*,\\s*(\\d*\\.?\\d+)\\%\\s*(?:,\\s*(\\d*\\.?\\d+)\\s*)?$", ""):exec(components)
if __T(color) then
handleAlpha(nil, color[4])
do
return self:setHSL((W.parseFloat(nil, color[1]) / 360), (W.parseFloat(nil, color[2]) / 100), (W.parseFloat(nil, color[3]) / 100), colorSpace)
end
end
do break end
end
do
W.console:warn(("THREE.Color: Unknown color model " .. __S(style)))
end
until true
end
else
do
m = __RE("^\\#([A-Fa-f\\d]+)$", ""):exec(style)
if __T(m) then
local hex = m[1]
local size2 = __L(hex)
if ((size2 == 3)) then
do
return self:setRGB((W.parseInt(nil, __CM(hex, "charAt", 0), 16) / 15), (W.parseInt(nil, __CM(hex, "charAt", 1), 16) / 15), (W.parseInt(nil, __CM(hex, "charAt", 2), 16) / 15), colorSpace)
end
else
if ((size2 == 6)) then
do
return self:setHex(W.parseInt(nil, hex, 16), colorSpace)
end
else
W.console:warn(("THREE.Color: Invalid hex color " .. __S(style)))
end
end
else
if (__T(style) and ((__L(style) > 0))) then
do
return self:setColorName(style, colorSpace)
end
end
end
end
end
end
do
return self
end
end
G.Color.setColorName = function(self, style, colorSpace)
if colorSpace == nil then
colorSpace = G.SRGBColorSpace
end
local hex = G._colorKeywords[__CM(style, "toLowerCase")]
do
local _1 = 0
if ((hex ~= nil)) then
self:setHex(hex, colorSpace)
else
W.console:warn(("THREE.Color: Unknown color " .. __S(style)))
end
end
do
return self
end
end
G.Color.copy = function(self, color)
self.r = color.r
self.g = color.g
self.b = color.b
do
return self
end
end
G.Color.getHexString = function(self, colorSpace)
if colorSpace == nil then
colorSpace = G.SRGBColorSpace
end
do
return __CM(("000000" .. __S(__CM(self:getHex(colorSpace), "toString", 16))), "slice", (-6))
end
end
G.Color.multiplyScalar = function(self, s)
self.r *= s
self.g *= s
self.b *= s
do
return self
end
end
G.Color.setHSL = function(self, h, s, l, colorSpace)
if colorSpace == nil then
colorSpace = G.ColorManagement.workingColorSpace
end
h = G.euclideanModulo(nil, h, 1)
s = G.clamp(nil, s, 0, 1)
l = G.clamp(nil, l, 0, 1)
do
if ((s == 0)) then
do
local _1 = l
self.b = _1
local _2 = _1
self.g = _2
self.r = _2
end
else
local p = (if ((l <= 0.5)) then (l * (1 + s)) else ((l + s) - (l * s)))
local q = ((2 * l) - p)
self.r = G.hue2rgb(nil, q, p, (h + (1 / 3)))
self.g = G.hue2rgb(nil, q, p, h)
self.b = G.hue2rgb(nil, q, p, (h - (1 / 3)))
end
end
G.ColorManagement:colorSpaceToWorking(self, colorSpace)
do
return self
end
end
G.Color.getHex = function(self, colorSpace)
if colorSpace == nil then
colorSpace = G.SRGBColorSpace
end
G.ColorManagement:workingToColorSpace(G._color:copy(self), colorSpace)
do
return (((__ROUND(G.clamp(nil, (G._color.r * 255), 0, 255)) * 65536) + (__ROUND(G.clamp(nil, (G._color.g * 255), 0, 255)) * 256)) + __ROUND(G.clamp(nil, (G._color.b * 255), 0, 255)))
end
end
G.Color.add = function(self, color)
self.r += color.r
self.g += color.g
self.b += color.b
do
return self
end
end
G.Color.sub = function(self, color)
self.r = math.max(0, (self.r - color.r))
self.g = math.max(0, (self.g - color.g))
self.b = math.max(0, (self.b - color.b))
do
return self
end
end
G.Color.lerp = function(self, color, alpha)
self.r += ((color.r - self.r) * alpha)
self.g += ((color.g - self.g) * alpha)
self.b += ((color.b - self.b) * alpha)
do
return self
end
end
G.Sim.__ctor = function(self, o)
if o == nil then
o = {}
end
self.level = G.LEVELS[(if o.level ~= nil then o.level else 1)]
self.humans = (if o.humans ~= nil then o.humans else __A({[0]=true, false}, 2))
self.overs = (if o.overs ~= nil then o.overs else 2)
self.net = (if o.net ~= nil then o.net else nil)
self.seed = (if o.seed ~= nil then o.seed else __TRUNC((math.random() * 1000000000)))
self.events = __A({}, 0)
self.t = 0
self.prev = __A({[0]=G.blankInput(nil), G.blankInput(nil)}, 2)
self.drill = (if o.drill ~= nil then o.drill else {})
self.field = (if self.drill.field ~= nil then self.drill.field else 0)
self.inns = __A({}, 0)
self:innings((if o.first ~= nil then o.first else 0))
end
__ACC(G.Sim, "inn", 1, function(self)
do
return self.inns[(__L(self.inns) - 1)]
end
end)
__ACC(G.Sim, "bat", 1, function(self)
do
return self.inn.team
end
end)
__ACC(G.Sim, "bowl", 1, function(self)
do
return (1 - self.inn.team)
end
end)
__ACC(G.Sim, "target", 1, function(self)
do
return (if ((__L(self.inns) > 1)) then (self.inns[0].runs + 1) else 0)
end
end)
__ACC(G.Sim, "view", 1, function(self)
do
return (if __T(self.humans[self.bat]) then 1 else (if __T(self.humans[self.bowl]) then (-1) else 1))
end
end)
G.Sim.innings = function(self, team)
local pl = G.TEAMS[team].players
local bl = G.TEAMS[(1 - team)].players
self.inns:push({team = team, runs = 0, wkts = 0, balls = 0, extras = 0, log = __A({}, 0), cards = pl:map(function(_, name)
return {name = name, r = 0, b = 0, f = 0, x = 0, out = ""}
end), s = 0, ns = 1, next = 2, b = 0, bowlers = __A({[0]=6, 7, 8, 9, 10}, 5):map(function(_, k, i)
return {name = bl[k], kind = __A({[0]="pace", "pace", "spin", "pace", "spin"}, 5)[i], balls = 0, runs = 0, w = 0}
end)})
self.fielders = W.Array:from({length = 11}, function(_, _, i)
return {i = i, x = 0, z = 0, vx = 0, vz = 0, face = 0, act = "", actT = 0, dur = 1, side = 1}
end)
self.batters = __A({[0]=0, 1}, 2):map(function(_, i)
return {i = i, x = 0, z = 0, vx = 0, vz = 0, face = 0, act = "", actT = 0, dur = 1, side = 1, shot = nil}
end)
self.ump = {x = (-12.6), z = 0.15, vx = 0, vz = 0, face = 0, act = "", actT = 0, dur = 1, side = 1}
self:setField(self.field)
self:nextBall(true)
end
G.Sim.setField = function(self, k)
self.field = math.fmod((k + __L(G.FIELDS)), __L(G.FIELDS))
end
G.Sim.act = function(self, p, act2, dur)
p.act = act2
p.actT = 0
p.dur = dur
end
G.Sim.nextBall = function(self, fresh)
self.state = "ready"
self.st = 0
self.ball = {x = (-20), y = 1, z = 0, vx = 0, vy = 0, vz = 0, held = 0, on = false}
self.mark = {x = 4.4, z = (-0.12)}
self.curl = 0
self.meter = 0
self.key = nil
self.rel = nil
self.shot = nil
self.plan = nil
self.run = {on = false, p = 0, v = 1, n = 0, q = 0}
self.hit = nil
self.dead = 0
self.result = nil
self.noball = false
self.aim = nil
self.pressed = nil
self.ai = nil
self.thrown = nil
self.swapEnds = false
if __T(self.drill.mark) then
W.Object:assign(self.mark, self.drill.mark)
end
local _1 = self.batters
local s = _1[0]
local n = _1[1]
do
s.x = 8.72
s.z = 0.42
s.vx = 0
s.vz = 0
s.face = ((-math.pi) / 2)
s.act = "stance"
s.actT = 0
s.dur = 99
s.shot = nil
local _ = s
end
do
n.x = (-8.75)
n.z = 2.1
n.vx = 0
n.vz = 0
n.face = 0
n.act = ""
n.shot = nil
local _ = n
end
do
if __T(fresh) then
do
for _2, f in __ITER(self.fielders) do
do
local _3 = self:home(f)
f.x = _3[0]
f.z = _3[1]
end
f.vz = 0
f.vx = 0
end
end
end
end
do
self.ump.x = (-12.6)
self.ump.z = 0.15
self.ump.face = 0
self.ump.act = ""
local _ = self.ump
end
self:emit("ready")
end
G.Sim.green = function(self)
do
return (if ((self.kind == "effort")) then G.GREEN_FAST else G.GREEN2)
end
end
G.Sim.grade = function(self, m)
local g = self:green()
do
return (if ((m >= 1)) then "over" else (if (((m >= g[0])) and ((m <= g[1]))) then "perfect" else (if ((m > g[1])) then "late" else (if ((m >= G.OKAY)) then "good" else "early"))))
end
end
G.Sim.fit = function(self, ang, y, z)
local a = (math.abs(ang) / G.D2R)
local f = 1
if ((y > 1.02)) then
f -= (if ((a < 40)) then 0.2 else 0)
else
if ((y < 0.4)) then
f -= (if ((a > 75)) then 0.22 else 0)
end
end
if ((z < (-0.28))) then
f -= (if ((ang > 0.35)) then 0.25 else 0)
else
if ((z > 0.14)) then
f -= (if ((ang < (-0.35))) then 0.25 else 0)
end
end
do
return f
end
end
G.Sim.out = function(self, how, text, who, runs)
if who == nil then
who = self.inn.s
end
if runs == nil then
runs = 0
end
if (__T(self.drill.safe) or ((__T(self.net) and ((how ~= "x"))) and ((self.net == "bat")))) then
self:emit("beaten", {how = how, text = text})
self.state = "play"
self.dead = 1.4
self:dot()
do return end
end
local n = self.inn
local c_ = self.bowlerCard
self:legal()
n.runs += runs
c_.runs += runs
self.striker.r += runs
n.wkts += 1
n.log:push("W")
local card2 = n.cards[who]
card2.out = text
if ((how ~= "runout")) then
c_.w += 1
end
self.result = {kind = "wicket", how = how, text = text, who = card2.name, r = card2.r, b = card2.b}
self.counted = true
self.fallen = who
self.state = "play"
self.dead = 2.6
for _1, f in __ITER(self.fielders) do
self:act(f, "cheer", 3)
end
self:act(self.ump, "out", 2.6)
self:emit("wicket", {how = how, text = text, name = card2.name, r = card2.r, b = card2.b})
end
G.Sim.second = function(self)
if ((self.state == "break")) then
self:innings((1 - self.inn.team))
end
end
G.Sim.runs = function(self, dt)
local r = self.run
if __T(r.on) then
r.p += ((r.v * dt) / G.RUN_TIME)
if ((r.p >= 1)) then
r.n += 1
r.p = 0
r.on = false
self.swapEnds = (not __T(self.swapEnds))
self:emit("ran", {n = r.n})
if __T(r.q) then
r.q = 0
r.on = true
end
else
if ((r.p <= 0)) then
r.p = 0
r.on = false
r.v = 1
end
end
end
local _1 = self.batters
local s = _1[0]
local n = _1[1]
local k = ((((r.p * r.p) * (3 - (2 * r.p))) * 0.35) + (r.p * 0.65))
local a = (if __T(self.swapEnds) then (1 - k) else k)
local sx2 = (G.TO + ((G.FROM - G.TO) * a))
local nx = (G.FROM + ((G.TO - G.FROM) * a))
local sp = (if __T(r.on) then 6.4 else 0)
local dir = ((if __T(self.swapEnds) then (-1) else 1) * r.v)
do
if (__T(r.on) or __T(r.n)) then
do
for _2, _3 in __ITER(__A({[0]=__A({[0]=s, sx2, 0.95, (-dir)}, 4), __A({[0]=n, nx, 1.95, dir}, 4)}, 2)) do
local q = _3[0]
local x = _3[1]
local z = _3[2]
local d = _3[3]
q.vx = (d * sp)
q.x += ((x - q.x) * math.min(1, (dt * 14)))
q.z += ((z - q.z) * math.min(1, (dt * 5)))
q.act = ""
if __T(r.on) then
q.face = (if ((d > 0)) then 0 else math.pi)
end
end
end
else
n.x += (((G.FROM - (if ((n.x > G.FROM)) then 0 else 0)) - n.x) * 0)
end
end
end
G.Sim.step = function(self, dt, inputs)
if inputs == nil then
inputs = __A({}, 0)
end
self.t += dt
self.st += dt
local ib
do
local _1 = inputs[self.bat]
ib = (if __T(_1) then _1 else G.blankInput(nil))
end
local iw
do
local _2 = inputs[self.bowl]
iw = (if __T(_2) then _2 else G.blankInput(nil))
end
local pb = self.prev[self.bat]
local pw = self.prev[self.bowl]
local hit2 = function(_, i, p, k)
local _1 = i[k]
return (if __T(_1) then (not __T(p[k])) else _1)
end
local hb = self.humans[self.bat]
local hw = self.humans[self.bowl]
for _3, p in __ITER(__CAT(__LIST(self.fielders), __LIST(self.batters), __A({[0]=self.ump}, 1))) do
if __T(p.act) then
p.actT += dt
if ((p.actT >= p.dur)) then
p.act = (if (((((p == self.batters[0])) and not __T(self.run.on)) and not __T(self.run.n)) and ((self.state ~= "ready"))) then "held" else "")
p.actT = 0
p.dur = 99
end
end
end
local aimW = self:world(ib)
self.aim = (if ((__HYPOT(aimW.x, aimW.z) > 0.3)) then math.atan2(aimW.z, (-aimW.x)) else nil)
do
if ((self.state == "ready")) then
local set2 = true
do
for _4, f in __ITER(self.fielders) do
local _5 = self:home(f)
local x = _5[0]
local z = _5[1]
local d = self:go(f, x, z, (if ((self.st > 2.5)) then 11 else 6), dt)
if (((f.i == 0)) and ((d > 1.2))) then
set2 = false
end
if ((__HYPOT(f.vx, f.vz) < 0.5)) then
self:turn(f, math.atan2((-f.z), (8 - f.x)), (dt * 6))
end
end
end
if ((self.st > 4)) then
set2 = true
end
self.ball.x = self.fielders[0].x
self.ball.z = self.fielders[0].z
self.ball.held = 0
do
if __T(hw) then
local w = self:world(iw)
self.mark.x = G.clamp2(nil, (self.mark.x + ((w.x * 6) * dt)), (-1.5), 8.7)
self.mark.z = G.clamp2(nil, (self.mark.z + ((w.z * 1.7) * dt)), (-1.2), 1.1)
if __T(hit2(nil, iw, pw, "back")) then
self:setField((self.field + 1))
self.st = math.min(self.st, 1)
self:emit("field", {name = G.FIELDS[self.field].name})
end
for _6, k in __ITER("abxy") do
if __T(hit2(nil, iw, pw, k)) then
self.early = k
end
end
if (__T(self.early) and not __T(iw[self.early])) then
self.early = nil
end
if ((__T(set2) and ((self.st > 0.5))) and __T(self.early)) then
self.held = self.early
self.early = nil
self:startRun(G.BALLS[self.held])
end
else
if (__T(set2) and ((self.st > (if __T(hb) then 1.15 else 0.6)))) then
self:aiBowl()
self:startRun(self.ai.kind)
end
end
end
else
do
if ((self.state == "runup")) then
self.meter = math.min(1.02, (self.meter + (dt / G.RUNUP)))
local f = self.fielders[0]
local _7 = self:home(f)
local hx = _7[0]
local hz = _7[1]
local k = math.min(1, (self.meter / 0.86))
local s = (((G.FROM - 0.35) - hx) / (G.RUNUP * 0.86))
f.x = (hx + (((G.FROM - 0.35) - hx) * k))
f.z = (hz + (((-0.72) - hz) * math.min(1, (k * 1.4))))
f.vx = (s * (if ((k < 1)) then 1 else 0.3))
f.vz = 0
f.face = 0
self.ball.x = f.x
self.ball.z = f.z
if (((self.meter > 0.6)) and ((f.act ~= "bowl"))) then
self:act(f, "bowl", 1)
end
if ((f.act == "bowl")) then
f.actT = math.min(0.5, (((self.meter - 0.6) / 0.26) * 0.5))
end
for _8, q in __ITER(self.fielders) do
if (((q.i > 1)) and not __T(q.act)) then
self:act(q, "ready", 9)
end
end
do
if __T(hw) then
local w = self:world(iw)
if ((self.rel == nil)) then
self.curl = G.clamp2(nil, (self.curl + ((w.z * 2.6) * dt)), (-1), 1)
if (not __T(iw[self.held]) or ((self.meter >= 1))) then
self.rel = self.meter
end
end
else
self.curl += (((self.ai.curl - self.curl) * dt) * 4)
if (((self.rel == nil)) and ((self.meter >= self.ai.rel))) then
self.rel = math.min(1, self.ai.rel)
end
end
end
if (((self.rel ~= nil)) and ((self.meter >= 0.86))) then
f.actT = 0.5
self:release()
end
else
do
if ((self.state == "ball")) then
local h = (dt * G.TS)
local was = self.bt
self.bt += h
self:flight(h)
if ((__T(hw) and not __T(self.bounced)) and not __T(self.ball.spin)) then
self.ball.bend += ((self:world(iw).z * 2.2) * dt)
end
if __T(hb) then
for _9, k in __ITER("abxy") do
if __T(hit2(nil, ib, pb, k)) then
self:swing(G.SHOTS[k], self.aim)
do break end
end
end
else
if ((__T(self.pressed) and ((was < self.pressed.at))) and ((self.bt >= self.pressed.at))) then
self:swing(self.pressed.type, self.pressed.aim)
else
if ((__T(self.pressed) and ((self.pressed.at <= 0))) and not __T(self.shot)) then
self:swing(self.pressed.type, self.pressed.aim)
end
end
end
if ((self.bt >= self.tc)) then
self:contact()
end
else
if ((self.state == "through")) then
self:through(dt)
else
if ((self.state == "play")) then
self:play(dt, ib, pb, hb, hit2)
end
end
end
end
end
end
end
end
do
for i = 0, 1 do
do
local _10 = inputs[i]
__SET(self.prev, i, __ASSIGN({}, (if __T(_10) then _10 else G.blankInput(nil))))
end
end
end
end
G.Sim.play = function(self, dt, ib, pb, hb, hit2)
local b = self.ball
local h = self.hit
local p = self.plan
local bw = self.fielders[0]
if ((self.dead > 0)) then
if (((b.held == nil)) and __T(b.on)) then
self:fly(b, dt)
end
self:runs(dt)
self.dead -= dt
if ((self.dead <= 0)) then
self.dead = 0
if not __T(self.counted) then
self:settle()
end
self:finishBall()
end
do return end
end
h.t += dt
if __T(hb) then
if __T(hit2(nil, ib, pb, "run")) then
self:callRun()
end
if __T(hit2(nil, ib, pb, "back")) then
self:callBack()
end
else
self:aiRun()
end
local was = self.run.on
self:runs(dt)
local T = h.t
do
if __T(self.thrown) then
local q = self.thrown
q.t += dt
local k = math.min(1, (q.t / q.dur))
b.x = (q.x + ((q.tx - q.x) * k))
b.z = (q.z + ((q.tz - q.z) * k))
b.y = ((1.4 + ((0.5 - 1.4) * k)) + ((math.sin((k * math.pi)) * q.dur) * 1.5))
if ((k >= 1)) then
self:arrive()
end
else
do
if (not __T(p) or ((T < p.t))) then
do
if ((b.held == nil)) then
local P3 = self.path
local u = (T / 0.04)
local i = math.min((__L(P3) - 1), __TRUNC(u))
local n = P3[math.min((__L(P3) - 1), (i + 1))]
local c_ = P3[i]
local k = math.min(1, (u - i))
b.vx = ((n[0] - c_[0]) / 0.04)
b.vz = ((n[2] - c_[2]) / 0.04)
b.vy = ((n[1] - c_[1]) / 0.04)
b.x = (c_[0] + ((n[0] - c_[0]) * k))
b.y = (c_[1] + ((n[1] - c_[1]) * k))
b.z = (c_[2] + ((n[2] - c_[2]) * k))
if (((((i > self.pi)) and ((i > 0))) and ((c_[1] < 0.05))) and ((P3[(i - 1)][1] > 0.09))) then
self:emit("bounce", {v = ((P3[(i - 1)][1] - c_[1]) / 0.04), x = b.x, z = b.z})
end
self.pi = i
do
if (__T(self.rope) and ((u >= (__L(P3) - 1)))) then
local six
do
local _1
repeat
local _2 = self.rope
if _2 == nil then break end
_1 = _2.six
until true
six = _1
end
self.run = {on = false, p = 0, v = 1, n = 0, q = 0}
self:score((if __T(six) then 6 else 4), (if __T(six) then "six" else "four"))
self:emit((if __T(six) then "six" else "four"), {x = b.x, z = b.z})
self.dead = 2.3
do return end
end
end
end
end
else
do
if not __T(p.done) then
p.done = true
b.x = p.x
b.z = p.z
do
b.vz = 0
local _3 = 0
b.vy = _3
b.vx = _3
end
local f = p.f
f.x += ((p.x - f.x) * 0.55)
f.z += ((p.z - f.z) * 0.55)
if (((__T(p.air) and __T(p.catch)) and not __T(self.noball)) and not __T(self.drill.safe)) then
b.held = f.i
self:act(f, "catch", 1.2)
self:emit("catch", {i = f.i})
do
return self:out("caught", (if ((f.i == 1)) then "Caught behind" else (if ((f.i == 0)) then "Caught and bowled" else "Caught")))
end
end
if __T(p.air) then
b.y = 0.04
p.pick = (T + 1.15)
p.back += 1.1
self:act(f, "dive", 0.9)
self:emit("drop")
else
p.pick = (T + (if ((p.stretch > 0.93)) then 0.7 else 0.38))
self:act(f, (if ((p.stretch > 0.93)) then "dive" else "pick"), (if ((p.stretch > 0.93)) then 0.75 else 0.45))
b.held = f.i
self:emit("field1", {i = f.i})
end
else
do
if ((T >= p.pick)) then
local f = p.f
b.held = nil
local end_ = (if (__T(self.run.on) or ((f.i ~= 1))) then p["end"] else G.END)
local d = __HYPOT((p.x - end_), p.z)
self:act(f, "throw", 0.5)
f.face = math.atan2((-p.z), (end_ - p.x))
self.thrown = {x = p.x, z = p.z, tx = end_, tz = 0, t = 0, dur = math.max(0.12, (d / 26))}
self:emit("throw")
end
end
end
end
end
end
end
end
do
for _4, f in __ITER(self.fielders) do
if ((__T(p) and ((f == p.f))) and not __T(p.done)) then
self:go(f, p.x, p.z, G.clamp2(nil, ((__HYPOT((p.x - f.x), (p.z - f.z)) - 0.6) / math.max(0.1, (p.t - T))), 1.5, 9), dt, 0.3)
if ((__T(p.air) and (((p.t - T) < 0.35))) and ((f.act ~= "catch"))) then
self:act(f, "catch", 1.2)
end
do continue end
end
if (((((f.act == "dive")) or ((f.act == "pick"))) or ((f.act == "throw"))) or (__T(p) and ((f == p.f)))) then
f.vx *= 0.85
f.vz *= 0.85
do continue end
end
do
if ((f.i == 1)) then
self:go(f, (G.END + 0.75), (-0.35), 6, dt)
else
do
if ((f == bw)) then
if (((f.act == "bowl")) and ((f.actT < 0.8))) then
f.x += (dt * 2.5)
f.vx = 2.5
do continue end
end
self:go(f, ((-G.END) - 0.7), (-0.5), 5.5, dt)
else
if ((f.act == "ready")) then
f.act = ""
end
local tx = (if __T(p) then p.x else b.x)
local tz = (if __T(p) then p.z else b.z)
local d = __HYPOT((tx - f.x), (tz - f.z))
if (((d < 26)) and ((T > 0.3))) then
self:go(f, (f.x + ((tx - f.x) * 0.35)), (f.z + ((tz - f.z) * 0.35)), 3.6, dt, 2)
else
f.vx *= 0.9
f.vz *= 0.9
end
end
end
end
end
if ((__HYPOT(f.vx, f.vz) < 0.7)) then
self:turn(f, math.atan2((b.z - f.z), (b.x - f.x)), (dt * 7))
end
end
end
do
do
local _ = was
end
end
end
G.Sim.arrive = function(self)
local q = self.thrown
local r = self.run
local end_ = q.tx
self.thrown = nil
local b = self.ball
b.held = (if ((end_ > 0)) then 1 else 0)
local k = self.fielders[b.held]
k.x = (end_ + (math.sign(end_) * 0.7))
k.z = (-0.3)
self:act(k, "gather", 0.6)
self:emit("gather")
do
if ((((__T(r.on) and ((r.p > 0.03))) and ((r.p < 0.965))) and not __T(self.drill.safe)) and not ((self.net == "bat"))) then
local strikerNear = ((end_ > 0) == (if __T(self.swapEnds) then (r.p > 0.5) else (r.p < 0.5)))
local who = (if __T(strikerNear) then self.inn.s else self.inn.ns)
local n = r.n
self:emit("stumps")
r.on = false
r.q = 0
self:out("runout", "Run out", who, n)
do
if __T(math.fmod(n, 2)) then
do
local _1 = __A({[0]=self.inn.ns, self.inn.s}, 2)
local _2 = self.inn.ns
local _3 = self.inn.s
self.inn.s = _2
self.inn.ns = _3
end
end
end
do return end
end
end
if __T(r.on) then
r.q = 0
self.dead = (((if ((r.v > 0)) then (1 - r.p) else r.p) * G.RUN_TIME) + 0.5)
do return end
end
self.dead = 0.55
end
G.Sim.settle = function(self)
self:score(self.run.n)
end
G.Sim.snap = function(self)
local f = function(_, p)
return __A({[0]=p.x, p.z, p.face, __HYPOT(p.vx, p.vz), p.act, p.actT, p.dur, p.side, (if __T(p.shot) then p.shot else nil)}, 9)
end
local b = self.ball
do
local _3 = __A({[0]=b.x, b.y, b.z}, 3)
local _4 = b.held
local _5 = self.state
local _6 = __CAT(__LIST(self.fielders:map(f)), __LIST(self.batters:map(f)), __A({[0]=f(nil, self.ump)}, 1))
local _7 = (not not __T(self.hit))
local _1
repeat
local _2 = self.result
if _2 == nil then break end
_1 = _2.kind
until true
return {b = _3, held = _4, st = _5, p = _6, hit = _7, out = (((_1 == "wicket")) and ((self.result.how == "bowled")))}
end
end
G.Sim.emit = function(self, type_, d)
if d == nil then
d = {}
end
self.events:push(__ASSIGN({}, {type = type_}, d))
end
__ACC(G.Sim, "striker", 1, function(self)
do
return self.inn.cards[self.inn.s]
end
end)
__ACC(G.Sim, "bowlerCard", 1, function(self)
do
return self.inn.bowlers[self.inn.b]
end
end)
G.Sim.world = function(self, i)
do
return (if ((self.view > 0)) then {x = i.mz, z = (-i.mx)} else {x = (-i.mz), z = i.mx})
end
end
G.Sim.home = function(self, f)
local spin = (self.bowlerCard.kind == "spin")
if ((f.i == 0)) then
do
return (if __T(spin) then __A({[0]=(-15.5), (-1.4)}, 2) else __A({[0]=(-25), (-2.2)}, 2))
end
end
if ((f.i == 1)) then
do
return (if __T(spin) then __A({[0]=11.9, (-0.25)}, 2) else __A({[0]=19.5, (-0.75)}, 2))
end
end
do
return G.FIELDS[self.field].at[(f.i - 2)]
end
end
G.Sim.startRun = function(self, kind)
self.state = "runup"
self.st = 0
self.kind = kind
self.meter = 0
self.rel = nil
self.curl = 0
self.noball = false
self:emit("runup", {kind = kind})
end
G.Sim.release = function(self)
local spin = (self.bowlerCard.kind == "spin")
local _1 = G.BALL[self.bowlerCard.kind][self.kind]
local v0 = _1[0]
local e = _1[1]
local g = self:grade(self.rel)
local calm = (if __T(self.drill.easy) then 0.3 else 1)
local err2 = (({perfect = 0.07, good = 0.28, early = 0.62, late = 0.48, over = 0.4})[g] * calm)
local b = self.ball
self.noball = (g == "over")
local v = ((v0 * (if ((g == "early")) then 0.88 else (if ((g == "good")) then 0.96 else 1))) * (1 + (self:gauss() * 0.02)))
local x03 = G.FROM
local y0 = 2.06
local z0 = (-0.5)
local px2 = G.clamp2(nil, (self.mark.x + ((self:gauss() * err2) * 2.6)), (-4), 8.8)
local pz2 = (self.mark.z + (self:gauss() * err2))
local T = ((px2 - x03) / v)
local bend2 = (if __T(spin) then (self.curl * 0.8) else (self.curl * 3.1))
do
b.x = x03
b.y = y0
b.z = z0
b.vx = v
b.vy = (((0.04 - y0) + (((0.5 * G.G) * T) * T)) / T)
b.vz = (((pz2 - z0) / T) - ((bend2 * T) / 2))
b.on = true
b.bend = bend2
b.held = nil
b.spin = spin
local _ = b
end
self.pitchAt = {x = px2, z = pz2}
self.bounced = false
self.e = e
self.deviate = (if __T(spin) then ((self.curl * 2.5) + (self:gauss() * 0.15)) else ((self.curl * 0.35) + ((self:gauss() * 0.22) * calm)))
self.tc = (if ((px2 < G.HITX)) then (T + ((G.HITX - px2) / (v * 0.86))) else ((G.HITX - x03) / v))
self.bt = 0
self.kmh = (v * 3.6)
self.state = "ball"
self.st = 0
self.bowlGrade = g
self:emit("release", {grade = g, kmh = self.kmh, noball = self.noball})
if not __T(self.humans[self.bat]) then
self:aiBat()
end
end
G.Sim.flight = function(self, dt)
local b = self.ball
b.vy -= (G.G * dt)
b.vz += ((if __T(self.bounced) then 0 else b.bend) * dt)
b.x += (b.vx * dt)
b.y += (b.vy * dt)
b.z += (b.vz * dt)
if ((not __T(self.bounced) and ((b.x >= self.pitchAt.x))) and ((b.y < 0.35))) then
self.bounced = true
b.y = 0.04
b.vy = (math.abs(b.vy) * self.e)
b.vx *= 0.86
b.vz += self.deviate
self:emit("bounce", {x = b.x, z = b.z, v = 4})
else
if (((b.y < 0.04)) and ((b.vy < 0))) then
b.y = 0.04
b.vy *= (-0.5)
end
end
end
G.Sim.swing = function(self, type_, aim)
if __T(self.shot) then
do return end
end
self.shot = {type = type_, aim = aim, e = (((self.tc - self.bt) / G.TS) - G.LEAD)}
local s = self.batters[0]
self:act(s, "shot", 0.95)
s.shot = {type = type_, ang = (if aim ~= nil then aim else 0), y = self:contactY(), early = self.shot.e}
self:emit("swing", {kind = type_})
end
G.Sim.contactY = function(self)
local b = self.ball
local p = self.pitchAt
do
if __T(self.bounced) then
local t2 = ((G.HITX - b.x) / b.vx)
do
return math.max(0.04, ((b.y + (b.vy * t2)) - ((4.9 * t2) * t2)))
end
end
end
if ((p.x >= G.HITX)) then
do
return 0.15
end
end
local T = ((p.x - G.FROM) / b.vx)
local vb = (math.abs((b.vy - (G.G * math.max(0, ((p.x - b.x) / b.vx))))) * self.e)
local t = ((G.HITX - p.x) / (b.vx * 0.86))
do
return (if __T(T) then math.max(0.04, ((vb * t) - ((4.9 * t) * t))) else T)
end
end
G.Sim.contact = function(self)
local b = self.ball
local s = self.shot
local z = b.z
local y = b.y
if not __T(s) then
do
return self:miss()
end
end
local S4 = G.SHOT[s.type]
local win = ((S4.win * (if __T(self.humans[self.bat]) then self.level.win else 1)) * (if __T(self.drill.easy) then 1.3 else 1))
local n = (math.abs(s.e) / win)
if ((((((z < (-1.15))) or ((z > 0.95))) or ((y > 2))) or ((n > 1.3))) or (((n > 1)) and ((self:rnd() < 0.45)))) then
self:emit("miss", {e = s.e})
do
return self:miss()
end
end
local base2 = (if s.aim ~= nil then s.aim else G.clamp2(nil, ((-z) * (-0.9)), (-0.5), 0.5))
local late = (math.sign(s.e) * n)
if ((n > 1)) then
if (((self:rnd() < 0.12)) and not __T(self.noball)) then
self:ballTo(14, 0.02, z)
do
return self:out("bowled", "Played on")
end
end
self:emit("edge")
do
return self:launch((((if ((s.e < 0)) then (-1) else 1) * (152 + (self:rnd() * 24))) * G.D2R), (11 + (self:rnd() * 9)), (3 + (self:rnd() * 20)), 0.1, "edge")
end
end
local q = (G.clamp2(nil, (1 - ((n * n) * 0.85)), 0.1, 1) * self:fit(base2, y, z))
local grade2 = (if ((n < 0.32)) then "Perfect" else (if ((s.e > 0)) then "Early" else "Late"))
local w = (1 - q)
local ang = G.wrap(nil, ((base2 + (late * 0.62)) + (self:gauss() * (0.05 + (w * 0.2)))))
local v = ((S4.v[0] + (S4.v[1] * q)) + (if ((s.type == "defend")) then 0 else ((self.kmh - 90) * 0.03)))
local el = (S4.el[0] + ((S4.el[1] * w) * (0.35 + (self:rnd() * 0.9))))
if ((s.type == "loft")) then
el = ((35 + (self:gauss() * 3)) + ((w * 30) * (if ((self:rnd() < 0.75)) then 1 else (-0.9))))
v *= (1 - (w * 0.12))
end
self:emit("hit", {q = q, grade = grade2, kind = s.type, e = s.e, power = (v / 32)})
self:launch(ang, v, el, q, grade2)
end
G.Sim.launch = function(self, ang, v, el, q, grade2)
local b = self.ball
local e = (el * G.D2R)
b.y = math.max(0.12, math.min(b.y, 1.5))
do
b.vx = (((-math.cos(ang)) * v) * math.cos(e))
b.vz = ((math.sin(ang) * v) * math.cos(e))
b.vy = (v * math.sin(e))
b.bend = 0
local _ = b
end
self.hit = {ang = ang, v = v, el = el, q = q, grade = grade2, t = 0}
self.state = "play"
self.st = 0
self.striker.b += (if __T(self.noball) then 0 else 0)
self:act(self.fielders[0], "", 1)
self.pi = 0
local path
do
local _1 = __A({}, 0)
self.path = _1
path = _1
end
local c_ = __ASSIGN({}, b)
local bounced = (-1)
do
for i = 0, 259 do
path:push(__A({[0]=c_.x, c_.y, c_.z}, 3))
local y = c_.y
self:fly(c_, 0.04)
if ((((bounced < 0)) and ((y > 0.06))) and ((c_.y <= 0.05))) then
bounced = (i + 1)
end
if ((__HYPOT(c_.x, c_.z) >= G.R)) then
path:push(__A({[0]=c_.x, c_.y, c_.z}, 3))
self.rope = {i = (i + 1), six = (((bounced < 0)) and ((c_.y > 0.1)))}
do break end
end
self.rope = nil
if (((__HYPOT(c_.vx, c_.vz) < 0.25)) and ((c_.y < 0.06))) then
do break end
end
end
end
if ((bounced < 0)) then
bounced = __L(path)
end
local best = nil
local sp = (6.5 * (if __T(self.humans[self.bowl]) then 0.97 else self.level.field))
do
for _2, f in __ITER(self.fielders) do
local react = (if ((f.i < 2)) then 0.34 else (0.3 + (self:rnd() * 0.1)))
do
for i = 1, math.ceil(__L(path)) - 1 do
local t = (i * 0.04)
local _3 = path[i]
local x = _3[0]
local y = _3[1]
local z = _3[2]
if (((y > 2.35)) or ((__HYPOT(x, z) > (G.R - 0.4)))) then
do continue end
end
local d = math.max(0, (__HYPOT((x - f.x), (z - f.z)) - (if ((f.i == 1)) then 1.35 else 1.05)))
local can = (sp * math.max(0, (t - react)))
do
if ((d <= can)) then
local slack = (if ((can > 0)) then (d / can) else 0)
if (not __T(best) or ((t < best.t))) then
best = {f = f, t = t, i = i, x = x, z = z, y = y, air = (((i <= bounced)) and ((y > 0.12))), stretch = slack, blast = (v / (4 + __HYPOT((x - 8.4), z)))}
end
do break end
end
end
if (((((t < react)) and ((d == 0))) and ((i <= bounced))) and ((y > 0.25))) then
if (not __T(best) or ((t < best.t))) then
best = {f = f, t = t, i = i, x = x, z = z, y = y, air = true, stretch = 0.8, blast = 3}
end
do break end
end
end
end
end
end
do
if (not __T(best) and not __T(self.rope)) then
local p = path[(__L(path) - 1)]
local f = nil
local m = 1000000000
do
for _4, q2 in __ITER(self.fielders) do
local d = __HYPOT((q2.x - p[0]), (q2.z - p[2]))
if ((d < m)) then
m = d
f = q2
end
end
end
best = {f = f, t = math.max((__L(path) * 0.04), ((m / sp) + 0.4)), i = (__L(path) - 1), x = p[0], z = p[2], y = 0, air = false, stretch = 0, blast = 0}
end
end
if __T(self.drill.nofield) then
best = (if __T(self.rope) then nil else best)
end
self.plan = best
do
if __T(best) then
local p = (if __T(best.air) then G.clamp2(nil, ((0.97 - ((best.stretch * best.stretch) * 0.42)) - (math.max(0, (best.blast - 1.2)) * 0.22)), 0.2, 0.97) else 0)
best.catch = (if __T(best.air) then (self:rnd() < (p * (if __T(self.humans[self.bowl]) then 1 else (0.85 + (0.15 * self.level.field))))) else best.air)
local near = (if ((best.x > 0)) then G.END else (-G.END))
best["end"] = near
best.back = ((best.t + (if ((best.stretch > 0.93)) then 0.75 else 0.45)) + (__HYPOT((best.x - near), best.z) / 26))
end
end
end
G.Sim.fly = function(self, b, dt)
local v = __HYPOT(b.vx, b.vy, b.vz)
do
if (((b.y > 0.05)) or ((b.vy > 0.3))) then
local k = ((0.0055 * v) * dt)
b.vx -= (b.vx * k)
b.vz -= (b.vz * k)
b.vy -= ((G.G * dt) + (b.vy * k))
b.x += (b.vx * dt)
b.z += (b.vz * dt)
b.y += (b.vy * dt)
if ((b.y <= 0.04)) then
b.y = 0.04
if ((b.vy < (-1.3))) then
b.vy *= (-0.42)
b.vx *= 0.78
b.vz *= 0.78
b.hop = (-b.vy)
else
b.vy = 0
end
end
else
local h = __HYPOT(b.vx, b.vz)
local d = (math.max(0, (h - ((2.6 + (h * 0.13)) * dt))) / (if __T(h) then h else 1))
b.vx *= d
b.vz *= d
b.x += (b.vx * dt)
b.z += (b.vz * dt)
b.y = 0.04
end
end
end
G.Sim.ballTo = function(self, vx, vy, z)
do
self.ball.vx = vx
self.ball.vy = vy
self.ball.vz = ((0 - z) * 0.5)
self.ball.bend = 0
local _ = self.ball
end
end
G.Sim.miss = function(self)
self.state = "through"
self.st = 0
self.passed = false
end
G.Sim.through = function(self, dt)
local b = self.ball
local px2 = b.x
self:flight((dt * G.TS))
do
if ((not __T(self.passed) and ((b.x >= 8.62))) and ((px2 < 8.62))) then
local t = ((G.END - b.x) / b.vx)
local sz = (b.z + (b.vz * t))
local sy2 = ((b.y + (b.vy * t)) - ((4.9 * t) * t))
local hitting = (((math.abs(sz) < 0.11)) and ((sy2 < G.STUMP_H)))
local block = ((((b.z > 0.17)) and ((b.z < 0.6))) or (((math.abs(b.z) <= 0.17)) and ((self:rnd() < 0.38))))
if (__T(block) and ((b.y < 0.62))) then
b.vx = (-2.5)
b.vz = (1.4 - (self:rnd() * 3))
b.vy = 1.2
self.state = "play"
self.st = 0
self.pad = true
self.dead = 1.3
self:emit("pad")
if ((((__T(hitting) and ((self.pitchAt.z < 0.16))) and ((b.z < 0.24))) and not __T(self.noball)) and not __T(self.drill.safe)) then
do
return self:out("lbw", "LBW")
end
end
self:dot()
do return end
end
end
end
if (not __T(self.passed) and ((b.x >= G.END))) then
self.passed = true
if ((((math.abs(b.z) < 0.135)) and ((b.y < (G.STUMP_H + 0.04)))) and not __T(self.noball)) then
b.vx *= 0.3
b.vy = 1.5
self:emit("stumps")
do
return self:out("bowled", "Bowled")
end
end
if (((((b.z < (-0.98))) or ((b.z > 0.72))) and not __T(self.shot)) and not __T(self.noball)) then
self.wide = true
end
end
local k = self.fielders[1]
if ((b.x >= (k.x - 0.35))) then
b.held = 1
b.on = false
self:act(k, "gather", 0.5)
self:emit("gather")
self.state = "play"
self.dead = 0.95
if __T(self.wide) then
self.wide = false
self:extra("wide")
else
self:dot()
end
end
end
G.Sim.extra = function(self, kind)
local n = self.inn
n.runs += 1
n.extras += 1
self.bowlerCard.runs += 1
n.log:push((if ((kind == "wide")) then "Wd" else "Nb"))
self.result = {kind = kind, runs = 1}
if ((kind == "wide")) then
self:act(self.ump, "wide", 1.6)
self:emit("wide")
end
self.counted = true
end
G.Sim.legal = function(self)
local n = self.inn
local c_ = self.bowlerCard
n.balls += 1
c_.balls += 1
self.striker.b += 1
end
G.Sim.score = function(self, r, kind)
if kind == nil then
kind = ""
end
local n = self.inn
local c_ = self.bowlerCard
local s = self.striker
if __T(self.noball) then
n.runs += 1
n.extras += 1
c_.runs += 1
s.b += 1
self:act(self.ump, "noball", 1.6)
else
self:legal()
end
n.runs += r
c_.runs += r
s.r += r
if ((kind == "four")) then
s.f += 1
end
if ((kind == "six")) then
s.x += 1
end
n.log:push((__S((if __T(self.noball) then "Nb" else "")) .. __S((if __T(r) then r else (if __T(self.noball) then "" else "0")))))
self.result = {kind = (if __T(kind) then kind else "runs"), runs = r, noball = self.noball}
if __T(kind) then
self:act(self.ump, kind, 2.2)
end
do
if (__T(math.fmod(r, 2)) and not __T(kind)) then
do
local _1 = __A({[0]=n.ns, n.s}, 2)
local _2 = n.ns
local _3 = n.s
n.s = _2
n.ns = _3
end
end
end
self.counted = true
self:emit("scored", {runs = r, kind = kind, noball = self.noball})
end
G.Sim.dot = function(self)
self:score(0)
end
G.Sim.finishBall = function(self)
local n = self.inn
local lots = (if __T(self.net) then 1000000000 else (self.overs * 6))
local legal
do
local _1 = (if __T(self.result) then (not __T(self.result.noball)) else self.result)
legal = (if __T(_1) then (self.result.kind ~= "wide") else _1)
end
do
if ((self.fallen ~= nil)) then
do
if ((n.next < 11)) then
local i
do
local _2 = n.next
n.next = _2 + 1
i = _2
end
if ((self.fallen == n.s)) then
n.s = i
else
n.ns = i
end
end
end
self.fallen = nil
end
end
self.counted = false
if __T(self.net) then
n.wkts = 0
if ((n.next > 8)) then
n.next = 2
end
if ((__T(n.balls) and ((math.fmod(n.balls, 6) == 0))) and __T(legal)) then
n.b = math.fmod((n.b + 1), 5)
n.log = __A({}, 0)
end
self:emit("dead")
do
return self:nextBall()
end
end
if ((((n.wkts >= 10)) or ((n.balls >= lots))) or (__T(self.target) and ((n.runs >= self.target)))) then
self:emit("dead")
if ((__L(self.inns) > 1)) then
self.state = "over"
self.st = 0
self:emit("over", {win = self:winner()})
else
self.state = "break"
self.st = 0
self:emit("innings")
end
do return end
end
do
if (((math.fmod(n.balls, 6) == 0)) and __T(legal)) then
do
local _3 = __A({[0]=n.ns, n.s}, 2)
local _4 = n.ns
local _5 = n.s
n.s = _4
n.ns = _5
end
self:emit("overEnd", {over = (n.balls / 6)})
n.b = math.fmod((n.b + 1), 5)
n.log = __A({}, 0)
end
end
self:emit("dead")
self:nextBall()
end
G.Sim.winner = function(self)
local _1 = self.inns
local a = _1[0]
local b = _1[1]
do
return (if ((a.runs == b.runs)) then (-1) else (if ((a.runs > b.runs)) then a.team else b.team))
end
end
G.Sim.callRun = function(self)
local r = self.run
if (((((self.state ~= "play")) or not __T(self.hit)) or __T(self.counted)) or (((self.hit.v < 4)) and ((self.hit.el < 0)))) then
do return end
end
if __T(r.on) then
if ((r.v < 0)) then
r.v = 1
else
r.q = 1
end
else
r.on = true
r.p = 0
r.v = 1
self:emit("runCall")
end
end
G.Sim.callBack = function(self)
local r = self.run
r.q = 0
if ((__T(r.on) and ((r.v > 0))) and ((r.p < 0.6))) then
r.v = (-1)
self:emit("sentBack")
end
end
G.Sim.aiRun = function(self)
local r = self.run
local p = self.plan
if (((__T(r.on) or __T(self.counted)) or not __T(self.hit)) or (((self.hit.v < 6)) and ((self.hit.el < 0)))) then
do return end
end
if (__T(self.rope) and not __T(p)) then
if (not __T(r.n) and ((self.hit.t > 0.5))) then
self:callRun()
end
do return end
end
if (not __T(p) or (__T(p.air) and ((self.hit.t < p.t)))) then
do return end
end
if self.nerve == nil then
self.nerve = (0.02 + (self:rnd() * 0.3))
end
if (((self.hit.t > 0.12)) and (((self.hit.t + G.RUN_TIME) < ((p.back + (if __T(p.air) then 1.1 else 0)) - self.nerve)))) then
self:callRun()
end
end
G.Sim.aiBowl = function(self)
local L3 = self.level
local spin = (self.bowlerCard.kind == "spin")
local r = self:rnd()
local kind = (if ((r < 0.5)) then "standard" else (if ((r < 0.68)) then "flight" else (if ((r < 0.84)) then "effort" else "bounce")))
local len = self:rnd()
do
local _1
repeat
local _2 = self.drill.mark
if _2 == nil then break end
_1 = _2.x
until true
self.mark.x = (if _1 ~= nil then _1 else G.clamp2(nil, ((((if ((len < 0.16)) then 7.6 else (if ((len < 0.72)) then 4.6 else (if ((len < 0.88)) then 6.2 else 1.2))) + (self:gauss() * 1.2)) - (if (((kind == "bounce")) and not __T(spin)) then 2.5 else 0)) + (if __T(spin) then 0.9 else 0)), (-1), 8.7))
end
do
local _3
repeat
local _4 = self.drill.mark
if _4 == nil then break end
_3 = _4.z
until true
self.mark.z = (if _3 ~= nil then _3 else G.clamp2(nil, ((-0.18) + ((self:gauss() * 0.42) * (0.6 + L3.bowl))), (-0.95), 0.4))
end
self.ai = {kind = (if __T(self.drill.kind) then self.drill.kind else kind), curl = (if self.drill.curl ~= nil then self.drill.curl else G.clamp2(nil, (self:gauss() * (1.35 - L3.bowl)), (-1), 1)), rel = G.clamp2(nil, (0.86 + ((self:gauss() * L3.bowl) * 0.55)), 0.45, (if ((self:rnd() < 0.985)) then 0.97 else 1.02))}
end
G.Sim.aiBat = function(self)
local L3 = self.level
local n = self.inn
local b = self.ball
local y = self:contactY()
local t = (self.tc - self.bt)
local z = (self.pitchAt.z + (((self.tc * 0.4) * self.deviate) * 0.35))
local ballsLeft = ((self.overs * 6) - n.balls)
local need = (if __T(self.target) then ((self.target - n.runs) / math.max(1, ballsLeft)) else ((1.35 + ((n.balls / (self.overs * 6)) * 0.6)) - (n.wkts * 0.08)))
if __T(self.drill.leave) then
do return end
end
if (((z < (-0.95))) or ((z > 0.75))) then
do
self.pressed = nil
return nil
end
end
local r = self:rnd()
local go = G.clamp2(nil, (((need * 0.34) * L3.brave) + 0.06), 0.06, 0.62)
local danger = (((math.abs(z) < 0.2)) and ((y < 0.7)))
local type_ = (if ((r < (go * 0.55))) then "loft" else (if ((r < ((go * 0.55) + 0.34))) then "attack" else (if ((r < 0.86)) then "place" else "defend")))
if ((__T(danger) and ((need < 1.4))) and ((self:rnd() < 0.25))) then
type_ = "defend"
end
local best = 0
local bs = (-1000000000)
do
for k = 0, 11 do
local a = (((-130) + (k * 23.6)) * G.D2R)
local gap = 1
for _1, f in __ITER(self.fielders) do
if ((f.i > 1)) then
gap = math.min(gap, (math.abs(G.wrap(nil, (math.atan2(f.z, (-(f.x - 8.4))) - a))) / 0.45))
end
end
local s = (((self:fit(a, y, z) * 2.2) + (gap * 0.9)) + (self:rnd() * 0.9))
if ((s > bs)) then
bs = s
best = a
end
end
end
local hard = (((((1 + (math.abs(self.curl) * 0.35)) + (if ((self.bowlGrade == "perfect")) then 0.22 else (if ((self.bowlGrade == "good")) then 0.05 else (-0.2)))) + (if (((self.pitchAt.x > 3)) and ((self.pitchAt.x < 6))) then 0.12 else 0)) + (if ((self.kind ~= "standard")) then 0.1 else 0)) + (if ((self.pitchAt.x > 7.6)) then 0.2 else 0))
local e = ((((self:gauss() * 1.45) * L3.bat) * hard) + (if ((type_ == "loft")) then (self:gauss() * 0.03) else 0))
self.pressed = {type = type_, aim = best, at = (self.tc - ((G.LEAD + e) * G.TS))}
do
do
local _ = t
end
end
do
do
local _ = b
end
end
end
G.Sim.go = function(self, p, x, z, sp, dt, stop)
if stop == nil then
stop = 0.15
end
local dx = (x - p.x)
local dz = (z - p.z)
local d = __HYPOT(dx, dz)
local v = (if ((d > stop)) then math.min(sp, (d * 5)) else 0)
local k = math.min(1, (dt * 9))
p.vx += ((if __T(d) then (((dx / d) * v) - p.vx) else (-p.vx)) * k)
p.vz += ((if __T(d) then (((dz / d) * v) - p.vz) else (-p.vz)) * k)
p.x += (p.vx * dt)
p.z += (p.vz * dt)
if ((v > 0.6)) then
self:turn(p, math.atan2(dz, dx), (dt * 10))
end
do
return d
end
end
G.Sim.turn = function(self, p, a, k)
p.face += (G.wrap(nil, (a - p.face)) * math.min(1, k))
end
G.Sim.rnd = function(self)
local t
do
local _1 = __TRUNC((self.seed + 1831565813))
self.seed = _1
t = _1
end
t = __IMUL(__BXOR(t, __USHR(t, 15)), __BOR(1, t))
t = __BXOR((t + __IMUL(__BXOR(t, __USHR(t, 7)), __BOR(61, t))), t)
do
return (__USHR(__BXOR(t, __USHR(t, 14)), 0) / 4294967296)
end
end
G.Sim.gauss = function(self)
do
return ((((self:rnd() + self:rnd()) + self:rnd()) - 1.5) * 1.15)
end
end
G.Points.__ctor = function(self, geometry, material)
if geometry == nil then
geometry = __NEW(G.BufferGeometry)
end
if material == nil then
material = __NEW(G.PointsMaterial)
end
G.Object3D.__ctor(self)
self.isPoints = true
self.type = "Points"
self.geometry = geometry
self.material = material
do
local _1 = 0
self.morphTargetDictionary = nil
end
do
local _2 = 0
self.morphTargetInfluences = nil
end
self:updateMorphTargets()
end
G.Points.copy = function(self, source, recursive)
G.Object3D.copy(self, source, recursive)
self.material = (if __T(W.Array:isArray(source.material)) then __CM(source.material, "slice") else source.material)
self.geometry = source.geometry
do
return self
end
end
G.Points.updateMorphTargets = function(self)
local geometry = self.geometry
local morphAttributes = geometry.morphAttributes
local keys = W.Object:keys(morphAttributes)
do
if ((__L(keys) > 0)) then
local morphAttribute = morphAttributes[keys[0]]
do
local _1 = 0
if ((morphAttribute ~= nil)) then
self.morphTargetInfluences = __A({}, 0)
self.morphTargetDictionary = {}
do
local m = 0
local ml = __L(morphAttribute)
local _2 = false
while true do
if _2 then
m += 1
end
_2 = true
if not ((m < ml)) then break end
local name
do
local _3 = morphAttribute[m].name
name = (if __T(_3) then _3 else __S(m))
end
self.morphTargetInfluences:push(0)
__SET(self.morphTargetDictionary, name, m)
end
end
end
end
end
end
end
G.ShaderMaterial.__ctor = function(self, parameters)
G.Material.__ctor(self)
self.isShaderMaterial = true
self.type = "ShaderMaterial"
self.defines = {}
self.uniforms = {}
self.uniformsGroups = __A({}, 0)
self.vertexShader = G.default_vertex
self.fragmentShader = G.default_fragment
self.linewidth = 1
self.wireframe = false
self.wireframeLinewidth = 1
self.fog = false
self.lights = false
self.clipping = false
self.forceSinglePass = true
self.extensions = {clipCullDistance = false, multiDraw = false}
self.defaultAttributeValues = {color = __A({[0]=1, 1, 1}, 3), uv = __A({[0]=0, 0}, 2), uv1 = __A({[0]=0, 0}, 2)}
do
local _1 = 0
self.index0AttributeName = nil
end
self.uniformsNeedUpdate = false
self.glslVersion = nil
do
local _2 = 0
if ((parameters ~= nil)) then
self:setValues(parameters)
end
end
end
G.ShaderMaterial.copy = function(self, source)
G.Material.copy(self, source)
self.fragmentShader = source.fragmentShader
self.vertexShader = source.vertexShader
self.uniforms = G.cloneUniforms(nil, source.uniforms)
self.uniformsGroups = G.cloneUniformsGroups(nil, source.uniformsGroups)
self.defines = W.Object:assign({}, source.defines)
self.wireframe = source.wireframe
self.wireframeLinewidth = source.wireframeLinewidth
self.fog = source.fog
self.lights = source.lights
self.clipping = source.clipping
self.extensions = W.Object:assign({}, source.extensions)
self.glslVersion = source.glslVersion
do
return self
end
end
G.Vector3.__ctor = function(self, x, y, z)
if x == nil then
x = 0
end
if y == nil then
y = 0
end
if z == nil then
z = 0
end
G.Vector3.prototype.isVector3 = true
self.x = x
self.y = y
self.z = z
end
G.Vector3.set = function(self, x, y, z)
do
local _2 = z
local _1 = 0
if ((_2 == nil)) then
z = self.z
end
end
self.x = x
self.y = y
self.z = z
do
return self
end
end
G.Vector3.setScalar = function(self, scalar)
self.x = scalar
self.y = scalar
self.z = scalar
do
return self
end
end
G.Vector3.setY = function(self, y)
self.y = y
do
return self
end
end
G.Vector3.copy = function(self, v)
self.x = v.x
self.y = v.y
self.z = v.z
do
return self
end
end
G.Vector3.add = function(self, v)
self.x += v.x
self.y += v.y
self.z += v.z
do
return self
end
end
G.Vector3.sub = function(self, v)
self.x -= v.x
self.y -= v.y
self.z -= v.z
do
return self
end
end
G.Vector3.subVectors = function(self, a, b)
self.x = (a.x - b.x)
self.y = (a.y - b.y)
self.z = (a.z - b.z)
do
return self
end
end
G.Vector3.multiplyScalar = function(self, scalar)
self.x *= scalar
self.y *= scalar
self.z *= scalar
do
return self
end
end
G.Vector3.project = function(self, camera2)
do
return self:applyMatrix4(camera2.matrixWorldInverse):applyMatrix4(camera2.projectionMatrix)
end
end
G.Vector3.min = function(self, v)
self.x = math.min(self.x, v.x)
self.y = math.min(self.y, v.y)
self.z = math.min(self.z, v.z)
do
return self
end
end
G.Vector3.max = function(self, v)
self.x = math.max(self.x, v.x)
self.y = math.max(self.y, v.y)
self.z = math.max(self.z, v.z)
do
return self
end
end
G.Vector3.dot = function(self, v)
do
return (((self.x * v.x) + (self.y * v.y)) + (self.z * v.z))
end
end
G.Vector3.length = function(self)
do
return math.sqrt((((self.x * self.x) + (self.y * self.y)) + (self.z * self.z)))
end
end
G.Vector3.normalize = function(self)
do
local _1 = self:length()
return self:divideScalar((if __T(_1) then _1 else 1))
end
end
G.Vector3.lerp = function(self, v, alpha)
self.x += ((v.x - self.x) * alpha)
self.y += ((v.y - self.y) * alpha)
self.z += ((v.z - self.z) * alpha)
do
return self
end
end
G.Vector3.distanceTo = function(self, v)
do
return math.sqrt(self:distanceToSquared(v))
end
end
G.Vector3.distanceToSquared = function(self, v)
local dx = (self.x - v.x)
local dy = (self.y - v.y)
local dz = (self.z - v.z)
do
return (((dx * dx) + (dy * dy)) + (dz * dz))
end
end
G.BufferGeometry.__ctor = function(self)
G.EventDispatcher.__ctor(self)
self.isBufferGeometry = true
do
local _1 = G._id_S1
G._id_S1 = _1 + 1
W.Object:defineProperty(self, "id", {value = _1})
end
self.uuid = G.generateUUID(nil)
self.name = ""
self.type = "BufferGeometry"
self.index = nil
self.indirect = nil
self.attributes = {}
self.morphAttributes = {}
self.morphTargetsRelative = false
self.groups = __A({}, 0)
self.boundingBox = nil
self.boundingSphere = nil
self.drawRange = {start = 0, count = math.huge}
self.userData = {}
end
G.BufferGeometry.applyMatrix4 = function(self, matrix)
local position = self.attributes.position
do
local _1 = 0
if ((position ~= nil)) then
position:applyMatrix4(matrix)
position.needsUpdate = true
end
end
local normal = self.attributes.normal
do
local _2 = 0
if ((normal ~= nil)) then
local normalMatrix = __NEW(G.Matrix3):getNormalMatrix(matrix)
normal:applyNormalMatrix(normalMatrix)
normal.needsUpdate = true
end
end
local tangent = self.attributes.tangent
do
local _3 = 0
if ((tangent ~= nil)) then
tangent:transformDirection(matrix)
tangent.needsUpdate = true
end
end
if ((self.boundingBox ~= nil)) then
self:computeBoundingBox()
end
if ((self.boundingSphere ~= nil)) then
self:computeBoundingSphere()
end
do
return self
end
end
G.BufferGeometry.scale = function(self, x, y, z)
G._m1:makeScale(x, y, z)
self:applyMatrix4(G._m1)
do
return self
end
end
G.BufferGeometry.lookAt = function(self, vector)
G._obj:lookAt(vector)
G._obj:updateMatrix()
self:applyMatrix4(G._obj.matrix)
do
return self
end
end
G.BufferGeometry.center = function(self)
self:computeBoundingBox()
self.boundingBox:getCenter(G._offset):negate()
self:translate(G._offset.x, G._offset.y, G._offset.z)
do
return self
end
end
G.BufferGeometry.computeBoundingBox = function(self)
if ((self.boundingBox == nil)) then
self.boundingBox = __NEW(G.Box3)
end
local position = self.attributes.position
local morphAttributesPosition = self.morphAttributes.position
if (__T(position) and __T(__PROP(position, "isGLBufferAttribute"))) then
W.console:error("THREE.BufferGeometry.computeBoundingBox(): GLBufferAttribute requires a manual bounding box.", self)
self.boundingBox:set(__NEW(G.Vector3, (-math.huge), (-math.huge), (-math.huge)), __NEW(G.Vector3, math.huge, math.huge, math.huge))
do return end
end
do
local _1 = 0
if ((position ~= nil)) then
self.boundingBox:setFromBufferAttribute(position)
do
if __T(morphAttributesPosition) then
do
local i = 0
local il = __L(morphAttributesPosition)
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i < il)) then break end
local morphAttribute = morphAttributesPosition[i]
G._box_S2:setFromBufferAttribute(morphAttribute)
if __T(self.morphTargetsRelative) then
G._vector_S8:addVectors(self.boundingBox.min, G._box_S2.min)
self.boundingBox:expandByPoint(G._vector_S8)
G._vector_S8:addVectors(self.boundingBox.max, G._box_S2.max)
self.boundingBox:expandByPoint(G._vector_S8)
else
self.boundingBox:expandByPoint(G._box_S2.min)
self.boundingBox:expandByPoint(G._box_S2.max)
end
end
end
end
end
else
self.boundingBox:makeEmpty()
end
end
if ((__T(W.isNaN(nil, self.boundingBox.min.x)) or __T(W.isNaN(nil, self.boundingBox.min.y))) or __T(W.isNaN(nil, self.boundingBox.min.z))) then
W.console:error("THREE.BufferGeometry.computeBoundingBox(): Computed min/max have NaN values. The \"position\" attribute is likely to have NaN values.", self)
end
end
G.BufferGeometry.computeBoundingSphere = function(self)
if ((self.boundingSphere == nil)) then
self.boundingSphere = __NEW(G.Sphere)
end
local position = self.attributes.position
local morphAttributesPosition = self.morphAttributes.position
if (__T(position) and __T(__PROP(position, "isGLBufferAttribute"))) then
W.console:error("THREE.BufferGeometry.computeBoundingSphere(): GLBufferAttribute requires a manual bounding sphere.", self)
self.boundingSphere:set(__NEW(G.Vector3), math.huge)
do return end
end
do
if __T(position) then
local center = self.boundingSphere.center
G._box_S2:setFromBufferAttribute(position)
do
if __T(morphAttributesPosition) then
do
local i = 0
local il = __L(morphAttributesPosition)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
local morphAttribute = morphAttributesPosition[i]
G._boxMorphTargets:setFromBufferAttribute(morphAttribute)
if __T(self.morphTargetsRelative) then
G._vector_S8:addVectors(G._box_S2.min, G._boxMorphTargets.min)
G._box_S2:expandByPoint(G._vector_S8)
G._vector_S8:addVectors(G._box_S2.max, G._boxMorphTargets.max)
G._box_S2:expandByPoint(G._vector_S8)
else
G._box_S2:expandByPoint(G._boxMorphTargets.min)
G._box_S2:expandByPoint(G._boxMorphTargets.max)
end
end
end
end
end
G._box_S2:getCenter(center)
local maxRadiusSq = 0
do
local i = 0
local il = position.count
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i < il)) then break end
G._vector_S8:fromBufferAttribute(position, i)
maxRadiusSq = math.max(maxRadiusSq, center:distanceToSquared(G._vector_S8))
end
end
do
if __T(morphAttributesPosition) then
do
local i = 0
local il = __L(morphAttributesPosition)
local _3 = false
while true do
if _3 then
i += 1
end
_3 = true
if not ((i < il)) then break end
local morphAttribute = morphAttributesPosition[i]
local morphTargetsRelative = self.morphTargetsRelative
do
local j = 0
local jl = morphAttribute.count
local _4 = false
while true do
if _4 then
j += 1
end
_4 = true
if not ((j < jl)) then break end
G._vector_S8:fromBufferAttribute(morphAttribute, j)
if __T(morphTargetsRelative) then
G._offset:fromBufferAttribute(position, j)
G._vector_S8:add(G._offset)
end
maxRadiusSq = math.max(maxRadiusSq, center:distanceToSquared(G._vector_S8))
end
end
end
end
end
end
self.boundingSphere.radius = math.sqrt(maxRadiusSq)
if __T(W.isNaN(nil, self.boundingSphere.radius)) then
W.console:error("THREE.BufferGeometry.computeBoundingSphere(): Computed radius is NaN. The \"position\" attribute is likely to have NaN values.", self)
end
end
end
end
G.BufferGeometry.copy = function(self, source)
self.index = nil
self.attributes = {}
self.morphAttributes = {}
self.groups = __A({}, 0)
self.boundingBox = nil
self.boundingSphere = nil
local data = {}
self.name = source.name
local index = source.index
if ((index ~= nil)) then
self:setIndex(index:clone())
end
local attributes = source.attributes
do
for _1, name in __KEYS(attributes) do
local attribute = attributes[name]
self:setAttribute(name, attribute:clone(data))
end
end
local morphAttributes = source.morphAttributes
do
for _2, name in __KEYS(morphAttributes) do
local array = __A({}, 0)
local morphAttribute = morphAttributes[name]
do
local i = 0
local l = __L(morphAttribute)
local _3 = false
while true do
if _3 then
i += 1
end
_3 = true
if not ((i < l)) then break end
array:push(morphAttribute[i]:clone(data))
end
end
__SET(self.morphAttributes, name, array)
end
end
self.morphTargetsRelative = source.morphTargetsRelative
local groups = source.groups
do
local i = 0
local l = __L(groups)
local _4 = false
while true do
if _4 then
i += 1
end
_4 = true
if not ((i < l)) then break end
local group = groups[i]
self:addGroup(group.start, group.count, group.materialIndex)
end
end
local boundingBox = source.boundingBox
if ((boundingBox ~= nil)) then
self.boundingBox = boundingBox:clone()
end
local boundingSphere = source.boundingSphere
if ((boundingSphere ~= nil)) then
self.boundingSphere = boundingSphere:clone()
end
self.drawRange.start = source.drawRange.start
self.drawRange.count = source.drawRange.count
self.userData = source.userData
do
return self
end
end
return {}
