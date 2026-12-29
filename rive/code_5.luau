--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
G.Vector3.setFromMatrixColumn = function(self, m, index)
do
return self:fromArray(m.elements, (index * 4))
end
end
G.Vector3.equals = function(self, v)
do
return ((((v.x == self.x)) and ((v.y == self.y))) and ((v.z == self.z)))
end
end
G.BufferGeometry.setFromPoints = function(self, points)
local positionAttribute = self:getAttribute("position")
do
local _1 = 0
if ((positionAttribute == nil)) then
local position = __A({}, 0)
do
local i = 0
local l = __L(points)
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i < l)) then break end
local point = points[i]
position:push(point.x, point.y, (if __T(point.z) then point.z else 0))
end
end
self:setAttribute("position", __NEW(G.Float32BufferAttribute, position, 3))
else
local l = math.min(__L(points), positionAttribute.count)
do
for i = 0, math.ceil(l) - 1 do
local point = points[i]
positionAttribute:setXYZ(i, point.x, point.y, (if __T(point.z) then point.z else 0))
end
end
if ((__L(points) > positionAttribute.count)) then
W.console:warn("THREE.BufferGeometry: Buffer size too small for points data. Use .dispose() and create a new geometry.")
end
positionAttribute.needsUpdate = true
end
end
do
return self
end
end
G.Sphere.setFromPoints = function(self, points, optionalCenter)
local center = self.center
do
local _1 = 0
if ((optionalCenter ~= nil)) then
center:copy(optionalCenter)
else
G._box_S3:setFromPoints(points):getCenter(center)
end
end
local maxRadiusSq = 0
do
local i = 0
local il = __L(points)
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i < il)) then break end
maxRadiusSq = math.max(maxRadiusSq, center:distanceToSquared(points[i]))
end
end
self.radius = math.sqrt(maxRadiusSq)
do
return self
end
end
G.BufferAttribute.setUsage = function(self, value)
self.usage = value
do
return self
end
end
G.Matrix4.makeBasis = function(self, xAxis, yAxis, zAxis)
self:set(xAxis.x, yAxis.x, zAxis.x, 0, xAxis.y, yAxis.y, zAxis.y, 0, xAxis.z, yAxis.z, zAxis.z, 0, 0, 0, 0, 1)
do
return self
end
end
G.Matrix4.makeRotationFromQuaternion = function(self, q)
do
return self:compose(G._zero, q, G._one)
end
end
G.Matrix4.determinant = function(self)
local te = self.elements
local n11 = te[0]
local n12 = te[4]
local n13 = te[8]
local n14 = te[12]
local n21 = te[1]
local n22 = te[5]
local n23 = te[9]
local n24 = te[13]
local n31 = te[2]
local n32 = te[6]
local n33 = te[10]
local n34 = te[14]
local n41 = te[3]
local n42 = te[7]
local n43 = te[11]
local n44 = te[15]
do
return ((((n41 * (((((((__N(n14) * n23) * n32) - ((n13 * n24) * n32)) - ((n14 * n22) * n33)) + ((n12 * n24) * n33)) + ((n13 * n22) * n34)) - ((n12 * n23) * n34))) + (n42 * (((((((__N(n11) * n23) * n34) - ((n11 * n24) * n33)) + ((n14 * n21) * n33)) - ((n13 * n21) * n34)) + ((n13 * n24) * n31)) - ((n14 * n23) * n31)))) + (n43 * (((((((__N(n11) * n24) * n32) - ((n11 * n22) * n34)) - ((n14 * n21) * n32)) + ((n12 * n21) * n34)) + ((n14 * n22) * n31)) - ((n12 * n24) * n31)))) + (n44 * ((((((((-n13) * n22) * n31) - ((n11 * n23) * n32)) + ((n11 * n22) * n33)) + ((n13 * n21) * n32)) - ((n12 * n21) * n33)) + ((n12 * n23) * n31))))
end
end
G.Object3D.rotateOnAxis = function(self, axis, angle)
G._q1:setFromAxisAngle(axis, angle)
self.quaternion:multiply(G._q1)
do
return self
end
end
G.Avatar.grasp = function(self, a, P3, X, pole)
local s = a[2]
local x = G.G1:copy(X):normalize()
local F2 = G.G2:copy(P3):sub(a[0].position)
do
for i = 0, 1 do
local y = G.G3:copy(F2):addScaledVector(x, (-F2:dot(x))):normalize():negate()
local z = G.G4:copy(x):cross(y)
G.M1:makeBasis(x, y, z)
self:reach(a, G.G5:copy(P3):addScaledVector(y, 0.064):addScaledVector(z, (s * 0.022)), pole)
F2:copy(G.T5)
end
end
G.Q1:setFromRotationMatrix(G.M1)
a[3].quaternion:copy(a[0].quaternion):multiply(a[1].quaternion):invert():multiply(G.Q1)
end
G.Front.ground = function(self)
local P3 = __A({}, 0)
local I = __A({}, 0)
local nx = 60
local ny = 14
do
for i = 0, nx do
local x = ((-900) + ((3600 * i) / nx))
local e = G.edge(nil, x)
do
for j = 0, ny do
local y = G.mix2(nil, (e - 1), 1060, ((j / ny) ^ 1.3))
P3:push(x, y, G.depth(nil, x, math.min(y, 1000)))
do
if (((i < nx)) and ((j < ny))) then
local k = ((i * (ny + 1)) + j)
I:push(k, (k + 1), ((k + ny) + 1), (k + 1), ((k + ny) + 2), ((k + ny) + 1))
end
end
end
end
end
end
self:add(G.geom(nil, {position = __A({[0]=P3, 3}, 2)}, I), G.mat(nil, "varying vec2 v;void main(){v=position.xy;AT(position);}", (__S(G.TURFGL) .. ("varying vec2 v;void main(){vec2 u=tu(v);vec3 c=mix(texture2D(tM,u).rgb,texture2D(tD,u).rgb,smoothstep(806.,836.,v.y)*.85);float m=vn(v*vec2(.02,.5))*.5+vn(v*vec2(.07,.9))*.5;c*=.9+.2*m;gl_FragColor=vec4(c*mix(1.,.6,smoothstep(838.,862.,v.y)),0.);}")), {}, self.turf), 0)
local A3 = __A({}, 0)
local B2 = __A({}, 0)
local one = function(_, x, y, k)
local d = G.depth(nil, x, y)
local h = ((((0.075 + (0.075 * G.rnd4(nil))) * G.F) / d) * k)
A3:push(x, (y + 2), d, h)
B2:push((((G.rnd4(nil) - 0.5) * 1.7) + 0.14), ((h * (0.036 + (0.05 * G.rnd4(nil)))) + 0.55), G.rnd4(nil), (G.rnd4(nil) * 6.28))
end
do
for _1, _2 in __ITER(__A({[0]=__A({[0]=2, 14, 2600}, 3), __A({[0]=12, 26, 3000}, 3), __A({[0]=24, 42, 3300}, 3), __A({[0]=40, 62, 2700}, 3), __A({[0]=60, 88, 2000}, 3), __A({[0]=86, 125, 1300}, 3)}, 6)) do
local y0 = _2[0]
local y1 = _2[1]
local n = _2[2]
do
for i = 0, math.ceil(n) - 1 do
local x = ((-420) + (2640 * G.rnd4(nil)))
local e = G.edge(nil, x)
one(nil, x, (e + ((G.mix2(nil, y0, y1, ((i + G.rnd4(nil)) / n)) * (G.PH - e)) / 81)), 1)
end
end
end
end
local V6 = __A({[0]=__A({[0]=(-1), 0}, 2), __A({[0]=1, 0}, 2), __A({[0]=(-0.78), 0.45}, 2), __A({[0]=0.78, 0.45}, 2), __A({[0]=0, 1}, 2)}, 5)
self:add(G.geom(nil, {position = __A({[0]=V6:flatMap(function(_, _p0)
local u = _p0[0]
local t = _p0[1]
return __A({[0]=u, t, 0}, 3)
end), 3}, 2)}, __A({[0]=0, 1, 2, 1, 3, 2, 2, 3, 4}, 9), {iA = __A({[0]=A3, 4}, 2), iB = __A({[0]=B2, 4}, 2)}), G.mat(nil, (__S(G.TURFGL) .. ("attribute vec4 iA,iB;varying vec3 a,b;varying vec2 v;void main(){float t=position.y,w=uA*(sin(uT*1.5+iA.x*.011+iB.w)*.07+sin(uT*.6+iA.x*.004)*.09),l=iB.x+w;vec2 q=vec2(iA.x+position.x*iB.y+l*iA.w*.62*t*t,iA.y-iA.w*t*(1.-.16*l*l*t)),u=tu(q-vec2(0.,1.5));vec3 lo=texture2D(tD,u).rgb,m=texture2D(tM,u).rgb,hi=texture2D(tL,u).rgb;float s=iB.z;b=s<.56?mix(lo*.82,m*.95,s/.56):mix(m*.95,hi*1.1,pow((s-.56)/.44,1.5));a=mix(lo*.5,b,.16);{float k=mix(1.,.56,smoothstep(838.,872.,q.y))*(1.+.15*smoothstep(806.,822.,q.y)*smoothstep(848.,833.,q.y)),g=smoothstep(828.,862.,q.y);a*=k*mix(vec3(.96,1.,1.),vec3(.72,.95,1.25),g);b*=k*mix(vec3(.98,1.,1.),vec3(.76,.96,1.3),g);}v=vec2(position.x,t);AT(vec3(q,iA.z-t*.004));}")), "varying vec3 a,b;varying vec2 v;void main(){vec3 c=mix(a,b,smoothstep(.06,.92,v.y));c*=.95+.13*v.x;gl_FragColor=vec4(c,0.);}", {}, self.turf), 0)
end
G.World.setGround = function(self, i)
self.no = (if __T(G.GROUNDS[i]) then i else 0)
self.look = G.GROUNDS[self.no]
self:applyLight()
end
G.Box3.setFromPoints = function(self, points)
self:makeEmpty()
do
local i = 0
local il = __L(points)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
self:expandByPoint(points[i])
end
end
do
return self
end
end
G.InterleavedBuffer.setUsage = function(self, value)
self.usage = value
do
return self
end
end
G.Shape.getPointsHoles = function(self, divisions)
local holesPts = __A({}, 0)
do
local i = 0
local l = __L(self.holes)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
__SET(holesPts, i, self.holes[i]:getPoints(divisions))
end
end
do
return holesPts
end
end
G.ShapeUtils.area = function(self, contour)
local n = __L(contour)
local a = 0
do
local p = (n - 1)
local q = 0
local _1 = false
while true do
if _1 then
do
local _2 = q
q = _2 + 1
p = _2
end
end
_1 = true
if not ((q < n)) then break end
a += ((contour[p].x * contour[q].y) - (contour[q].x * contour[p].y))
end
end
do
return (a * 0.5)
end
end
G.Uint32BufferAttribute.__ctor = function(self, array, itemSize, normalized)
G.BufferAttribute.__ctor(self, __NEW(W.Uint32Array, array), itemSize, normalized)
end
G.Path.__ctor = function(self, points)
G.CurvePath.__ctor(self)
self.type = "Path"
self.currentPoint = __NEW(G.Vector2)
if __T(points) then
self:setFromPoints(points)
end
end
G.Path.setFromPoints = function(self, points)
self:moveTo(points[0].x, points[0].y)
do
local i = 1
local l = __L(points)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
self:lineTo(points[i].x, points[i].y)
end
end
do
return self
end
end
G.Path.moveTo = function(self, x, y)
self.currentPoint:set(x, y)
do
return self
end
end
G.Path.lineTo = function(self, x, y)
local curve = __NEW(G.LineCurve, self.currentPoint:clone(), __NEW(G.Vector2, x, y))
self.curves:push(curve)
self.currentPoint:set(x, y)
do
return self
end
end
G.Path.quadraticCurveTo = function(self, aCPx, aCPy, aX, aY)
local curve = __NEW(G.QuadraticBezierCurve, self.currentPoint:clone(), __NEW(G.Vector2, aCPx, aCPy), __NEW(G.Vector2, aX, aY))
self.curves:push(curve)
self.currentPoint:set(aX, aY)
do
return self
end
end
G.Path.arc = function(self, aX, aY, aRadius, aStartAngle, aEndAngle, aClockwise)
local x03 = self.currentPoint.x
local y0 = self.currentPoint.y
self:absarc((aX + x03), (aY + y0), aRadius, aStartAngle, aEndAngle, aClockwise)
do
return self
end
end
G.Path.absarc = function(self, aX, aY, aRadius, aStartAngle, aEndAngle, aClockwise)
self:absellipse(aX, aY, aRadius, aRadius, aStartAngle, aEndAngle, aClockwise)
do
return self
end
end
G.Path.ellipse = function(self, aX, aY, xRadius, yRadius, aStartAngle, aEndAngle, aClockwise, aRotation)
local x03 = self.currentPoint.x
local y0 = self.currentPoint.y
self:absellipse((aX + x03), (aY + y0), xRadius, yRadius, aStartAngle, aEndAngle, aClockwise, aRotation)
do
return self
end
end
G.Path.absellipse = function(self, aX, aY, xRadius, yRadius, aStartAngle, aEndAngle, aClockwise, aRotation)
local curve = __NEW(G.EllipseCurve, aX, aY, xRadius, yRadius, aStartAngle, aEndAngle, aClockwise, aRotation)
do
if ((__L(self.curves) > 0)) then
local firstPoint = curve:getPoint(0)
if not __T(firstPoint:equals(self.currentPoint)) then
self:lineTo(firstPoint.x, firstPoint.y)
end
end
end
self.curves:push(curve)
local lastPoint = curve:getPoint(1)
self.currentPoint:copy(lastPoint)
do
return self
end
end
G.Path.copy = function(self, source)
G.CurvePath.copy(self, source)
self.currentPoint:copy(source.currentPoint)
do
return self
end
end
G.Earcut.triangulate = function(self, data, holeIndices, dim)
if dim == nil then
dim = 2
end
do
return G.earcut(nil, data, holeIndices, dim)
end
end
G.Curve.__ctor = function(self)
self.type = "Curve"
self.arcLengthDivisions = 200
self.needsUpdate = false
self.cacheArcLengths = nil
end
G.Curve.getPoint = function(self)
W.console:warn("THREE.Curve: .getPoint() not implemented.")
end
G.Curve.getPointAt = function(self, u, optionalTarget)
local t = self:getUtoTmapping(u)
do
return self:getPoint(t, optionalTarget)
end
end
G.Curve.getPoints = function(self, divisions)
if divisions == nil then
divisions = 5
end
local points = __A({}, 0)
for d = 0, divisions do
points:push(self:getPoint((d / divisions)))
end
do
return points
end
end
G.Curve.getUtoTmapping = function(self, u, distance)
if distance == nil then
distance = nil
end
local arcLengths = self:getLengths()
local i = 0
local il = __L(arcLengths)
local targetArcLength
if __T(distance) then
targetArcLength = distance
else
targetArcLength = (u * arcLengths[(il - 1)])
end
local low2 = 0
local high = (il - 1)
local comparison
while ((low2 <= high)) do
i = math.floor((low2 + ((high - low2) / 2)))
comparison = (arcLengths[i] - targetArcLength)
if ((comparison < 0)) then
low2 = (i + 1)
else
if ((comparison > 0)) then
high = (i - 1)
else
high = i
do break end
end
end
end
i = high
if ((arcLengths[i] == targetArcLength)) then
do
return (i / (il - 1))
end
end
local lengthBefore = arcLengths[i]
local lengthAfter = arcLengths[(i + 1)]
local segmentLength = (lengthAfter - lengthBefore)
local segmentFraction = ((targetArcLength - lengthBefore) / segmentLength)
local t = ((i + segmentFraction) / (il - 1))
do
return t
end
end
G.Curve.computeFrenetFrames = function(self, segments, closed)
if closed == nil then
closed = false
end
local normal = __NEW(G.Vector3)
local tangents = __A({}, 0)
local normals = __A({}, 0)
local binormals = __A({}, 0)
local vec = __NEW(G.Vector3)
local mat2 = __NEW(G.Matrix4)
do
for i = 0, segments do
local u = (i / segments)
__SET(tangents, i, self:getTangentAt(u, __NEW(G.Vector3)))
end
end
__SET(normals, 0, __NEW(G.Vector3))
__SET(binormals, 0, __NEW(G.Vector3))
local min8 = W.Number.MAX_VALUE
local tx = math.abs(tangents[0].x)
local ty = math.abs(tangents[0].y)
local tz = math.abs(tangents[0].z)
if ((tx <= min8)) then
min8 = tx
normal:set(1, 0, 0)
end
if ((ty <= min8)) then
min8 = ty
normal:set(0, 1, 0)
end
if ((tz <= min8)) then
normal:set(0, 0, 1)
end
vec:crossVectors(tangents[0], normal):normalize()
normals[0]:crossVectors(tangents[0], vec)
binormals[0]:crossVectors(tangents[0], normals[0])
do
for i = 1, segments do
__SET(normals, i, normals[(i - 1)]:clone())
__SET(binormals, i, binormals[(i - 1)]:clone())
vec:crossVectors(tangents[(i - 1)], tangents[i])
do
if ((vec:length() > W.Number.EPSILON)) then
vec:normalize()
local theta = math.acos(G.clamp(nil, tangents[(i - 1)]:dot(tangents[i]), (-1), 1))
normals[i]:applyMatrix4(mat2:makeRotationAxis(vec, theta))
end
end
binormals[i]:crossVectors(tangents[i], normals[i])
end
end
do
if ((closed == true)) then
local theta = math.acos(G.clamp(nil, normals[0]:dot(normals[segments]), (-1), 1))
theta /= segments
if ((tangents[0]:dot(vec:crossVectors(normals[0], normals[segments])) > 0)) then
theta = (-theta)
end
for i = 1, segments do
normals[i]:applyMatrix4(mat2:makeRotationAxis(tangents[i], (theta * i)))
binormals[i]:crossVectors(tangents[i], normals[i])
end
end
end
do
return {tangents = tangents, normals = normals, binormals = binormals}
end
end
G.Curve.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.Curve.copy = function(self, source)
self.arcLengthDivisions = source.arcLengthDivisions
do
return self
end
end
G.Frustum.__ctor = function(self, p0, p1, p2, p3, p4, p5)
if p0 == nil then
p0 = __NEW(G.Plane)
end
if p1 == nil then
p1 = __NEW(G.Plane)
end
if p2 == nil then
p2 = __NEW(G.Plane)
end
if p3 == nil then
p3 = __NEW(G.Plane)
end
if p4 == nil then
p4 = __NEW(G.Plane)
end
if p5 == nil then
p5 = __NEW(G.Plane)
end
self.planes = __A({[0]=p0, p1, p2, p3, p4, p5}, 6)
end
G.Frustum.set = function(self, p0, p1, p2, p3, p4, p5)
local planes = self.planes
planes[0]:copy(p0)
planes[1]:copy(p1)
planes[2]:copy(p2)
planes[3]:copy(p3)
planes[4]:copy(p4)
planes[5]:copy(p5)
do
return self
end
end
G.Frustum.copy = function(self, frustum)
local planes = self.planes
for i = 0, 5 do
planes[i]:copy(frustum.planes[i])
end
do
return self
end
end
G.Frustum.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.Vector3.setComponent = function(self, index, value)
do
local _1 = false
repeat
if _1 or index == 0 then
_1 = true
self.x = value
do break end
end
if _1 or index == 1 then
_1 = true
self.y = value
do break end
end
if _1 or index == 2 then
_1 = true
self.z = value
do break end
end
do
error("thrown")
end
until true
end
do
return self
end
end
G.BufferAttribute.setComponent = function(self, index, component, value)
if __T(self.normalized) then
value = G.normalize(nil, value, self.array)
end
do
local _1 = ((index * self.itemSize) + component)
__SET(self.array, _1, value)
end
do
return self
end
end
G.Matrix4.makeRotationAxis = function(self, axis, angle)
local c_ = math.cos(angle)
local s = math.sin(angle)
local t = (1 - c_)
local x = axis.x
local y = axis.y
local z = axis.z
local tx = (t * x)
local ty = (t * y)
self:set(((tx * x) + c_), ((tx * y) - (s * z)), ((tx * z) + (s * y)), 0, ((tx * y) + (s * z)), ((ty * y) + c_), ((ty * z) - (s * x)), 0, ((tx * z) - (s * y)), ((ty * z) + (s * x)), (((t * z) * z) + c_), 0, 0, 0, 0, 1)
do
return self
end
end
G.Vector2.setComponent = function(self, index, value)
do
local _1 = false
repeat
if _1 or index == 0 then
_1 = true
self.x = value
do break end
end
if _1 or index == 1 then
_1 = true
self.y = value
do break end
end
do
error("thrown")
end
until true
end
do
return self
end
end
G.Vector4.setComponent = function(self, index, value)
do
local _1 = false
repeat
if _1 or index == 0 then
_1 = true
self.x = value
do break end
end
if _1 or index == 1 then
_1 = true
self.y = value
do break end
end
if _1 or index == 2 then
_1 = true
self.z = value
do break end
end
if _1 or index == 3 then
_1 = true
self.w = value
do break end
end
do
error("thrown")
end
until true
end
do
return self
end
end
G.InterleavedBufferAttribute.setComponent = function(self, index, component, value)
if __T(self.normalized) then
value = G.normalize(nil, value, self.array)
end
do
local _1 = (((index * self.data.stride) + self.offset) + component)
__SET(self.data.array, _1, value)
end
do
return self
end
end
G.QuadraticBezierCurve3.getPoint = function(self, t, optionalTarget)
if optionalTarget == nil then
optionalTarget = __NEW(G.Vector3)
end
local point = optionalTarget
local v0 = self.v0
local v1 = self.v1
local v2 = self.v2
point:set(G.QuadraticBezier(nil, t, v0.x, v1.x, v2.x), G.QuadraticBezier(nil, t, v0.y, v1.y, v2.y), G.QuadraticBezier(nil, t, v0.z, v1.z, v2.z))
do
return point
end
end
G.Curve.getLengths = function(self, divisions)
if divisions == nil then
divisions = self.arcLengthDivisions
end
if ((__T(self.cacheArcLengths) and ((__L(self.cacheArcLengths) == (divisions + 1)))) and not __T(self.needsUpdate)) then
do
return self.cacheArcLengths
end
end
self.needsUpdate = false
local cache3 = __A({}, 0)
local current
local last2 = self:getPoint(0)
local sum = 0
cache3:push(0)
for p = 1, divisions do
current = self:getPoint((p / divisions))
sum += current:distanceTo(last2)
cache3:push(sum)
last2 = current
end
self.cacheArcLengths = cache3
do
return cache3
end
end
G.Curve.getTangentAt = function(self, u, optionalTarget)
local t = self:getUtoTmapping(u)
do
return self:getTangent(t, optionalTarget)
end
end
G.CurvePath.__ctor = function(self)
G.Curve.__ctor(self)
self.type = "CurvePath"
self.curves = __A({}, 0)
self.autoClose = false
end
G.CurvePath.add = function(self, curve)
self.curves:push(curve)
end
G.CurvePath.getPoint = function(self, t, optionalTarget)
local d = (t * self:getLength())
local curveLengths = self:getCurveLengths()
local i = 0
while ((i < __L(curveLengths))) do
do
if ((curveLengths[i] >= d)) then
local diff = (curveLengths[i] - d)
local curve = self.curves[i]
local segmentLength = curve:getLength()
local u = (if ((segmentLength == 0)) then 0 else (1 - (diff / segmentLength)))
do
return curve:getPointAt(u, optionalTarget)
end
end
end
i += 1
end
do
return nil
end
end
G.CurvePath.getLength = function(self)
local lens = self:getCurveLengths()
do
return lens[(__L(lens) - 1)]
end
end
G.CurvePath.getCurveLengths = function(self)
if (__T(self.cacheLengths) and ((__L(self.cacheLengths) == __L(self.curves)))) then
do
return self.cacheLengths
end
end
local lengths = __A({}, 0)
local sums = 0
do
local i = 0
local l = __L(self.curves)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
sums += self.curves[i]:getLength()
lengths:push(sums)
end
end
self.cacheLengths = lengths
do
return lengths
end
end
G.CurvePath.getPoints = function(self, divisions)
if divisions == nil then
divisions = 12
end
local points = __A({}, 0)
local last2
do
local i = 0
local curves = self.curves
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < __L(curves))) then break end
local curve = curves[i]
local resolution = (if __T(__PROP(curve, "isEllipseCurve")) then (divisions * 2) else (if (__T(__PROP(curve, "isLineCurve")) or __T(__PROP(curve, "isLineCurve3"))) then 1 else (if __T(__PROP(curve, "isSplineCurve")) then (divisions * __L(curve.points)) else divisions)))
local pts = curve:getPoints(resolution)
do
local j = 0
local _2 = false
while true do
if _2 then
j += 1
end
_2 = true
if not ((j < __L(pts))) then break end
local point = pts[j]
if (__T(last2) and __T(last2:equals(point))) then
do continue end
end
points:push(point)
last2 = point
end
end
end
end
if ((__T(self.autoClose) and ((__L(points) > 1))) and not __T(points[(__L(points) - 1)]:equals(points[0]))) then
points:push(points[0])
end
do
return points
end
end
G.CurvePath.copy = function(self, source)
G.Curve.copy(self, source)
self.curves = __A({}, 0)
do
local i = 0
local l = __L(source.curves)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
local curve = source.curves[i]
self.curves:push(curve:clone())
end
end
self.autoClose = source.autoClose
do
return self
end
end
G.LineCurve.__ctor = function(self, v1, v2)
if v1 == nil then
v1 = __NEW(G.Vector2)
end
if v2 == nil then
v2 = __NEW(G.Vector2)
end
G.Curve.__ctor(self)
self.isLineCurve = true
self.type = "LineCurve"
self.v1 = v1
self.v2 = v2
end
G.LineCurve.getPoint = function(self, t, optionalTarget)
if optionalTarget == nil then
optionalTarget = __NEW(G.Vector2)
end
local point = optionalTarget
if ((t == 1)) then
point:copy(self.v2)
else
point:copy(self.v2):sub(self.v1)
point:multiplyScalar(t):add(self.v1)
end
do
return point
end
end
G.LineCurve.getPointAt = function(self, u, optionalTarget)
do
return self:getPoint(u, optionalTarget)
end
end
G.LineCurve.getTangent = function(self, t, optionalTarget)
if optionalTarget == nil then
optionalTarget = __NEW(G.Vector2)
end
do
return optionalTarget:subVectors(self.v2, self.v1):normalize()
end
end
G.LineCurve.getTangentAt = function(self, u, optionalTarget)
do
return self:getTangent(u, optionalTarget)
end
end
G.LineCurve.copy = function(self, source)
G.Curve.copy(self, source)
self.v1:copy(source.v1)
self.v2:copy(source.v2)
do
return self
end
end
G.QuadraticBezierCurve.__ctor = function(self, v0, v1, v2)
if v0 == nil then
v0 = __NEW(G.Vector2)
end
if v1 == nil then
v1 = __NEW(G.Vector2)
end
if v2 == nil then
v2 = __NEW(G.Vector2)
end
G.Curve.__ctor(self)
self.isQuadraticBezierCurve = true
self.type = "QuadraticBezierCurve"
self.v0 = v0
self.v1 = v1
self.v2 = v2
end
G.QuadraticBezierCurve.getPoint = function(self, t, optionalTarget)
if optionalTarget == nil then
optionalTarget = __NEW(G.Vector2)
end
local point = optionalTarget
local v0 = self.v0
local v1 = self.v1
local v2 = self.v2
point:set(G.QuadraticBezier(nil, t, v0.x, v1.x, v2.x), G.QuadraticBezier(nil, t, v0.y, v1.y, v2.y))
do
return point
end
end
G.QuadraticBezierCurve.copy = function(self, source)
G.Curve.copy(self, source)
self.v0:copy(source.v0)
self.v1:copy(source.v1)
self.v2:copy(source.v2)
do
return self
end
end
G.EllipseCurve.__ctor = function(self, aX, aY, xRadius, yRadius, aStartAngle, aEndAngle, aClockwise, aRotation)
if aX == nil then
aX = 0
end
if aY == nil then
aY = 0
end
if xRadius == nil then
xRadius = 1
end
if yRadius == nil then
yRadius = 1
end
if aStartAngle == nil then
aStartAngle = 0
end
if aEndAngle == nil then
aEndAngle = (math.pi * 2)
end
if aClockwise == nil then
aClockwise = false
end
if aRotation == nil then
aRotation = 0
end
G.Curve.__ctor(self)
self.isEllipseCurve = true
self.type = "EllipseCurve"
self.aX = aX
self.aY = aY
self.xRadius = xRadius
self.yRadius = yRadius
self.aStartAngle = aStartAngle
self.aEndAngle = aEndAngle
self.aClockwise = aClockwise
self.aRotation = aRotation
end
G.EllipseCurve.getPoint = function(self, t, optionalTarget)
if optionalTarget == nil then
optionalTarget = __NEW(G.Vector2)
end
local point = optionalTarget
local twoPi = (math.pi * 2)
local deltaAngle = (self.aEndAngle - self.aStartAngle)
local samePoints = (math.abs(deltaAngle) < W.Number.EPSILON)
while ((deltaAngle < 0)) do
deltaAngle += twoPi
end
while ((deltaAngle > twoPi)) do
deltaAngle -= twoPi
end
if ((deltaAngle < W.Number.EPSILON)) then
if __T(samePoints) then
deltaAngle = 0
else
deltaAngle = twoPi
end
end
if (((self.aClockwise == true)) and not __T(samePoints)) then
if ((deltaAngle == twoPi)) then
deltaAngle = (-twoPi)
else
deltaAngle = (deltaAngle - twoPi)
end
end
local angle = (self.aStartAngle + (t * deltaAngle))
local x = (self.aX + (self.xRadius * math.cos(angle)))
local y = (self.aY + (self.yRadius * math.sin(angle)))
do
if ((self.aRotation ~= 0)) then
local cos11 = math.cos(self.aRotation)
local sin11 = math.sin(self.aRotation)
local tx = (x - self.aX)
local ty = (y - self.aY)
x = (((tx * cos11) - (ty * sin11)) + self.aX)
y = (((tx * sin11) + (ty * cos11)) + self.aY)
end
end
do
return point:set(x, y)
end
end
G.EllipseCurve.copy = function(self, source)
G.Curve.copy(self, source)
self.aX = source.aX
self.aY = source.aY
self.xRadius = source.xRadius
self.yRadius = source.yRadius
self.aStartAngle = source.aStartAngle
self.aEndAngle = source.aEndAngle
self.aClockwise = source.aClockwise
self.aRotation = source.aRotation
do
return self
end
end
G.Plane.__ctor = function(self, normal, constant)
if normal == nil then
normal = __NEW(G.Vector3, 1, 0, 0)
end
if constant == nil then
constant = 0
end
self.isPlane = true
self.normal = normal
self.constant = constant
end
G.Plane.set = function(self, normal, constant)
self.normal:copy(normal)
self.constant = constant
do
return self
end
end
G.Plane.copy = function(self, plane)
self.normal:copy(plane.normal)
self.constant = plane.constant
do
return self
end
end
G.Plane.normalize = function(self)
local inverseNormalLength = (1 / self.normal:length())
self.normal:multiplyScalar(inverseNormalLength)
self.constant *= inverseNormalLength
do
return self
end
end
G.Plane.negate = function(self)
self.constant *= (-1)
self.normal:negate()
do
return self
end
end
G.Plane.applyMatrix4 = function(self, matrix, optionalNormalMatrix)
local normalMatrix = (if __T(optionalNormalMatrix) then optionalNormalMatrix else G._normalMatrix:getNormalMatrix(matrix))
local referencePoint = self:coplanarPoint(G._vector1):applyMatrix4(matrix)
local normal = self.normal:applyMatrix3(normalMatrix):normalize()
self.constant = (-referencePoint:dot(normal))
do
return self
end
end
G.Plane.translate = function(self, offset)
self.constant -= offset:dot(self.normal)
do
return self
end
end
G.Plane.equals = function(self, plane)
do
local _1 = plane.normal:equals(self.normal)
return (if __T(_1) then (plane.constant == self.constant) else _1)
end
end
G.Plane.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.Curve.getLength = function(self)
local lengths = self:getLengths()
do
return lengths[(__L(lengths) - 1)]
end
end
G.Curve.getTangent = function(self, t, optionalTarget)
local delta = 0.0001
local t1 = (t - delta)
local t2 = (t + delta)
if ((t1 < 0)) then
t1 = 0
end
if ((t2 > 1)) then
t2 = 1
end
local pt1 = self:getPoint(t1)
local pt2 = self:getPoint(t2)
local tangent = (if __T(optionalTarget) then optionalTarget else (if __T(__PROP(pt1, "isVector2")) then __NEW(G.Vector2) else __NEW(G.Vector3)))
tangent:copy(pt2):sub(pt1):normalize()
do
return tangent
end
end
G.Plane.coplanarPoint = function(self, target)
do
return target:copy(self.normal):multiplyScalar((-self.constant))
end
end
G.CatmullRomCurve3.__ctor = function(self, points, closed, curveType, tension)
if points == nil then
points = __A({}, 0)
end
if closed == nil then
closed = false
end
if curveType == nil then
curveType = "centripetal"
end
if tension == nil then
tension = 0.5
end
G.Curve.__ctor(self)
self.isCatmullRomCurve3 = true
self.type = "CatmullRomCurve3"
self.points = points
self.closed = closed
self.curveType = curveType
self.tension = tension
end
G.CatmullRomCurve3.getPoint = function(self, t, optionalTarget)
if optionalTarget == nil then
optionalTarget = __NEW(G.Vector3)
end
local point = optionalTarget
local points = self.points
local l = __L(points)
local p = ((l - (if __T(self.closed) then 0 else 1)) * t)
local intPoint = math.floor(p)
local weight = (p - intPoint)
if __T(self.closed) then
intPoint += (if ((intPoint > 0)) then 0 else ((math.floor((math.abs(intPoint) / l)) + 1) * l))
else
if (((weight == 0)) and ((intPoint == (l - 1)))) then
intPoint = (l - 2)
weight = 1
end
end
local p0
local p3
if (__T(self.closed) or ((intPoint > 0))) then
p0 = points[math.fmod((intPoint - 1), l)]
else
G.tmp:subVectors(points[0], points[1]):add(points[0])
p0 = G.tmp
end
local p1 = points[math.fmod(intPoint, l)]
local p2 = points[math.fmod((intPoint + 1), l)]
if (__T(self.closed) or (((intPoint + 2) < l))) then
p3 = points[math.fmod((intPoint + 2), l)]
else
G.tmp:subVectors(points[(l - 1)], points[(l - 2)]):add(points[(l - 1)])
p3 = G.tmp
end
do
if (((self.curveType == "centripetal")) or ((self.curveType == "chordal"))) then
local pow4 = (if ((self.curveType == "chordal")) then 0.5 else 0.25)
local dt0 = (p0:distanceToSquared(p1) ^ pow4)
local dt1 = (p1:distanceToSquared(p2) ^ pow4)
local dt2 = (p2:distanceToSquared(p3) ^ pow4)
if ((dt1 < 0.0001)) then
dt1 = 1
end
if ((dt0 < 0.0001)) then
dt0 = dt1
end
if ((dt2 < 0.0001)) then
dt2 = dt1
end
G.px:initNonuniformCatmullRom(p0.x, p1.x, p2.x, p3.x, dt0, dt1, dt2)
G.py:initNonuniformCatmullRom(p0.y, p1.y, p2.y, p3.y, dt0, dt1, dt2)
G.pz:initNonuniformCatmullRom(p0.z, p1.z, p2.z, p3.z, dt0, dt1, dt2)
else
if ((self.curveType == "catmullrom")) then
G.px:initCatmullRom(p0.x, p1.x, p2.x, p3.x, self.tension)
G.py:initCatmullRom(p0.y, p1.y, p2.y, p3.y, self.tension)
G.pz:initCatmullRom(p0.z, p1.z, p2.z, p3.z, self.tension)
end
end
end
point:set(G.px:calc(weight), G.py:calc(weight), G.pz:calc(weight))
do
return point
end
end
G.CatmullRomCurve3.copy = function(self, source)
G.Curve.copy(self, source)
self.points = __A({}, 0)
do
local i = 0
local l = __L(source.points)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
local point = source.points[i]
self.points:push(point:clone())
end
end
self.closed = source.closed
self.curveType = source.curveType
self.tension = source.tension
do
return self
end
end
G.DepthTexture.__ctor = function(self, width, height, type_, mapping, wrapS, wrapT, magFilter, minFilter, anisotropy, format, depth2)
if type_ == nil then
type_ = G.UnsignedIntType
end
if magFilter == nil then
magFilter = G.NearestFilter
end
if minFilter == nil then
minFilter = G.NearestFilter
end
if format == nil then
format = G.DepthFormat
end
if depth2 == nil then
depth2 = 1
end
if (((format ~= G.DepthFormat)) and ((format ~= G.DepthStencilFormat))) then
error("thrown")
end
local image = {width = width, height = height, depth = depth2}
G.Texture.__ctor(self, image, mapping, wrapS, wrapT, magFilter, minFilter, format, type_, anisotropy)
self.isDepthTexture = true
self.flipY = false
self.generateMipmaps = false
self.compareFunction = nil
end
G.DepthTexture.copy = function(self, source)
G.Texture.copy(self, source)
self.source = __NEW(G.Source, W.Object:assign({}, source.image))
self.compareFunction = source.compareFunction
do
return self
end
end
G.Swarm.__ctor = function(self, scene2, n, geo, mat2)
self.n = n
self.i = 0
self.m = __NEW(G.InstancedMesh, geo, mat2, n)
self.m.frustumCulled = false
self.m.visible = false
self.p = W.Array:from({length = n}, function(_)
return {t = 9, l = 1, x = 0, y = (-9), z = 0}
end)
for i = 0, math.ceil(n) - 1 do
self.m:setColorAt(i, G.C3:set(16777215))
end
scene2:add(self.m)
end
G.Swarm.add = function(self, o, col4)
W.Object:assign(self.p[self.i], {t = 0, l = 0.6, vx = 0, vy = 0, vz = 0, g = 9, drag = 1, s = 0.1, r = (math.random() * 6), w = ((math.random() - 0.5) * 16), face = false}, o)
self.m:setColorAt(self.i, G.C3:set(col4))
self.m.instanceColor.needsUpdate = true
self.i = math.fmod((self.i + 1), self.n)
self.m.visible = true
end
G.Swarm.clear = function(self)
for _1, p in __ITER(self.p) do
p.t = 9
end
self.m.visible = false
end
G.Swarm.update = function(self, dt, cam2)
if not __T(self.m.visible) then
do return end
end
local live = false
self.p:forEach(function(_, p, i)
p.t += dt
local k = (p.t / p.l)
do
if ((k >= 1)) then
G.S3:setScalar(0)
else
live = true
local d = (p.drag ^ (dt * 60))
p.vx *= d
p.vz *= d
p.vy = ((p.vy * d) - (p.g * dt))
p.x += (p.vx * dt)
p.y = math.max(0.02, (p.y + (p.vy * dt)))
p.z += (p.vz * dt)
p.r += (p.w * dt)
G.S3:setScalar((p.s * (if ((k > 0.6)) then ((1 - k) / 0.4) else 1)))
if __T(p.face) then
G.Q3:copy(cam2.quaternion)
else
G.Q3:setFromEuler(G.E2:set(p.r, (p.r * 1.3), (p.r * 0.4)))
end
end
end
G.M2:compose(G.A2:set(p.x, p.y, p.z), G.Q3, G.S3)
self.m:setMatrixAt(i, G.M2)
end)
self.m.instanceMatrix.needsUpdate = true
if not __T(live) then
self.m.visible = false
end
end
G.BufferGeometry.computeVertexNormals = function(self)
local index = self.index
local positionAttribute = self:getAttribute("position")
do
local _1 = 0
if ((positionAttribute ~= nil)) then
local normalAttribute = self:getAttribute("normal")
do
local _3 = normalAttribute
local _2 = 0
if ((_3 == nil)) then
normalAttribute = __NEW(G.BufferAttribute, __NEW(W.Float32Array, (positionAttribute.count * 3)), 3)
self:setAttribute("normal", normalAttribute)
else
do
local i = 0
local il = normalAttribute.count
local _4 = false
while true do
if _4 then
i += 1
end
_4 = true
if not ((i < il)) then break end
normalAttribute:setXYZ(i, 0, 0, 0)
end
end
end
end
local pA = __NEW(G.Vector3)
local pB = __NEW(G.Vector3)
local pC = __NEW(G.Vector3)
local nA = __NEW(G.Vector3)
local nB = __NEW(G.Vector3)
local nC = __NEW(G.Vector3)
local cb = __NEW(G.Vector3)
local ab = __NEW(G.Vector3)
do
if __T(index) then
do
local i = 0
local il = index.count
local _5 = false
while true do
if _5 then
i += 3
end
_5 = true
if not ((i < il)) then break end
local vA = index:getX((i + 0))
local vB = index:getX((i + 1))
local vC = index:getX((i + 2))
pA:fromBufferAttribute(positionAttribute, vA)
pB:fromBufferAttribute(positionAttribute, vB)
pC:fromBufferAttribute(positionAttribute, vC)
cb:subVectors(pC, pB)
ab:subVectors(pA, pB)
cb:cross(ab)
nA:fromBufferAttribute(normalAttribute, vA)
nB:fromBufferAttribute(normalAttribute, vB)
nC:fromBufferAttribute(normalAttribute, vC)
nA:add(cb)
nB:add(cb)
nC:add(cb)
normalAttribute:setXYZ(vA, nA.x, nA.y, nA.z)
normalAttribute:setXYZ(vB, nB.x, nB.y, nB.z)
normalAttribute:setXYZ(vC, nC.x, nC.y, nC.z)
end
end
else
do
local i = 0
local il = positionAttribute.count
local _6 = false
while true do
if _6 then
i += 3
end
_6 = true
if not ((i < il)) then break end
pA:fromBufferAttribute(positionAttribute, (i + 0))
pB:fromBufferAttribute(positionAttribute, (i + 1))
pC:fromBufferAttribute(positionAttribute, (i + 2))
cb:subVectors(pC, pB)
ab:subVectors(pA, pB)
cb:cross(ab)
normalAttribute:setXYZ((i + 0), cb.x, cb.y, cb.z)
normalAttribute:setXYZ((i + 1), cb.x, cb.y, cb.z)
normalAttribute:setXYZ((i + 2), cb.x, cb.y, cb.z)
end
end
end
end
self:normalizeNormals()
normalAttribute.needsUpdate = true
end
end
end
G.BufferGeometry.normalizeNormals = function(self)
local normals = self.attributes.normal
do
local i = 0
local il = normals.count
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
G._vector_S8:fromBufferAttribute(normals, i)
G._vector_S8:normalize()
normals:setXYZ(i, G._vector_S8.x, G._vector_S8.y, G._vector_S8.z)
end
end
end
G.loop = function(self, t)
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
end
G.paint = function(_, c_)
local k = (if ((__TYPE(c_) == "string")) then c_ else ("#" .. __S(__NEW(G.Color, c_):getHexString())))
if not (G.cache:has(k)) then
G.cache:set(k, (if ((k[0] == "~")) then G.want(nil, __CM(k, "slice", 1), 0.3, 1) else G.want(nil, k)))
end
do
return G.cache:get(k)
end
end
G.tick2 = function(self)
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
end
G.pads = function(self)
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
end
G.show = function(self, s, keep)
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
end
G.detail = function(_)
local l = G.paint2.level
G.lane.blades.geometry.instanceCount = __A({[0]=9000, 18000, 32000, 52000}, 4)[l]
G.world.blades.geometry.instanceCount = __A({[0]=8000, 17000, 30000, 56000}, 4)[l]
G.fx.motesOn = (l > 0)
G.world.sun.castShadow = true
end
G.frame = function(self, dt)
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
if ((r.i >= r["end"])) then
G.endReplay(nil)
v = G.sim:snap()
else
v = r.a[__TRUNC(r.i)].v
end
else
v = (if __T(__L(G.buf)) then G.buf[(__L(G.buf) - 1)].v else G.sim:snap())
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
end
G.want = function(_, hex, n, dof)
if n == nil then
n = 0
end
if dof == nil then
dof = 0
end
local t = G.hexLin(nil, hex)
local x = __CM(t, "slice")
do
for i = 0, 59 do
local y = G.grade(nil, x, n, dof)
x = x:map(function(_, v, k)
return math.min(6, math.max(0.0001, (v * math.min(1.6, math.max(0.6, ((t[k] + 0.001) / (y[k] + 0.001)))))))
end)
end
end
do
return x
end
end
G.read = function(self, i)
local m = G.map(nil, i)
local o = G.blankInput(nil)
local on = function(_, c_)
return ((G.held:has(c_)) or (G.tapped:has(c_)))
end
local T = (((i == 0)) and ((G.mode ~= "duo")))
o.mx = (__N(on(nil, m.r)) - __N(on(nil, m.l)))
o.mz = (__N(on(nil, m.d)) - __N(on(nil, m.u)))
do
for _1, a in __ITER(G.ACT) do
do
local _2 = on(nil, m[a])
__SET(o, a, (if _2 then _2 else (if __T(T) then on(nil, ("t:" .. __S(a))) else T)))
end
end
end
if ((__T(T) and not __T(o.mx)) and not __T(o.mz)) then
if ((__HYPOT(G.stick.x, G.stick.y) > 0.18)) then
o.mx = G.stick.x
o.mz = G.stick.y
else
if __T(G.curlX) then
o.mx = G.curlX
else
if (__T(G.aimHold) and ((G.phase(nil) == "bat"))) then
o.mx = G.aimHold.x
o.mz = G.aimHold.y
end
end
end
end
local pads2 = G.padList(nil)
local p = (if ((G.mode == "duo")) then pads2[(if ((__L(pads2) > 1)) then i else (1 - i))] else (if __T(i) then nil else pads2[0]))
do
if __T(p) then
local x
do
local _3 = p.axes[0]
x = (if __T(_3) then _3 else 0)
end
local y
do
local _4 = p.axes[1]
y = (if __T(_4) then _4 else 0)
end
if ((__HYPOT(x, y) > 0.25)) then
o.mx = x
o.mz = y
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
if (B2(nil, 14)) then
o.mx = (-1)
end
if (B2(nil, 15)) then
o.mx = 1
end
if (B2(nil, 12)) then
o.mz = (-1)
end
if (B2(nil, 13)) then
o.mz = 1
end
for _5, a in __ITER(G.ACT) do
if not __T(o[a]) then
o[a] = B2(nil, G.binds.pad[a])
end
end
end
end
do
return o
end
end
G.blankInput = function(_)
return {mx = 0, mz = 0, a = false, b = false, x = false, y = false, run = false, back = false}
end
G._S2 = function(_, id)
return W.document:getElementById(id)
end
G.wipe = function(self)
local w = G._S2(nil, "wipe")
w.className = ""
do
do
local _ = w.offsetWidth
end
end
w.className = "go"
end
G.onEvent = function(self, e, v)
if ((e.type == "release")) then
e.kind = G.sim.kind
G.kmh = e.kmh
end
if ((((e.type == "hit")) or ((e.type == "edge"))) and __T(G.sim.hit)) then
e.ang = G.sim.hit.ang
end
if ((e.type == "stumps")) then
e.clean = (not __T(G.sim.hit))
end
G.visual(nil, e, v)
local mine = G.sim.humans[G.sim.bat]
local duo = (G.mode == "duo")
if ((e.type == "ready")) then
if (__T(G.follow) or __T(G.snap)) then
G.snap = true
end
G.follow = nil
G.aimHold = nil
G.world:fixStumps()
G.fx:cut()
G.buf = __A({}, 0)
G.graded = false
G.pair(nil)
G.balls += 1
G.joy = (-9)
G.gloom = G.joy
end
do
if ((e.type == "release")) then
G.sfx2:swish()
local g = ({perfect = "Perfect release", good = "", early = "Too early", late = "Too late", over = "No ball!"})[e.grade]
if (__T(G.sim.humans[G.sim.bowl]) or __T(e.noball)) then
if __T(g) then
G.say(nil, g, 0.8, true, (if ((e.grade == "perfect")) then "good" else ""))
end
end
end
end
if ((e.type == "bounce")) then
G.sfx2:bounce(e.v)
end
if ((e.type == "swing")) then
G.sfx2:swish()
end
if ((e.type == "edge")) then
G.sfx2:edge()
G.say(nil, "Edge!", 0.7, true)
end
if ((e.type == "pad")) then
G.sfx2:gather()
end
if ((e.type == "hit")) then
G.sfx2:bat(e.q)
if (__T(mine) and ((e.kind ~= "defend"))) then
G.say(nil, (__S(e.grade) .. __S((if ((e.grade == "Perfect")) then "!" else ""))), 0.75, true, (if ((e.grade == "Perfect")) then "good" else ""))
end
if (((e.grade == "Perfect")) and ((e.kind ~= "defend"))) then
G.slow = 0.2
G.slowTo = 0.18
G.world.hype = math.max(G.world.hype, 0.35)
end
end
if (((e.type == "miss")) and __T(mine)) then
G.say(nil, (if ((e.e > 0)) then "Too early" else "Too late"), 0.8, true)
end
if ((e.type == "gather")) then
G.sfx2:gather()
end
if ((e.type == "stumps")) then
G.sfx2:stumps()
G.slow = 0.45
G.slowTo = 0.3
end
if (((e.type == "throw")) or ((e.type == "field1"))) then
G.sfx2:slide()
end
if ((e.type == "four")) then
G.sfx2:four()
G.world.hype = 0.8
G.say(nil, "Four!", 1.7)
end
if ((e.type == "six")) then
G.sfx2:goal()
G.world.hype = 1
G.shake = 0.3
G.say(nil, "Six!", 1.9, false, "six")
G.want2 = "six"
end
if ((e.type == "wide")) then
G.say(nil, "Wide", 0.9, true)
end
if ((e.type == "drop")) then
G.say(nil, "Dropped!", 0.9, true)
end
if (((e.type == "four")) or ((e.type == "six"))) then
G.joy = G.clock
end
if ((e.type == "wicket")) then
G.gloom = G.clock
G.world.hype = 1
if (__T(mine) and not __T(duo)) then
G.sfx2:concede()
else
G.sfx2:wicket()
end
G.say(nil, (if ((e.how == "bowled")) then "Bowled!" else (if ((e.how == "runout")) then "Run out!" else (if ((e.how == "lbw")) then "LBW!" else "Caught!"))), 1.9, false, "out")
G.want2 = "wicket"
end
if ((e.type == "beaten")) then
G.say(nil, (if ((e.how == "bowled")) then "Bowled! Play on" else "Would be out"), 1, true)
end
if ((((e.type == "scored")) and __T(e.runs)) and not __T(e.kind)) then
G.say(nil, (if ((e.runs == 1)) then "1 run" else (__S(e.runs) .. " runs")), 0.8, true)
end
if ((e.type == "ran")) then
G.sfx2:move()
end
if ((e.type == "runCall")) then
G.sfx2:move()
end
if ((e.type == "sentBack")) then
G.say(nil, "Back!", 0.6, true)
end
if ((e.type == "field")) then
G.sfx2:move()
G.say(nil, (__S(e.name) .. " field"), 0.9, true)
end
if ((e.type == "overEnd")) then
G.say(nil, "End of over", 1, true)
end
if (((e.type == "innings")) or ((e.type == "over"))) then
G.sfx2:over()
G.wait2 = 0.01
if ((e.type == "over")) then
G.world.hype = 1
end
end
end
G.setKits = function(_)
for _1, a in __ITER(__NEW(W.Set, __CAT(__LIST(G.avatars), __LIST(G.squad:values())))) do
G.scene:remove(a.root)
end
local f
do
local _2 = __ASSIGN({}, G.KITS[G.sim.bowl])
local _3 = G.KITS[G.sim.bowl].field
_2.hat = (if _3 ~= nil then _3 else G.KITS[G.sim.bowl].hat)
f = _2
end
G.shown = __L(G.sim.inns)
if ((G.mode == "demo")) then
G.avatars = __A({}, 0)
G.squad:clear()
do return end
end
G.avatars = __CAT(__LIST(W.Array:from({length = 11}, function(_, _, i)
return G.FIGS[(__S((if ((i == 1)) then "k" else (if ((i > 1)) then "l" else "f"))) .. __S(G.TEAMS[G.sim.bowl].look[i]))]
end)), __A({[0]=nil, nil, G.FIGS.umpire}, 3))
G.avatars:forEach(function(_, a)
return (if __T(a) then G.scene:add(a.root) else a)
end)
G.squad:clear()
G.pair(nil)
end
return {}
