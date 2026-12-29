--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
G.Scene.__ctor = function(self)
G.Object3D.__ctor(self)
self.isScene = true
self.type = "Scene"
self.background = nil
self.environment = nil
self.fog = nil
self.backgroundBlurriness = 0
self.backgroundIntensity = 1
self.backgroundRotation = __NEW(G.Euler)
self.environmentIntensity = 1
self.environmentRotation = __NEW(G.Euler)
self.overrideMaterial = nil
if ((__TYPE(W.__THREE_DEVTOOLS__) ~= "undefined")) then
W.__THREE_DEVTOOLS__:dispatchEvent(__NEW(W.CustomEvent, "observe", {detail = self}))
end
end
G.Scene.copy = function(self, source, recursive)
G.Object3D.copy(self, source, recursive)
if ((source.background ~= nil)) then
self.background = source.background:clone()
end
if ((source.environment ~= nil)) then
self.environment = source.environment:clone()
end
if ((source.fog ~= nil)) then
self.fog = source.fog:clone()
end
self.backgroundBlurriness = source.backgroundBlurriness
self.backgroundIntensity = source.backgroundIntensity
self.backgroundRotation:copy(source.backgroundRotation)
self.environmentIntensity = source.environmentIntensity
self.environmentRotation:copy(source.environmentRotation)
if ((source.overrideMaterial ~= nil)) then
self.overrideMaterial = source.overrideMaterial:clone()
end
self.matrixAutoUpdate = source.matrixAutoUpdate
do
return self
end
end
G.Ready.step = function(self)
do
return (if __T(self.hurry) then __NEW(W.Promise, function(_, r)
return W.setTimeout(nil, r, 0)
end) else __NEW(W.Promise, function(_, r)
local t = W.setTimeout(nil, r, 250)
W.requestAnimationFrame(nil, function(_)
W.clearTimeout(nil, t)
r(nil)
end)
end))
end
end
G.Fx.clip = function(self, x, z, n, power, dx, dz)
if power == nil then
power = 1
end
if dx == nil then
dx = 0
end
if dz == nil then
dz = 0
end
for i = 0, math.ceil(n) - 1 do
self.grass:add({x = (x + ((math.random() - 0.5) * 0.3)), y = 0.06, z = (z + ((math.random() - 0.5) * 0.3)), vx = ((((math.random() - 0.5) * 2.4) * power) + dx), vy = ((1.4 + (math.random() * 2.2)) * power), vz = ((((math.random() - 0.5) * 2.4) * power) + dz), s = (0.09 + (math.random() * 0.09)), l = (0.45 + (math.random() * 0.4))}, __A({[0]=9420613, 6263864, 12769384, 4160058}, 4)[math.fmod(i, 4)])
end
end
G.Fx.firework = function(self, x, y, z, late, col4)
self.queue:push(__A({[0]=late, function(_)
do
for i = 0, 31 do
local a = (math.random() * 6.283)
local e = math.asin(((math.random() * 2) - 1))
local v = (7 + (math.random() * 5))
self.stars:add({x = x, y = y, z = z, vx = ((math.cos(a) * math.cos(e)) * v), vy = (math.sin(e) * v), vz = ((math.sin(a) * math.cos(e)) * v), g = 3, drag = 0.95, s = (0.24 + (math.random() * 0.3)), l = (0.9 + (math.random() * 0.5)), face = true}, (if __T(math.fmod(i, 4)) then col4 else 16774364))
end
end
end}, 2))
end
G.Fx.reset = function(self)
self.pts.n = 0
self.ring.visible = false
self.star.visible = false
self.it = 9
for _1, p in __ITER(self.pp) do
p.t = 9
end
for _2, p in __ITER(self.sp) do
p.t = 9
end
self.conf.visible = false
self.grass:clear()
self.stars:clear()
self.queue.n = 0
end
G.Fx.cut = function(self)
self.pts.n = 0
end
G.Fx.puff = function(self, x, y, z, n, power, tint)
if power == nil then
power = 1
end
if tint == nil then
tint = 16777215
end
do
for i = 0, math.ceil(n) - 1 do
local p = self.pp[self.pi]
local a = (math.random() * 6.283)
local v = ((0.6 + math.random()) * power)
do
p.x = x
p.y = y
p.z = z
p.vx = (math.cos(a) * v)
p.vy = ((0.5 + (math.random() * 0.9)) * power)
p.vz = (math.sin(a) * v)
p.t = 0
p.l = (0.35 + (math.random() * 0.35))
p.s = ((0.16 + (math.random() * 0.2)) * power)
p.r = (math.random() * 6)
local _ = p
end
self.puffs:setColorAt(self.pi, G.C3:set(tint))
self.pi = math.fmod((self.pi + 1), G.PUFFS)
end
end
self.puffs.instanceColor.needsUpdate = true
end
G.Fx.impact = function(self, x, y, z, power, dirX, dirZ)
if dirX == nil then
dirX = 0
end
if dirZ == nil then
dirZ = 0
end
self.it = 0
self.ip = power
self.star.position:set(x, y, z)
self.ring.position:set(x, y, z)
self.star.rotation.z = (math.random() * 6)
local n = __TRUNC((6 + (power * 16)))
do
for i = 0, math.ceil(n) - 1 do
local s = self.sp[self.si]
self.si = math.fmod((self.si + 1), G.SPARKS2)
s.p:set(x, y, z)
s.v:set((((math.random() - 0.5) * 7) + (dirX * 5)), (math.random() * 5), (((math.random() - 0.5) * 7) + (dirZ * 5))):multiplyScalar((0.6 + (power * 0.7)))
s.t = 0
s.l = (0.16 + (math.random() * 0.22))
end
end
end
G.Fx.confetti = function(self, x, z)
self.cp.n = 0
local d
do
local _1 = __HYPOT(x, z)
d = (if __T(_1) then _1 else 1)
end
for i = 0, math.ceil(G.CONF) - 1 do
self.cp:push(__A({[0]=(x + ((math.random() - 0.5) * 9)), (2 + (math.random() * 3)), (z + ((math.random() - 0.5) * 9)), (((math.random() - 0.5) * 8) - ((x / d) * 4)), (6 + (math.random() * 8)), (((math.random() - 0.5) * 8) - ((z / d) * 4)), (math.random() * 6)}, 7))
end
self.conf.visible = true
end
G.Fx.update = function(self, dt, time, cam2, ball2, fast)
do
if __T(fast) then
local l = self.pts[0]
if (__T(l) and ((l:distanceTo(ball2) > 9))) then
self.pts.n = 0
end
if (not __T(l) or ((dt > 0))) then
self.pts:unshift(ball2:clone())
end
if ((__L(self.pts) > G.TRAIL)) then
self.pts:pop()
end
else
if __T(__L(self.pts)) then
self.pts:pop()
self.pts:pop()
end
end
end
local n = __L(self.pts)
self.ribbon.visible = (n > 2)
do
if ((n > 2)) then
local P3 = self.rg.attributes.position
local K2 = self.rg.attributes.color
local d = cam2.position:distanceTo(ball2)
local w = (0.055 + (d * 0.0024))
do
for i = 0, math.ceil(G.TRAIL) - 1 do
local a = self.pts[math.min(i, (n - 1))]
local b = self.pts[math.min((i + 1), (n - 1))]
G.A2:subVectors(a, b)
if ((G.A2:lengthSq() < 1e-8)) then
G.A2:set(1, 0, 0)
end
G.B:subVectors(cam2.position, a):cross(G.A2):normalize()
local k2 = math.max(0, (1 - (i / (n - 1))))
local r = (w * (0.25 + (0.75 * k2)))
P3:setXYZ((i * 2), (a.x + (G.B.x * r)), (a.y + (G.B.y * r)), (a.z + (G.B.z * r)))
P3:setXYZ(((i * 2) + 1), (a.x - (G.B.x * r)), (a.y - (G.B.y * r)), (a.z - (G.B.z * r)))
local h = (k2 * k2)
for _1, o in __ITER(__A({[0]=0, 1}, 2)) do
K2:setXYZW(((i * 2) + o), (self.colour.r + (((1 - self.colour.r) * h) * 0.7)), (self.colour.g + (((1 - self.colour.g) * h) * 0.7)), (self.colour.b + (((1 - self.colour.b) * h) * 0.7)), (k2 * 0.72))
end
end
end
K2.needsUpdate = true
P3.needsUpdate = true
end
end
local live = false
self.pp:forEach(function(_, p, i)
p.t += dt
local k2 = (p.t / p.l)
if ((k2 >= 1)) then
G.S3:setScalar(0)
else
live = true
p.x += (p.vx * dt)
p.y += (p.vy * dt)
p.z += (p.vz * dt)
p.vx *= 0.94
p.vz *= 0.94
p.vy *= 0.94
G.S3:setScalar((((p.s * math.sin(((math.min(1, ((k2 * 1.6) + 0.25)) * math.pi) / 2))) * (if ((k2 > 0.6)) then ((1 - k2) / 0.4) else 1)) * 2))
end
G.M2:compose(G.A2:set((if __T(p.x) then p.x else 0), (if __T(p.y) then p.y else 0), (if __T(p.z) then p.z else 0)), G.Q3:copy(cam2.quaternion), G.S3)
self.puffs:setMatrixAt(i, G.M2)
end)
self.puffs.visible = live
if __T(live) then
self.puffs.instanceMatrix.needsUpdate = true
end
self.it += dt
local k = (self.it / 0.22)
self.star.visible = (k < 1)
do
if ((k < 1)) then
local d = cam2.position:distanceTo(self.star.position)
self.star.quaternion:copy(cam2.quaternion)
self.star:rotateZ((self.ip * 5))
self.star.scale:setScalar((((0.5 + (self.ip * 0.8)) * (0.55 + (d * 0.06))) * (if ((k < 0.25)) then (0.5 + (k * 2)) else (1.05 - (k * 0.55)))))
self.star.material.opacity = (if ((k < 0.5)) then 1 else (2 - (k * 2)))
end
end
local kr = (self.it / 0.4)
self.ring.visible = (((kr < 1)) and ((self.ip > 0.35)))
if __T(self.ring.visible) then
self.ring.quaternion:copy(cam2.quaternion)
self.ring.scale:setScalar((0.2 + ((1 - ((1 - kr) ^ 3)) * (0.4 + (self.ip * 0.75)))))
self.ring.material.opacity = ((1 - kr) * 0.7)
end
live = false
self.sp:forEach(function(_, s, i)
s.t += dt
local q = (s.t / s.l)
if ((q >= 1)) then
G.S3:setScalar(0)
else
live = true
s.v.y -= (9 * dt)
s.p:addScaledVector(s.v, dt)
G.A2:copy(s.v):normalize()
G.Q3:setFromUnitVectors(G.UP5, G.A2)
G.S3:set(0.035, (0.32 * (1 - q)), 1)
end
G.M2:compose(s.p, G.Q3, G.S3)
self.sparks:setMatrixAt(i, G.M2)
end)
self.sparks.visible = live
if __T(live) then
self.sparks.instanceMatrix.needsUpdate = true
end
do
if __T(self.conf.visible) then
local any = false
self.cp:forEach(function(_, c_, i)
c_[4] -= (9 * dt)
c_[3] *= 0.985
c_[5] *= 0.985
if ((c_[1] > 0.03)) then
any = true
c_[0] += (c_[3] * dt)
__SET(c_, 1, math.max(0.03, (c_[1] + (math.max((-2.2), c_[4]) * dt))))
c_[2] += (c_[5] * dt)
c_[6] += (dt * 6)
end
G.M2:compose(G.A2:set(c_[0], c_[1], c_[2]), G.Q3:setFromEuler(G.E2:set(c_[6], (c_[6] * 0.7), 0)), G.S3:setScalar(1))
self.conf:setMatrixAt(i, G.M2)
end)
self.conf.instanceMatrix.needsUpdate = true
if not __T(any) then
self.conf.visible = false
end
end
end
self.queue = self.queue:filter(function(_, q)
q[0] -= dt
local _3 = (q[0] > 0)
local _4
if _3 then
_4 = _3
else
local _1 = q
local _2 = _1[1]
_4 = _2(_1)
end
return _4
end)
self.grass:update(dt, cam2)
self.stars:update(dt, cam2)
self.motes.visible = self.motesOn
self.mu.t.value = time
self.mu.c.value:copy(cam2.position)
end
G.Front.add = function(self, g, m, order)
if order == nil then
order = 0
end
local o = __NEW(G.Mesh, g, m)
o.frustumCulled = false
o.matrixAutoUpdate = false
o.renderOrder = order
self.root:add(o)
do
return o
end
end
G.Front.lights = function(self)
local A3 = __A({}, 0)
local L3 = __A({[0]=__A({[0]=131, 334}, 2), __A({[0]=150, 344}, 2), __A({[0]=172, 355}, 2), __A({[0]=191, 365}, 2), __A({[0]=122, 356}, 2), __A({[0]=142, 365}, 2), __A({[0]=164, 376}, 2), __A({[0]=184, 385}, 2), __A({[0]=115, 378}, 2), __A({[0]=134, 386}, 2), __A({[0]=156, 395}, 2), __A({[0]=176, 404}, 2)}, 12)
local R3 = __A({[0]=__A({[0]=1597, 418}, 2), __A({[0]=1617, 409}, 2), __A({[0]=1637, 402}, 2), __A({[0]=1657, 395}, 2), __A({[0]=1604, 438}, 2), __A({[0]=1623, 430}, 2), __A({[0]=1644, 423}, 2), __A({[0]=1664, 417}, 2), __A({[0]=1610, 457}, 2), __A({[0]=1629, 450}, 2), __A({[0]=1652, 443}, 2), __A({[0]=1671, 438}, 2)}, 12)
do
for _1, _2 in __ITER(L3) do
local x = _2[0]
local y = _2[1]
A3:push(x, y, 80, 54)
end
end
do
for _3, _4 in __ITER(R3) do
local x = _4[0]
local y = _4[1]
A3:push(x, y, 95, 52)
end
end
A3:push(152, 370, 79, 330, 1636, 425, 94, 330)
do
local _7 = G.geom(nil, {position = G.QUAD[0]}, G.QUAD[1], {iA = __A({[0]=A3, 4}, 2)})
local _6 = ("varying vec2 u;varying float s;void main(){float d=length(u*vec2(1.,1.06)),a;vec3 c;if(s>100.){a=exp(-d*d/2300.)*.26+exp(-d/62.)*.08;a*=smoothstep(165.,90.,d);c=" .. __S(G.G7(nil, "#ffcfae")) .. ";}else{a=max(smoothstep(11.6,8.4,d),exp(-max(d-9.,0.)/3.4)*.42*smoothstep(27.,16.,d));c=mix(" .. __S(G.G7(nil, "#ffc890")) .. ",vec3(1.08,1.06,.99),smoothstep(13.5,9.,d));}gl_FragColor=vec4(c*a,a*.72);}")
local _5 = __ASSIGN({}, G.CLEAR)
_5.blending = G.CustomBlending
_5.blendSrc = G.OneFactor
_5.blendDst = G.OneMinusSrcAlphaFactor
_5.blendSrcAlpha = G.ZeroFactor
_5.blendDstAlpha = G.OneFactor
self:add(_7, G.mat(nil, "attribute vec4 iA;varying vec2 u;varying float s;void main(){u=position.xy*iA.w;s=iA.w;AT(vec3(iA.xy+u,iA.z));}", _6, _5), 12)
end
end
G.Front.ball = function(self)
local seam = G.drawing(nil, 512, 512, function(_, g2)
local at2 = function(_, _p0)
local x = _p0[0]
local y = _p0[1]
return __A({[0]=(256 + (x * 246)), (256 + (y * 246))}, 2)
end
local line = function(_, P3, w, dash, a, b)
local q = P3:map(at2)
local gr = g2:createLinearGradient(0, q[0][1], 0, (__CM(q, "at", (-1))[1] + 0.1))
gr:addColorStop(0, a)
gr:addColorStop(1, b)
g2.strokeStyle = gr
g2.lineWidth = (w * 246)
g2:setLineDash(dash:map(function(_, v)
return (v * 246)
end))
g2:beginPath()
g2:moveTo(__UNP(q[0]))
do
local i = 1
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < (__L(q) - 1))) then break end
g2:quadraticCurveTo(__UNP(__CAT(__LIST(q[i]), __A({[0]=((q[i][0] + q[(i + 1)][0]) / 2), ((q[i][1] + q[(i + 1)][1]) / 2)}, 2))))
end
end
g2:lineTo(__UNP(__CM(q, "at", (-1))))
g2:stroke()
g2:setLineDash(__A({}, 0))
end
local A3 = __A({[0]=__A({[0]=(-0.3), (-0.92)}, 2), __A({[0]=(-0.36), (-0.8)}, 2), __A({[0]=(-0.46), (-0.58)}, 2), __A({[0]=(-0.485), (-0.33)}, 2), __A({[0]=(-0.41), (-0.03)}, 2), __A({[0]=(-0.29), 0.23}, 2), __A({[0]=(-0.13), 0.42}, 2), __A({[0]=0.03, 0.6}, 2)}, 8)
local B2 = __A({[0]=__A({[0]=(-0.22), (-0.93)}, 2), __A({[0]=(-0.29), (-0.76)}, 2), __A({[0]=(-0.37), (-0.52)}, 2), __A({[0]=(-0.35), (-0.28)}, 2), __A({[0]=(-0.23), (-0.03)}, 2), __A({[0]=(-0.08), 0.22}, 2), __A({[0]=0.1, 0.45}, 2), __A({[0]=0.2, 0.55}, 2)}, 8)
local C4 = __A({[0]=__A({[0]=(-0.27), 0.8}, 2), __A({[0]=0.02, 0.65}, 2), __A({[0]=0.18, 0.585}, 2), __A({[0]=0.34, 0.48}, 2), __A({[0]=0.58, 0.36}, 2), __A({[0]=0.9, 0.18}, 2)}, 6)
g2.lineCap = "butt"
line(nil, A3:map(function(_, _p0, i)
local x = _p0[0]
local y = _p0[1]
return __A({[0]=((x + B2[i][0]) / 2), ((y + B2[i][1]) / 2)}, 2)
end), 0.17, __A({}, 0), "rgba(90,6,16,.75)", "rgba(80,0,0,.55)")
line(nil, A3, 0.05, __A({[0]=0.075, 0.018}, 2), "#fffaf6", "#e8923c")
line(nil, B2, 0.055, __A({[0]=0.06, 0.022}, 2), "#ffeef2", "#e89a86")
g2.strokeStyle = "rgba(255,246,248,.85)"
g2.lineWidth = 7
do
for i = 0, 10 do
local k = (((i / 11) * 3.4) + 1.2)
local j = math.floor(k)
local q = function(_, P3)
return __A({[0]=G.mix2(nil, P3[j][0], P3[(j + 1)][0], (k - j)), G.mix2(nil, P3[j][1], P3[(j + 1)][1], (k - j))}, 2)
end
local a = at2(nil, q(nil, A3))
local b = at2(nil, q(nil, B2))
g2:beginPath()
g2:moveTo((a[0] + 5), (a[1] - 5))
g2:lineTo((b[0] - 3), (b[1] + 6))
g2:stroke()
end
end
line(nil, C4, 0.1, __A({}, 0), "rgba(90,0,0,.6)", "rgba(120,10,0,.4)")
line(nil, C4, 0.036, __A({[0]=0.12, 0.02}, 2), "#ffd89a", "#fff0d0")
line(nil, __CM(C4, "slice", 2, 5):map(function(_, _p0)
local x = _p0[0]
local y = _p0[1]
return __A({[0]=(x + 0.02), (y + 0.08)}, 2)
end), 0.028, __A({[0]=0.05, 0.03}, 2), "#ffe0a8", "#ffe8c8")
line(nil, __A({[0]=__A({[0]=0.77, 0}, 2), __A({[0]=0.73, 0.14}, 2), __A({[0]=0.64, 0.31}, 2)}, 3), 0.03, __A({[0]=0.06, 0.02}, 2), "#ffd8c0", "#fff0dc")
line(nil, __A({[0]=__A({[0]=0.17, 0.6}, 2), __A({[0]=0.07, 0.72}, 2), __A({[0]=0.02, 0.92}, 2)}, 3), 0.045, __A({[0]=0.04, 0.02}, 2), "#ffd880", "#ffc850")
end)
local g = __NEW(G.SphereGeometry, 1, 40, 28)
self.spin = {value = __NEW(G.Vector2)}
local GLOW
do
local _1 = __ASSIGN({}, G.CLEAR)
_1.blending = G.CustomBlending
_1.blendSrc = G.OneFactor
_1.blendDst = G.OneMinusSrcAlphaFactor
_1.blendSrcAlpha = G.ZeroFactor
_1.blendDstAlpha = G.OneFactor
GLOW = _1
end
self:add(G.geom(nil, {position = G.QUAD[0]}, G.QUAD[1]), G.mat(nil, "varying vec2 u;void main(){u=position.xy*170.;AT(vec3(936.7+u.x,71.2+u.y,3.42));}", ("varying vec2 u;void main(){float d=length(u),o=max(d-36.5,0.),k=dot(u/max(d,1.),vec2(-.35,.94));vec3 c=" .. __S(G.G7(nil, "#ff8250")) .. "*exp(-o/2.4)*.85+" .. __S(G.G7(nil, "#b058c0")) .. "*exp(-o/9.)*(.30+.22*k)*smoothstep(80.,52.,d);float a=exp(-o/2.4)*.7+exp(-o/9.)*.2;gl_FragColor=vec4(c,a*smoothstep(80.,52.,d));}"), GLOW), 15)
self:add(G.geom(nil, {position = G.QUAD[0]}, G.QUAD[1]), G.mat(nil, "varying vec2 u;void main(){u=position.xy*90.;AT(vec3(903.+u.x,90.+u.y,3.41));}", ("varying vec2 u;void main(){vec2 q=vec2(u.x*.9+u.y*.42,u.y*.9-u.x*.42);float a=exp(-(q.x*q.x*.0035+q.y*q.y*.0052));vec3 c=mix(" .. __S(G.G7(nil, "#ff9a58")) .. "," .. __S(G.G7(nil, "#fff6d8")) .. ",smoothstep(.25,.75,a));gl_FragColor=vec4(c*a,a*.9);}"), GLOW), 15)
self:add(g, G.mat(nil, "varying vec3 n;void main(){n=position;AT(vec3(936.7+position.x*37.4,71.2-position.y*36.6,3.3-position.z*.1));}", ("varying vec3 n;uniform vec2 sp;uniform sampler2D m; float el(vec2 q,vec2 c,vec2 r){return length((q-c)/r);}\n      void main(){ vec2 q=normalize(n).xy; float r=length(q); vec3 b=vec3(q,sqrt(max(0.,1.-r*r))),s=b; { float a=sp.x,o=cos(a),i=sin(a); s.xz=mat2(o,i,-i,o)*s.xz; a=sp.y;o=cos(a);i=sin(a); s.yz=mat2(o,i,-i,o)*s.yz; }\n      vec3 c=mix(" .. __S(G.G7(nil, "#a40a05")) .. "," .. __S(G.G7(nil, "#780000")) .. ",exp(-pow(el(q,vec2(.12,-.26),vec2(.42,.3)),2.)));\n      c=mix(c," .. __S(G.G7(nil, "#f0181a")) .. ",smoothstep(1.1,.74,el(q,vec2(.2,.36),vec2(.64,.36)))); c=mix(c," .. __S(G.G7(nil, "#c60a2c")) .. ",smoothstep(.50,.62,q.y+.12*abs(q.x-.1))*.9); c=mix(c," .. __S(G.G7(nil, "#ea1c4c")) .. ",smoothstep(.1,0.,abs(r-.86))*smoothstep(.1,.5,q.y)*.8); c=mix(c," .. __S(G.G7(nil, "#ff4a48")) .. ",smoothstep(1.,.3,el(q,vec2(.18,.42),vec2(.42,.17)))*.7); c=mix(c," .. __S(G.G7(nil, "#ffa4aa")) .. ",smoothstep(1.,.25,el(q,vec2(.21,.43),vec2(.2,.1))));\n      c=mix(c," .. __S(G.G7(nil, "#4c0820")) .. ",smoothstep(1.,.2,el(q,vec2(.72,.3),vec2(.1,.24)))*.7); c=mix(c," .. __S(G.G7(nil, "#e62a3a")) .. ",smoothstep(.79,.87,r)*smoothstep(.2,.55,q.x)*smoothstep(-.4,.05,q.y)); c=mix(c," .. __S(G.G7(nil, "#e81210")) .. ",smoothstep(-.34,-.52,q.x)*smoothstep(-.8,-.1,q.y)*.85);\n      c=mix(c," .. __S(G.G7(nil, "#ff4a12")) .. ",smoothstep(.68,.88,r)*max(smoothstep(-.05,-.45,q.y),smoothstep(-.3,-.62,q.x))); c=mix(c," .. __S(G.G7(nil, "#ffa61c")) .. ",smoothstep(.8,.95,r)*max(smoothstep(-.35,-.75,q.x),smoothstep(-.3,-.75,q.y)*smoothstep(.65,-.1,q.x)));\n      vec4 e=texture2D(m,vec2(s.x,-s.y)*.4805+.5); e.rgb/=max(e.a,.001); c=mix(c,e.rgb*mix(vec3(1.),vec3(1.,.8,.62),smoothstep(.1,-.7,b.y)*.5),e.a*smoothstep(.0,.2,s.z)*smoothstep(1.,.93,r));\n      c=mix(c," .. __S(G.G7(nil, "#ff9a40")) .. ",smoothstep(1.,.2,el(q,vec2(-.61,-.14),vec2(.07)))*.8); c=mix(c," .. __S(G.G7(nil, "#ff8a3a")) .. ",smoothstep(1.,.2,el(q,vec2(-.42,-.57),vec2(.08)))*.7); c=mix(c," .. __S(G.G7(nil, "#fff4ea")) .. ",smoothstep(1.,.35,el(q,vec2(-.8,-.08),vec2(.085,.2))));\n      float w=.055+.045*smoothstep(.4,-.7,q.y); c=mix(c," .. __S(G.G7(nil, "#ffd890")) .. ",smoothstep(1.-w*2.1,1.-w,r)*.9); c=mix(c,vec3(1.,.95,.84),smoothstep(1.-w,1.-w*.45,r)); gl_FragColor=vec4(c,1.); }"), {}, {sp = self.spin, m = {value = seam}}), 16)
end
G.Front.blades = function(self)
local m = G.mat(nil, "attribute vec3 q,col;attribute vec2 w;varying vec3 c;varying vec2 v;void main(){float k=(1.-q.y);k*=k;c=col;v=q.xy;AT(position+uA*vec3(sin(uT*1.15+w.y)*7.+sin(uT*2.3+w.y*1.7)*2.,0.,0.)*k*w.x);}", "varying vec3 c;varying vec2 v;uniform float uS;void main(){float x=v.x*v.x,a=smoothstep(1.,1.-uS,abs(v.x))*smoothstep(0.,.05+.12*uS,v.y);gl_FragColor=vec4(c*(1.+.1*v.x+.7*x*uS)+vec3(.12,.085,0.)*x*uS*smoothstep(1.,.3,v.y),a);}", G.HAZE, {uS = {value = 0.5}})
local one = function(_, L3, d, cols, soft, order, sway)
if order == nil then
order = 40
end
if sway == nil then
sway = 1
end
local g = G.strip(nil, L3:map(function(_, _p0)
local x = _p0[0]
local y = _p0[1]
local w = _p0[2]
return __A({[0]=x, y, ((w * (1 + (0.45 * soft))) + (2.4 * soft))}, 3)
end), d, cols)
local n = g.attributes.position.count
local ph2 = (G.rnd4(nil) * 6)
g:setAttribute("w", __NEW(G.Float32BufferAttribute, W.Array:from({length = n}, function(_)
return __A({[0]=sway, ph2}, 2)
end):flat(), 2))
local q = m:clone()
W.Object:assign(q.uniforms, G.U)
q.uniforms.uS = {value = math.min(1, ((soft * 1.35) + 0.1))}
self:add(g, q, order)
end
local gold = __A({[0]="#f2c61c", "#e8b814", "#c89a10", "#7a6a10", "#3a430f", "#1e2c0d"}, 6)
local ol = __A({[0]="#b09418", "#a08a14", "#8a7a12", "#5c5c12", "#2c3a10", "#18260c"}, 6)
local dk = __A({[0]="#5a5c14", "#3e4a12", "#2a3a10", "#1c2c0e", "#14220c", "#0f1b0a"}, 6)
local bk = __A({[0]="#24340f", "#1a280d", "#14210c", "#101b0b", "#0e180a", "#0c1509"}, 6)
local gr = __A({[0]="#55600f", "#44500d", "#313f0b", "#222f09", "#182408", "#111c07"}, 6)
local yg = __A({[0]="#d8b81c", "#cfae1a", "#a89414", "#707010", "#3e4a0c", "#22300a"}, 6)
do
for _1, _2 in __ITER(__A({[0]=__A({[0]=14, 812, 15}, 3), __A({[0]=40, 838, 13}, 3), __A({[0]=101, 802, 17}, 3), __A({[0]=104, 838, 15}, 3), __A({[0]=132, 852, 16}, 3), __A({[0]=188, 846, 10}, 3), __A({[0]=214, 842, 17}, 3), __A({[0]=240, 812, 13}, 3), __A({[0]=262, 838, 15}, 3), __A({[0]=284, 856, 15}, 3), __A({[0]=296, 812, 12}, 3), __A({[0]=364, 866, 14}, 3), __A({[0]=386, 872, 12}, 3), __A({[0]=448, 870, 13}, 3), __A({[0]=500, 862, 15}, 3), __A({[0]=560, 868, 14}, 3), __A({[0]=620, 868, 12}, 3)}, 17)) do
local x = _2[0]
local y = _2[1]
local r = _2[2]
one(nil, __A({[0]=__A({[0]=(x + 3), (y - (r * 1.5)), 1}, 3), __A({[0]=x, (y - (r * 0.5)), (r * 0.8)}, 3), __A({[0]=x, (y + (r * 0.4)), (r * 0.9)}, 3), __A({[0]=(x - 2), (y + (r * 1.9)), 2}, 3)}, 4), 1.95, __A({[0]="#f4c814", "#f8cc14", "#f0c010", "#d8a80e"}, 4), 1, 37, 0.4)
end
end
do
for i = 0, 33 do
local x = (((-110) + (i * 24.5)) + (G.rnd4(nil) * 20))
local l = ((G.rnd4(nil) - 0.42) * 34)
local h = (806 + (G.rnd4(nil) * 46))
one(nil, __A({[0]=__A({[0]=(x + l), h, 1}, 3), __A({[0]=(x + (l * 0.45)), (h + 20), (5 + (G.rnd4(nil) * 3))}, 3), __A({[0]=x, (h + 42), (9 + (G.rnd4(nil) * 4))}, 3), __A({[0]=(x - (l * 0.2)), 925, 13}, 3)}, 4), 1.7, G.pick2(nil, __A({[0]=gold, ol, dk, gr, gr, yg}, 6)), (0.75 + (G.rnd4(nil) * 0.25)), G.pick2(nil, __A({[0]=38, 39, 41}, 3)))
end
end
do
for _3, _4 in __ITER(__A({[0]=__A({[0]=338, 818, 10, 7, gr}, 5), __A({[0]=346, 826, (-8), 7, yg}, 5), __A({[0]=354, 834, 12, 8, dk}, 5), __A({[0]=362, 842, 6, 6, yg}, 5), __A({[0]=374, 850, 14, 7, ol}, 5), __A({[0]=386, 852, (-8), 6, yg}, 5), __A({[0]=402, 852, 12, 6, gold}, 5), __A({[0]=414, 856, 8, 7, gr}, 5), __A({[0]=432, 850, 14, 6, yg}, 5), __A({[0]=446, 854, 10, 6, gold}, 5), __A({[0]=470, 846, 16, 7, yg}, 5), __A({[0]=480, 838, 12, 6, gold}, 5), __A({[0]=492, 850, 8, 8, gr}, 5), __A({[0]=508, 852, 16, 6, yg}, 5)}, 14)) do
local x = _4[0]
local y = _4[1]
local l = _4[2]
local w = _4[3]
local c_ = _4[4]
one(nil, __A({[0]=__A({[0]=(x + l), y, 1}, 3), __A({[0]=(x + (l * 0.5)), (y + 16), (w * 0.7)}, 3), __A({[0]=x, (y + 34), w}, 3), __A({[0]=(x - 3), 925, (w * 1.6)}, 3)}, 4), 1.62, c_, 0.55, 44)
end
end
one(nil, __A({[0]=__A({[0]=118, 748, 2}, 3), __A({[0]=113, 775, 9}, 3), __A({[0]=105, 800, 13}, 3), __A({[0]=94, 830, 17}, 3), __A({[0]=84, 890, 20}, 3)}, 5), 1.9, gold, 0.75, 38)
one(nil, __A({[0]=__A({[0]=205, 770, 2}, 3), __A({[0]=210, 800, 10}, 3), __A({[0]=214, 840, 14}, 3), __A({[0]=214, 900, 18}, 3)}, 4), 1.9, gold, 0.75, 38)
one(nil, __A({[0]=__A({[0]=244, 764, 2}, 3), __A({[0]=250, 790, 9}, 3), __A({[0]=248, 820, 14}, 3), __A({[0]=240, 850, 17}, 3), __A({[0]=232, 900, 20}, 3)}, 5), 1.8, __A({[0]="#eab418", "#f0bc18", "#f4c41c", "#e0ac14", "#a08210", "#4a4c10"}, 6), 0.6, 41)
one(nil, __A({[0]=__A({[0]=288, 800, 3}, 3), __A({[0]=284, 830, 14}, 3), __A({[0]=276, 860, 18}, 3), __A({[0]=268, 900, 20}, 3)}, 4), 1.9, __A({[0]="#8a7a14", "#d8ac18", "#f0c020", "#c89c14", "#6a6410", "#2c380e"}, 6), 0.8, 39)
one(nil, __A({[0]=__A({[0]=68, 603, 1.2}, 3), __A({[0]=69, 640, 5.5}, 3), __A({[0]=70, 690, 9.5}, 3), __A({[0]=71, 740, 13}, 3), __A({[0]=71, 790, 16}, 3), __A({[0]=68, 840, 24}, 3), __A({[0]=60, 910, 40}, 3)}, 7), 1.35, __A({[0]="#dcbc22", "#e8c41c", "#dcb416", "#c49a10", "#8a7a10", "#3a4610", "#18260c"}, 7), 0.55, 42)
one(nil, __A({[0]=__A({[0]=(-30), 690, 3}, 3), __A({[0]=(-4), 735, 13}, 3), __A({[0]=24, 780, 24}, 3), __A({[0]=60, 830, 34}, 3), __A({[0]=96, 900, 46}, 3)}, 5), 1.2, gr, 0.5, 43)
one(nil, __A({[0]=__A({[0]=(-80), 760, 8}, 3), __A({[0]=(-20), 800, 26}, 3), __A({[0]=20, 850, 44}, 3), __A({[0]=40, 920, 66}, 3)}, 4), 1.15, gr, 0.55, 43)
one(nil, __A({[0]=__A({[0]=166, 786, 1.5}, 3), __A({[0]=146, 802, 7}, 3), __A({[0]=122, 820, 13}, 3), __A({[0]=94, 846, 19}, 3), __A({[0]=66, 900, 28}, 3)}, 5), 1.3, __A({[0]="#8a8014", "#66680f", "#46500d", "#2c380a", "#1a2608", "#121d07"}, 6), 0.5, 43)
one(nil, __A({[0]=__A({[0]=4, 772, 3}, 3), __A({[0]=16, 800, 12}, 3), __A({[0]=28, 830, 18}, 3), __A({[0]=36, 880, 24}, 3)}, 4), 1.9, gold, 0.8, 37)
one(nil, __A({[0]=__A({[0]=302, 693, 1.2}, 3), __A({[0]=276, 707, 6.5}, 3), __A({[0]=248, 728, 12.5}, 3), __A({[0]=220, 757, 18}, 3), __A({[0]=196, 793, 24}, 3), __A({[0]=170, 838, 33}, 3), __A({[0]=140, 910, 48}, 3)}, 7), 1.25, ol, 0.36, 44)
one(nil, __A({[0]=__A({[0]=190, 800, 5}, 3), __A({[0]=176, 830, 20}, 3), __A({[0]=160, 865, 34}, 3), __A({[0]=150, 920, 48}, 3)}, 4), 1.3, dk, 0.5, 43)
one(nil, __A({[0]=__A({[0]=128, 790, 3}, 3), __A({[0]=126, 830, 12}, 3), __A({[0]=120, 870, 20}, 3), __A({[0]=116, 920, 28}, 3)}, 4), 1.6, ol, 0.6, 41)
one(nil, __A({[0]=__A({[0]=345, 742, 1.2}, 3), __A({[0]=341, 775, 7}, 3), __A({[0]=334, 810, 13}, 3), __A({[0]=328, 850, 20}, 3), __A({[0]=320, 910, 30}, 3)}, 5), 1.45, __A({[0]="#a89020", "#7a7418", "#56581a", "#3a4414", "#24320f", "#16240c"}, 6), 0.42, 44)
one(nil, __A({[0]=__A({[0]=309, 786, 1.5}, 3), __A({[0]=316, 820, 10}, 3), __A({[0]=324, 855, 17}, 3), __A({[0]=330, 910, 26}, 3)}, 4), 1.45, dk, 0.42, 44)
one(nil, __A({[0]=__A({[0]=362, 838, 2}, 3), __A({[0]=366, 860, 12}, 3), __A({[0]=366, 910, 22}, 3)}, 3), 1.6, dk, 0.5, 43)
one(nil, __A({[0]=__A({[0]=292, 838, 2}, 3), __A({[0]=296, 862, 12}, 3), __A({[0]=300, 915, 22}, 3)}, 3), 1.6, dk, 0.5, 43)
one(nil, __A({[0]=__A({[0]=460, 799, 1.2}, 3), __A({[0]=444, 818, 7}, 3), __A({[0]=424, 840, 13}, 3), __A({[0]=406, 865, 17}, 3), __A({[0]=390, 915, 22}, 3)}, 5), 1.5, __A({[0]="#8c8420", "#7c7a1e", "#6a6c1a", "#4e5616", "#2c3a10", "#1a280c"}, 6), 0.4, 45)
one(nil, __A({[0]=__A({[0]=486, 827, 1.5}, 3), __A({[0]=474, 846, 9}, 3), __A({[0]=462, 868, 14}, 3), __A({[0]=452, 915, 20}, 3)}, 4), 1.6, __A({[0]="#d8b01c", "#ecbc20", "#d0a41a", "#9a8414", "#565a12", "#26340e"}, 6), 0.5, 45)
one(nil, __A({[0]=__A({[0]=545, 834, 1.5}, 3), __A({[0]=524, 850, 8}, 3), __A({[0]=506, 872, 13}, 3), __A({[0]=492, 915, 18}, 3)}, 4), 1.7, __A({[0]="#c8a820", "#c4a41e", "#a09018", "#6a6a14", "#36420f", "#1c2a0d"}, 6), 0.5, 45)
one(nil, __A({[0]=__A({[0]=424, 842, 1.5}, 3), __A({[0]=434, 862, 11}, 3), __A({[0]=440, 915, 20}, 3)}, 3), 1.6, dk, 0.5, 44)
one(nil, __A({[0]=__A({[0]=676, 836, 1.5}, 3), __A({[0]=648, 846, 8}, 3), __A({[0]=626, 862, 13}, 3), __A({[0]=606, 915, 18}, 3)}, 4), 1.7, __A({[0]="#e8c428", "#e0b820", "#c0a01a", "#8a8016", "#4a5212", "#24320e"}, 6), 0.55, 45)
one(nil, __A({[0]=__A({[0]=600, 842, 1.5}, 3), __A({[0]=588, 862, 10}, 3), __A({[0]=578, 915, 17}, 3)}, 3), 1.8, __A({[0]="#c8b020", "#b09c1c", "#7c7818", "#4a5214", "#2a380f", "#1a280c"}, 6), 0.55, 45)
do
for i = 0, 15 do
local x = ((700 + (i * 54)) + (G.rnd4(nil) * 26))
local l = ((G.rnd4(nil) - 0.5) * 30)
local h = (846 + (G.rnd4(nil) * 20))
one(nil, __A({[0]=__A({[0]=(x + l), h, 1}, 3), __A({[0]=(x + (l * 0.4)), (h + 18), 5}, 3), __A({[0]=x, (h + 34), 8}, 3), __A({[0]=(x - (l * 0.2)), 920, 10}, 3)}, 4), 1.9, G.pick2(nil, __A({[0]=__A({[0]="#565c1e", "#444c18", "#343f14", "#28340f", "#1c290d", "#14200b"}, 6), __A({[0]="#7c7822", "#66661c", "#48501a", "#323d12", "#24310e", "#18250c"}, 6), __A({[0]="#46501a", "#38431a", "#2c3814", "#212d0f", "#18240c", "#121c0a"}, 6)}, 3)), 0.7, 45)
end
end
one(nil, __A({[0]=__A({[0]=1522, 790, 1.5}, 3), __A({[0]=1532, 812, 8}, 3), __A({[0]=1548, 838, 15}, 3), __A({[0]=1566, 862, 21}, 3), __A({[0]=1582, 915, 28}, 3)}, 5), 1.5, __A({[0]="#8a801c", "#6a6a18", "#4a5014", "#323d10", "#22300d", "#16240b"}, 6), 0.55, 43)
one(nil, __A({[0]=__A({[0]=1656, 776, 1.5}, 3), __A({[0]=1658, 800, 6}, 3), __A({[0]=1656, 826, 9}, 3), __A({[0]=1650, 860, 12}, 3)}, 4), 1.8, gold, 0.7, 41)
one(nil, __A({[0]=__A({[0]=1606, 812, 2}, 3), __A({[0]=1616, 836, 10}, 3), __A({[0]=1620, 862, 15}, 3), __A({[0]=1618, 915, 20}, 3)}, 4), 1.7, __A({[0]="#e8b81c", "#ecb81a", "#d8a416", "#8a7a12", "#3a440f", "#18260c"}, 6), 0.7, 42)
one(nil, __A({[0]=__A({[0]=1628, 806, 1.5}, 3), __A({[0]=1622, 834, 8}, 3), __A({[0]=1616, 866, 12}, 3)}, 3), 1.7, gold, 0.7, 42)
one(nil, __A({[0]=__A({[0]=1830, 706, 14}, 3), __A({[0]=1776, 744, 21}, 3), __A({[0]=1728, 786, 27}, 3), __A({[0]=1692, 832, 36}, 3), __A({[0]=1660, 915, 50}, 3)}, 5), 1.15, bk, 0.34, 44)
one(nil, __A({[0]=__A({[0]=1850, 772, 7}, 3), __A({[0]=1792, 784, 10}, 3), __A({[0]=1750, 802, 12}, 3), __A({[0]=1712, 832, 12}, 3), __A({[0]=1690, 880, 10}, 3)}, 5), 1.3, __A({[0]="#b89c18", "#b49818", "#98861a", "#5c5c14", "#2a360e", "#16220b"}, 6), 0.8, 45)
one(nil, __A({[0]=__A({[0]=1880, 792, 14}, 3), __A({[0]=1810, 816, 27}, 3), __A({[0]=1764, 846, 36}, 3), __A({[0]=1726, 915, 54}, 3)}, 4), 1.1, bk, 0.36, 46)
one(nil, __A({[0]=__A({[0]=1960, 690, 10}, 3), __A({[0]=1900, 760, 30}, 3), __A({[0]=1870, 830, 50}, 3), __A({[0]=1860, 920, 70}, 3)}, 4), 1.1, bk, 0.4, 46)
one(nil, __A({[0]=__A({[0]=2100, 760, 10}, 3), __A({[0]=2040, 820, 40}, 3), __A({[0]=2010, 920, 80}, 3)}, 3), 1.1, bk, 0.4, 46)
one(nil, __A({[0]=__A({[0]=(-190), 730, 10}, 3), __A({[0]=(-150), 800, 40}, 3), __A({[0]=(-110), 920, 80}, 3)}, 3), 1.1, bk, 0.4, 46)
end
G.Front.motes = function(self)
local A3 = __A({}, 0)
local B2 = __A({}, 0)
local C4 = __A({}, 0)
do
for _1, _2 in __ITER(__A({[0]=__A({[0]=86, 566, 28, 0.8, "#ff9a48"}, 5), __A({[0]=78, 560, 17, 0.6, "#ffb070"}, 5), __A({[0]=94, 571, 17, 0.7, "#ffc88c"}, 5), __A({[0]=112, 580, 25, 0.75, "#ff8a3c"}, 5), __A({[0]=122, 583, 17, 0.7, "#ffa860"}, 5), __A({[0]=104, 575, 15, 0.6, "#ff7a40"}, 5), __A({[0]=35, 535, 9, 0.8, "#ffc0a0"}, 5), __A({[0]=58, 474, 9, 0.7, "#ffb8b8"}, 5), __A({[0]=40, 565, 10, 0.7, "#f0a090"}, 5), __A({[0]=50, 549, 8, 0.7, "#d89a38"}, 5), __A({[0]=2, 557, 10, 0.75, "#e88a80"}, 5), __A({[0]=29, 579, 9, 0.7, "#ff9068"}, 5), __A({[0]=29, 601, 12, 0.8, "#ffb050"}, 5), __A({[0]=176, 565, 20, 0.5, "#ffc090"}, 5), __A({[0]=178, 594, 14, 0.55, "#ffb888"}, 5), __A({[0]=200, 590, 12, 0.55, "#ffb8a0"}, 5), __A({[0]=211, 597, 13, 0.8, "#ffb838"}, 5), __A({[0]=238, 607, 13, 0.75, "#ffd070"}, 5), __A({[0]=136, 573, 9, 0.5, "#f0a0b0"}, 5), __A({[0]=695, 77, 13, 0.5}, 4), __A({[0]=752, 35, 8, 0.45}, 4), __A({[0]=812, 52, 8, 0.4}, 4), __A({[0]=640, 90, 9, 0.35}, 4), __A({[0]=589, 70, 8, 0.3}, 4), __A({[0]=178, 187, 14, 0.55}, 4), __A({[0]=218, 180, 14, 0.4}, 4), __A({[0]=128, 243, 9, 0.5}, 4), __A({[0]=118, 200, 12, 0.3}, 4), __A({[0]=276, 131, 8, 0.35}, 4), __A({[0]=1310, 34, 7, 0.3}, 4), __A({[0]=735, 303, 10, 0.3}, 4), __A({[0]=560, 205, 8, 0.3}, 4), __A({[0]=468, 238, 6, 0.3}, 4), __A({[0]=600, 262, 6, 0.25}, 4), __A({[0]=1452, 118, 6, 0.25}, 4), __A({[0]=1330, 84, 6, 0.25}, 4), __A({[0]=1250, 30, 5, 0.3}, 4), __A({[0]=430, 330, 6, 0.3}, 4), __A({[0]=1480, 60, 6, 0.2}, 4)}, 39)) do
local x = _2[0]
local y = _2[1]
local s = _2[2]
local a = _2[3]
local c_ = _2[4]
if c_ == nil then
c_ = "#e08ac8"
end
A3:push(x, y, (3 + (G.rnd4(nil) * 3)), s)
B2:push(a, (G.rnd4(nil) * 6.28))
C4:push(__UNP(G.hexLin(nil, c_)))
end
end
self:add(G.geom(nil, {position = G.QUAD[0]}, G.QUAD[1], {iA = __A({[0]=A3, 4}, 2), iB = __A({[0]=B2, 2}, 2), iC = __A({[0]=C4, 3}, 2)}), G.mat(nil, "attribute vec4 iA;attribute vec2 iB;attribute vec3 iC;varying vec3 c;varying vec2 u;varying float a;void main(){c=iC;u=position.xy*2.;a=iB.x*(1.+uA*.5*sin(uT*1.4+iB.y));AT(vec3(iA.xy+uA*vec2(sin(uT*.23+iB.y)*9.,cos(uT*.31+iB.y)*7.)+position.xy*iA.w*1.5,iA.z));}", "varying vec3 c;varying vec2 u;varying float a;void main(){float k=smoothstep(1.,.1,length(u))*a;gl_FragColor=vec4(c,k);}", G.HAZE), 13)
end
G.Front.pose = function(self, t)
local a = G.U.uA.value
local rot = function(_, r, x, y, dx, dy)
if dx == nil then
dx = 0
end
if dy == nil then
dy = 0
end
local c_ = math.cos(r)
local s = math.sin(r)
do
return __NEW(G.Matrix3):set(c_, (-s), (((x - (c_ * x)) + (s * y)) + dx), s, c_, (((y - (s * x)) - (c_ * y)) + dy), 0, 0, 1)
end
end
local br = (math.sin((t * 1.85)) * a)
local slow2 = (math.sin((t * 0.62)) * a)
local body = rot(nil, ((0.0042 * br) + (0.004 * slow2)), 395, 560, 0, ((-0.5) * br))
local head = body:clone():multiply(rot(nil, (((0.012 * math.sin(((t * 0.8) + 0.6))) * a) - (0.006 * br)), 300, 350))
local arms = body:clone():multiply(rot(nil, ((((0.009 * math.sin((t * 1.05))) * a) - (0.004 * br)) - (if __T(self.wind) then self.wind else 0)), 380, 370))
local fore = body:clone():multiply(rot(nil, (((0.0045 * math.sin((t * 1.05))) * a) - ((if __T(self.wind) then self.wind else 0) * 0.6)), 452, 420))
local set2 = function(_, n, m)
return self.parts[n]:copy(m)
end
for _1, n in __ITER(__A({[0]="torso", "cuff", "sleeve"}, 3)) do
set2(nil, n, body)
end
set2(nil, "head", head)
for _2, n in __ITER(__A({[0]="arm", "hands", "bat"}, 3)) do
set2(nil, n, arms)
end
set2(nil, "farm", fore)
end
G.Front.update = function(self, dt, pointer2)
if not __T(self.still) then
self.t += dt
end
local t = self.t
G.U.uT.value = t
G.U.uA.value = math.min(1, (t / 1.6))
local k = (1 - math.exp(((-dt) * 3.4)))
do
local _1
repeat
local _2 = pointer2
if _2 == nil then break end
_1 = _2.x
until true
self.look.x += (((if _1 ~= nil then _1 else 0) - self.look.x) * k)
end
do
local _3
repeat
local _4 = pointer2
if _4 == nil then break end
_3 = _4.y
until true
self.look.y += (((if _3 ~= nil then _3 else 0) - self.look.y) * k)
end
self:pose(t)
local c_ = math.fmod(t, 4.3)
local d = (if ((c_ > 3.9)) then (c_ - 3.9) else (if ((((c_ > 1.98)) and ((c_ < 2.2))) and ((math.fmod(math.floor((t / 4.3)), 3) == 1))) then (c_ - 1.98) else 9))
self.shut.value = (if ((d < 0.2)) then math.sin((math.min(1, (d / 0.17)) * math.pi)) else 0)
self.sun.value:set((-self.look.x), self.look.y, 0)
self.spin.value:set(((math.sin((t * 0.7)) * 0.2) * G.U.uA.value), ((math.sin((t * 0.53)) * 0.16) * G.U.uA.value))
end
G.Front.fit = function(self, cam2)
local w = W.innerWidth
local h = W.innerHeight
local tall = ((w / h) < 1.12)
local s = (if __T(tall) then math.max((w / 700), (h / 1900)) else math.min((w / G.PW), (h / G.PH)))
local ox = (if __T(tall) then ((w / 2) - (462 * s)) else ((w - (G.PW * s)) / 2))
local oy = (h - (G.PH * s))
cam2.fov = ((math.atan2((G.PH / 2), G.F) * 360) / math.pi)
cam2:setViewOffset((G.PW * s), (G.PH * s), (-ox), (-oy), w, h)
do
return {s = s, ox = ox, oy = oy, tall = tall}
end
end
G.Front.aimLens = function(self, cam2)
local a = G.U.uA.value
local t = self.t
local x = ((self.look.x * 0.055) + ((math.sin((t * 0.31)) * 0.012) * a))
local y = (((-self.look.y) * 0.02) + ((math.sin((t * 0.23)) * 0.006) * a))
cam2.position:set(x, y, 400)
cam2.rotation:set(((-y) / 3), (x / 3), 0)
end
G.Lane.update = function(self, dt, t, night2)
dt *= 0.62
local v = 0.92
self.x += (dt * v)
local x = self.x
local b0 = math.floor(((x - 11) / G.L2))
__SET(G.shade.bend.value, 0, x)
__SET(G.shade.bend.value, 1, 1)
self.blocks:forEach(function(_, b, i)
local _1 = ((b0 + i) * G.L2)
b.position.x = _1
return _1
end)
self["end"].position.x = (x - G.x02)
local _1 = self.trio
local A3 = _1[0]
local B2 = _1[1]
local C4 = _1[2]
local d = self.world.duskU.value
G.look.uLit.value:set((0.52 + (0.48 * d)), (0.56 + (0.44 * d)), (0.86 + (0.14 * d)))
G.look.uShd.value:set((0.6 + (0.42 * d)), (0.66 + (0.32 * d)), (1.02 + (0.06 * d)))
do
do
local _ = night2
end
end
A3:pose(__A({[0]=(x + 2.11), (-0.76), 0.03, v, "walk", 0, 0, 1, 0}, 9), dt, t)
B2:pose(__A({[0]=(x - 0.22), (-0.625), (-0.02), v, "offer", 0, 0, 1, 0}, 9), dt, t)
C4:pose(__A({[0]=(x - 1.23), 0.27, 0, v, "push", 0, 0, 1, 0}, 9), dt, t)
A3.head.rotation.y = (0.12 - ((math.max(0, math.sin(((t * 0.45) + 3.6))) ^ 3) * 0.5))
C4.head.rotation.y = (0.33 + ((math.max(0, math.sin(((t * 0.37) + 3.6))) ^ 3) * 0.3))
B2.head.rotation.y = (0.09 - ((math.max(0, math.sin(((t * 0.3) + 4))) ^ 3) * 0.4))
local u = math.fmod((((x - G.x02) / 0.8) + 100.6), 1)
local up = math.max(0, ((u - 0.2) / 0.8))
local h = ((4 * up) * (1 - up))
local dip = (if ((u < 0.2)) then (math.sin(((u / 0.2) * math.pi)) * 0.05) else 0)
B2:reach(B2.arms[0], G.PALM:set(0.15, (0.19 - dip), (-0.285)), G.WIDE3)
B2:palm(B2.arms[0], G.TILT)
B2.root:updateMatrixWorld(true)
self.ball.position:set(0, (-0.085), 0):applyMatrix4(B2.arms[0][3].matrixWorld)
self.ball.position.y += (0.092 + (h * 0.43))
self.ball.rotation:set(((up * 6.4) - 1.3), 0, 0.16)
self.bike.position:set((x - 1.68), 0, (-0.52))
self.bike.rotation:set(0.03, 0, 0)
self.bike:updateMatrixWorld(true)
C4.root:updateMatrixWorld(true)
C4.up:worldToLocal(self.bike:localToWorld(G.GRIP:set(0.393, 1.012, 0.345)))
C4.up:worldToLocal(self.bike:localToWorld(G.BAR:set(0.41, 1.008, 0.275))):sub(G.GRIP)
C4:grasp(C4.arms[0], G.GRIP, G.BAR, G.OUT)
for _2, w in __ITER(self.wheels) do
w.rotation.z = ((-x) / 0.356)
end
do
for _3, _4 in __ITER(self.idle) do
local a = _4[0]
local ax2 = _4[1]
local z = _4[2]
local f = _4[3]
local act2 = _4[4]
a:pose(__A({[0]=(ax2 + (G.L2 * __ROUND((((x + 6) - ax2) / G.L2)))), z, f, 0, act2, t, 9, 1, 0}, 9), dt, t)
end
end
end
G.World.flat = function(self, _p0)
local glow = _p0.glow
local o = __OMIT(_p0, {["glow"] = true})
local m = __NEW(G.MeshBasicMaterial, __ASSIGN({}, {fog = false}, o))
m.userData.join = true
m.onBeforeCompile = function(_, s)
s.uniforms.uL = self.flatU
if __T(glow) then
s.uniforms.uG = {value = glow}
end
s.vertexShader = ("varying vec3 fN;\n" .. __S(__CM(s.vertexShader, "replace", "#include <begin_vertex>", "#include <begin_vertex>\n fN=mat3(modelMatrix)*normal;")))
s.fragmentShader = ("uniform vec4 uL;varying vec3 fN;\n" .. __S(__CM(s.fragmentShader, "replace", "#include <opaque_fragment>", ("{ float fd=gl_FrontFacing?1.:-1.;\n    #ifdef FLIP_SIDED\n    fd=-1.;\n    #endif\n    vec3 nn=normalize(fN)*fd; float l=dot(nn,uL.xyz),r=-nn.z*sign(uL.z); outgoingLight*=mix(vec3(1.),vec3(1.16,1.1,1.),smoothstep(-.45,.45,l))*mix(vec3(1.),vec3(.7,.72,.88),smoothstep(.35,.95,r))*mix(vec3(1.),vec3(.3,.34,.62),uL.w);" .. __S((if __T(glow) then " outgoingLight+=texture2D(uG,vMapUv).rgb*uL.w;" else "")) .. " }\n#include <opaque_fragment>"))))
if __T(glow) then
s.fragmentShader = ("uniform sampler2D uG;\n" .. __S(s.fragmentShader))
end
end
m.customProgramCacheKey = function(_)
return (if __T(glow) then "flat-glow" else "flat")
end
do
return m
end
end
G.World.stumps = function(self)
local ghost = __NEW(G.MeshBasicMaterial, {colorWrite = false, depthWrite = false})
local WOOD2 = "#f6e3b0"
local RED = "#e83c1c"
local H2 = 0.676
local joined = G.mergeGeometries
local rod = function(_, r, y0, y1, c_)
return G.dyed(nil, __NEW(G.CylinderGeometry, r, r, (y1 - y0), 14, 1):translate(0, ((y0 + y1) / 2), 0), c_)
end
local one = joined(nil, __A({[0]=rod(nil, 0.0195, 0, 0.525, WOOD2), rod(nil, 0.0198, 0.525, 0.622, RED), rod(nil, 0.0195, 0.622, (H2 - 0.008), WOOD2), G.dyed(nil, __NEW(G.SphereGeometry, 0.0195, 14, 5, 0, 7, 0, (math.pi / 2)):scale(1, 0.5, 1):translate(0, (H2 - 0.008), 0), WOOD2)}, 4))
local bail = G.dyed(nil, __NEW(G.LatheGeometry, __A({[0]=__A({[0]=0, (-0.052)}, 2), __A({[0]=0.008, (-0.05)}, 2), __A({[0]=0.0085, (-0.034)}, 2), __A({[0]=0.0125, (-0.03)}, 2), __A({[0]=0.0125, 0.03}, 2), __A({[0]=0.0085, 0.034}, 2), __A({[0]=0.008, 0.05}, 2), __A({[0]=0, 0.052}, 2)}, 8):map(function(_, p)
return __NEW(G.Vector2, __UNP(p))
end), 10):rotateX((math.pi / 2)), WOOD2)
local hull = __NEW(G.CylinderGeometry, 0.0195, 0.0195, H2, 14, 1):translate(0, (H2 / 2), 0)
self.wickets = {}
do
for _1, e in __ITER(__A({[0]=(-1), 1}, 2)) do
local g = __NEW(G.Group)
g.position.x = (e * G.END)
self.scene:add(g)
local parts = __A({}, 0)
do
for _2, z in __ITER(__A({[0]=(-0.105), 0, 0.105}, 3)) do
local q = __NEW(G.Group)
q.position:set(0, 0, z)
g:add(q)
q:add(__NEW(G.Mesh, one, G.cel), G.inkOf(nil, hull))
G.add(nil, q, __NEW(G.CylinderGeometry, 0.05, 0.05, 0.66, 6), ghost, 0, 0.33, 0, true, false)
parts:push({o = q, home = q.position:clone(), v = nil})
end
end
do
for _3, z in __ITER(__A({[0]=(-0.053), 0.053}, 2)) do
local b = __NEW(G.Group)
b.position:set(0, (H2 + 0.01), z)
b:add(__NEW(G.Mesh, bail, G.cel), G.inkOf(nil, bail))
g:add(b)
parts:push({o = b, home = b.position:clone(), v = nil, bail = true})
end
end
__SET(self.wickets, e, parts)
end
end
end
G.World.shatter = function(self, e, dir, hard)
self.wickets[e]:forEach(function(_, p, i)
if (__T(p.bail) or (__T(hard) and ((i ~= 2)))) then
p.v = {x = ((dir * (if __T(p.bail) then (2 + (G.rnd3(nil) * 3)) else (1.4 + (G.rnd3(nil) * 2.4)))) * (if __T(hard) then 1.5 else 0.7)), y = (if __T(p.bail) then (2.6 + (G.rnd3(nil) * 2)) else (1 + (G.rnd3(nil) * 1.6))), z = ((G.rnd3(nil) - 0.5) * 2.6), s = (((G.rnd3(nil) * 8) + 6) * dir)}
end
end)
end
G.World.fixStumps = function(self)
for _1, e in __ITER(__A({[0]=(-1), 1}, 2)) do
for _2, p in __ITER(self.wickets[e]) do
p.v = nil
p.o.position:copy(p.home)
p.o.rotation:set(0, 0, 0)
end
end
end
G.World.lights = function(self)
local steel = G.toon(nil, 5925008)
local panel
do
local _1 = __NEW(G.MeshBasicMaterial, {color = 16774876, fog = false})
self.panelMat = _1
panel = _1
end
local glowT = G.canvas(nil, 128, 128, function(_, g)
local q = g:createRadialGradient(64, 64, 0, 64, 64, 64)
q:addColorStop(0, "rgba(255,244,210,1)")
q:addColorStop(0.3, "rgba(255,226,160,.35)")
q:addColorStop(1, "rgba(255,220,150,0)")
g.fillStyle = q
g:fillRect(0, 0, 128, 128)
end)
self.halo = __NEW(G.SpriteMaterial, {map = glowT, blending = G.AdditiveBlending, depthWrite = false, opacity = 0, fog = false})
do
for _2, a in __ITER(__A({[0]=0.74, (-0.74), 2.42, (-2.42)}, 4)) do
local d = 76
local x = (math.cos(a) * d)
local z = (math.sin(a) * d)
local g = __NEW(G.Group)
g.position:set(x, 0, z)
g.rotation.y = ((-a) - (math.pi / 2))
self.scene:add(g)
for _3, s in __ITER(__A({[0]=(-1), 1}, 2)) do
G.add(nil, g, __NEW(G.CylinderGeometry, 0.22, 0.4, 27, 7), steel, (s * 0.9), 13.5, 0, false)
end
do
for k = 1, 6 do
do
local _4 = G.add(nil, g, G.box2(nil, 2, 0.16, 0.16), steel, 0, (k * 3.8), 0, false).rotation
_4.z = (if __T(math.fmod(k, 2)) then 0.5 else (-0.5))
end
end
end
G.add(nil, g, G.box2(nil, 8.4, 5, 0.4), steel, 0, 28.6, 0, false)
for i2 = 0, 4 do
for j = 0, 2 do
G.add(nil, g, __NEW(G.CircleGeometry, 0.62, 12), panel, ((-3.2) + (i2 * 1.6)), (27.1 + (j * 1.55)), 0.24, false, false)
end
end
local sh = __NEW(G.ConeGeometry, 17, 62, 18, 6, true):translate(0, (-31), 0)
local cp = sh.attributes.position
local cc = __NEW(W.Float32Array, (cp.count * 3))
for i2 = 0, math.ceil(cp.count) - 1 do
cc:fill(((1 + (cp:getY(i2) / 62)) ^ 1.6), (i2 * 3), ((i2 * 3) + 3))
end
sh:setAttribute("color", __NEW(G.BufferAttribute, cc, 3))
if not __T(self.shaft) then
self.shaft = __NEW(G.MeshBasicMaterial, {color = 13622527, vertexColors = true, transparent = true, blending = G.AdditiveBlending, depthWrite = false, fog = false, side = G.BackSide})
end
local ray = __NEW(G.Mesh, sh, self.shaft)
ray.position:set(0, 28.4, 0.5)
ray.rotation.x = (-1.17)
g:add(ray)
if not __T(self.rays) then
self.rays = __A({}, 0)
end
self.rays:push(ray)
local sp = __NEW(G.Sprite, self.halo)
sp.scale:setScalar(30)
sp.position:set(0, 28.6, 1.5)
g:add(sp)
end
end
local pole = self:round("#5c5a68", "#b4aab2", "#f4e6dc")
local cloth = __A({[0]="#1f8a5c", "#f0b52c", "#ea5a2a"}, 3):map(function(_, c_)
return self:flat({color = __NEW(G.Color, __UNP(G.want(nil, c_))), side = G.DoubleSide})
end)
local i = 0
do
for _5, _6 in __ITER(__A({[0]=__A({[0]=(math.pi - 0.268), 11.4}, 2), __A({[0]=(math.pi + 0.006), 11.4}, 2), __A({[0]=(math.pi + 0.315), 11.4}, 2), __A({[0]=(-0.2), 8.6}, 2), __A({[0]=0.01, 8.6}, 2), __A({[0]=0.22, 8.6}, 2)}, 6)) do
local a = _6[0]
local y = _6[1]
local d = (if ((y > 9)) then 66 else 63.4)
local x = (math.cos(a) * d)
local z = (math.sin(a) * d)
G.add(nil, self.scene, __NEW(G.CylinderGeometry, 0.05, 0.07, 4.2, 6), pole, x, (y + 1.6), z, false)
local f
do
local _8 = self.scene
local _9 = __NEW(G.PlaneGeometry, 1.55, 1.25, 10, 1):translate(0.775, 0, 0)
local _7 = i
i = _7 + 1
f = G.add(nil, _8, _9, cloth[math.fmod(_7, 3)], x, (y + 2.95), z, false, false)
end
f.userData.ry = (if ((a > 1)) then (math.pi / 2) else ((-math.pi) / 2))
self.flags:push(f)
end
end
end
G.World.setNight = function(self, on, now2)
self.target = (if __T(on) then 1 else 0)
if __T(now2) then
self.night = self.target
self:applyLight()
end
end
G.World.paintSky = function(self, r)
if not __T(self.skyDirty) then
do return end
end
self.skyDirty = false
r:setRenderTarget(self.pano)
r:render(self.skyScene, self.skyCam)
r:setRenderTarget(nil)
end
G.World.applyLight = function(self)
local D = (if __T(self.dusk) then self.dusk else 0)
local n = self.night
self.duskU.value = (if __T(D) then 1 else (1 - n))
local U2 = self.skyU
local H2 = self.hillU
local S4 = G.SKIES[self.no]
local T = (if __T(D) then G.DUSK else G.NIGHT2)
local to = function(_, o, a, b)
return o.value:copy(a):lerp(b, n)
end
local mix3 = function(_, o, a, b, d)
local _3 = o:set(a)
local _2 = __T(D)
if _2 then
local _1 = 0
_2 = ((d ~= nil))
end
return _3:lerp(__NEW(G.Color, (if _2 then d else b)), n)
end
local G8 = self.look
if ((self.leafNo ~= self.no)) then
self.leafNo = self.no
G.season(nil, self.no)
end
for _1, r in __ITER(G.Ramp.all) do
__CM(r, "at", n, D)
end
G.fallC.a.value:set(__UNP(G8.fall[0]))
G.fallC.b.value:set(__UNP(G8.fall[1]))
to(nil, U2.a, S4.sky[0], T.sky[0])
to(nil, U2.b, S4.sky[1], T.sky[1])
to(nil, U2.c, S4.sky[2], T.sky[2])
to(nil, U2.hi, S4.cloud[0], T.cloud[0])
to(nil, U2.lo, S4.cloud[1], T.cloud[1])
to(nil, H2.lit, S4.hill[0], T.hill[0])
to(nil, H2.dim, S4.hill[1], T.hill[1])
to(nil, H2.far, S4.hill[2], T.hill[2])
__SET(G.shade.p.value, 2, (0.93 * (1 - (n * (1 - D)))))
U2.n.value = (n * (1 - (0.8 * D)))
U2.wm.value = G8.warm
U2.gl.value = (1 - (n * (1 - (0.35 * D))))
U2.du.value = (n * D)
self.flatU.value.w = (n * (1 - (0.4 * D)))
mix3(nil, self.sun.color, G8.sun, 14477055, 16754808)
self.sun.intensity = (4.6 - ((1.4 - (1.5 * D)) * n))
G.rimLight(nil, (0.62 + (n * 0.25)), __NEW(G.Color, 16768922):lerp(__NEW(G.Color, (if __T(D) then 16761996 else 11126015)), n))
self.halo.opacity = (n * 0.95)
self.panelMat.color:set(14278632):lerp(__NEW(G.Color, 16776168), n)
for _2, m in __ITER(self.shade) do
m.emissiveIntensity = (m.userData.k * (1 - (n * 0.86)))
end
mix3(nil, self.hemi.color, 8828134, 5662404, 9408230)
mix3(nil, self.hemi.groundColor, 8227427, 3814752, 6965866)
self.hemi.intensity = (1.25 - ((0.3 + (0.12 * D)) * n))
__SET(G.shade.p.value, 3, (n * (1 - (0.35 * D))))
mix3(nil, self.lampMat.color, 16774876, 16767370)
self.lampMat.color:multiplyScalar((1 + (n * 0.9)))
mix3(nil, self.seaU.a.value, 3123125, 2307438)
mix3(nil, self.seaU.b.value, 8376534, 4870028)
mix3(nil, self.seaU.g.value, 16777215, 16766346)
for _3, m in __ITER(self.glow) do
m.emissiveIntensity = (n * (if __T(D) then 1.25 else 1.1))
end
self.beam.material.opacity = (n * 0.16)
self.shaft.opacity = (n * 0.055)
for _4, r in __ITER(self.rays) do
r.visible = (n > 0.02)
end
mix3(nil, self.birdC, 16052714, 3752046)
self.leafN.value = (n * (1 - D))
self.real.fog.color:copy(U2.a.value)
end
G.World.board = function(self, rows2)
local k = __CM(rows2, "join", "|")
if ((k == self.boardK)) then
do return end
end
self.boardK = k
G.paintBoard(nil, self.boardC, rows2)
self.boardT.needsUpdate = true
end
G.World.update = function(self, dt, t, focus2)
if ((math.abs((self.night - self.target)) > 0.002)) then
self.night += ((self.target - self.night) * math.min(1, (dt * 3)))
self:applyLight()
end
do
if __T(focus2) then
local g = ((52 / 2048) * 8)
local x = (__ROUND((focus2.x / g)) * g)
local z = (__ROUND((focus2.z / g)) * g)
self.sun.target.position:set(x, 0, z)
local s = (1 - (2 * G.shade.lane.value[1]))
local v = self.skyU.sd.value
if ((G.shade.lane.value[0] > 0.5)) then
v:set(24, 14.2, (-2.9))
else
v:set((G.SUN[0] * s), G.SUN[1], (G.SUN[2] * s))
end
self.sun.position:set((x + v.x), v.y, (z + v.z))
v:normalize()
self.hillU.side.value = s
self.flatU.value:set(v.x, v.y, v.z, self.flatU.value.w)
end
end
self.blades.userData:sun(self.sun)
self.seaU.t.value = t
self.beam.rotation.y = (t * 0.5)
G.wind.value = t
self.dome.position:set(focus2.x, 0, focus2.z)
__SET(G.shade.p.value, 0, (t * 0.22))
__SET(G.shade.p.value, 1, (t * 0.09))
self.boats:forEach(function(_, b, i)
b.position.y = (math.sin(((t * 0.9) + (i * 2))) * 0.2)
b.rotation.z = (math.sin(((t * 0.7) + i)) * 0.04)
end)
self.flags:forEach(function(_, f, i)
local p = f.geometry.attributes.position
do
for k = 0, math.ceil(p.count) - 1 do
local x = p:getX(k)
p:setZ(k, ((math.sin((((x * 2.6) - (t * 5)) + i)) * 0.16) * x))
end
end
p.needsUpdate = true
f.rotation.y = ((f.userData.ry + 0.25) + (math.sin(((t * 0.6) + i)) * 0.2))
end)
self.hype = math.max(0, (self.hype - (dt * 0.28)))
self.crowdU.h.value += ((math.min(1, self.hype) - self.crowdU.h.value) * math.min(1, (dt * 6)))
do
for _1, e in __ITER(__A({[0]=(-1), 1}, 2)) do
do
for _2, p in __ITER(self.wickets[e]) do
do
if __T(p.v) then
p.v.y -= (9.8 * dt)
p.o.position.x += (p.v.x * dt)
p.o.position.z += (p.v.z * dt)
p.o.position.y = math.max((if __T(p.bail) then 0.02 else 0.03), (p.o.position.y + (p.v.y * dt)))
do
if (((p.o.position.y <= 0.031)) and ((p.v.y < 0))) then
p.v.y *= (-0.3)
p.v.x *= 0.6
p.v.z *= 0.6
p.v.s *= 0.5
do
if not __T(p.bail) then
do
local _3 = (-p.v.x)
p.o.rotation.z += ((((math.sign((if __T(_3) then _3 else 1)) * math.pi) / 2) - p.o.rotation.z) * 0.4)
end
end
end
else
p.o.rotation.z -= (p.v.s * dt)
end
end
end
end
end
end
end
end
end
G.DirectionalLight.__ctor = function(self, color, intensity)
G.Light.__ctor(self, color, intensity)
self.isDirectionalLight = true
self.type = "DirectionalLight"
self.position:copy(G.Object3D.DEFAULT_UP)
self:updateMatrix()
self.target = __NEW(G.Object3D)
self.shadow = __NEW(G.DirectionalLightShadow)
end
G.DirectionalLight.dispose = function(self)
self.shadow:dispose()
end
G.DirectionalLight.copy = function(self, source)
G.Light.copy(self, source)
self.target = source.target:clone()
self.shadow = source.shadow:clone()
do
return self
end
end
G.DirectionalLightShadow.__ctor = function(self)
G.LightShadow.__ctor(self, __NEW(G.OrthographicCamera, (-5), 5, 5, (-5), 0.5, 500))
self.isDirectionalLightShadow = true
end
G.PerspectiveCamera.__ctor = function(self, fov2, aspect2, near, far2)
if fov2 == nil then
fov2 = 50
end
if aspect2 == nil then
aspect2 = 1
end
if near == nil then
near = 0.1
end
if far2 == nil then
far2 = 2000
end
G.Camera.__ctor(self)
self.isPerspectiveCamera = true
self.type = "PerspectiveCamera"
self.fov = fov2
self.zoom = 1
self.near = near
self.far = far2
self.focus = 10
self.aspect = aspect2
self.view = nil
self.filmGauge = 35
self.filmOffset = 0
self:updateProjectionMatrix()
end
G.PerspectiveCamera.copy = function(self, source, recursive)
G.Camera.copy(self, source, recursive)
self.fov = source.fov
self.zoom = source.zoom
self.near = source.near
self.far = source.far
self.focus = source.focus
self.aspect = source.aspect
self.view = (if ((source.view == nil)) then nil else W.Object:assign({}, source.view))
self.filmGauge = source.filmGauge
self.filmOffset = source.filmOffset
do
return self
end
end
G.PerspectiveCamera.setViewOffset = function(self, fullWidth, fullHeight, x, y, width, height)
self.aspect = (fullWidth / fullHeight)
if ((self.view == nil)) then
self.view = {enabled = true, fullWidth = 1, fullHeight = 1, offsetX = 0, offsetY = 0, width = 1, height = 1}
end
self.view.enabled = true
self.view.fullWidth = fullWidth
self.view.fullHeight = fullHeight
self.view.offsetX = x
self.view.offsetY = y
self.view.width = width
self.view.height = height
self:updateProjectionMatrix()
end
G.PerspectiveCamera.clearViewOffset = function(self)
if ((self.view ~= nil)) then
self.view.enabled = false
end
self:updateProjectionMatrix()
end
G.PerspectiveCamera.updateProjectionMatrix = function(self)
local near = self.near
local top = ((near * math.tan(((G.DEG2RAD * 0.5) * self.fov))) / self.zoom)
local height = (2 * top)
local width = (self.aspect * height)
local left = ((-0.5) * width)
local view2 = self.view
do
if (((self.view ~= nil)) and __T(self.view.enabled)) then
local fullWidth = view2.fullWidth
local fullHeight = view2.fullHeight
left += ((view2.offsetX * width) / fullWidth)
top -= ((view2.offsetY * height) / fullHeight)
width *= (view2.width / fullWidth)
height *= (view2.height / fullHeight)
end
end
local skew = self.filmOffset
if ((skew ~= 0)) then
left += ((near * skew) / self:getFilmWidth())
end
self.projectionMatrix:makePerspective(left, (left + width), top, (top - height), near, self.far, self.coordinateSystem, self.reversedDepth)
self.projectionMatrixInverse:copy(self.projectionMatrix):invert()
end
G.Fog.__ctor = function(self, color, near, far2)
if near == nil then
near = 1
end
if far2 == nil then
far2 = 1000
end
self.isFog = true
self.name = ""
self.color = __NEW(G.Color, color)
self.near = near
self.far = far2
end
G.Fog.clone = function(self)
do
return __NEW(G.Fog, self.color, self.near, self.far)
end
end
G.HemisphereLight.__ctor = function(self, skyColor, groundColor, intensity)
G.Light.__ctor(self, skyColor, intensity)
self.isHemisphereLight = true
self.type = "HemisphereLight"
self.position:copy(G.Object3D.DEFAULT_UP)
self:updateMatrix()
self.groundColor = __NEW(G.Color, groundColor)
end
G.HemisphereLight.copy = function(self, source, recursive)
G.Light.copy(self, source, recursive)
self.groundColor:copy(source.groundColor)
do
return self
end
end
G.Color.clone = function(self)
do
return __NEW(__CTOR(self), self.r, self.g, self.b)
end
end
G.Color.multiply = function(self, color)
self.r *= color.r
self.g *= color.g
self.b *= color.b
do
return self
end
end
G.Color.applyMatrix3 = function(self, m)
local r = self.r
local g = self.g
local b = self.b
local e = m.elements
self.r = (((e[0] * r) + (e[3] * g)) + (e[6] * b))
self.g = (((e[1] * r) + (e[4] * g)) + (e[7] * b))
self.b = (((e[2] * r) + (e[5] * g)) + (e[8] * b))
do
return self
end
end
G.Color.fromArray = function(self, array, offset)
if offset == nil then
offset = 0
end
self.r = array[offset]
self.g = array[(offset + 1)]
self.b = array[(offset + 2)]
do
return self
end
end
G.Color.toArray = function(self, array, offset)
if array == nil then
array = __A({}, 0)
end
if offset == nil then
offset = 0
end
__SET(array, offset, self.r)
do
local _1 = (offset + 1)
__SET(array, _1, self.g)
end
do
local _2 = (offset + 2)
__SET(array, _2, self.b)
end
do
return array
end
end
G.Color.fromBufferAttribute = function(self, attribute, index)
self.r = attribute:getX(index)
self.g = attribute:getY(index)
self.b = attribute:getZ(index)
do
return self
end
end
G.Vector3.setZ = function(self, z)
self.z = z
do
return self
end
end
G.Vector3.getComponent = function(self, index)
do
local _1 = false
repeat
if _1 or index == 0 then
_1 = true
do
return self.x
end
end
if _1 or index == 1 then
_1 = true
do
return self.y
end
end
if _1 or index == 2 then
_1 = true
do
return self.z
end
end
do
error("thrown")
end
until true
end
end
G.Vector3.clone = function(self)
do
return __NEW(__CTOR(self), self.x, self.y, self.z)
end
end
G.Vector3.addVectors = function(self, a, b)
self.x = (a.x + b.x)
self.y = (a.y + b.y)
self.z = (a.z + b.z)
do
return self
end
end
G.Vector3.addScaledVector = function(self, v, s)
self.x += (v.x * s)
self.y += (v.y * s)
self.z += (v.z * s)
do
return self
end
end
G.Vector3.multiply = function(self, v)
self.x *= v.x
self.y *= v.y
self.z *= v.z
do
return self
end
end
G.Vector3.applyMatrix3 = function(self, m)
local x = self.x
local y = self.y
local z = self.z
local e = m.elements
self.x = (((e[0] * x) + (e[3] * y)) + (e[6] * z))
self.y = (((e[1] * x) + (e[4] * y)) + (e[7] * z))
self.z = (((e[2] * x) + (e[5] * y)) + (e[8] * z))
do
return self
end
end
G.Vector3.applyNormalMatrix = function(self, m)
do
return self:applyMatrix3(m):normalize()
end
end
G.Vector3.applyMatrix4 = function(self, m)
local x = self.x
local y = self.y
local z = self.z
local e = m.elements
local w = (1 / ((((e[3] * x) + (e[7] * y)) + (e[11] * z)) + e[15]))
self.x = (((((e[0] * x) + (e[4] * y)) + (e[8] * z)) + e[12]) * w)
self.y = (((((e[1] * x) + (e[5] * y)) + (e[9] * z)) + e[13]) * w)
self.z = (((((e[2] * x) + (e[6] * y)) + (e[10] * z)) + e[14]) * w)
do
return self
end
end
G.Vector3.transformDirection = function(self, m)
local x = self.x
local y = self.y
local z = self.z
local e = m.elements
self.x = (((e[0] * x) + (e[4] * y)) + (e[8] * z))
self.y = (((e[1] * x) + (e[5] * y)) + (e[9] * z))
self.z = (((e[2] * x) + (e[6] * y)) + (e[10] * z))
do
return self:normalize()
end
end
G.Vector3.divideScalar = function(self, scalar)
do
return self:multiplyScalar((1 / scalar))
end
end
G.Vector3.round = function(self)
self.x = __ROUND(self.x)
self.y = __ROUND(self.y)
self.z = __ROUND(self.z)
do
return self
end
end
G.Vector3.negate = function(self)
self.x = (-self.x)
self.y = (-self.y)
self.z = (-self.z)
do
return self
end
end
G.Vector3.lengthSq = function(self)
do
return (((self.x * self.x) + (self.y * self.y)) + (self.z * self.z))
end
end
G.Vector3.lerpVectors = function(self, v1, v2, alpha)
self.x = (v1.x + ((v2.x - v1.x) * alpha))
self.y = (v1.y + ((v2.y - v1.y) * alpha))
self.z = (v1.z + ((v2.z - v1.z) * alpha))
do
return self
end
end
G.Vector3.cross = function(self, v)
do
return self:crossVectors(self, v)
end
end
G.Vector3.crossVectors = function(self, a, b)
local ax2 = a.x
local ay = a.y
local az = a.z
local bx = b.x
local by = b.y
local bz = b.z
self.x = ((ay * bz) - (az * by))
self.y = ((az * bx) - (ax2 * bz))
self.z = ((ax2 * by) - (ay * bx))
do
return self
end
end
G.Vector3.setFromMatrixPosition = function(self, m)
local e = m.elements
self.x = e[12]
self.y = e[13]
self.z = e[14]
do
return self
end
end
G.Vector3.setFromEuler = function(self, e)
self.x = e._x
self.y = e._y
self.z = e._z
do
return self
end
end
G.Vector3.fromArray = function(self, array, offset)
if offset == nil then
offset = 0
end
self.x = array[offset]
self.y = array[(offset + 1)]
self.z = array[(offset + 2)]
do
return self
end
end
G.Vector3.toArray = function(self, array, offset)
if array == nil then
array = __A({}, 0)
end
if offset == nil then
offset = 0
end
__SET(array, offset, self.x)
do
local _1 = (offset + 1)
__SET(array, _1, self.y)
end
do
local _2 = (offset + 2)
__SET(array, _2, self.z)
end
do
return array
end
end
G.Vector3.fromBufferAttribute = function(self, attribute, index)
self.x = attribute:getX(index)
self.y = attribute:getY(index)
self.z = attribute:getZ(index)
do
return self
end
end
G.BufferGeometry.setIndex = function(self, index)
if __T(W.Array:isArray(index)) then
self.index = __NEW((if __T(G.arrayNeedsUint32(nil, index)) then G.Uint32BufferAttribute else G.Uint16BufferAttribute), index, 1)
else
self.index = index
end
do
return self
end
end
G.BufferGeometry.getAttribute = function(self, name)
do
return self.attributes[name]
end
end
G.BufferGeometry.setAttribute = function(self, name, attribute)
__SET(self.attributes, name, attribute)
do
return self
end
end
G.BufferGeometry.addGroup = function(self, start2, count, materialIndex)
if materialIndex == nil then
materialIndex = 0
end
self.groups:push({start = start2, count = count, materialIndex = materialIndex})
end
G.BufferGeometry.rotateX = function(self, angle)
G._m1:makeRotationX(angle)
self:applyMatrix4(G._m1)
do
return self
end
end
G.BufferGeometry.rotateZ = function(self, angle)
G._m1:makeRotationZ(angle)
self:applyMatrix4(G._m1)
do
return self
end
end
G.BufferGeometry.translate = function(self, x, y, z)
G._m1:makeTranslation(x, y, z)
self:applyMatrix4(G._m1)
do
return self
end
end
G.BufferGeometry.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.BufferGeometry.dispose = function(self)
self:dispatchEvent({type = "dispose"})
end
G.Sphere.isEmpty = function(self)
do
return (self.radius < 0)
end
end
G.Sphere.union = function(self, sphere)
if __T(sphere:isEmpty()) then
do
return self
end
end
if __T(self:isEmpty()) then
self:copy(sphere)
do
return self
end
end
if ((self.center:equals(sphere.center) == true)) then
self.radius = math.max(self.radius, sphere.radius)
else
G._v2_S3:subVectors(sphere.center, self.center):setLength(sphere.radius)
self:expandByPoint(G._v1_S6:copy(sphere.center):add(G._v2_S3))
self:expandByPoint(G._v1_S6:copy(sphere.center):sub(G._v2_S3))
end
do
return self
end
end
G.Sphere.equals = function(self, sphere)
do
local _1 = sphere.center:equals(self.center)
return (if __T(_1) then (sphere.radius == self.radius) else _1)
end
end
G.BufferAttribute.applyMatrix3 = function(self, m)
do
if ((self.itemSize == 2)) then
do
local i = 0
local l = self.count
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
G._vector2_S1:fromBufferAttribute(self, i)
G._vector2_S1:applyMatrix3(m)
self:setXY(i, G._vector2_S1.x, G._vector2_S1.y)
end
end
else
do
if ((self.itemSize == 3)) then
do
local i = 0
local l = self.count
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i < l)) then break end
G._vector_S9:fromBufferAttribute(self, i)
G._vector_S9:applyMatrix3(m)
self:setXYZ(i, G._vector_S9.x, G._vector_S9.y, G._vector_S9.z)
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
G.BufferAttribute.getComponent = function(self, index, component)
local value = self.array[((index * self.itemSize) + component)]
if __T(self.normalized) then
value = G.denormalize(nil, value, self.array)
end
do
return value
end
end
return {}
