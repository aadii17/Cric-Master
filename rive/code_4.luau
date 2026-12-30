--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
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
G.BufferAttribute.getX = function(self, index)
local x = self.array[(index * self.itemSize)]
if __T(self.normalized) then
x = G.denormalize(nil, x, self.array)
end
do
return x
end
end
G.BufferAttribute.getY = function(self, index)
local y = self.array[((index * self.itemSize) + 1)]
if __T(self.normalized) then
y = G.denormalize(nil, y, self.array)
end
do
return y
end
end
G.BufferAttribute.getZ = function(self, index)
local z = self.array[((index * self.itemSize) + 2)]
if __T(self.normalized) then
z = G.denormalize(nil, z, self.array)
end
do
return z
end
end
G.BufferAttribute.setZ = function(self, index, z)
if __T(self.normalized) then
z = G.normalize(nil, z, self.array)
end
do
local _1 = ((index * self.itemSize) + 2)
__SET(self.array, _1, z)
end
do
return self
end
end
G.BufferAttribute.getW = function(self, index)
local w = self.array[((index * self.itemSize) + 3)]
if __T(self.normalized) then
w = G.denormalize(nil, w, self.array)
end
do
return w
end
end
G.BufferAttribute.setXY = function(self, index, x, y)
index *= self.itemSize
if __T(self.normalized) then
x = G.normalize(nil, x, self.array)
y = G.normalize(nil, y, self.array)
end
do
local _1 = (index + 0)
__SET(self.array, _1, x)
end
do
local _2 = (index + 1)
__SET(self.array, _2, y)
end
do
return self
end
end
G.BufferAttribute.setXYZW = function(self, index, x, y, z, w)
index *= self.itemSize
if __T(self.normalized) then
x = G.normalize(nil, x, self.array)
y = G.normalize(nil, y, self.array)
z = G.normalize(nil, z, self.array)
w = G.normalize(nil, w, self.array)
end
do
local _1 = (index + 0)
__SET(self.array, _1, x)
end
do
local _2 = (index + 1)
__SET(self.array, _2, y)
end
do
local _3 = (index + 2)
__SET(self.array, _3, z)
end
do
local _4 = (index + 3)
__SET(self.array, _4, w)
end
do
return self
end
end
G.Matrix4.identity = function(self)
self:set(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1)
do
return self
end
end
G.Matrix4.extractRotation = function(self, m)
local te = self.elements
local me = m.elements
local scaleX = (1 / G._v1_S5:setFromMatrixColumn(m, 0):length())
local scaleY = (1 / G._v1_S5:setFromMatrixColumn(m, 1):length())
local scaleZ = (1 / G._v1_S5:setFromMatrixColumn(m, 2):length())
__SET(te, 0, (me[0] * scaleX))
__SET(te, 1, (me[1] * scaleX))
__SET(te, 2, (me[2] * scaleX))
__SET(te, 3, 0)
__SET(te, 4, (me[4] * scaleY))
__SET(te, 5, (me[5] * scaleY))
__SET(te, 6, (me[6] * scaleY))
__SET(te, 7, 0)
__SET(te, 8, (me[8] * scaleZ))
__SET(te, 9, (me[9] * scaleZ))
__SET(te, 10, (me[10] * scaleZ))
__SET(te, 11, 0)
__SET(te, 12, 0)
__SET(te, 13, 0)
__SET(te, 14, 0)
__SET(te, 15, 1)
do
return self
end
end
G.Matrix4.multiply = function(self, m)
do
return self:multiplyMatrices(self, m)
end
end
G.Matrix4.transpose = function(self)
local te = self.elements
local tmp2
tmp2 = te[1]
__SET(te, 1, te[4])
__SET(te, 4, tmp2)
tmp2 = te[2]
__SET(te, 2, te[8])
__SET(te, 8, tmp2)
tmp2 = te[6]
__SET(te, 6, te[9])
__SET(te, 9, tmp2)
tmp2 = te[3]
__SET(te, 3, te[12])
__SET(te, 12, tmp2)
tmp2 = te[7]
__SET(te, 7, te[13])
__SET(te, 13, tmp2)
tmp2 = te[11]
__SET(te, 11, te[14])
__SET(te, 14, tmp2)
do
return self
end
end
G.Matrix4.invert = function(self)
local te = self.elements
local n11 = te[0]
local n21 = te[1]
local n31 = te[2]
local n41 = te[3]
local n12 = te[4]
local n22 = te[5]
local n32 = te[6]
local n42 = te[7]
local n13 = te[8]
local n23 = te[9]
local n33 = te[10]
local n43 = te[11]
local n14 = te[12]
local n24 = te[13]
local n34 = te[14]
local n44 = te[15]
local t11 = (((((((n23 * n34) * n42) - ((n24 * n33) * n42)) + ((n24 * n32) * n43)) - ((n22 * n34) * n43)) - ((n23 * n32) * n44)) + ((n22 * n33) * n44))
local t12 = (((((((n14 * n33) * n42) - ((n13 * n34) * n42)) - ((n14 * n32) * n43)) + ((n12 * n34) * n43)) + ((n13 * n32) * n44)) - ((n12 * n33) * n44))
local t13 = (((((((n13 * n24) * n42) - ((n14 * n23) * n42)) + ((n14 * n22) * n43)) - ((n12 * n24) * n43)) - ((n13 * n22) * n44)) + ((n12 * n23) * n44))
local t14 = (((((((n14 * n23) * n32) - ((n13 * n24) * n32)) - ((n14 * n22) * n33)) + ((n12 * n24) * n33)) + ((n13 * n22) * n34)) - ((n12 * n23) * n34))
local det = ((((n11 * t11) + (n21 * t12)) + (n31 * t13)) + (n41 * t14))
if ((det == 0)) then
do
return self:set(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
end
end
local detInv = (1 / det)
__SET(te, 0, (t11 * detInv))
__SET(te, 1, ((((((((n24 * n33) * n41) - ((n23 * n34) * n41)) - ((n24 * n31) * n43)) + ((n21 * n34) * n43)) + ((n23 * n31) * n44)) - ((n21 * n33) * n44)) * detInv))
__SET(te, 2, ((((((((n22 * n34) * n41) - ((n24 * n32) * n41)) + ((n24 * n31) * n42)) - ((n21 * n34) * n42)) - ((n22 * n31) * n44)) + ((n21 * n32) * n44)) * detInv))
__SET(te, 3, ((((((((n23 * n32) * n41) - ((n22 * n33) * n41)) - ((n23 * n31) * n42)) + ((n21 * n33) * n42)) + ((n22 * n31) * n43)) - ((n21 * n32) * n43)) * detInv))
__SET(te, 4, (t12 * detInv))
__SET(te, 5, ((((((((n13 * n34) * n41) - ((n14 * n33) * n41)) + ((n14 * n31) * n43)) - ((n11 * n34) * n43)) - ((n13 * n31) * n44)) + ((n11 * n33) * n44)) * detInv))
__SET(te, 6, ((((((((n14 * n32) * n41) - ((n12 * n34) * n41)) - ((n14 * n31) * n42)) + ((n11 * n34) * n42)) + ((n12 * n31) * n44)) - ((n11 * n32) * n44)) * detInv))
__SET(te, 7, ((((((((n12 * n33) * n41) - ((n13 * n32) * n41)) + ((n13 * n31) * n42)) - ((n11 * n33) * n42)) - ((n12 * n31) * n43)) + ((n11 * n32) * n43)) * detInv))
__SET(te, 8, (t13 * detInv))
__SET(te, 9, ((((((((n14 * n23) * n41) - ((n13 * n24) * n41)) - ((n14 * n21) * n43)) + ((n11 * n24) * n43)) + ((n13 * n21) * n44)) - ((n11 * n23) * n44)) * detInv))
__SET(te, 10, ((((((((n12 * n24) * n41) - ((n14 * n22) * n41)) + ((n14 * n21) * n42)) - ((n11 * n24) * n42)) - ((n12 * n21) * n44)) + ((n11 * n22) * n44)) * detInv))
__SET(te, 11, ((((((((n13 * n22) * n41) - ((n12 * n23) * n41)) - ((n13 * n21) * n42)) + ((n11 * n23) * n42)) + ((n12 * n21) * n43)) - ((n11 * n22) * n43)) * detInv))
__SET(te, 12, (t14 * detInv))
__SET(te, 13, ((((((((n13 * n24) * n31) - ((n14 * n23) * n31)) + ((n14 * n21) * n33)) - ((n11 * n24) * n33)) - ((n13 * n21) * n34)) + ((n11 * n23) * n34)) * detInv))
__SET(te, 14, ((((((((n14 * n22) * n31) - ((n12 * n24) * n31)) - ((n14 * n21) * n32)) + ((n11 * n24) * n32)) + ((n12 * n21) * n34)) - ((n11 * n22) * n34)) * detInv))
__SET(te, 15, ((((((((n12 * n23) * n31) - ((n13 * n22) * n31)) + ((n13 * n21) * n32)) - ((n11 * n23) * n32)) - ((n12 * n21) * n33)) + ((n11 * n22) * n33)) * detInv))
do
return self
end
end
G.Matrix4.makeTranslation = function(self, x, y, z)
if __T(__PROP(x, "isVector3")) then
self:set(1, 0, 0, x.x, 0, 1, 0, x.y, 0, 0, 1, x.z, 0, 0, 0, 1)
else
self:set(1, 0, 0, x, 0, 1, 0, y, 0, 0, 1, z, 0, 0, 0, 1)
end
do
return self
end
end
G.Matrix4.makeRotationX = function(self, theta)
local c_ = math.cos(theta)
local s = math.sin(theta)
self:set(1, 0, 0, 0, 0, c_, (-s), 0, 0, s, c_, 0, 0, 0, 0, 1)
do
return self
end
end
G.Matrix4.makeRotationZ = function(self, theta)
local c_ = math.cos(theta)
local s = math.sin(theta)
self:set(c_, (-s), 0, 0, s, c_, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1)
do
return self
end
end
G.Matrix4.compose = function(self, position, quaternion, scale)
local te = self.elements
local x = quaternion._x
local y = quaternion._y
local z = quaternion._z
local w = quaternion._w
local x2 = (x + x)
local y2 = (y + y)
local z2 = (z + z)
local xx = (x * x2)
local xy = (x * y2)
local xz = (x * z2)
local yy = (y * y2)
local yz = (y * z2)
local zz = (z * z2)
local wx = (w * x2)
local wy = (w * y2)
local wz = (w * z2)
local sx2 = scale.x
local sy2 = scale.y
local sz = scale.z
__SET(te, 0, ((1 - (yy + zz)) * sx2))
__SET(te, 1, ((xy + wz) * sx2))
__SET(te, 2, ((xz - wy) * sx2))
__SET(te, 3, 0)
__SET(te, 4, ((xy - wz) * sy2))
__SET(te, 5, ((1 - (xx + zz)) * sy2))
__SET(te, 6, ((yz + wx) * sy2))
__SET(te, 7, 0)
__SET(te, 8, ((xz + wy) * sz))
__SET(te, 9, ((yz - wx) * sz))
__SET(te, 10, ((1 - (xx + yy)) * sz))
__SET(te, 11, 0)
__SET(te, 12, position.x)
__SET(te, 13, position.y)
__SET(te, 14, position.z)
__SET(te, 15, 1)
do
return self
end
end
G.Matrix4.decompose = function(self, position, quaternion, scale)
local te = self.elements
local sx2 = G._v1_S5:set(te[0], te[1], te[2]):length()
local sy2 = G._v1_S5:set(te[4], te[5], te[6]):length()
local sz = G._v1_S5:set(te[8], te[9], te[10]):length()
local det = self:determinant()
if ((det < 0)) then
sx2 = (-sx2)
end
position.x = te[12]
position.y = te[13]
position.z = te[14]
G._m1_S2:copy(self)
local invSX = (1 / sx2)
local invSY = (1 / sy2)
local invSZ = (1 / sz)
G._m1_S2.elements[0] *= invSX
G._m1_S2.elements[1] *= invSX
G._m1_S2.elements[2] *= invSX
G._m1_S2.elements[4] *= invSY
G._m1_S2.elements[5] *= invSY
G._m1_S2.elements[6] *= invSY
G._m1_S2.elements[8] *= invSZ
G._m1_S2.elements[9] *= invSZ
G._m1_S2.elements[10] *= invSZ
quaternion:setFromRotationMatrix(G._m1_S2)
scale.x = sx2
scale.y = sy2
scale.z = sz
do
return self
end
end
G.Matrix4.makePerspective = function(self, left, right, top, bottom, near, far2, coordinateSystem, reversedDepth)
if coordinateSystem == nil then
coordinateSystem = G.WebGLCoordinateSystem
end
if reversedDepth == nil then
reversedDepth = false
end
local te = self.elements
local x = ((2 * near) / (right - left))
local y = ((2 * near) / (top - bottom))
local a = ((right + left) / (right - left))
local b = ((top + bottom) / (top - bottom))
local c_
local d
if __T(reversedDepth) then
c_ = (near / (far2 - near))
d = ((far2 * near) / (far2 - near))
else
if ((coordinateSystem == G.WebGLCoordinateSystem)) then
c_ = ((-(far2 + near)) / (far2 - near))
d = ((((-2) * far2) * near) / (far2 - near))
else
if ((coordinateSystem == G.WebGPUCoordinateSystem)) then
c_ = ((-far2) / (far2 - near))
d = (((-far2) * near) / (far2 - near))
else
error("thrown")
end
end
end
__SET(te, 0, x)
__SET(te, 4, 0)
__SET(te, 8, a)
__SET(te, 12, 0)
__SET(te, 1, 0)
__SET(te, 5, y)
__SET(te, 9, b)
__SET(te, 13, 0)
__SET(te, 2, 0)
__SET(te, 6, 0)
__SET(te, 10, c_)
__SET(te, 14, d)
__SET(te, 3, 0)
__SET(te, 7, 0)
__SET(te, 11, (-1))
__SET(te, 15, 0)
do
return self
end
end
G.Matrix4.makeOrthographic = function(self, left, right, top, bottom, near, far2, coordinateSystem, reversedDepth)
if coordinateSystem == nil then
coordinateSystem = G.WebGLCoordinateSystem
end
if reversedDepth == nil then
reversedDepth = false
end
local te = self.elements
local x = (2 / (right - left))
local y = (2 / (top - bottom))
local a = ((-(right + left)) / (right - left))
local b = ((-(top + bottom)) / (top - bottom))
local c_
local d
if __T(reversedDepth) then
c_ = (1 / (far2 - near))
d = (far2 / (far2 - near))
else
if ((coordinateSystem == G.WebGLCoordinateSystem)) then
c_ = ((-2) / (far2 - near))
d = ((-(far2 + near)) / (far2 - near))
else
if ((coordinateSystem == G.WebGPUCoordinateSystem)) then
c_ = ((-1) / (far2 - near))
d = ((-near) / (far2 - near))
else
error("thrown")
end
end
end
__SET(te, 0, x)
__SET(te, 4, 0)
__SET(te, 8, 0)
__SET(te, 12, a)
__SET(te, 1, 0)
__SET(te, 5, y)
__SET(te, 9, 0)
__SET(te, 13, b)
__SET(te, 2, 0)
__SET(te, 6, 0)
__SET(te, 10, c_)
__SET(te, 14, d)
__SET(te, 3, 0)
__SET(te, 7, 0)
__SET(te, 11, 0)
__SET(te, 15, 1)
do
return self
end
end
G.Matrix4.equals = function(self, matrix)
local te = self.elements
local me = matrix.elements
for i = 0, 15 do
if ((te[i] ~= me[i])) then
do
return false
end
end
end
do
return true
end
end
G.Matrix4.toArray = function(self, array, offset)
if array == nil then
array = __A({}, 0)
end
if offset == nil then
offset = 0
end
local te = self.elements
__SET(array, offset, te[0])
do
local _1 = (offset + 1)
__SET(array, _1, te[1])
end
do
local _2 = (offset + 2)
__SET(array, _2, te[2])
end
do
local _3 = (offset + 3)
__SET(array, _3, te[3])
end
do
local _4 = (offset + 4)
__SET(array, _4, te[4])
end
do
local _5 = (offset + 5)
__SET(array, _5, te[5])
end
do
local _6 = (offset + 6)
__SET(array, _6, te[6])
end
do
local _7 = (offset + 7)
__SET(array, _7, te[7])
end
do
local _8 = (offset + 8)
__SET(array, _8, te[8])
end
do
local _9 = (offset + 9)
__SET(array, _9, te[9])
end
do
local _10 = (offset + 10)
__SET(array, _10, te[10])
end
do
local _11 = (offset + 11)
__SET(array, _11, te[11])
end
do
local _12 = (offset + 12)
__SET(array, _12, te[12])
end
do
local _13 = (offset + 13)
__SET(array, _13, te[13])
end
do
local _14 = (offset + 14)
__SET(array, _14, te[14])
end
do
local _15 = (offset + 15)
__SET(array, _15, te[15])
end
do
return array
end
end
G.Quaternion.setFromEuler = function(self, euler, update)
if update == nil then
update = true
end
local x = euler._x
local y = euler._y
local z = euler._z
local order = euler._order
local c1 = math.cos((x / 2))
local c2 = math.cos((y / 2))
local c3 = math.cos((z / 2))
local s1 = math.sin((x / 2))
local s2 = math.sin((y / 2))
local s3 = math.sin((z / 2))
do
local _1 = false
repeat
if _1 or order == "XYZ" then
_1 = true
self._x = (((s1 * c2) * c3) + ((c1 * s2) * s3))
self._y = (((c1 * s2) * c3) - ((s1 * c2) * s3))
self._z = (((c1 * c2) * s3) + ((s1 * s2) * c3))
self._w = (((c1 * c2) * c3) - ((s1 * s2) * s3))
do break end
end
if _1 or order == "YXZ" then
_1 = true
self._x = (((s1 * c2) * c3) + ((c1 * s2) * s3))
self._y = (((c1 * s2) * c3) - ((s1 * c2) * s3))
self._z = (((c1 * c2) * s3) - ((s1 * s2) * c3))
self._w = (((c1 * c2) * c3) + ((s1 * s2) * s3))
do break end
end
if _1 or order == "ZXY" then
_1 = true
self._x = (((s1 * c2) * c3) - ((c1 * s2) * s3))
self._y = (((c1 * s2) * c3) + ((s1 * c2) * s3))
self._z = (((c1 * c2) * s3) + ((s1 * s2) * c3))
self._w = (((c1 * c2) * c3) - ((s1 * s2) * s3))
do break end
end
if _1 or order == "ZYX" then
_1 = true
self._x = (((s1 * c2) * c3) - ((c1 * s2) * s3))
self._y = (((c1 * s2) * c3) + ((s1 * c2) * s3))
self._z = (((c1 * c2) * s3) - ((s1 * s2) * c3))
self._w = (((c1 * c2) * c3) + ((s1 * s2) * s3))
do break end
end
if _1 or order == "YZX" then
_1 = true
self._x = (((s1 * c2) * c3) + ((c1 * s2) * s3))
self._y = (((c1 * s2) * c3) + ((s1 * c2) * s3))
self._z = (((c1 * c2) * s3) - ((s1 * s2) * c3))
self._w = (((c1 * c2) * c3) - ((s1 * s2) * s3))
do break end
end
if _1 or order == "XZY" then
_1 = true
self._x = (((s1 * c2) * c3) - ((c1 * s2) * s3))
self._y = (((c1 * s2) * c3) - ((s1 * c2) * s3))
self._z = (((c1 * c2) * s3) + ((s1 * s2) * c3))
self._w = (((c1 * c2) * c3) + ((s1 * s2) * s3))
do break end
end
do
W.console:warn(("THREE.Quaternion: .setFromEuler() encountered an unknown order: " .. __S(order)))
end
until true
end
if ((update == true)) then
self:_onChangeCallback()
end
do
return self
end
end
G.Quaternion.setFromRotationMatrix = function(self, m)
local te = m.elements
local m11 = te[0]
local m12 = te[4]
local m13 = te[8]
local m21 = te[1]
local m22 = te[5]
local m23 = te[9]
local m31 = te[2]
local m32 = te[6]
local m33 = te[10]
local trace = ((m11 + m22) + m33)
do
if ((trace > 0)) then
local s = (0.5 / math.sqrt((trace + 1)))
self._w = (0.25 / s)
self._x = ((m32 - m23) * s)
self._y = ((m13 - m31) * s)
self._z = ((m21 - m12) * s)
else
do
if (((m11 > m22)) and ((m11 > m33))) then
local s = (2 * math.sqrt((((1 + m11) - m22) - m33)))
self._w = ((m32 - m23) / s)
self._x = (0.25 * s)
self._y = ((m12 + m21) / s)
self._z = ((m13 + m31) / s)
else
do
if ((m22 > m33)) then
local s = (2 * math.sqrt((((1 + m22) - m11) - m33)))
self._w = ((m13 - m31) / s)
self._x = ((m12 + m21) / s)
self._y = (0.25 * s)
self._z = ((m23 + m32) / s)
else
local s = (2 * math.sqrt((((1 + m33) - m11) - m22)))
self._w = ((m21 - m12) / s)
self._x = ((m13 + m31) / s)
self._y = ((m23 + m32) / s)
self._z = (0.25 * s)
end
end
end
end
end
end
self:_onChangeCallback()
do
return self
end
end
G.Quaternion.setFromUnitVectors = function(self, vFrom, vTo)
local r = (vFrom:dot(vTo) + 1)
if ((r < 1e-8)) then
r = 0
if ((math.abs(vFrom.x) > math.abs(vFrom.z))) then
self._x = (-vFrom.y)
self._y = vFrom.x
self._z = 0
self._w = r
else
self._x = 0
self._y = (-vFrom.z)
self._z = vFrom.y
self._w = r
end
else
self._x = ((vFrom.y * vTo.z) - (vFrom.z * vTo.y))
self._y = ((vFrom.z * vTo.x) - (vFrom.x * vTo.z))
self._z = ((vFrom.x * vTo.y) - (vFrom.y * vTo.x))
self._w = r
end
do
return self:normalize()
end
end
G.Quaternion.identity = function(self)
do
return self:set(0, 0, 0, 1)
end
end
G.Quaternion.invert = function(self)
do
return self:conjugate()
end
end
G.Quaternion.conjugate = function(self)
self._x *= (-1)
self._y *= (-1)
self._z *= (-1)
self:_onChangeCallback()
do
return self
end
end
G.Quaternion.multiply = function(self, q)
do
return self:multiplyQuaternions(self, q)
end
end
G.Quaternion.slerp = function(self, qb, t)
if ((t == 0)) then
do
return self
end
end
if ((t == 1)) then
do
return self:copy(qb)
end
end
local x = self._x
local y = self._y
local z = self._z
local w = self._w
local cosHalfTheta = ((((w * qb._w) + (x * qb._x)) + (y * qb._y)) + (z * qb._z))
if ((cosHalfTheta < 0)) then
self._w = (-qb._w)
self._x = (-qb._x)
self._y = (-qb._y)
self._z = (-qb._z)
cosHalfTheta = (-cosHalfTheta)
else
self:copy(qb)
end
if ((cosHalfTheta >= 1)) then
self._w = w
self._x = x
self._y = y
self._z = z
do
return self
end
end
local sqrSinHalfTheta = (1 - (cosHalfTheta * cosHalfTheta))
do
if ((sqrSinHalfTheta <= W.Number.EPSILON)) then
local s = (1 - t)
self._w = ((s * w) + (t * self._w))
self._x = ((s * x) + (t * self._x))
self._y = ((s * y) + (t * self._y))
self._z = ((s * z) + (t * self._z))
self:normalize()
do
return self
end
end
end
local sinHalfTheta = math.sqrt(sqrSinHalfTheta)
local halfTheta = math.atan2(sinHalfTheta, cosHalfTheta)
local ratioA = (math.sin(((1 - t) * halfTheta)) / sinHalfTheta)
local ratioB = (math.sin((t * halfTheta)) / sinHalfTheta)
self._w = ((w * ratioA) + (self._w * ratioB))
self._x = ((x * ratioA) + (self._x * ratioB))
self._y = ((y * ratioA) + (self._y * ratioB))
self._z = ((z * ratioA) + (self._z * ratioB))
self:_onChangeCallback()
do
return self
end
end
G.Quaternion.equals = function(self, quaternion)
do
return (((((quaternion._x == self._x)) and ((quaternion._y == self._y))) and ((quaternion._z == self._z))) and ((quaternion._w == self._w)))
end
end
G.Quaternion.toArray = function(self, array, offset)
if array == nil then
array = __A({}, 0)
end
if offset == nil then
offset = 0
end
__SET(array, offset, self._x)
do
local _1 = (offset + 1)
__SET(array, _1, self._y)
end
do
local _2 = (offset + 2)
__SET(array, _2, self._z)
end
do
local _3 = (offset + 3)
__SET(array, _3, self._w)
end
do
return array
end
end
G.Quaternion._onChange = function(self, callback)
self._onChangeCallback = callback
do
return self
end
end
__ACC(G.Euler, "order", 1, function(self)
do
return self._order
end
end)
__ACC(G.Euler, "order", 2, function(self, value)
self._order = value
self:_onChangeCallback()
end)
G.Euler.setFromRotationMatrix = function(self, m, order, update)
if order == nil then
order = self._order
end
if update == nil then
update = true
end
local te = m.elements
local m11 = te[0]
local m12 = te[4]
local m13 = te[8]
local m21 = te[1]
local m22 = te[5]
local m23 = te[9]
local m31 = te[2]
local m32 = te[6]
local m33 = te[10]
do
local _1 = false
repeat
if _1 or order == "XYZ" then
_1 = true
self._y = math.asin(G.clamp(nil, m13, (-1), 1))
if ((math.abs(m13) < 0.9999999)) then
self._x = math.atan2((-m23), m33)
self._z = math.atan2((-m12), m11)
else
self._x = math.atan2(m32, m22)
self._z = 0
end
do break end
end
if _1 or order == "YXZ" then
_1 = true
self._x = math.asin((-G.clamp(nil, m23, (-1), 1)))
if ((math.abs(m23) < 0.9999999)) then
self._y = math.atan2(m13, m33)
self._z = math.atan2(m21, m22)
else
self._y = math.atan2((-m31), m11)
self._z = 0
end
do break end
end
if _1 or order == "ZXY" then
_1 = true
self._x = math.asin(G.clamp(nil, m32, (-1), 1))
if ((math.abs(m32) < 0.9999999)) then
self._y = math.atan2((-m31), m33)
self._z = math.atan2((-m12), m22)
else
self._y = 0
self._z = math.atan2(m21, m11)
end
do break end
end
if _1 or order == "ZYX" then
_1 = true
self._y = math.asin((-G.clamp(nil, m31, (-1), 1)))
if ((math.abs(m31) < 0.9999999)) then
self._x = math.atan2(m32, m33)
self._z = math.atan2(m21, m11)
else
self._x = 0
self._z = math.atan2((-m12), m22)
end
do break end
end
if _1 or order == "YZX" then
_1 = true
self._z = math.asin(G.clamp(nil, m21, (-1), 1))
if ((math.abs(m21) < 0.9999999)) then
self._x = math.atan2((-m23), m22)
self._y = math.atan2((-m31), m11)
else
self._x = 0
self._y = math.atan2(m13, m33)
end
do break end
end
if _1 or order == "XZY" then
_1 = true
self._z = math.asin((-G.clamp(nil, m12, (-1), 1)))
if ((math.abs(m12) < 0.9999999)) then
self._x = math.atan2(m32, m22)
self._y = math.atan2(m13, m11)
else
self._x = math.atan2((-m23), m33)
self._y = 0
end
do break end
end
do
W.console:warn(("THREE.Euler: .setFromRotationMatrix() encountered an unknown order: " .. __S(order)))
end
until true
end
self._order = order
if ((update == true)) then
self:_onChangeCallback()
end
do
return self
end
end
G.Euler.setFromQuaternion = function(self, q, order, update)
G._matrix_S2:makeRotationFromQuaternion(q)
do
return self:setFromRotationMatrix(G._matrix_S2, order, update)
end
end
G.Euler.equals = function(self, euler)
do
return (((((euler._x == self._x)) and ((euler._y == self._y))) and ((euler._z == self._z))) and ((euler._order == self._order)))
end
end
G.Euler.toArray = function(self, array, offset)
if array == nil then
array = __A({}, 0)
end
if offset == nil then
offset = 0
end
__SET(array, offset, self._x)
do
local _1 = (offset + 1)
__SET(array, _1, self._y)
end
do
local _2 = (offset + 2)
__SET(array, _2, self._z)
end
do
local _3 = (offset + 3)
__SET(array, _3, self._order)
end
do
return array
end
end
G.Euler._onChange = function(self, callback)
self._onChangeCallback = callback
do
return self
end
end
G.InstancedMesh.setColorAt = function(self, index, color)
if ((self.instanceColor == nil)) then
self.instanceColor = __NEW(G.InstancedBufferAttribute, __NEW(W.Float32Array, (self.instanceMatrix.count * 3)):fill(1), 3)
end
color:toArray(self.instanceColor.array, (index * 3))
end
G.InstancedMesh.dispose = function(self)
self:dispatchEvent({type = "dispose"})
if ((self.morphTexture ~= nil)) then
self.morphTexture:dispose()
self.morphTexture = nil
end
end
G.Matrix3.identity = function(self)
self:set(1, 0, 0, 0, 1, 0, 0, 0, 1)
do
return self
end
end
G.Matrix3.setFromMatrix4 = function(self, m)
local me = m.elements
self:set(me[0], me[4], me[8], me[1], me[5], me[9], me[2], me[6], me[10])
do
return self
end
end
G.Matrix3.multiply = function(self, m)
do
return self:multiplyMatrices(self, m)
end
end
G.Matrix3.determinant = function(self)
local te = self.elements
local a = te[0]
local b = te[1]
local c_ = te[2]
local d = te[3]
local e = te[4]
local f = te[5]
local g = te[6]
local h = te[7]
local i = te[8]
do
return (((((((a * e) * i) - ((a * f) * h)) - ((b * d) * i)) + ((b * f) * g)) + ((c_ * d) * h)) - ((c_ * e) * g))
end
end
G.Matrix3.invert = function(self)
local te = self.elements
local n11 = te[0]
local n21 = te[1]
local n31 = te[2]
local n12 = te[3]
local n22 = te[4]
local n32 = te[5]
local n13 = te[6]
local n23 = te[7]
local n33 = te[8]
local t11 = ((n33 * n22) - (n32 * n23))
local t12 = ((n32 * n13) - (n33 * n12))
local t13 = ((n23 * n12) - (n22 * n13))
local det = (((n11 * t11) + (n21 * t12)) + (n31 * t13))
if ((det == 0)) then
do
return self:set(0, 0, 0, 0, 0, 0, 0, 0, 0)
end
end
local detInv = (1 / det)
__SET(te, 0, (t11 * detInv))
__SET(te, 1, (((n31 * n23) - (n33 * n21)) * detInv))
__SET(te, 2, (((n32 * n21) - (n31 * n22)) * detInv))
__SET(te, 3, (t12 * detInv))
__SET(te, 4, (((n33 * n11) - (n31 * n13)) * detInv))
__SET(te, 5, (((n31 * n12) - (n32 * n11)) * detInv))
__SET(te, 6, (t13 * detInv))
__SET(te, 7, (((n21 * n13) - (n23 * n11)) * detInv))
__SET(te, 8, (((n22 * n11) - (n21 * n12)) * detInv))
do
return self
end
end
G.Matrix3.transpose = function(self)
local tmp2
local m = self.elements
tmp2 = m[1]
__SET(m, 1, m[3])
__SET(m, 3, tmp2)
tmp2 = m[2]
__SET(m, 2, m[6])
__SET(m, 6, tmp2)
tmp2 = m[5]
__SET(m, 5, m[7])
__SET(m, 7, tmp2)
do
return self
end
end
G.Matrix3.setUvTransform = function(self, tx, ty, sx2, sy2, rotation, cx, cy)
local c_ = math.cos(rotation)
local s = math.sin(rotation)
self:set((sx2 * c_), (sx2 * s), ((((-sx2) * ((c_ * cx) + (s * cy))) + cx) + tx), ((-sy2) * s), (sy2 * c_), ((((-sy2) * (((-s) * cx) + (c_ * cy))) + cy) + ty), 0, 0, 1)
do
return self
end
end
G.Matrix3.equals = function(self, matrix)
local te = self.elements
local me = matrix.elements
for i = 0, 8 do
if ((te[i] ~= me[i])) then
do
return false
end
end
end
do
return true
end
end
G.Vector2.getComponent = function(self, index)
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
do
error("thrown")
end
until true
end
end
G.Vector2.multiply = function(self, v)
self.x *= v.x
self.y *= v.y
do
return self
end
end
G.Vector2.applyMatrix3 = function(self, m)
local x = self.x
local y = self.y
local e = m.elements
self.x = (((e[0] * x) + (e[3] * y)) + e[6])
self.y = (((e[1] * x) + (e[4] * y)) + e[7])
do
return self
end
end
G.Vector2.round = function(self)
self.x = __ROUND(self.x)
self.y = __ROUND(self.y)
do
return self
end
end
G.Vector2.cross = function(self, v)
do
return ((self.x * v.y) - (self.y * v.x))
end
end
G.Vector2.setLength = function(self, length)
do
return self:normalize():multiplyScalar(length)
end
end
G.Vector2.lerpVectors = function(self, v1, v2, alpha)
self.x = (v1.x + ((v2.x - v1.x) * alpha))
self.y = (v1.y + ((v2.y - v1.y) * alpha))
do
return self
end
end
G.Vector2.equals = function(self, v)
do
return (((v.x == self.x)) and ((v.y == self.y)))
end
end
G.Mesh.getVertexPosition = function(self, index, target)
local geometry = self.geometry
local position = geometry.attributes.position
local morphPosition = geometry.morphAttributes.position
local morphTargetsRelative = geometry.morphTargetsRelative
target:fromBufferAttribute(position, index)
local morphInfluences = self.morphTargetInfluences
do
if (__T(morphPosition) and __T(morphInfluences)) then
G._morphA:set(0, 0, 0)
do
local i = 0
local il = __L(morphPosition)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
local influence = morphInfluences[i]
local morphAttribute = morphPosition[i]
if ((influence == 0)) then
do continue end
end
G._tempA:fromBufferAttribute(morphAttribute, index)
if __T(morphTargetsRelative) then
G._morphA:addScaledVector(G._tempA, influence)
else
G._morphA:addScaledVector(G._tempA:sub(target), influence)
end
end
end
target:add(G._morphA)
end
end
do
return target
end
end
G.Skeleton.dispose = function(self)
if ((self.boneTexture ~= nil)) then
self.boneTexture:dispose()
self.boneTexture = nil
end
end
G.Texture.dispose = function(self)
self:dispatchEvent({type = "dispose"})
end
G.Vector4.setZ = function(self, z)
self.z = z
do
return self
end
end
G.Vector4.setFromMatrixPosition = function(self, m)
local e = m.elements
self.x = e[12]
self.y = e[13]
self.z = e[14]
self.w = e[15]
do
return self
end
end
G.Vector4.round = function(self)
self.x = __ROUND(self.x)
self.y = __ROUND(self.y)
self.z = __ROUND(self.z)
self.w = __ROUND(self.w)
do
return self
end
end
G.Vector4.setLength = function(self, length)
do
return self:normalize():multiplyScalar(length)
end
end
G.Vector4.lerpVectors = function(self, v1, v2, alpha)
self.x = (v1.x + ((v2.x - v1.x) * alpha))
self.y = (v1.y + ((v2.y - v1.y) * alpha))
self.z = (v1.z + ((v2.z - v1.z) * alpha))
self.w = (v1.w + ((v2.w - v1.w) * alpha))
do
return self
end
end
G.Vector4.equals = function(self, v)
do
return (((((v.x == self.x)) and ((v.y == self.y))) and ((v.z == self.z))) and ((v.w == self.w)))
end
end
G.Object3D.rotateX = function(self, angle)
do
return self:rotateOnAxis(G._xAxis, angle)
end
end
G.Object3D.rotateZ = function(self, angle)
do
return self:rotateOnAxis(G._zAxis, angle)
end
end
G.Object3D.worldToLocal = function(self, vector)
self:updateWorldMatrix(true, false)
do
return vector:applyMatrix4(G._m1_S1:copy(self.matrixWorld):invert())
end
end
G.InterleavedBufferAttribute.setZ = function(self, index, z)
if __T(self.normalized) then
z = G.normalize(nil, z, self.array)
end
do
local _1 = (((index * self.data.stride) + self.offset) + 2)
__SET(self.data.array, _1, z)
end
do
return self
end
end
G.InterleavedBufferAttribute.setXY = function(self, index, x, y)
index = ((index * self.data.stride) + self.offset)
if __T(self.normalized) then
x = G.normalize(nil, x, self.array)
y = G.normalize(nil, y, self.array)
end
do
local _1 = (index + 0)
__SET(self.data.array, _1, x)
end
do
local _2 = (index + 1)
__SET(self.data.array, _2, y)
end
do
return self
end
end
G.InterleavedBufferAttribute.setXYZW = function(self, index, x, y, z, w)
index = ((index * self.data.stride) + self.offset)
if __T(self.normalized) then
x = G.normalize(nil, x, self.array)
y = G.normalize(nil, y, self.array)
z = G.normalize(nil, z, self.array)
w = G.normalize(nil, w, self.array)
end
do
local _1 = (index + 0)
__SET(self.data.array, _1, x)
end
do
local _2 = (index + 1)
__SET(self.data.array, _2, y)
end
do
local _3 = (index + 2)
__SET(self.data.array, _3, z)
end
do
local _4 = (index + 3)
__SET(self.data.array, _4, w)
end
do
return self
end
end
G.Avatar.reach = function(self, _p0, T, pole)
local h = _p0[0]
local f = _p0[1]
local S0 = h.position
local d = G.T1:copy(T):sub(S0)
local l = math.min(d:length(), 0.507)
local A3 = 0.275
local B2 = 0.235
local dir = d:normalize()
local c_ = G.clamp01(nil, ((((A3 * A3) + (l * l)) - (B2 * B2)) / ((2 * A3) * l)))
local pl = G.T2:copy(pole):addScaledVector(dir, (-pole:dot(dir))):normalize()
local e = G.T3:copy(dir):multiplyScalar((A3 * c_)):addScaledVector(pl, (A3 * math.sqrt((1 - (c_ * c_)))))
h.quaternion:setFromUnitVectors(G.DOWN, G.T4:copy(e):normalize())
G.T5:copy(dir):multiplyScalar(l):sub(e):normalize()
G.Q1:setFromUnitVectors(G.DOWN, G.T5)
f.quaternion:copy(h.quaternion):invert():multiply(G.Q1)
end
G.Avatar.palm = function(self, a, N3)
local y = G.G3:copy(G.T5):negate()
local z = G.G4:copy(N3):addScaledVector(y, (-N3:dot(y))):normalize():multiplyScalar((-a[2]))
local x = G.G1:copy(y):cross(z)
G.M1:makeBasis(x, y, z)
G.Q1:setFromRotationMatrix(G.M1)
a[3].quaternion:copy(a[0].quaternion):multiply(a[1].quaternion):invert():multiply(G.Q1)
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
G.Avatar.hold = function(self, H2, D, N3)
local y = G.T6:copy(D):normalize():negate()
local x = G.T7:copy(N3):addScaledVector(y, (-N3:dot(y))):normalize()
local z = G.T8:copy(x):cross(y)
G.M1:makeBasis(x:clone():negate(), y, z:clone():negate())
self.batG.quaternion:setFromRotationMatrix(G.M1)
self.batG.position:copy(H2)
local D2 = y:clone():negate()
local top = H2:clone():addScaledVector(y, 0.222)
local low2 = H2:clone():addScaledVector(y, 0.076)
self:grasp(self.arms[0], top, D2, G.P1)
self:grasp(self.arms[1], low2, D2, G.P2)
end
G.Avatar.foot = function(self, _p0, x, y, z, g, o)
local h = _p0[0]
local s = _p0[1]
local zz = _p0[2]
local ft = _p0[3]
if g == nil then
g = 0
end
if o == nil then
o = 0
end
local A3 = (0.43 * self.legK)
local B2 = (0.385 * self.legK)
local dx = (x - h.position.x)
local dy = (h.position.y - y)
local dz = ((z - h.position.z) * zz)
local f = __HYPOT(dy, dz)
local d = math.min(__HYPOT(dx, f), ((A3 + B2) * 0.999))
local a = (math.atan2(dx, f) + math.acos(G.clamp1(nil, ((((A3 * A3) + (d * d)) - (B2 * B2)) / ((2 * A3) * d)))))
local n = (math.pi - math.acos(G.clamp1(nil, ((((A3 * A3) + (B2 * B2)) - (d * d)) / ((2 * A3) * B2)))))
h.rotation:set(((-math.atan2(dz, dy)) * zz), 0, a)
s.rotation:set(0, 0, (-n))
ft.rotation:set(0, ((-o) * zz), ((n - a) + g), "ZYX")
end
G.Avatar.gait = function(self, v, dt, time, free, wide)
local b = self.body
local u = self.up
local hd = self.head
local _1 = self.legs
local lL = _1[0]
local lR = _1[1]
local _2 = self.arms
local aL = _2[0]
local aR = _2[1]
local id = self.root.id
local k = self.legK
local V6 = (v / self.root.scale.x)
local m = G.E01(nil, (v / 0.7))
local r = G.E01(nil, ((v - 1.5) / 2.6))
local fast = G.clamp01(nil, ((v - 4) / 4))
local T = G.mix2(nil, G.mix2(nil, 1.3, 0.98, math.min(1, (v / 1.5))), (0.62 - (0.07 * fast)), r)
local L3 = ((0.43 + 0.385) * k)
local D = math.min(G.mix2(nil, 0.61, 0.36, r), ((1.12 * k) / math.max(0.01, (V6 * T))))
local S4 = ((V6 * T) * D)
local front2 = (S4 * G.mix2(nil, 0.47, 0.4, r))
local G8 = (G.mix2(nil, 0.82, 0.95, r) * m)
local up = (G.mix2(nil, 0.12, (0.33 + (0.12 * fast)), r) * m)
self.phase += ((((dt * 2) * math.pi) / T) * (0.15 + (0.85 * m)))
local c_ = ((self.phase / (2 * math.pi)) - 0.25)
local w = math.sin(self.phase)
local F2 = __A({}, 0)
do
for _3, i in __ITER(__A({[0]=0, 1}, 2)) do
local p = math.fmod((math.fmod((c_ + (i * 0.5)), 1) + 1), 1)
local land = (G.mix2(nil, 0.42, 0.05, r) * m)
local x
local y
local g
local tip = function(_, cx, g2)
return (if ((g2 < 0)) then __A({[0]=(((cx + 0.15) - (0.15 * math.cos(g2))) - (0.1 * math.sin(g2))), ((0.1 * math.cos(g2)) - (0.15 * math.sin(g2)))}, 2) else __A({[0]=(((cx - 0.05) + (0.05 * math.cos(g2))) - (0.1 * math.sin(g2))), ((0.1 * math.cos(g2)) + (0.05 * math.sin(g2)))}, 2))
end
do
if ((p < D)) then
local q = (p / D)
g = (if ((q < 0.18)) then (land * (1 - (q / 0.18))) else ((-G8) * (G.E01(nil, ((q - 0.5) / 0.5)) ^ 1.3)))
do
local _4 = tip(nil, (front2 - (S4 * q)), g)
x = _4[0]
y = _4[1]
end
else
local q = ((p - D) / (1 - D))
local _5 = tip(nil, (front2 - S4), (-G8))
local x03 = _5[0]
local y0 = _5[1]
local _6 = tip(nil, front2, land)
local x1 = _6[0]
local y1 = _6[1]
local e = G.E01(nil, (q ^ G.mix2(nil, 1, 1.12, r)))
x = G.mix2(nil, x03, x1, e)
y = (G.mix2(nil, y0, y1, G.E01(nil, q)) + (up * math.sin((math.pi * (q ^ G.mix2(nil, 0.8, 0.72, r))))))
g = G.mix2(nil, ((-G8) * (1 + (0.35 * math.sin((math.pi * math.min(1, (q * 1.6))))))), land, G.E01(nil, ((q - 0.25) / 0.7)))
end
end
F2:push(__A({[0]=x, y, g, (p < D)}, 4))
end
end
local own2 = (if __T(free) then (1 - m) else 0)
local lazy = (math.tanh((math.sin(((time * 0.95) + (id * 2.1))) * 2.2)) * own2)
local breath = math.sin(((time * 2.6) + id))
local idly = (math.sin(((time * 1.37) + (id * 1.3))) * own2)
local side = math.cos(((2 * math.pi) * (c_ - (D / 2))))
local sway = (((side * G.mix2(nil, 0.036, 0.009, r)) * m) + (lazy * 0.055))
local roll = (((side * G.mix2(nil, 0.09, 0.035, r)) * m) + (lazy * 0.1))
local brake = G.clamp01(nil, ((-self.acc) / 14))
local drive = G.clamp01(nil, (self.acc / 14))
local H2 = (((((0.1 + (math.sqrt(math.max(0.1, ((L3 * L3) - ((S4 * 0.42) ^ 2)))) * G.mix2(nil, 0.992, 0.945, r))) - (0.022 * own2)) - ((0.1 * brake) * m)) - ((0.03 * drive) * m)) + ((math.cos(((4 * math.pi) * (c_ - (D / 2)))) * G.mix2(nil, 0.022, (-0.05), r)) * m))
F2:forEach(function(_, _p0)
local x = _p0[0]
local y = _p0[1]
local down = _p0[3]
if __T(down) then
H2 = math.min(H2, (y + math.sqrt(math.max(0.05, (((L3 * 0.997) ^ 2) - (x * x))))))
end
end)
local Y = (H2 + 0.03)
b.position:set(0, Y, (-sway))
b.rotation:set(roll, (((-w) * G.mix2(nil, 0.15, 0.2, r)) * m), 0)
__A({[0]=lL, lR}, 2):forEach(function(_, l, i)
local _1 = F2[i]
local x = _1[0]
local y = _1[1]
local g = _1[2]
local ease2 = math.max(0, (lazy * l[2]))
local z = (l[2] * G.mix2(nil, (G.mix2(nil, wide, 0.075, m) + (ease2 * 0.045)), 0.05, r))
self:foot(l, (x + (((0.035 - (0.07 * i)) + (ease2 * 0.1)) * (1 - m))), (y - Y), ((z + sway) + (roll * Y)), g, ((0.22 * (1 - m)) + (0.07 * m)))
end)
u.rotation:set(((-roll) * 1.45), ((w * G.mix2(nil, 0.27, 0.46, r)) * m), (((((-G.mix2(nil, 0.045, 0.06, m)) - (r * (0.23 + (0.17 * fast)))) - ((drive * 0.24) * m)) + ((brake * 0.3) * m)) + (((breath * 0.018) + (idly * 0.022)) * (1 - r))))
u.rotation.y += (idly * 0.09)
hd.rotation:set(((roll * 0.5) + (lazy * 0.05)), ((((-u.rotation.y) * 0.75) - (b.rotation.y * 0.8)) + ((math.sin(((time * 0.37) + (id * 1.7))) * 0.34) * own2)), ((((-u.rotation.z) * 0.8) + ((math.cos((((4 * math.pi) * (c_ - (D / 2))) + 0.7)) * G.mix2(nil, 0.012, 0.035, r)) * m)) + 0.02))
local late = math.sin((self.phase - 0.55))
do
for _7, _8 in __ITER(__A({[0]=__A({[0]=aL, (-w), (-late)}, 3), __A({[0]=aR, w, late}, 3)}, 2)) do
local _9 = _8[0]
local h = _9[0]
local f = _9[1]
local zz = _9[2]
local hand2 = _9[3]
local s = _8[1]
local l = _8[2]
local A3 = (G.mix2(nil, 0.36, 1, r) * m)
h.rotation:set(((-((G.mix2(nil, 0.13, 0.2, r) + ((breath * 0.012) * (1 - m))) - ((math.max(0, s) * 0.16) * r))) * zz), 0, ((((s * A3) - (0.12 * r)) + (0.03 * (1 - m))) + ((((idly * 0.07) * zz) + (breath * 0.02)) * (1 - m))))
f.rotation:set(0, (((math.max(0, s) * 0.35) * r) * zz), G.mix2(nil, ((0.2 + (0.14 * own2)) + ((math.max(0, l) * 0.3) * m)), (1.45 + (l * 0.42)), math.sqrt(r)))
hand2.rotation:set(0, 0, (0.12 + ((l * 0.12) * m)))
end
end
do
return w
end
end
G.Avatar.trail = function(self, v, dt, time, turn)
local y = self.body.position.y
local d = math.min(dt, 0.033)
if self.flow == nil then
self.flow = __A({[0]=0, 0, 0, 0, y}, 5)
end
local F2 = self.flow
local id = self.root.id
local r = G.clamp01(nil, (v / 5))
local wind2 = ((math.sin(((time * 2.3) + id)) * 0.03) + ((math.sin(((time * 5.1) + (id * 2))) * 0.018) * (0.6 + r)))
do
if ((d > 0)) then
local vy = math.max((-2), math.min(2, ((y - F2[4]) / d)))
__SET(F2, 4, y)
local a = (((0.05 + (r * 0.42)) - ((vy * 0.2) * (0.5 + (r * 0.5)))) + wind2)
local s = (math.max((-0.35), math.min(0.35, ((-turn) * 2.2))) + (wind2 * 0.5))
F2[1] += ((((a - F2[0]) * 130) - (F2[1] * 9)) * d)
F2[0] += (F2[1] * d)
F2[3] += ((((s - F2[2]) * 110) - (F2[3] * 8)) * d)
F2[2] += (F2[3] * d)
end
end
local f = math.max((-0.4), math.min(0.8, F2[0]))
self.tail.rotation:set(F2[2], 0, (f * self.hang))
local q = ((math.sin(((self.phase * 2) - 0.8)) * r) + (math.sin(((time * 3.3) + id)) * 0.25))
self.hem.rotation:set((F2[2] * 0.4), 0, ((((-0.05) * r) - (f * 0.12)) + (q * (0.05 + (0.05 * r)))))
self.hem.scale:set(((1.13 + (0.05 * r)) + (q * 0.04)), (1 + (f * (-0.05))), (1.05 + (0.02 * r)))
self.hem.position.x = (0.012 - (0.018 * r))
end
G.OrthographicCamera.setViewOffset = function(self, fullWidth, fullHeight, x, y, width, height)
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
G.Front.sky = function(self)
local t
do
local _1 = __NEW(G.Texture)
self.skyT = _1
t = _1
end
t.colorSpace = G.SRGBColorSpace
t.wrapT = G.MirroredRepeatWrapping
t.wrapS = G.MirroredRepeatWrapping
t.minFilter = G.LinearFilter
t.generateMipmaps = false
self:add(G.geom(nil, {position = __A({[0]=__A({[0]=(-1600), (-2600), 300, 3400, (-2600), 300, 3400, 900, 300, (-1600), 900, 300}, 12), 3}, 2)}, G.QUAD[1]), G.mat(nil, "varying vec2 v;void main(){v=position.xy;AT(position);}", ("varying vec2 v;uniform sampler2D s;void main(){vec2 q=v+uA*vec2(14.*sin(uT*.035)+3.*sin(v.y*.011+uT*.21),2.*sin(v.x*.009+uT*.17));if(q.y<0.)q.x+=q.y*2.7; /* above the picture the clouds go on along their own slant */ vec3 c=texture2D(s,vec2(q.x/1785.,1.-q.y/810.)).rgb;c=mix(c," .. __S(G.G7(nil, "#1c2f8e")) .. ",smoothstep(-20.,-620.,v.y)*.85);gl_FragColor=vec4(c,0.);}"), {}, {s = {value = t}}), 5)
end
G.Front.flags = function(self)
local P3 = __A({}, 0)
local Q5 = __A({}, 0)
local C4 = __A({}, 0)
local I = __A({}, 0)
local flag = function(_, tl, tr, br, bl, d, a, b, star)
local k = (__L(P3) / 3)
local n = 10
local m = 4
do
for i = 0, n do
do
for j = 0, m do
local u = (i / n)
local v = (j / m)
local x = G.mix3(nil, G.mix3(nil, tl[0], tr[0], u), G.mix3(nil, bl[0], br[0], u), v)
local y = G.mix3(nil, G.mix3(nil, tl[1], tr[1], u), G.mix3(nil, bl[1], br[1], u), v)
P3:push(x, y, d)
Q5:push(u, v, (if __T(star) then 1 else 0))
C4:push(__UNP((if ((u > 0.5)) then G.hexLin(nil, b) else G.hexLin(nil, a))))
do
if (((i < n)) and ((j < m))) then
local e = ((k + (i * (m + 1))) + j)
I:push(e, (e + 1), ((e + m) + 1), (e + 1), ((e + m) + 2), ((e + m) + 1))
end
end
end
end
end
end
end
flag(nil, __A({[0]=1525.5, 527}, 2), __A({[0]=1546, 555}, 2), __A({[0]=1547, 563}, 2), __A({[0]=1530, 557}, 2), 112, "#ea4a2c", "#e8502e", 1)
flag(nil, __A({[0]=1432, 599}, 2), __A({[0]=1447, 616}, 2), __A({[0]=1448, 627}, 2), __A({[0]=1436, 624}, 2), 116, "#ee9038", "#58a8a0")
flag(nil, __A({[0]=686, 599}, 2), __A({[0]=707, 611}, 2), __A({[0]=705, 629}, 2), __A({[0]=686, 622}, 2), 165, "#e8482e", "#e44a30")
flag(nil, __A({[0]=178, 520}, 2), __A({[0]=194, 545}, 2), __A({[0]=196, 561}, 2), __A({[0]=181, 548}, 2), 122, "#f06a50", "#ee6048")
self:add(G.geom(nil, {position = __A({[0]=P3, 3}, 2), q = __A({[0]=Q5, 3}, 2), col = __A({[0]=C4, 3}, 2)}, I), G.mat(nil, "attribute vec3 q,col;varying vec3 c,v;varying float s;void main(){v=q;c=col;float a=q.x*5.5-uT*4.6;s=cos(a)*q.x*uA;AT(position+vec3(cos(a*.7)*q.x*1.6,(sin(a)*2.6+sin(uT*1.1)*2.)*q.x,0.)*uA);}", ("varying vec3 c,v;varying float s;void main(){vec3 q=c*(1.+s*.22);if(v.z>.5)q=mix(q," .. __S(G.G7(nil, "#f8a030")) .. ",smoothstep(.2,.13,length((v.xy-vec2(.5,.5))*vec2(1.,.8))));gl_FragColor=vec4(q,0.);}")), 3)
end
G.World.round = function(self, dark, mid, light)
local m = __NEW(G.MeshBasicMaterial, {fog = false})
local U2 = __A({[0]=dark, mid, light}, 3):flatMap(function(_, h)
return G.want(nil, h)
end)
m.userData.join = true
m.onBeforeCompile = function(_, s)
s.uniforms.uL = self.flatU
s.uniforms.uC = {value = __NEW(W.Float32Array, U2)}
s.vertexShader = ("varying vec3 fN;\n" .. __S(__CM(s.vertexShader, "replace", "#include <begin_vertex>", "#include <begin_vertex>\n fN=mat3(modelMatrix)*normal;")))
s.fragmentShader = ("uniform vec4 uL;uniform vec3 uC[3];varying vec3 fN;\n" .. __S(__CM(s.fragmentShader, "replace", "#include <opaque_fragment>", "{ float l=dot(normalize(fN),uL.xyz); outgoingLight=mix(mix(uC[0],uC[1],smoothstep(-.75,.05,l)),uC[2],smoothstep(.12,.62,l))*mix(vec3(1.),vec3(.3,.34,.62),uL.w); }\n#include <opaque_fragment>")))
end
m.customProgramCacheKey = function(_)
return "round"
end
do
return m
end
end
G.World.lit = function(self, m, k)
m.emissive = __NEW(G.Color, 16777215)
m.emissiveMap = m.map
m.emissiveIntensity = k
m.userData.k = k
if not __T(self.shade) then
self.shade = __A({}, 0)
end
self.shade:push(m)
do
return m
end
end
G.PerspectiveCamera.getFilmWidth = function(self)
do
return (self.filmGauge * math.min(self.aspect, 1))
end
end
G.PointsMaterial.__ctor = function(self, parameters)
G.Material.__ctor(self)
self.isPointsMaterial = true
self.type = "PointsMaterial"
self.color = __NEW(G.Color, 16777215)
self.map = nil
self.alphaMap = nil
self.size = 1
self.sizeAttenuation = true
self.fog = true
self:setValues(parameters)
end
G.PointsMaterial.copy = function(self, source)
G.Material.copy(self, source)
self.color:copy(source.color)
self.map = source.map
self.alphaMap = source.alphaMap
self.size = source.size
self.sizeAttenuation = source.sizeAttenuation
self.fog = source.fog
do
return self
end
end
G.Material.__ctor = function(self)
G.EventDispatcher.__ctor(self)
self.isMaterial = true
do
local _1 = G._materialId
G._materialId = _1 + 1
W.Object:defineProperty(self, "id", {value = _1})
end
self.uuid = G.generateUUID(nil)
self.name = ""
self.type = "Material"
self.blending = G.NormalBlending
self.side = G.FrontSide
self.vertexColors = false
self.opacity = 1
self.transparent = false
self.alphaHash = false
self.blendSrc = G.SrcAlphaFactor
self.blendDst = G.OneMinusSrcAlphaFactor
self.blendEquation = G.AddEquation
self.blendSrcAlpha = nil
self.blendDstAlpha = nil
self.blendEquationAlpha = nil
self.blendColor = __NEW(G.Color, 0, 0, 0)
self.blendAlpha = 0
self.depthFunc = G.LessEqualDepth
self.depthTest = true
self.depthWrite = true
self.stencilWriteMask = 255
self.stencilFunc = G.AlwaysStencilFunc
self.stencilRef = 0
self.stencilFuncMask = 255
self.stencilFail = G.KeepStencilOp
self.stencilZFail = G.KeepStencilOp
self.stencilZPass = G.KeepStencilOp
self.stencilWrite = false
self.clippingPlanes = nil
self.clipIntersection = false
self.clipShadows = false
self.shadowSide = nil
self.colorWrite = true
self.precision = nil
self.polygonOffset = false
self.polygonOffsetFactor = 0
self.polygonOffsetUnits = 0
self.dithering = false
self.alphaToCoverage = false
self.premultipliedAlpha = false
self.forceSinglePass = false
self.allowOverride = true
self.visible = true
self.toneMapped = true
self.userData = {}
self.version = 0
self._alphaTest = 0
end
__ACC(G.Material, "alphaTest", 1, function(self)
do
return self._alphaTest
end
end)
__ACC(G.Material, "alphaTest", 2, function(self, value)
if (((self._alphaTest > 0) ~= (value > 0))) then
self.version += 1
end
self._alphaTest = value
end)
G.Material.onBeforeRender = function(self)

end
G.Material.onBeforeCompile = function(self)

end
G.Material.customProgramCacheKey = function(self)
do
return __CM(self.onBeforeCompile, "toString")
end
end
G.Material.setValues = function(self, values)
do
local _1 = 0
if ((values == nil)) then
do return end
end
end
do
for _2, key in __KEYS(values) do
local newValue = values[key]
do
local _3 = 0
if ((newValue == nil)) then
W.console:warn(("THREE.Material: parameter '" .. __S(key) .. "' has value of undefined."))
do continue end
end
end
local currentValue = self[key]
do
local _4 = 0
if ((currentValue == nil)) then
W.console:warn(("THREE.Material: '" .. __S(key) .. "' is not a property of THREE." .. __S(self.type) .. "."))
do continue end
end
end
if (__T(currentValue) and __T(__PROP(currentValue, "isColor"))) then
currentValue:set(newValue)
else
if ((__T(currentValue) and __T(__PROP(currentValue, "isVector3"))) and (__T(newValue) and __T(__PROP(newValue, "isVector3")))) then
currentValue:copy(newValue)
else
__SET(self, key, newValue)
end
end
end
end
end
G.Material.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.Material.copy = function(self, source)
self.name = source.name
self.blending = source.blending
self.side = source.side
self.vertexColors = source.vertexColors
self.opacity = source.opacity
self.transparent = source.transparent
self.blendSrc = source.blendSrc
self.blendDst = source.blendDst
self.blendEquation = source.blendEquation
self.blendSrcAlpha = source.blendSrcAlpha
self.blendDstAlpha = source.blendDstAlpha
self.blendEquationAlpha = source.blendEquationAlpha
self.blendColor:copy(source.blendColor)
self.blendAlpha = source.blendAlpha
self.depthFunc = source.depthFunc
self.depthTest = source.depthTest
self.depthWrite = source.depthWrite
self.stencilWriteMask = source.stencilWriteMask
self.stencilFunc = source.stencilFunc
self.stencilRef = source.stencilRef
self.stencilFuncMask = source.stencilFuncMask
self.stencilFail = source.stencilFail
self.stencilZFail = source.stencilZFail
self.stencilZPass = source.stencilZPass
self.stencilWrite = source.stencilWrite
local srcPlanes = source.clippingPlanes
local dstPlanes = nil
do
if ((srcPlanes ~= nil)) then
local n = __L(srcPlanes)
dstPlanes = __NEW(W.Array, n)
do
local i = 0
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i ~= n)) then break end
__SET(dstPlanes, i, srcPlanes[i]:clone())
end
end
end
end
self.clippingPlanes = dstPlanes
self.clipIntersection = source.clipIntersection
self.clipShadows = source.clipShadows
self.shadowSide = source.shadowSide
self.colorWrite = source.colorWrite
self.precision = source.precision
self.polygonOffset = source.polygonOffset
self.polygonOffsetFactor = source.polygonOffsetFactor
self.polygonOffsetUnits = source.polygonOffsetUnits
self.dithering = source.dithering
self.alphaTest = source.alphaTest
self.alphaHash = source.alphaHash
self.alphaToCoverage = source.alphaToCoverage
self.premultipliedAlpha = source.premultipliedAlpha
self.forceSinglePass = source.forceSinglePass
self.visible = source.visible
self.toneMapped = source.toneMapped
self.userData = W.JSON:parse(W.JSON:stringify(source.userData))
do
return self
end
end
G.Material.dispose = function(self)
self:dispatchEvent({type = "dispose"})
end
__ACC(G.Material, "needsUpdate", 2, function(self, value)
if ((value == true)) then
self.version += 1
end
end)
G.EventDispatcher.dispatchEvent = function(self, event)
local listeners = self._listeners
do
local _1 = 0
if ((listeners == nil)) then
do return end
end
end
local listenerArray = listeners[event.type]
do
local _2 = 0
if ((listenerArray ~= nil)) then
event.target = self
local array = __CM(listenerArray, "slice", 0)
do
local i = 0
local l = __L(array)
local _3 = false
while true do
if _3 then
i += 1
end
_3 = true
if not ((i < l)) then break end
array[i]:call(self, event)
end
end
event.target = nil
end
end
end
return {}
