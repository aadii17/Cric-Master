--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
F[997] = function(c) return function(self, ear)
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
end end
F[995] = function(c) return function(self, start2, end_)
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
end end
F[999] = function(c) return function(self, start2, triangles)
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
end end
F[1000] = function(c) return function(self, start2, triangles, dim, minX, minY, invSize)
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
end end
F[1024] = function(c) return function(self, i, x, y)
do
return {i = i, x = x, y = y, prev = nil, next = nil, z = 0, prevZ = nil, nextZ = nil, steiner = false}
end
end end
F[1004] = function(c) return function(self, hole, outerNode)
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
end end
F[1021] = function(c) return function(self, a, b)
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
end end
F[1008] = function(c) return function(self, x, y, minX, minY, invSize)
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
end end
F[1007] = function(c) return function(self, list)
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
end end
F[1013] = function(c) return function(self, p, q, r)
do
return (((q.y - p.y) * (r.x - q.x)) - ((q.x - p.x) * (r.y - q.y)))
end
end end
F[1011] = function(c) return function(self, ax2, ay, bx, by, cx, cy, px2, py2)
do
local _1 = (not (((ax2 == px2)) and ((ay == py2))))
return (if _1 then G.pointInTriangle(nil, ax2, ay, bx, by, cx, cy, px2, py2) else _1)
end
end end
F[1015] = function(c) return function(self, p1, q1, p2, q2)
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
end end
F[1019] = function(c) return function(self, a, b)
do
return (if ((G.area(nil, a.prev, a, a.next) < 0)) then (((G.area(nil, a, b, a.next) >= 0)) and ((G.area(nil, a, a.prev, b) >= 0))) else (((G.area(nil, a, b, a.prev) < 0)) or ((G.area(nil, a, a.next, b) < 0))))
end
end end
F[1012] = function(c) return function(self, a, b)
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
end end
F[1010] = function(c) return function(self, ax2, ay, bx, by, cx, cy, px2, py2)
do
return ((((((cx - px2) * (ay - py2)) >= ((ax2 - px2) * (cy - py2)))) and ((((ax2 - px2) * (by - py2)) >= ((bx - px2) * (ay - py2))))) and ((((bx - px2) * (cy - py2)) >= ((cx - px2) * (by - py2)))))
end
end end
F[1005] = function(c) return function(self, m, p)
do
return (((G.area(nil, m.prev, m, p.prev) < 0)) and ((G.area(nil, p.next, m, m.next) < 0)))
end
end end
F[1017] = function(c) return function(self, num)
do
return (if ((num > 0)) then 1 else (if ((num < 0)) then (-1) else 0))
end
end end
F[1016] = function(c) return function(self, p, q, r)
do
return (((((q.x <= math.max(p.x, r.x))) and ((q.x >= math.min(p.x, r.x)))) and ((q.y <= math.max(p.y, r.y)))) and ((q.y >= math.min(p.y, r.y))))
end
end end
F[1020] = function(c) return function(self, a, b)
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
end end
F[1018] = function(c) return function(self, a, b)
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
end end
F[1979] = function(c) return function(_, s)
s.vertexShader = __CM(s.vertexShader, "replace", "#include <project_vertex>", (__S((__S((__S(("#ifdef USE_SKINNING\n" .. __S(__CM(G.WIDE, "replace", "NRM", "normalize(objectNormal)")))) .. "\n#else\n")) .. __S(__CM(G.WIDE, "replace", "NRM", "normalize(normal)")))) .. "\n#endif\n#include <project_vertex>\n vec4 ib=projectionMatrix*vec4(mvPosition.xy,mvPosition.z-iw*1.15,1.); gl_Position.z=ib.z/ib.w*gl_Position.w;"))
end end
F[1982] = function(c) return function(_, s)
W.Object:assign(s.uniforms, G.look)
s.vertexShader = ("attribute vec3 cA,cB;attribute vec4 aux;varying vec3 vA,vB;varying vec4 vX;\n" .. __S(__CM(s.vertexShader, "replace", "#include <begin_vertex>", "#include <begin_vertex>\n vA=cA; vB=cB; vX=aux;")))
s.fragmentShader = (__S(("varying vec3 vA,vB;varying vec4 vX;\n" .. __S(G.PARS))) .. __S(__CM(__CM(__CM(s.fragmentShader, "replace", "#include <color_fragment>", "float cAo=vX.x,cGl=vX.z,cFace=0.; { float fw=fwidth(vX.y)*.7+1e-5; diffuseColor.rgb=mix(vA,vB,vX.w>0.?smoothstep(vX.w+fw,vX.w-fw,abs(vX.y)):smoothstep(-fw,fw,vX.y)); }"), "replace", "#include <lights_fragment_begin>", G.CEL), "replace", "#include <opaque_fragment>", G.SHADE)))
end end
F[1983] = function(c) return function(_)
return "cel"
end end
F[1770] = function(c) return function(_)
return c.t
end end
F[1985] = function(c) return function(_, s)
W.Object:assign(s.uniforms, G.look)
s.fragmentShader = (__S(G.PARS) .. __S(__CM(__CM(__CM(s.fragmentShader, "replace", "#include <map_fragment>", ("vec4 mp=texture2D(map,vMapUv" .. __S((if __T(c.sharp) then ("," .. __S(__CM(c.sharp, "toFixed", 1))) else "")) .. "); diffuseColor*=mp; float cAo=1.,cGl=0.,cFace=" .. __S((if __T(c.sharp) then "1." else "0.")) .. ";")), "replace", "#include <lights_fragment_begin>", G.CEL), "replace", "#include <opaque_fragment>", G.SHADE)))
end end
F[1986] = function(c) return function(_)
return ("celmap" .. __S(c.sharp))
end end
F[1771] = function(c) return function(_)
return G.gladeT
end end
F[1750] = function(c) return function(_)
return c.t
end end
F[1853] = function(c) return function(_, s)
s.uniforms.uR = G.BARK.u
s.vertexShader = ("varying vec2 vB;\n" .. __S(__CM(s.vertexShader, "replace", "#include <begin_vertex>", "#include <begin_vertex>\n vB=uv;")))
s.fragmentShader = ("uniform vec3 uR[4];varying vec2 vB;\n" .. __S(__CM(s.fragmentShader, "replace", "#include <opaque_fragment>", ("{\n    float open=clamp(dot(directLight.color,vec3(1.))/max(dot(directionalLights[0].color,vec3(1.)),.001),0.,1.), nl=dot(normal,normalize(directLight.direction+vec3(0.,0.,.25))), rib=texture2D(uShadeMap,vec2(vB.x*.42+vB.y*.02,vB.y*.055)).g*.6+texture2D(uShadeMap,vec2(vB.x*.9,vB.y*.13)+.4).g*.4-.5;\n    float t=.26+.24*nl+rib*.62+max(nl,0.)*open*.46; vec3 wp=transpose(mat3(viewMatrix))*(-vViewPosition)+cameraPosition; wp.z+=bendAt(wp.x); vec4 lp=lampTo(wp); t+=uLane*uShadeP.w*max(dot(normal,normalize(mat3(viewMatrix)*-lp.xyz)),0.)*lp.w*.6;\n    vec3 c=mix(uR[0],uR[1],smoothstep(.08,.3,t)); c=mix(c,uR[2],smoothstep(.4,.66,t)); c=mix(c,uR[3],smoothstep(.72,.98,t));" .. __S((if __T(c.fleck) then " { float s=texture2D(uShadeMap,vec2(vB.x*.62+.2,vB.y*.27)).g*.7+texture2D(uShadeMap,vec2(vB.x*.3,vB.y*.12)+.6).r*.3+nl*.05; c=mix(c,uR[3]*vec3(1.4,1.25,1.1),smoothstep(.715,.735,s)); }" else "")) .. " " .. __S((if ((c.fleck == 2)) then ("\n    { if(wp.x-uBend.x>46.) discard; // the street: broad quiet patches of brown, and a ragged edge of evening sun on the upper left side\n      float a=texture2D(uShadeMap,vec2(vB.x*1.1+vB.y*.05,vB.y*.2)).g,b=texture2D(uShadeMap,vec2(vB.x*2.3-vB.y*.04,vB.y*.42)+.3).g,w=texture2D(uShadeMap,vec2(vB.x*.7,vB.y*.2)+.6).b; float hy=smoothstep(1.5,2.8,wp.y),ly=smoothstep(.8,1.4,wp.y),q=.31+.18*nl+(a-.5)*.42+(w-.5)*.5-hy*.2; vec3 d=mix(uR[0],uR[1],smoothstep(.08,.44,q)); d=mix(d,mix(uR[1],uR[2],.42),smoothstep(.48,.74,q)*(1.-.8*hy));\n      float e2=texture2D(uShadeMap,vec2(vB.y*.27+.1,vB.x*.16)).r,rim=dot(normal.xy,vec2(-.82,.57)),cut=.8+(b-.5)*.95+(a-.5)*.5+smoothstep(.42,.56,e2)*.4+hy*.2+(1.-ly)*.6; d=mix(d,uR[3],smoothstep(cut,cut+.06,rim)*.9); d=mix(d,mix(uR[2],uR[3],.45),smoothstep(.71,.75,b*.55+a*.45)*smoothstep(.0,.5,rim)*.7*ly*(1.-hy));\n      d+=c*uLane*uShadeP.w*max(dot(normal,normalize(mat3(viewMatrix)*-lp.xyz)),0.)*lp.w*.5; c=d; }") else "")) .. " outgoingLight=c; }\n#include <opaque_fragment>"))))
end end
F[1854] = function(c) return function(_)
return ("bark" .. __S(c.fleck))
end end
F[1844] = function(c) return function(_, s)
s.uniforms.uT = G.wind
s.uniforms.uR = c.ramp.u
s.uniforms.uK = {value = __NEW(W.Float32Array, __A({[0]=c.vary, c.soft, c.reach, c.lift2}, 4))}
s.vertexShader = ("attribute vec3 mid;attribute vec2 corner;attribute float tone;varying float vTone;uniform float uT;\n" .. __S(__CM(__CM(s.vertexShader, "replace", "#include <begin_vertex>", "vTone=tone; vec3 transformed=mid; transformed.x+=sin(uT*1.3+mid.y*1.1+mid.x*2.)*.035; transformed.y+=sin(uT*1.7+mid.x*2.3+mid.z)*.025;"), "replace", "#include <project_vertex>", (__S(("#include <project_vertex>\n { float a=sin(uT*1.2+mid.x*3.+mid.z*2.)*.05; mvPosition.xy+=mat2(cos(a),-sin(a),sin(a),cos(a))*corner*length(modelMatrix[0].xyz)" .. __S((if __T(c.street) then "*smoothstep(47.,44.,(modelMatrix*vec4(mid,1.)).x-uBend.x)" else "")))) .. "; gl_Position=projectionMatrix*mvPosition; }"))))
s.fragmentShader = ("uniform vec3 uR[4];uniform vec4 uK;varying float vTone;\n" .. __S(__CM(__CM(__CM(s.fragmentShader, "replace", "#include <map_fragment>", "vec4 lf=texture2D(map,vMapUv); diffuseColor=vec4(1.,1.,1.,lf.a);"), "replace", "#include <color_fragment>", ""), "replace", "#include <opaque_fragment>", ("{\n      float open=clamp(dot(directLight.color,vec3(1.))/max(dot(directionalLights[0].color,vec3(1.)),.001),0.,1.); vec3 L=normalize(directLight.direction+vec3(-.12,.12,.72)); float tn=fract(vTone), bloom=step(1.,vTone);\n      float t=.42+uK.w+uK.y*dot(normal,L)+(tn-.5)*.56+(lf.r-.5)*uK.x; t+=(vColor.r-1.)*(1.-bloom); t*=mix(1.,.55+.45*open,uK.z);\n      vec3 c=mix(uR[0],uR[1],smoothstep(.12,.36,t)); c=mix(c,uR[2],smoothstep(.45,.68,t)); c=mix(c,uR[3],smoothstep(.74,.95,t)); c=mix(c,vColor*mix(vec3(.42,.4,.6),vec3(1.15),smoothstep(.1,.7,t))*mix(1.,.34,uShadeP.w*(1.-uLane)),bloom); c=mix(c,vec3(.72,.32,.07),bloom*smoothstep(.16,.42,lf.g-lf.r));\n      if(uLane*uShadeP.w>.01){ vec3 wp=transpose(mat3(viewMatrix))*(-vViewPosition)+cameraPosition; wp.z+=bendAt(wp.x); float la=uShadeP.w*clamp(lampTo(wp).w*1.1-.26,0.,1.)*smoothstep(.1,.7,t+.1); c=mix(c,mix(" .. __S(G.lampLo) .. "," .. __S(G.lampHi) .. ",smoothstep(.2,.95,t+la*.25))*(bloom>.5?vColor*1.6+.2:vec3(1.)),la*.85); }\n      outgoingLight=c; }\n#include <opaque_fragment>"))))
end end
F[1845] = function(c) return function(_)
return ("leaf" .. __S(c.street))
end end
F[1872] = function(c) return function(_, s)
do
s.uniforms.gt = {value = G.strokes}
s.uniforms.uTurf = G.turf.u
s.uniforms.lo = G.lawn.o
s.uniforms.ld = G.lawn.d
local _ = s.uniforms
end
s.fragmentShader = ("uniform sampler2D gt;uniform vec2 ld;\n" .. __S(__CM(__CM(__CM(s.fragmentShader, "replace", "#include <lights_lambert_pars_fragment>", (__S(("#include <lights_lambert_pars_fragment>\n" .. __S(G.TURF))) .. __S(G.lampOn))), "replace", "#include <map_fragment>", "float band=texture2D(map,vMapUv).r-.5;"), "replace", "#include <opaque_fragment>", ("{\n    float open=clamp(dot(directLight.color,vec3(1.))/max(dot(directionalLights[0].color,vec3(1.)),.001),0.,1.); vec3 wp=transpose(mat3(viewMatrix))*(-vViewPosition)+cameraPosition; wp.z+=bendAt(wp.x); open*=mix(1.,openL,uLane); vec2 w=wp.xz;\n    // blades painted on the ground: they always point away from the viewer and keep about the same size on screen near and far\n    vec2 g=vec2(dot(w,vec2(-ld.y,ld.x)),dot(w,ld))/vec2(1.35,1.7); float e=log2(max(distance(w,lo)*mix(1.,.55,uLaneV.y),2.6)/5.5)*.9,f=floor(e),k=smoothstep(.15,.85,e-f),s0=exp2(f); vec2 dx=dFdx(g)/s0,dy=dFdy(g)/s0; vec2 st=mix(textureGrad(gt,g/s0+f*.37,dx,dy).rg,textureGrad(gt,g/(2.*s0)+(f+1.)*.37,dx*.5,dy*.5).rg,k);\n    #define TX texture2D\n    " .. __S(G.patches) .. "\n    float la=lampAt(wp); open=clamp(open+la*.5,0.,1.); float t=turfTone(open,band,w,soft)+(st.r-.44)*mix(.2,.36,open)*(1.+.5*k*(1.-k))+st.g*mix(.04,.2,open); if(uLane>.5) t=mix(.02+(st.r-.44)*.2+.1*open,t-.04,smoothstep(4.,13.,distance(w,lo))); outgoingLight=turfCol(t)*(1.+la*vec3(.5,.24,0.)); }\n#include <opaque_fragment>"))))
end end
F[1873] = function(c) return function(_)
return "lawn"
end end
F[2345] = function(c) return function(_, s)
s.uniforms.uDusk = c.duskU
s.fragmentShader = ("uniform float uDusk;\n" .. __S(__CM(__CM(__CM(s.fragmentShader, "replace", "#include <map_fragment>", "vec3 tx=texture2D(map,vMapUv).rgb;"), "replace", "#include <color_fragment>", ""), "replace", "#include <opaque_fragment>", ("{\n    float shd=clamp(directLight.color.g/max(directionalLights[0].color.g,.001),0.,1.), sun=openL, kerb=vColor.r, top=vColor.g; vec3 vd=normalize(vViewPosition), wp=transpose(mat3(viewMatrix))*(-vViewPosition)+cameraPosition; float gz=1.-abs(dot(vd,normal)),dist=length(vViewPosition); vec3 rd=reflect(normalize(wp-cameraPosition),vec3(0.,1.,0.)); wp.z+=bendAt(wp.x);\n    float br=texture2D(uShadeMap,wp.xz/vec2(2.3,1.7)).b, wide=texture2D(uShadeMap,wp.xz/vec2(9.,5.)+.2).r, t=clamp(tx.r*1.15+(br-.5)*.34+(wide-.5)*.4-.04,0.,1.);\n    float s1=mod(wp.x,51.2)-8.,warm=smoothstep(-.7,-2.2,s1)*smoothstep(-10.,-7.,s1); // the shop warms this end of the path\n    vec3 sh=mix(" .. __S(G.H3(nil, "#30273a")) .. "," .. __S(G.H3(nil, "#4d3d4e")) .. ",smoothstep(.12,.62,t)); sh=mix(sh," .. __S(G.H3(nil, "#735862")) .. ",smoothstep(.6,.95,t)); sh=mix(sh,sh*vec3(.88,.94,1.22),smoothstep(.35,.7,tx.b)*.6*(1.-warm)); sh*=mix(vec3(1.),vec3(1.24,1.1,1.02),warm);\n    vec3 li=mix(" .. __S(G.H3(nil, "#b06655")) .. "," .. __S(G.H3(nil, "#e59a7c")) .. ",smoothstep(.08,.42,t)); li=mix(li," .. __S(G.H3(nil, "#f9c39c")) .. ",smoothstep(.42,.8,t));\n    sh=mix(sh,mix(mix(" .. __S(G.H3(nil, "#403c50")) .. "," .. __S(G.H3(nil, "#605969")) .. ",t),mix(" .. __S(G.H3(nil, "#7d6a77")) .. "," .. __S(G.H3(nil, "#b3959a")) .. ",t),top),kerb); li=mix(li,mix(" .. __S(G.H3(nil, "#b88b80")) .. "," .. __S(G.H3(nil, "#f4cbae")) .. ",top),kerb);\n    float far=smoothstep(10.,30.,dist); sh=mix(sh," .. __S(G.H3(nil, "#8d6d84")) .. ",smoothstep(8.,30.,dist)*.6); li=mix(li," .. __S(G.H3(nil, "#f7a592")) .. ",far*.6); // the pink of the sky lies on the stones further off\n    float hole=1.-(1.-shd)*mix(.5,1.,sun); vec3 c=mix(sh*mix(vec3(.5,.52,.66),vec3(1.),shd),li,sun*shd);\n    c*=mix(1.,.34,tx.g*(1.-kerb)*(1.-far*.7)); c*=1.-.62*vColor.b;\n    // light of the shop and the windows, mirrored where the stone is polished\n    if(dist<16.){ vec2 hp=vec2(wp.x,0.)+rd.xy*(8.6-wp.z)/max(rd.z,.02); hp.x+=(tx.b-.5)*.16+(br-.5)*.24; float s0=mod(hp.x,51.2),g=0.; " .. __S(__CM(G.LIT:map(function(_, _p0)
local a = _p0[0]
local b = _p0[1]
local c_ = _p0[2]
local d = _p0[3]
local k = _p0[4]
return ("g+=smoothstep(" .. __S(__CM((a - 0.12), "toFixed", 2)) .. "," .. __S(__CM((a + 0.1), "toFixed", 2)) .. ",s0)*smoothstep(" .. __S(__CM((b + 0.12), "toFixed", 2)) .. "," .. __S(__CM((b - 0.1), "toFixed", 2)) .. ",s0)*smoothstep(" .. __S(__CM((c_ - 0.5), "toFixed", 2)) .. "," .. __S(__CM((c_ + 0.3), "toFixed", 2)) .. ",hp.y)*smoothstep(" .. __S(__CM((d + 0.7), "toFixed", 2)) .. "," .. __S(__CM((d - 0.2), "toFixed", 2)) .. ",hp.y)*" .. __S(__CM(k, "toFixed", 2)) .. ";")
end), "join", "")) .. " c+=" .. __S(G.H3(nil, "#f58f48")) .. "*g*gz*(.3+.9*smoothstep(.3,.62,br*.55+tx.r*.55+(wide-.5)*.5))*mix(.35,1.,shd)*(1.-kerb)*(1.-tx.g*.7)*.62*step(.02,rd.z)*smoothstep(16.,8.,dist); }\n    c+=lampL*1.1; c*=mix(vec3(.42,.5,.88),vec3(1.),uDusk); outgoingLight=c; }\n#include <opaque_fragment>"))))
end end
F[2347] = function(c) return function(_)
return "path"
end end
F[2257] = function(c) return function(_, s)
s.uniforms.uL = c.this.flatU
s.uniforms.uC = {value = __NEW(W.Float32Array, c.U2)}
s.vertexShader = ("varying vec3 fN;\n" .. __S(__CM(s.vertexShader, "replace", "#include <begin_vertex>", "#include <begin_vertex>\n fN=mat3(modelMatrix)*normal;")))
s.fragmentShader = ("uniform vec4 uL;uniform vec3 uC[3];varying vec3 fN;\n" .. __S(__CM(s.fragmentShader, "replace", "#include <opaque_fragment>", "{ float l=dot(normalize(fN),uL.xyz); outgoingLight=mix(mix(uC[0],uC[1],smoothstep(-.75,.05,l)),uC[2],smoothstep(.12,.62,l))*mix(vec3(1.),vec3(.3,.34,.62),uL.w); }\n#include <opaque_fragment>")))
end end
F[2258] = function(c) return function(_)
return "round"
end end
F[2253] = function(c) return function(_, s)
s.uniforms.uL = c.this.flatU
if __T(c.glow) then
s.uniforms.uG = {value = c.glow}
end
s.vertexShader = ("varying vec3 fN;\n" .. __S(__CM(s.vertexShader, "replace", "#include <begin_vertex>", "#include <begin_vertex>\n fN=mat3(modelMatrix)*normal;")))
s.fragmentShader = ("uniform vec4 uL;varying vec3 fN;\n" .. __S(__CM(s.fragmentShader, "replace", "#include <opaque_fragment>", ("{ float fd=gl_FrontFacing?1.:-1.;\n    #ifdef FLIP_SIDED\n    fd=-1.;\n    #endif\n    vec3 nn=normalize(fN)*fd; float l=dot(nn,uL.xyz),r=-nn.z*sign(uL.z); outgoingLight*=mix(vec3(1.),vec3(1.16,1.1,1.),smoothstep(-.45,.45,l))*mix(vec3(1.),vec3(.7,.72,.88),smoothstep(.35,.95,r))*mix(vec3(1.),vec3(.3,.34,.62),uL.w);" .. __S((if __T(c.glow) then " outgoingLight+=texture2D(uG,vMapUv).rgb*uL.w;" else "")) .. " }\n#include <opaque_fragment>"))))
if __T(c.glow) then
s.fragmentShader = ("uniform sampler2D uG;\n" .. __S(s.fragmentShader))
end
end end
F[2254] = function(c) return function(_)
return (if __T(c.glow) then "flat-glow" else "flat")
end end
F[2166] = function(c) return function(_, s)
do
s.uniforms.gr = {value = c.grain}
s.uniforms.uC = G.CLAY.u
s.uniforms.uS = G.SHADE2.u
s.uniforms.uW = G.CHALK.u
local _ = s.uniforms
end
s.vertexShader = ("varying vec2 gw;\n" .. __S(__CM(s.vertexShader, "replace", "#include <begin_vertex>", "#include <begin_vertex>\n gw=position.xy;")))
s.fragmentShader = ("uniform sampler2D gr;uniform vec3 uC[4],uS[3],uW[1];varying vec2 gw;\n" .. __S(__CM(__CM(s.fragmentShader, "replace", "#include <map_fragment>", "vec4 ck=texture2D(map,vMapUv); diffuseColor=vec4(1.,1.,1.,ck.a);"), "replace", "#include <opaque_fragment>", ("{\n      float open=clamp(dot(directLight.color,vec3(1.))/max(dot(directionalLights[0].color,vec3(1.)),.001),0.,1.),g1=texture2D(gr,gw/2.3,-.7).r-.5,g2=texture2D(gr,gw.yx/7.1+.3).r-.5,t=ck.r+g1*.44+g2*.3+uLaneV.y*(.05+.16*smoothstep(1.7,.2,abs(gw.y))*smoothstep(9.,-3.,gw.x))-(1.-uLaneV.y)*(.075+.13*smoothstep(3.,9.5,abs(gw.x))*smoothstep(-.25,.2,g2+g1*.6));\n      vec3 c=mix(uC[0],uC[1],smoothstep(.05,.3,t)); c=mix(c,uC[2],smoothstep(.3,.5,t)); c=mix(c,uC[3],smoothstep(.56,.86,t)); vec3 d=mix(uS[0],uS[1],smoothstep(.15,.62,t)); float w=ck.g*(.92+g1*.5); c=mix(c,uW[0],w); d=mix(d,uS[2],w); outgoingLight=mix(d,c,open); }\n#include <opaque_fragment>"))))
end end
F[2167] = function(c) return function(_)
return "clay"
end end
F[2099] = function(c) return function(self, w, d, h)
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
end end
F[2117] = function(c) return function(_, k2, v, n2, roof)
if roof == nil then
roof = (2.3 + (math.fmod(n2, 3) * 0.35))
end
local _1 = c.V6[math.fmod(v, __L(c.V6))]
local w = _1.w
local h = _1.h
local m = _1.m
local wall = _1.wall
local trim = _1.trim
local D = 7.5
k2:put(m, __NEW(G.PlaneGeometry, w, h), 0, (h / 2), ((D / 2) + 0.01))
k2:put(c.solid, G.box(nil, w, h, D), 0, (h / 2), 0, wall)
k2:put(c.solid, G.box(nil, (w + 0.9), 0.3, (D + 0.9)), 0, (h + 0.05), 0, trim)
k2:put(c.tile, G.hip(nil, (w + 1.2), (D + 1.2), roof), 0, (h + 0.18), 0)
do
local c2 = 0
local q = math.max(1, __ROUND((w / 8)))
local _2 = false
while true do
if _2 then
c2 += 1
end
_2 = true
if not ((c2 < q)) then break end
local cx = (((((c2 + 0.5) / q) - 0.5) * w) + (if __T(math.fmod(n2, 2)) then 1.6 else (-1.6)))
local y = (h + (roof * 0.55))
k2:put(c.solid, G.box(nil, 0.9, 1.9, 0.8), cx, (y + 0.6), (-0.4), trim)
k2:put(c.solid, G.box(nil, 1.15, 0.2, 1.05), cx, (y + 1.6), (-0.4), 9263690)
if ((roof > 1.8)) then
k2:put(c.solid, G.box(nil, 1.6, 1.3, 1.6), (cx + 2.6), (h + 0.85), ((D / 2) - 0.4), wall)
k2:put(c.solid, G.box(nil, 0.9, 0.9, 0.05), (cx + 2.6), (h + 0.85), ((D / 2) + 0.42), 3424330)
k2:put(c.tile, G.hip(nil, 2.2, 2.2, 0.8), (cx + 2.6), (h + 1.5), ((D / 2) - 0.4))
end
end
end
end end
F[2342] = function(c) return function(_, h, k)
if k == nil then
k = 1
end
return G.G32(nil, G.dusk(nil, h), k)
end end
F[2097] = function(c) return function(_, w, h, d)
return __NEW(G.BoxGeometry, w, h, d)
end end
F[2340] = function(c) return function(_, l, k)
if k == nil then
k = 1
end
return ("vec3(" .. __S(__CM(l:map(function(_, v)
return __CM((v * k), "toFixed", 4)
end), "join")) .. ")")
end end
F[2300] = function(c) return function(_, h)
return G.want(nil, h, 0.3, 1)
end end
F[902] = function(c) return function(self, x03, x1, x2, x3, tension)
c.init(nil, x1, x2, (tension * (x2 - x03)), (tension * (x3 - x1)))
end end
F[903] = function(c) return function(self, x03, x1, x2, x3, dt0, dt1, dt2)
local t1 = ((((x1 - x03) / dt0) - ((x2 - x03) / (dt0 + dt1))) + ((x2 - x1) / dt1))
local t2 = ((((x2 - x1) / dt1) - ((x3 - x1) / (dt1 + dt2))) + ((x3 - x2) / dt2))
t1 *= dt1
t2 *= dt1
c.init(nil, x1, x2, t1, t2)
end end
F[904] = function(c) return function(self, t)
local t2 = (t * t)
local t3 = (t2 * t)
do
return (((c.c0 + (c.c1 * t)) + (c.c2 * t2)) + (c.c3 * t3))
end
end end
F[901] = function(c) return function(self, x03, x1, t02, t1)
c.c0 = x03
c.c1 = t02
c.c2 = (((((-3) * x03) + (3 * x1)) - (2 * t02)) - t1)
c.c3 = ((((2 * x03) - (2 * x1)) + t02) + t1)
end end
return {}
