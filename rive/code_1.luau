--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
G.Sphere.__ctor = function(self, center, radius)
if center == nil then
center = __NEW(G.Vector3)
end
if radius == nil then
radius = (-1)
end
self.isSphere = true
self.center = center
self.radius = radius
end
G.Sphere.set = function(self, center, radius)
self.center:copy(center)
self.radius = radius
do
return self
end
end
G.Sphere.copy = function(self, sphere)
self.center:copy(sphere.center)
self.radius = sphere.radius
do
return self
end
end
G.Sphere.makeEmpty = function(self)
self.center:set(0, 0, 0)
self.radius = (-1)
do
return self
end
end
G.Sphere.applyMatrix4 = function(self, matrix)
self.center:applyMatrix4(matrix)
self.radius = (self.radius * matrix:getMaxScaleOnAxis())
do
return self
end
end
G.Sphere.translate = function(self, offset)
self.center:add(offset)
do
return self
end
end
G.Sphere.expandByPoint = function(self, point)
if __T(self:isEmpty()) then
self.center:copy(point)
self.radius = 0
do
return self
end
end
G._v1_S6:subVectors(point, self.center)
local lengthSq = G._v1_S6:lengthSq()
do
if ((lengthSq > (self.radius * self.radius))) then
local length = math.sqrt(lengthSq)
local delta = ((length - self.radius) * 0.5)
self.center:addScaledVector(G._v1_S6, (delta / length))
self.radius += delta
end
end
do
return self
end
end
G.Sphere.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.BufferAttribute.__ctor = function(self, array, itemSize, normalized)
if normalized == nil then
normalized = false
end
if __T(W.Array:isArray(array)) then
error("thrown")
end
self.isBufferAttribute = true
do
local _1 = G._id_S2
G._id_S2 = _1 + 1
W.Object:defineProperty(self, "id", {value = _1})
end
self.name = ""
self.array = array
self.itemSize = itemSize
do
local _2 = 0
self.count = (if ((array ~= nil)) then (__L(array) / itemSize) else 0)
end
self.normalized = normalized
self.usage = G.StaticDrawUsage
self.updateRanges = __A({}, 0)
self.gpuType = G.FloatType
self.version = 0
end
__ACC(G.BufferAttribute, "needsUpdate", 2, function(self, value)
if ((value == true)) then
self.version += 1
end
end)
G.BufferAttribute.copy = function(self, source)
self.name = source.name
self.array = __NEW(__CTOR(source.array), source.array)
self.itemSize = source.itemSize
self.count = source.count
self.normalized = source.normalized
self.usage = source.usage
self.gpuType = source.gpuType
do
return self
end
end
G.BufferAttribute.applyMatrix4 = function(self, m)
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
G._vector_S9:fromBufferAttribute(self, i)
G._vector_S9:applyMatrix4(m)
self:setXYZ(i, G._vector_S9.x, G._vector_S9.y, G._vector_S9.z)
end
end
do
return self
end
end
G.BufferAttribute.applyNormalMatrix = function(self, m)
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
G._vector_S9:fromBufferAttribute(self, i)
G._vector_S9:applyNormalMatrix(m)
self:setXYZ(i, G._vector_S9.x, G._vector_S9.y, G._vector_S9.z)
end
end
do
return self
end
end
G.BufferAttribute.transformDirection = function(self, m)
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
G._vector_S9:fromBufferAttribute(self, i)
G._vector_S9:transformDirection(m)
self:setXYZ(i, G._vector_S9.x, G._vector_S9.y, G._vector_S9.z)
end
end
do
return self
end
end
G.BufferAttribute.set = function(self, value, offset)
if offset == nil then
offset = 0
end
self.array:set(value, offset)
do
return self
end
end
G.BufferAttribute.setY = function(self, index, y)
if __T(self.normalized) then
y = G.normalize(nil, y, self.array)
end
do
local _1 = ((index * self.itemSize) + 1)
__SET(self.array, _1, y)
end
do
return self
end
end
G.BufferAttribute.setXYZ = function(self, index, x, y, z)
index *= self.itemSize
if __T(self.normalized) then
x = G.normalize(nil, x, self.array)
y = G.normalize(nil, y, self.array)
z = G.normalize(nil, z, self.array)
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
return self
end
end
G.BufferAttribute.clone = function(self)
do
return __NEW(__CTOR(self), self.array, self.itemSize):copy(self)
end
end
G.Layers.__ctor = function(self)
self.mask = __TRUNC(1)
end
G.Layers.set = function(self, layer)
self.mask = __USHR(__TRUNC(__SHL(1, layer)), 0)
end
G.Layers.toggle = function(self, layer)
self.mask = __BXOR(self.mask, __TRUNC(__SHL(1, layer)))
end
G.Layers.test = function(self, layers)
do
return (__BAND(self.mask, layers.mask) ~= 0)
end
end
G.Matrix4.__ctor = function(self, n11, n12, n13, n14, n21, n22, n23, n24, n31, n32, n33, n34, n41, n42, n43, n44)
G.Matrix4.prototype.isMatrix4 = true
self.elements = __A({[0]=1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1}, 16)
do
local _1 = 0
if ((n11 ~= nil)) then
self:set(n11, n12, n13, n14, n21, n22, n23, n24, n31, n32, n33, n34, n41, n42, n43, n44)
end
end
end
G.Matrix4.set = function(self, n11, n12, n13, n14, n21, n22, n23, n24, n31, n32, n33, n34, n41, n42, n43, n44)
local te = self.elements
__SET(te, 0, n11)
__SET(te, 4, n12)
__SET(te, 8, n13)
__SET(te, 12, n14)
__SET(te, 1, n21)
__SET(te, 5, n22)
__SET(te, 9, n23)
__SET(te, 13, n24)
__SET(te, 2, n31)
__SET(te, 6, n32)
__SET(te, 10, n33)
__SET(te, 14, n34)
__SET(te, 3, n41)
__SET(te, 7, n42)
__SET(te, 11, n43)
__SET(te, 15, n44)
do
return self
end
end
G.Matrix4.clone = function(self)
do
return __NEW(G.Matrix4):fromArray(self.elements)
end
end
G.Matrix4.copy = function(self, m)
local te = self.elements
local me = m.elements
__SET(te, 0, me[0])
__SET(te, 1, me[1])
__SET(te, 2, me[2])
__SET(te, 3, me[3])
__SET(te, 4, me[4])
__SET(te, 5, me[5])
__SET(te, 6, me[6])
__SET(te, 7, me[7])
__SET(te, 8, me[8])
__SET(te, 9, me[9])
__SET(te, 10, me[10])
__SET(te, 11, me[11])
__SET(te, 12, me[12])
__SET(te, 13, me[13])
__SET(te, 14, me[14])
__SET(te, 15, me[15])
do
return self
end
end
G.Matrix4.lookAt = function(self, eye2, target, up)
local te = self.elements
G._z:subVectors(eye2, target)
if ((G._z:lengthSq() == 0)) then
G._z.z = 1
end
G._z:normalize()
G._x:crossVectors(up, G._z)
if ((G._x:lengthSq() == 0)) then
if ((math.abs(up.z) == 1)) then
G._z.x += 0.0001
else
G._z.z += 0.0001
end
G._z:normalize()
G._x:crossVectors(up, G._z)
end
G._x:normalize()
G._y:crossVectors(G._z, G._x)
__SET(te, 0, G._x.x)
__SET(te, 4, G._y.x)
__SET(te, 8, G._z.x)
__SET(te, 1, G._x.y)
__SET(te, 5, G._y.y)
__SET(te, 9, G._z.y)
__SET(te, 2, G._x.z)
__SET(te, 6, G._y.z)
__SET(te, 10, G._z.z)
do
return self
end
end
G.Matrix4.premultiply = function(self, m)
do
return self:multiplyMatrices(m, self)
end
end
G.Matrix4.multiplyMatrices = function(self, a, b)
local ae = a.elements
local be = b.elements
local te = self.elements
local a11 = ae[0]
local a12 = ae[4]
local a13 = ae[8]
local a14 = ae[12]
local a21 = ae[1]
local a22 = ae[5]
local a23 = ae[9]
local a24 = ae[13]
local a31 = ae[2]
local a32 = ae[6]
local a33 = ae[10]
local a34 = ae[14]
local a41 = ae[3]
local a42 = ae[7]
local a43 = ae[11]
local a44 = ae[15]
local b11 = be[0]
local b12 = be[4]
local b13 = be[8]
local b14 = be[12]
local b21 = be[1]
local b22 = be[5]
local b23 = be[9]
local b24 = be[13]
local b31 = be[2]
local b32 = be[6]
local b33 = be[10]
local b34 = be[14]
local b41 = be[3]
local b42 = be[7]
local b43 = be[11]
local b44 = be[15]
__SET(te, 0, ((((a11 * b11) + (a12 * b21)) + (a13 * b31)) + (a14 * b41)))
__SET(te, 4, ((((a11 * b12) + (a12 * b22)) + (a13 * b32)) + (a14 * b42)))
__SET(te, 8, ((((a11 * b13) + (a12 * b23)) + (a13 * b33)) + (a14 * b43)))
__SET(te, 12, ((((a11 * b14) + (a12 * b24)) + (a13 * b34)) + (a14 * b44)))
__SET(te, 1, ((((a21 * b11) + (a22 * b21)) + (a23 * b31)) + (a24 * b41)))
__SET(te, 5, ((((a21 * b12) + (a22 * b22)) + (a23 * b32)) + (a24 * b42)))
__SET(te, 9, ((((a21 * b13) + (a22 * b23)) + (a23 * b33)) + (a24 * b43)))
__SET(te, 13, ((((a21 * b14) + (a22 * b24)) + (a23 * b34)) + (a24 * b44)))
__SET(te, 2, ((((a31 * b11) + (a32 * b21)) + (a33 * b31)) + (a34 * b41)))
__SET(te, 6, ((((a31 * b12) + (a32 * b22)) + (a33 * b32)) + (a34 * b42)))
__SET(te, 10, ((((a31 * b13) + (a32 * b23)) + (a33 * b33)) + (a34 * b43)))
__SET(te, 14, ((((a31 * b14) + (a32 * b24)) + (a33 * b34)) + (a34 * b44)))
__SET(te, 3, ((((a41 * b11) + (a42 * b21)) + (a43 * b31)) + (a44 * b41)))
__SET(te, 7, ((((a41 * b12) + (a42 * b22)) + (a43 * b32)) + (a44 * b42)))
__SET(te, 11, ((((a41 * b13) + (a42 * b23)) + (a43 * b33)) + (a44 * b43)))
__SET(te, 15, ((((a41 * b14) + (a42 * b24)) + (a43 * b34)) + (a44 * b44)))
do
return self
end
end
G.Matrix4.multiplyScalar = function(self, s)
local te = self.elements
te[0] *= s
te[4] *= s
te[8] *= s
te[12] *= s
te[1] *= s
te[5] *= s
te[9] *= s
te[13] *= s
te[2] *= s
te[6] *= s
te[10] *= s
te[14] *= s
te[3] *= s
te[7] *= s
te[11] *= s
te[15] *= s
do
return self
end
end
G.Matrix4.scale = function(self, v)
local te = self.elements
local x = v.x
local y = v.y
local z = v.z
te[0] *= x
te[4] *= y
te[8] *= z
te[1] *= x
te[5] *= y
te[9] *= z
te[2] *= x
te[6] *= y
te[10] *= z
te[3] *= x
te[7] *= y
te[11] *= z
do
return self
end
end
G.Matrix4.getMaxScaleOnAxis = function(self)
local te = self.elements
local scaleXSq = (((te[0] * te[0]) + (te[1] * te[1])) + (te[2] * te[2]))
local scaleYSq = (((te[4] * te[4]) + (te[5] * te[5])) + (te[6] * te[6]))
local scaleZSq = (((te[8] * te[8]) + (te[9] * te[9])) + (te[10] * te[10]))
do
return math.sqrt(math.max(scaleXSq, scaleYSq, scaleZSq))
end
end
G.Matrix4.makeScale = function(self, x, y, z)
self:set(x, 0, 0, 0, 0, y, 0, 0, 0, 0, z, 0, 0, 0, 0, 1)
do
return self
end
end
G.Matrix4.fromArray = function(self, array, offset)
if offset == nil then
offset = 0
end
for i = 0, 15 do
__SET(self.elements, i, array[(i + offset)])
end
do
return self
end
end
G.Quaternion.__ctor = function(self, x, y, z, w)
if x == nil then
x = 0
end
if y == nil then
y = 0
end
if z == nil then
z = 0
end
if w == nil then
w = 1
end
self.isQuaternion = true
self._x = x
self._y = y
self._z = z
self._w = w
end
__ACC(G.Quaternion, "x", 1, function(self)
do
return self._x
end
end)
__ACC(G.Quaternion, "x", 2, function(self, value)
self._x = value
self:_onChangeCallback()
end)
__ACC(G.Quaternion, "y", 1, function(self)
do
return self._y
end
end)
__ACC(G.Quaternion, "y", 2, function(self, value)
self._y = value
self:_onChangeCallback()
end)
__ACC(G.Quaternion, "z", 1, function(self)
do
return self._z
end
end)
__ACC(G.Quaternion, "z", 2, function(self, value)
self._z = value
self:_onChangeCallback()
end)
__ACC(G.Quaternion, "w", 1, function(self)
do
return self._w
end
end)
__ACC(G.Quaternion, "w", 2, function(self, value)
self._w = value
self:_onChangeCallback()
end)
G.Quaternion.set = function(self, x, y, z, w)
self._x = x
self._y = y
self._z = z
self._w = w
self:_onChangeCallback()
do
return self
end
end
G.Quaternion.clone = function(self)
do
return __NEW(__CTOR(self), self._x, self._y, self._z, self._w)
end
end
G.Quaternion.copy = function(self, quaternion)
self._x = quaternion.x
self._y = quaternion.y
self._z = quaternion.z
self._w = quaternion.w
self:_onChangeCallback()
do
return self
end
end
G.Quaternion.setFromAxisAngle = function(self, axis, angle)
local halfAngle = (angle / 2)
local s = math.sin(halfAngle)
self._x = (axis.x * s)
self._y = (axis.y * s)
self._z = (axis.z * s)
self._w = math.cos(halfAngle)
self:_onChangeCallback()
do
return self
end
end
G.Quaternion.dot = function(self, v)
do
return ((((self._x * v._x) + (self._y * v._y)) + (self._z * v._z)) + (self._w * v._w))
end
end
G.Quaternion.lengthSq = function(self)
do
return ((((self._x * self._x) + (self._y * self._y)) + (self._z * self._z)) + (self._w * self._w))
end
end
G.Quaternion.length = function(self)
do
return math.sqrt(((((self._x * self._x) + (self._y * self._y)) + (self._z * self._z)) + (self._w * self._w)))
end
end
G.Quaternion.normalize = function(self)
local l = self:length()
if ((l == 0)) then
self._x = 0
self._y = 0
self._z = 0
self._w = 1
else
l = (1 / l)
self._x = (self._x * l)
self._y = (self._y * l)
self._z = (self._z * l)
self._w = (self._w * l)
end
self:_onChangeCallback()
do
return self
end
end
G.Quaternion.premultiply = function(self, q)
do
return self:multiplyQuaternions(q, self)
end
end
G.Quaternion.multiplyQuaternions = function(self, a, b)
local qax = a._x
local qay = a._y
local qaz = a._z
local qaw = a._w
local qbx = b._x
local qby = b._y
local qbz = b._z
local qbw = b._w
self._x = ((((qax * qbw) + (qaw * qbx)) + (qay * qbz)) - (qaz * qby))
self._y = ((((qay * qbw) + (qaw * qby)) + (qaz * qbx)) - (qax * qbz))
self._z = ((((qaz * qbw) + (qaw * qbz)) + (qax * qby)) - (qay * qbx))
self._w = ((((qaw * qbw) - (qax * qbx)) - (qay * qby)) - (qaz * qbz))
self:_onChangeCallback()
do
return self
end
end
G.Quaternion.fromArray = function(self, array, offset)
if offset == nil then
offset = 0
end
self._x = array[offset]
self._y = array[(offset + 1)]
self._z = array[(offset + 2)]
self._w = array[(offset + 3)]
self:_onChangeCallback()
do
return self
end
end
G.Quaternion.fromBufferAttribute = function(self, attribute, index)
self._x = attribute:getX(index)
self._y = attribute:getY(index)
self._z = attribute:getZ(index)
self._w = attribute:getW(index)
self:_onChangeCallback()
do
return self
end
end
G.Quaternion._onChangeCallback = function(self)

end
G.Euler.__ctor = function(self, x, y, z, order)
if x == nil then
x = 0
end
if y == nil then
y = 0
end
if z == nil then
z = 0
end
if order == nil then
order = G.Euler.DEFAULT_ORDER
end
self.isEuler = true
self._x = x
self._y = y
self._z = z
self._order = order
end
__ACC(G.Euler, "x", 1, function(self)
do
return self._x
end
end)
__ACC(G.Euler, "x", 2, function(self, value)
self._x = value
self:_onChangeCallback()
end)
__ACC(G.Euler, "y", 1, function(self)
do
return self._y
end
end)
__ACC(G.Euler, "y", 2, function(self, value)
self._y = value
self:_onChangeCallback()
end)
__ACC(G.Euler, "z", 1, function(self)
do
return self._z
end
end)
__ACC(G.Euler, "z", 2, function(self, value)
self._z = value
self:_onChangeCallback()
end)
G.Euler.set = function(self, x, y, z, order)
if order == nil then
order = self._order
end
self._x = x
self._y = y
self._z = z
self._order = order
self:_onChangeCallback()
do
return self
end
end
G.Euler.clone = function(self)
do
return __NEW(__CTOR(self), self._x, self._y, self._z, self._order)
end
end
G.Euler.copy = function(self, euler)
self._x = euler._x
self._y = euler._y
self._z = euler._z
self._order = euler._order
self:_onChangeCallback()
do
return self
end
end
G.Euler.fromArray = function(self, array)
self._x = array[0]
self._y = array[1]
self._z = array[2]
do
local _2 = array[3]
local _1 = 0
if ((_2 ~= nil)) then
self._order = array[3]
end
end
self:_onChangeCallback()
do
return self
end
end
G.Euler._onChangeCallback = function(self)

end
G.InstancedMesh.__ctor = function(self, geometry, material, count)
G.Mesh.__ctor(self, geometry, material)
self.isInstancedMesh = true
self.instanceMatrix = __NEW(G.InstancedBufferAttribute, __NEW(W.Float32Array, (count * 16)), 16)
self.instanceColor = nil
self.morphTexture = nil
self.count = count
self.boundingBox = nil
self.boundingSphere = nil
for i = 0, math.ceil(count) - 1 do
self:setMatrixAt(i, G._identity)
end
end
G.InstancedMesh.computeBoundingBox = function(self)
local geometry = self.geometry
local count = self.count
if ((self.boundingBox == nil)) then
self.boundingBox = __NEW(G.Box3)
end
if ((geometry.boundingBox == nil)) then
geometry:computeBoundingBox()
end
self.boundingBox:makeEmpty()
for i = 0, math.ceil(count) - 1 do
self:getMatrixAt(i, G._instanceLocalMatrix)
G._box3:copy(geometry.boundingBox):applyMatrix4(G._instanceLocalMatrix)
self.boundingBox:union(G._box3)
end
end
G.InstancedMesh.computeBoundingSphere = function(self)
local geometry = self.geometry
local count = self.count
if ((self.boundingSphere == nil)) then
self.boundingSphere = __NEW(G.Sphere)
end
if ((geometry.boundingSphere == nil)) then
geometry:computeBoundingSphere()
end
self.boundingSphere:makeEmpty()
for i = 0, math.ceil(count) - 1 do
self:getMatrixAt(i, G._instanceLocalMatrix)
G._sphere_S4:copy(geometry.boundingSphere):applyMatrix4(G._instanceLocalMatrix)
self.boundingSphere:union(G._sphere_S4)
end
end
G.InstancedMesh.copy = function(self, source, recursive)
G.Mesh.copy(self, source, recursive)
self.instanceMatrix:copy(source.instanceMatrix)
if ((source.morphTexture ~= nil)) then
self.morphTexture = source.morphTexture:clone()
end
if ((source.instanceColor ~= nil)) then
self.instanceColor = source.instanceColor:clone()
end
self.count = source.count
if ((source.boundingBox ~= nil)) then
self.boundingBox = source.boundingBox:clone()
end
if ((source.boundingSphere ~= nil)) then
self.boundingSphere = source.boundingSphere:clone()
end
do
return self
end
end
G.InstancedMesh.getMatrixAt = function(self, index, matrix)
matrix:fromArray(self.instanceMatrix.array, (index * 16))
end
G.InstancedMesh.setMatrixAt = function(self, index, matrix)
matrix:toArray(self.instanceMatrix.array, (index * 16))
end
G.InstancedMesh.updateMorphTargets = function(self)

end
G.InstancedBufferAttribute.__ctor = function(self, array, itemSize, normalized, meshPerAttribute)
if meshPerAttribute == nil then
meshPerAttribute = 1
end
G.BufferAttribute.__ctor(self, array, itemSize, normalized)
self.isInstancedBufferAttribute = true
self.meshPerAttribute = meshPerAttribute
end
G.InstancedBufferAttribute.copy = function(self, source)
G.BufferAttribute.copy(self, source)
self.meshPerAttribute = source.meshPerAttribute
do
return self
end
end
G.MeshBasicMaterial.__ctor = function(self, parameters)
G.Material.__ctor(self)
self.isMeshBasicMaterial = true
self.type = "MeshBasicMaterial"
self.color = __NEW(G.Color, 16777215)
self.map = nil
self.lightMap = nil
self.lightMapIntensity = 1
self.aoMap = nil
self.aoMapIntensity = 1
self.specularMap = nil
self.alphaMap = nil
self.envMap = nil
self.envMapRotation = __NEW(G.Euler)
self.combine = G.MultiplyOperation
self.reflectivity = 1
self.refractionRatio = 0.98
self.wireframe = false
self.wireframeLinewidth = 1
self.wireframeLinecap = "round"
self.wireframeLinejoin = "round"
self.fog = true
self:setValues(parameters)
end
G.MeshBasicMaterial.copy = function(self, source)
G.Material.copy(self, source)
self.color:copy(source.color)
self.map = source.map
self.lightMap = source.lightMap
self.lightMapIntensity = source.lightMapIntensity
self.aoMap = source.aoMap
self.aoMapIntensity = source.aoMapIntensity
self.specularMap = source.specularMap
self.alphaMap = source.alphaMap
self.envMap = source.envMap
self.envMapRotation:copy(source.envMapRotation)
self.combine = source.combine
self.reflectivity = source.reflectivity
self.refractionRatio = source.refractionRatio
self.wireframe = source.wireframe
self.wireframeLinewidth = source.wireframeLinewidth
self.wireframeLinecap = source.wireframeLinecap
self.wireframeLinejoin = source.wireframeLinejoin
self.fog = source.fog
do
return self
end
end
G.PlaneGeometry.__ctor = function(self, width, height, widthSegments, heightSegments)
if width == nil then
width = 1
end
if height == nil then
height = 1
end
if widthSegments == nil then
widthSegments = 1
end
if heightSegments == nil then
heightSegments = 1
end
G.BufferGeometry.__ctor(self)
self.type = "PlaneGeometry"
self.parameters = {width = width, height = height, widthSegments = widthSegments, heightSegments = heightSegments}
local width_half = (width / 2)
local height_half = (height / 2)
local gridX = math.floor(widthSegments)
local gridY = math.floor(heightSegments)
local gridX1 = (gridX + 1)
local gridY1 = (gridY + 1)
local segment_width = (width / gridX)
local segment_height = (height / gridY)
local indices = __A({}, 0)
local vertices = __A({}, 0)
local normals = __A({}, 0)
local uvs = __A({}, 0)
do
for iy = 0, math.ceil(gridY1) - 1 do
local y = ((iy * segment_height) - height_half)
do
for ix = 0, math.ceil(gridX1) - 1 do
local x = ((ix * segment_width) - width_half)
vertices:push(x, (-y), 0)
normals:push(0, 0, 1)
uvs:push((ix / gridX))
uvs:push((1 - (iy / gridY)))
end
end
end
end
do
for iy = 0, math.ceil(gridY) - 1 do
do
for ix = 0, math.ceil(gridX) - 1 do
local a = (ix + (gridX1 * iy))
local b = (ix + (gridX1 * (iy + 1)))
local c_ = ((ix + 1) + (gridX1 * (iy + 1)))
local d = ((ix + 1) + (gridX1 * iy))
indices:push(a, b, d)
indices:push(b, c_, d)
end
end
end
end
self:setIndex(indices)
self:setAttribute("position", __NEW(G.Float32BufferAttribute, vertices, 3))
self:setAttribute("normal", __NEW(G.Float32BufferAttribute, normals, 3))
self:setAttribute("uv", __NEW(G.Float32BufferAttribute, uvs, 2))
end
G.PlaneGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.parameters = W.Object:assign({}, source.parameters)
do
return self
end
end
G.Float32BufferAttribute.__ctor = function(self, array, itemSize, normalized)
G.BufferAttribute.__ctor(self, __NEW(W.Float32Array, array), itemSize, normalized)
end
G.Uint16BufferAttribute.__ctor = function(self, array, itemSize, normalized)
G.BufferAttribute.__ctor(self, __NEW(W.Uint16Array, array), itemSize, normalized)
end
G.Matrix3.__ctor = function(self, n11, n12, n13, n21, n22, n23, n31, n32, n33)
G.Matrix3.prototype.isMatrix3 = true
self.elements = __A({[0]=1, 0, 0, 0, 1, 0, 0, 0, 1}, 9)
do
local _1 = 0
if ((n11 ~= nil)) then
self:set(n11, n12, n13, n21, n22, n23, n31, n32, n33)
end
end
end
G.Matrix3.set = function(self, n11, n12, n13, n21, n22, n23, n31, n32, n33)
local te = self.elements
__SET(te, 0, n11)
__SET(te, 1, n21)
__SET(te, 2, n31)
__SET(te, 3, n12)
__SET(te, 4, n22)
__SET(te, 5, n32)
__SET(te, 6, n13)
__SET(te, 7, n23)
__SET(te, 8, n33)
do
return self
end
end
G.Matrix3.copy = function(self, m)
local te = self.elements
local me = m.elements
__SET(te, 0, me[0])
__SET(te, 1, me[1])
__SET(te, 2, me[2])
__SET(te, 3, me[3])
__SET(te, 4, me[4])
__SET(te, 5, me[5])
__SET(te, 6, me[6])
__SET(te, 7, me[7])
__SET(te, 8, me[8])
do
return self
end
end
G.Matrix3.premultiply = function(self, m)
do
return self:multiplyMatrices(m, self)
end
end
G.Matrix3.multiplyMatrices = function(self, a, b)
local ae = a.elements
local be = b.elements
local te = self.elements
local a11 = ae[0]
local a12 = ae[3]
local a13 = ae[6]
local a21 = ae[1]
local a22 = ae[4]
local a23 = ae[7]
local a31 = ae[2]
local a32 = ae[5]
local a33 = ae[8]
local b11 = be[0]
local b12 = be[3]
local b13 = be[6]
local b21 = be[1]
local b22 = be[4]
local b23 = be[7]
local b31 = be[2]
local b32 = be[5]
local b33 = be[8]
__SET(te, 0, (((a11 * b11) + (a12 * b21)) + (a13 * b31)))
__SET(te, 3, (((a11 * b12) + (a12 * b22)) + (a13 * b32)))
__SET(te, 6, (((a11 * b13) + (a12 * b23)) + (a13 * b33)))
__SET(te, 1, (((a21 * b11) + (a22 * b21)) + (a23 * b31)))
__SET(te, 4, (((a21 * b12) + (a22 * b22)) + (a23 * b32)))
__SET(te, 7, (((a21 * b13) + (a22 * b23)) + (a23 * b33)))
__SET(te, 2, (((a31 * b11) + (a32 * b21)) + (a33 * b31)))
__SET(te, 5, (((a31 * b12) + (a32 * b22)) + (a33 * b32)))
__SET(te, 8, (((a31 * b13) + (a32 * b23)) + (a33 * b33)))
do
return self
end
end
G.Matrix3.multiplyScalar = function(self, s)
local te = self.elements
te[0] *= s
te[3] *= s
te[6] *= s
te[1] *= s
te[4] *= s
te[7] *= s
te[2] *= s
te[5] *= s
te[8] *= s
do
return self
end
end
G.Matrix3.getNormalMatrix = function(self, matrix4)
do
return self:setFromMatrix4(matrix4):invert():transpose()
end
end
G.Matrix3.scale = function(self, sx2, sy2)
self:premultiply(G._m3:makeScale(sx2, sy2))
do
return self
end
end
G.Matrix3.translate = function(self, tx, ty)
self:premultiply(G._m3:makeTranslation(tx, ty))
do
return self
end
end
G.Matrix3.makeTranslation = function(self, x, y)
if __T(__PROP(x, "isVector2")) then
self:set(1, 0, x.x, 0, 1, x.y, 0, 0, 1)
else
self:set(1, 0, x, 0, 1, y, 0, 0, 1)
end
do
return self
end
end
G.Matrix3.makeScale = function(self, x, y)
self:set(x, 0, 0, 0, y, 0, 0, 0, 1)
do
return self
end
end
G.Matrix3.fromArray = function(self, array, offset)
if offset == nil then
offset = 0
end
for i = 0, 8 do
__SET(self.elements, i, array[(i + offset)])
end
do
return self
end
end
G.Matrix3.toArray = function(self, array, offset)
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
return array
end
end
G.Matrix3.clone = function(self)
do
return __NEW(__CTOR(self)):fromArray(self.elements)
end
end
G.CanvasTexture.__ctor = function(self, canvas2, mapping, wrapS, wrapT, magFilter, minFilter, format, type_, anisotropy)
G.Texture.__ctor(self, canvas2, mapping, wrapS, wrapT, magFilter, minFilter, format, type_, anisotropy)
self.isCanvasTexture = true
self.needsUpdate = true
end
G.Vector2.__ctor = function(self, x, y)
if x == nil then
x = 0
end
if y == nil then
y = 0
end
G.Vector2.prototype.isVector2 = true
self.x = x
self.y = y
end
__ACC(G.Vector2, "width", 1, function(self)
do
return self.x
end
end)
__ACC(G.Vector2, "width", 2, function(self, value)
self.x = value
end)
__ACC(G.Vector2, "height", 1, function(self)
do
return self.y
end
end)
__ACC(G.Vector2, "height", 2, function(self, value)
self.y = value
end)
G.Vector2.set = function(self, x, y)
self.x = x
self.y = y
do
return self
end
end
G.Vector2.setScalar = function(self, scalar)
self.x = scalar
self.y = scalar
do
return self
end
end
G.Vector2.setY = function(self, y)
self.y = y
do
return self
end
end
G.Vector2.clone = function(self)
do
return __NEW(__CTOR(self), self.x, self.y)
end
end
G.Vector2.copy = function(self, v)
self.x = v.x
self.y = v.y
do
return self
end
end
G.Vector2.add = function(self, v)
self.x += v.x
self.y += v.y
do
return self
end
end
G.Vector2.addVectors = function(self, a, b)
self.x = (a.x + b.x)
self.y = (a.y + b.y)
do
return self
end
end
G.Vector2.addScaledVector = function(self, v, s)
self.x += (v.x * s)
self.y += (v.y * s)
do
return self
end
end
G.Vector2.sub = function(self, v)
self.x -= v.x
self.y -= v.y
do
return self
end
end
G.Vector2.subVectors = function(self, a, b)
self.x = (a.x - b.x)
self.y = (a.y - b.y)
do
return self
end
end
G.Vector2.multiplyScalar = function(self, scalar)
self.x *= scalar
self.y *= scalar
do
return self
end
end
G.Vector2.divideScalar = function(self, scalar)
do
return self:multiplyScalar((1 / scalar))
end
end
G.Vector2.min = function(self, v)
self.x = math.min(self.x, v.x)
self.y = math.min(self.y, v.y)
do
return self
end
end
G.Vector2.max = function(self, v)
self.x = math.max(self.x, v.x)
self.y = math.max(self.y, v.y)
do
return self
end
end
G.Vector2.negate = function(self)
self.x = (-self.x)
self.y = (-self.y)
do
return self
end
end
G.Vector2.dot = function(self, v)
do
return ((self.x * v.x) + (self.y * v.y))
end
end
G.Vector2.lengthSq = function(self)
do
return ((self.x * self.x) + (self.y * self.y))
end
end
G.Vector2.length = function(self)
do
return math.sqrt(((self.x * self.x) + (self.y * self.y)))
end
end
G.Vector2.normalize = function(self)
do
local _1 = self:length()
return self:divideScalar((if __T(_1) then _1 else 1))
end
end
G.Vector2.distanceTo = function(self, v)
do
return math.sqrt(self:distanceToSquared(v))
end
end
G.Vector2.distanceToSquared = function(self, v)
local dx = (self.x - v.x)
local dy = (self.y - v.y)
do
return ((dx * dx) + (dy * dy))
end
end
G.Vector2.lerp = function(self, v, alpha)
self.x += ((v.x - self.x) * alpha)
self.y += ((v.y - self.y) * alpha)
do
return self
end
end
G.Vector2.fromArray = function(self, array, offset)
if offset == nil then
offset = 0
end
self.x = array[offset]
self.y = array[(offset + 1)]
do
return self
end
end
G.Vector2.toArray = function(self, array, offset)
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
return array
end
end
G.Vector2.fromBufferAttribute = function(self, attribute, index)
self.x = attribute:getX(index)
self.y = attribute:getY(index)
do
return self
end
end
G.Mesh.__ctor = function(self, geometry, material)
if geometry == nil then
geometry = __NEW(G.BufferGeometry)
end
if material == nil then
material = __NEW(G.MeshBasicMaterial)
end
G.Object3D.__ctor(self)
self.isMesh = true
self.type = "Mesh"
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
self.count = 1
self:updateMorphTargets()
end
G.Mesh.copy = function(self, source, recursive)
G.Object3D.copy(self, source, recursive)
do
local _2 = source.morphTargetInfluences
local _1 = 0
if ((_2 ~= nil)) then
self.morphTargetInfluences = __CM(source.morphTargetInfluences, "slice")
end
end
do
local _4 = source.morphTargetDictionary
local _3 = 0
if ((_4 ~= nil)) then
self.morphTargetDictionary = W.Object:assign({}, source.morphTargetDictionary)
end
end
self.material = (if __T(W.Array:isArray(source.material)) then __CM(source.material, "slice") else source.material)
self.geometry = source.geometry
do
return self
end
end
G.Mesh.updateMorphTargets = function(self)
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
G.Group.__ctor = function(self)
G.Object3D.__ctor(self)
self.isGroup = true
self.type = "Group"
end
G.SkinnedMesh.__ctor = function(self, geometry, material)
G.Mesh.__ctor(self, geometry, material)
self.isSkinnedMesh = true
self.type = "SkinnedMesh"
self.bindMode = G.AttachedBindMode
self.bindMatrix = __NEW(G.Matrix4)
self.bindMatrixInverse = __NEW(G.Matrix4)
self.boundingBox = nil
self.boundingSphere = nil
end
G.SkinnedMesh.computeBoundingBox = function(self)
local geometry = self.geometry
if ((self.boundingBox == nil)) then
self.boundingBox = __NEW(G.Box3)
end
self.boundingBox:makeEmpty()
local positionAttribute = geometry:getAttribute("position")
for i = 0, math.ceil(positionAttribute.count) - 1 do
self:getVertexPosition(i, G._vertex)
self.boundingBox:expandByPoint(G._vertex)
end
end
G.SkinnedMesh.computeBoundingSphere = function(self)
local geometry = self.geometry
if ((self.boundingSphere == nil)) then
self.boundingSphere = __NEW(G.Sphere)
end
self.boundingSphere:makeEmpty()
local positionAttribute = geometry:getAttribute("position")
for i = 0, math.ceil(positionAttribute.count) - 1 do
self:getVertexPosition(i, G._vertex)
self.boundingSphere:expandByPoint(G._vertex)
end
end
G.SkinnedMesh.copy = function(self, source, recursive)
G.Mesh.copy(self, source, recursive)
self.bindMode = source.bindMode
self.bindMatrix:copy(source.bindMatrix)
self.bindMatrixInverse:copy(source.bindMatrixInverse)
self.skeleton = source.skeleton
if ((source.boundingBox ~= nil)) then
self.boundingBox = source.boundingBox:clone()
end
if ((source.boundingSphere ~= nil)) then
self.boundingSphere = source.boundingSphere:clone()
end
do
return self
end
end
G.SkinnedMesh.getVertexPosition = function(self, index, target)
G.Mesh.getVertexPosition(self, index, target)
self:applyBoneTransform(index, target)
do
return target
end
end
G.SkinnedMesh.pose = function(self)
self.skeleton:pose()
end
G.SkinnedMesh.updateMatrixWorld = function(self, force)
G.Mesh.updateMatrixWorld(self, force)
if ((self.bindMode == G.AttachedBindMode)) then
self.bindMatrixInverse:copy(self.matrixWorld):invert()
else
if ((self.bindMode == G.DetachedBindMode)) then
self.bindMatrixInverse:copy(self.bindMatrix):invert()
else
W.console:warn(("THREE.SkinnedMesh: Unrecognized bindMode: " .. __S(self.bindMode)))
end
end
end
G.SkinnedMesh.applyBoneTransform = function(self, index, target)
local skeleton = self.skeleton
local geometry = self.geometry
G._skinIndex:fromBufferAttribute(geometry.attributes.skinIndex, index)
G._skinWeight:fromBufferAttribute(geometry.attributes.skinWeight, index)
G._basePosition:copy(target):applyMatrix4(self.bindMatrix)
target:set(0, 0, 0)
do
for i = 0, 3 do
local weight = G._skinWeight:getComponent(i)
do
if ((weight ~= 0)) then
local boneIndex = G._skinIndex:getComponent(i)
G._matrix4:multiplyMatrices(skeleton.bones[boneIndex].matrixWorld, skeleton.boneInverses[boneIndex])
target:addScaledVector(G._vector3:copy(G._basePosition):applyMatrix4(G._matrix4), weight)
end
end
end
end
do
return target:applyMatrix4(self.bindMatrixInverse)
end
end
G.Skeleton.__ctor = function(self, bones, boneInverses)
if bones == nil then
bones = __A({}, 0)
end
if boneInverses == nil then
boneInverses = __A({}, 0)
end
self.uuid = G.generateUUID(nil)
self.bones = __CM(bones, "slice", 0)
self.boneInverses = boneInverses
self.boneMatrices = nil
self.boneTexture = nil
self:init()
end
G.Skeleton.init = function(self)
local bones = self.bones
local boneInverses = self.boneInverses
self.boneMatrices = __NEW(W.Float32Array, (__L(bones) * 16))
do
if ((__L(boneInverses) == 0)) then
self:calculateInverses()
else
do
if ((__L(bones) ~= __L(boneInverses))) then
W.console:warn("THREE.Skeleton: Number of inverse bone matrices does not match amount of bones.")
self.boneInverses = __A({}, 0)
do
local i = 0
local il = __L(self.bones)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
self.boneInverses:push(__NEW(G.Matrix4))
end
end
end
end
end
end
end
G.Skeleton.calculateInverses = function(self)
self.boneInverses.n = 0
do
local i = 0
local il = __L(self.bones)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
local inverse = __NEW(G.Matrix4)
if __T(self.bones[i]) then
inverse:copy(self.bones[i].matrixWorld):invert()
end
self.boneInverses:push(inverse)
end
end
end
G.Skeleton.pose = function(self)
do
local i = 0
local il = __L(self.bones)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
local bone = self.bones[i]
if __T(bone) then
bone.matrixWorld:copy(self.boneInverses[i]):invert()
end
end
end
do
local i = 0
local il = __L(self.bones)
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i < il)) then break end
local bone = self.bones[i]
if __T(bone) then
if (__T(bone.parent) and __T(__PROP(bone.parent, "isBone"))) then
bone.matrix:copy(bone.parent.matrixWorld):invert()
bone.matrix:multiply(bone.matrixWorld)
else
bone.matrix:copy(bone.matrixWorld)
end
bone.matrix:decompose(bone.position, bone.quaternion, bone.scale)
end
end
end
end
G.Skeleton.update = function(self)
local bones = self.bones
local boneInverses = self.boneInverses
local boneMatrices = self.boneMatrices
local boneTexture = self.boneTexture
do
local i = 0
local il = __L(bones)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
local matrix = (if __T(bones[i]) then bones[i].matrixWorld else G._identityMatrix)
G._offsetMatrix:multiplyMatrices(matrix, boneInverses[i])
G._offsetMatrix:toArray(boneMatrices, (i * 16))
end
end
if ((boneTexture ~= nil)) then
boneTexture.needsUpdate = true
end
end
G.Skeleton.clone = function(self)
do
return __NEW(G.Skeleton, self.bones, self.boneInverses)
end
end
G.DataTexture.__ctor = function(self, data, width, height, format, type_, mapping, wrapS, wrapT, magFilter, minFilter, anisotropy, colorSpace)
if data == nil then
data = nil
end
if width == nil then
width = 1
end
if height == nil then
height = 1
end
if magFilter == nil then
magFilter = G.NearestFilter
end
if minFilter == nil then
minFilter = G.NearestFilter
end
G.Texture.__ctor(self, nil, mapping, wrapS, wrapT, magFilter, minFilter, format, type_, anisotropy, colorSpace)
self.isDataTexture = true
self.image = {data = data, width = width, height = height}
self.generateMipmaps = false
self.flipY = false
self.unpackAlignment = 1
end
G.MeshToonMaterial.__ctor = function(self, parameters)
G.Material.__ctor(self)
self.isMeshToonMaterial = true
self.defines = {TOON = ""}
self.type = "MeshToonMaterial"
self.color = __NEW(G.Color, 16777215)
self.map = nil
self.gradientMap = nil
self.lightMap = nil
self.lightMapIntensity = 1
self.aoMap = nil
self.aoMapIntensity = 1
self.emissive = __NEW(G.Color, 0)
self.emissiveIntensity = 1
self.emissiveMap = nil
self.bumpMap = nil
self.bumpScale = 1
self.normalMap = nil
self.normalMapType = G.TangentSpaceNormalMap
self.normalScale = __NEW(G.Vector2, 1, 1)
self.displacementMap = nil
self.displacementScale = 1
self.displacementBias = 0
self.alphaMap = nil
self.wireframe = false
self.wireframeLinewidth = 1
self.wireframeLinecap = "round"
self.wireframeLinejoin = "round"
self.fog = true
self:setValues(parameters)
end
G.MeshToonMaterial.copy = function(self, source)
G.Material.copy(self, source)
self.color:copy(source.color)
self.map = source.map
self.gradientMap = source.gradientMap
self.lightMap = source.lightMap
self.lightMapIntensity = source.lightMapIntensity
self.aoMap = source.aoMap
self.aoMapIntensity = source.aoMapIntensity
self.emissive:copy(source.emissive)
self.emissiveMap = source.emissiveMap
self.emissiveIntensity = source.emissiveIntensity
self.bumpMap = source.bumpMap
self.bumpScale = source.bumpScale
self.normalMap = source.normalMap
self.normalMapType = source.normalMapType
self.normalScale:copy(source.normalScale)
self.displacementMap = source.displacementMap
self.displacementScale = source.displacementScale
self.displacementBias = source.displacementBias
self.alphaMap = source.alphaMap
self.wireframe = source.wireframe
self.wireframeLinewidth = source.wireframeLinewidth
self.wireframeLinecap = source.wireframeLinecap
self.wireframeLinejoin = source.wireframeLinejoin
self.fog = source.fog
do
return self
end
end
G.Texture.__ctor = function(self, image, mapping, wrapS, wrapT, magFilter, minFilter, format, type_, anisotropy, colorSpace)
if image == nil then
image = G.Texture.DEFAULT_IMAGE
end
if mapping == nil then
mapping = G.Texture.DEFAULT_MAPPING
end
if wrapS == nil then
wrapS = G.ClampToEdgeWrapping
end
if wrapT == nil then
wrapT = G.ClampToEdgeWrapping
end
if magFilter == nil then
magFilter = G.LinearFilter
end
if minFilter == nil then
minFilter = G.LinearMipmapLinearFilter
end
if format == nil then
format = G.RGBAFormat
end
if type_ == nil then
type_ = G.UnsignedByteType
end
if anisotropy == nil then
anisotropy = G.Texture.DEFAULT_ANISOTROPY
end
if colorSpace == nil then
colorSpace = G.NoColorSpace
end
G.EventDispatcher.__ctor(self)
self.isTexture = true
do
local _1 = G._textureId
G._textureId = _1 + 1
W.Object:defineProperty(self, "id", {value = _1})
end
self.uuid = G.generateUUID(nil)
self.name = ""
self.source = __NEW(G.Source, image)
self.mipmaps = __A({}, 0)
self.mapping = mapping
self.channel = 0
self.wrapS = wrapS
self.wrapT = wrapT
self.magFilter = magFilter
self.minFilter = minFilter
self.anisotropy = anisotropy
self.format = format
self.internalFormat = nil
self.type = type_
self.offset = __NEW(G.Vector2, 0, 0)
self["repeat"] = __NEW(G.Vector2, 1, 1)
self.center = __NEW(G.Vector2, 0, 0)
self.rotation = 0
self.matrixAutoUpdate = true
self.matrix = __NEW(G.Matrix3)
self.generateMipmaps = true
self.premultiplyAlpha = false
self.flipY = true
self.unpackAlignment = 4
self.colorSpace = colorSpace
self.userData = {}
self.updateRanges = __A({}, 0)
self.version = 0
self.onUpdate = nil
self.renderTarget = nil
self.isRenderTargetTexture = false
self.isArrayTexture = (if ((__T(image) and __T(image.depth)) and ((image.depth > 1))) then true else false)
self.pmremVersion = 0
end
__ACC(G.Texture, "width", 1, function(self)
do
return self.source:getSize(G._tempVec3).x
end
end)
__ACC(G.Texture, "height", 1, function(self)
do
return self.source:getSize(G._tempVec3).y
end
end)
__ACC(G.Texture, "depth", 1, function(self)
do
return self.source:getSize(G._tempVec3).z
end
end)
__ACC(G.Texture, "image", 1, function(self)
do
return self.source.data
end
end)
__ACC(G.Texture, "image", 2, function(self, value)
if value == nil then
value = nil
end
self.source.data = value
end)
G.Texture.updateMatrix = function(self)
self.matrix:setUvTransform(self.offset.x, self.offset.y, self["repeat"].x, self["repeat"].y, self.rotation, self.center.x, self.center.y)
end
G.Texture.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.Texture.copy = function(self, source)
self.name = source.name
self.source = source.source
self.mipmaps = __CM(source.mipmaps, "slice", 0)
self.mapping = source.mapping
self.channel = source.channel
self.wrapS = source.wrapS
self.wrapT = source.wrapT
self.magFilter = source.magFilter
self.minFilter = source.minFilter
self.anisotropy = source.anisotropy
self.format = source.format
self.internalFormat = source.internalFormat
self.type = source.type
self.offset:copy(source.offset)
self["repeat"]:copy(source["repeat"])
self.center:copy(source.center)
self.rotation = source.rotation
self.matrixAutoUpdate = source.matrixAutoUpdate
self.matrix:copy(source.matrix)
self.generateMipmaps = source.generateMipmaps
self.premultiplyAlpha = source.premultiplyAlpha
self.flipY = source.flipY
self.unpackAlignment = source.unpackAlignment
self.colorSpace = source.colorSpace
self.renderTarget = source.renderTarget
self.isRenderTargetTexture = __PROP(source, "isRenderTargetTexture")
self.isArrayTexture = __PROP(source, "isArrayTexture")
self.userData = W.JSON:parse(W.JSON:stringify(source.userData))
self.needsUpdate = true
do
return self
end
end
G.Texture.setValues = function(self, values)
do
for _1, key in __KEYS(values) do
local newValue = values[key]
do
local _2 = 0
if ((newValue == nil)) then
W.console:warn(("THREE.Texture.setValues(): parameter '" .. __S(key) .. "' has value of undefined."))
do continue end
end
end
local currentValue = self[key]
do
local _3 = 0
if ((currentValue == nil)) then
W.console:warn(("THREE.Texture.setValues(): property '" .. __S(key) .. "' does not exist."))
do continue end
end
end
if ((__T(currentValue) and __T(newValue)) and (__T(__PROP(currentValue, "isVector2")) and __T(__PROP(newValue, "isVector2")))) then
currentValue:copy(newValue)
else
if ((__T(currentValue) and __T(newValue)) and (__T(__PROP(currentValue, "isVector3")) and __T(__PROP(newValue, "isVector3")))) then
currentValue:copy(newValue)
else
if ((__T(currentValue) and __T(newValue)) and (__T(__PROP(currentValue, "isMatrix3")) and __T(__PROP(newValue, "isMatrix3")))) then
currentValue:copy(newValue)
else
__SET(self, key, newValue)
end
end
end
end
end
end
__ACC(G.Texture, "needsUpdate", 2, function(self, value)
if ((value == true)) then
self.version += 1
self.source.needsUpdate = true
end
end)
G.MeshDepthMaterial.__ctor = function(self, parameters)
G.Material.__ctor(self)
self.isMeshDepthMaterial = true
self.type = "MeshDepthMaterial"
self.depthPacking = G.BasicDepthPacking
self.map = nil
self.alphaMap = nil
self.displacementMap = nil
self.displacementScale = 1
self.displacementBias = 0
self.wireframe = false
self.wireframeLinewidth = 1
self:setValues(parameters)
end
G.MeshDepthMaterial.copy = function(self, source)
G.Material.copy(self, source)
self.depthPacking = source.depthPacking
self.map = source.map
self.alphaMap = source.alphaMap
self.displacementMap = source.displacementMap
self.displacementScale = source.displacementScale
self.displacementBias = source.displacementBias
self.wireframe = source.wireframe
self.wireframeLinewidth = source.wireframeLinewidth
do
return self
end
end
G.TorusGeometry.__ctor = function(self, radius, tube3, radialSegments, tubularSegments, arc)
if radius == nil then
radius = 1
end
if tube3 == nil then
tube3 = 0.4
end
if radialSegments == nil then
radialSegments = 12
end
if tubularSegments == nil then
tubularSegments = 48
end
if arc == nil then
arc = (math.pi * 2)
end
G.BufferGeometry.__ctor(self)
self.type = "TorusGeometry"
self.parameters = {radius = radius, tube = tube3, radialSegments = radialSegments, tubularSegments = tubularSegments, arc = arc}
radialSegments = math.floor(radialSegments)
tubularSegments = math.floor(tubularSegments)
local indices = __A({}, 0)
local vertices = __A({}, 0)
local normals = __A({}, 0)
local uvs = __A({}, 0)
local center = __NEW(G.Vector3)
local vertex2 = __NEW(G.Vector3)
local normal = __NEW(G.Vector3)
do
local j = 0
local _1 = false
while true do
if _1 then
j += 1
end
_1 = true
if not ((j <= radialSegments)) then break end
do
local i = 0
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i <= tubularSegments)) then break end
local u = ((i / tubularSegments) * arc)
local v = (((j / radialSegments) * math.pi) * 2)
vertex2.x = ((radius + (tube3 * math.cos(v))) * math.cos(u))
vertex2.y = ((radius + (tube3 * math.cos(v))) * math.sin(u))
vertex2.z = (tube3 * math.sin(v))
vertices:push(vertex2.x, vertex2.y, vertex2.z)
center.x = (radius * math.cos(u))
center.y = (radius * math.sin(u))
normal:subVectors(vertex2, center):normalize()
normals:push(normal.x, normal.y, normal.z)
uvs:push((i / tubularSegments))
uvs:push((j / radialSegments))
end
end
end
end
do
local j = 1
local _3 = false
while true do
if _3 then
j += 1
end
_3 = true
if not ((j <= radialSegments)) then break end
do
local i = 1
local _4 = false
while true do
if _4 then
i += 1
end
_4 = true
if not ((i <= tubularSegments)) then break end
local a = ((((tubularSegments + 1) * j) + i) - 1)
local b = ((((tubularSegments + 1) * (j - 1)) + i) - 1)
local c_ = (((tubularSegments + 1) * (j - 1)) + i)
local d = (((tubularSegments + 1) * j) + i)
indices:push(a, b, d)
indices:push(b, c_, d)
end
end
end
end
self:setIndex(indices)
self:setAttribute("position", __NEW(G.Float32BufferAttribute, vertices, 3))
self:setAttribute("normal", __NEW(G.Float32BufferAttribute, normals, 3))
self:setAttribute("uv", __NEW(G.Float32BufferAttribute, uvs, 2))
end
G.TorusGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.parameters = W.Object:assign({}, source.parameters)
do
return self
end
end
G.SphereGeometry.__ctor = function(self, radius, widthSegments, heightSegments, phiStart, phiLength, thetaStart, thetaLength)
if radius == nil then
radius = 1
end
if widthSegments == nil then
widthSegments = 32
end
if heightSegments == nil then
heightSegments = 16
end
if phiStart == nil then
phiStart = 0
end
if phiLength == nil then
phiLength = (math.pi * 2)
end
if thetaStart == nil then
thetaStart = 0
end
if thetaLength == nil then
thetaLength = math.pi
end
G.BufferGeometry.__ctor(self)
self.type = "SphereGeometry"
self.parameters = {radius = radius, widthSegments = widthSegments, heightSegments = heightSegments, phiStart = phiStart, phiLength = phiLength, thetaStart = thetaStart, thetaLength = thetaLength}
widthSegments = math.max(3, math.floor(widthSegments))
heightSegments = math.max(2, math.floor(heightSegments))
local thetaEnd = math.min((thetaStart + thetaLength), math.pi)
local index = 0
local grid = __A({}, 0)
local vertex2 = __NEW(G.Vector3)
local normal = __NEW(G.Vector3)
local indices = __A({}, 0)
local vertices = __A({}, 0)
local normals = __A({}, 0)
local uvs = __A({}, 0)
do
local iy = 0
local _1 = false
while true do
if _1 then
iy += 1
end
_1 = true
if not ((iy <= heightSegments)) then break end
local verticesRow = __A({}, 0)
local v = (iy / heightSegments)
local uOffset = 0
if (((iy == 0)) and ((thetaStart == 0))) then
uOffset = (0.5 / widthSegments)
else
if (((iy == heightSegments)) and ((thetaEnd == math.pi))) then
uOffset = ((-0.5) / widthSegments)
end
end
do
local ix = 0
local _2 = false
while true do
if _2 then
ix += 1
end
_2 = true
if not ((ix <= widthSegments)) then break end
local u = (ix / widthSegments)
vertex2.x = (((-radius) * math.cos((phiStart + (u * phiLength)))) * math.sin((thetaStart + (v * thetaLength))))
vertex2.y = (radius * math.cos((thetaStart + (v * thetaLength))))
vertex2.z = ((radius * math.sin((phiStart + (u * phiLength)))) * math.sin((thetaStart + (v * thetaLength))))
vertices:push(vertex2.x, vertex2.y, vertex2.z)
normal:copy(vertex2):normalize()
normals:push(normal.x, normal.y, normal.z)
uvs:push((u + uOffset), (1 - v))
do
local _3 = index
index = _3 + 1
verticesRow:push(_3)
end
end
end
grid:push(verticesRow)
end
end
do
local iy = 0
local _4 = false
while true do
if _4 then
iy += 1
end
_4 = true
if not ((iy < heightSegments)) then break end
do
local ix = 0
local _5 = false
while true do
if _5 then
ix += 1
end
_5 = true
if not ((ix < widthSegments)) then break end
local a = grid[iy][(ix + 1)]
local b = grid[iy][ix]
local c_ = grid[(iy + 1)][ix]
local d = grid[(iy + 1)][(ix + 1)]
if (((iy ~= 0)) or ((thetaStart > 0))) then
indices:push(a, b, d)
end
if (((iy ~= (heightSegments - 1))) or ((thetaEnd < math.pi))) then
indices:push(b, c_, d)
end
end
end
end
end
self:setIndex(indices)
self:setAttribute("position", __NEW(G.Float32BufferAttribute, vertices, 3))
self:setAttribute("normal", __NEW(G.Float32BufferAttribute, normals, 3))
self:setAttribute("uv", __NEW(G.Float32BufferAttribute, uvs, 2))
end
G.SphereGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.parameters = W.Object:assign({}, source.parameters)
do
return self
end
end
G.InstancedBufferGeometry.__ctor = function(self)
G.BufferGeometry.__ctor(self)
self.isInstancedBufferGeometry = true
self.type = "InstancedBufferGeometry"
self.instanceCount = math.huge
end
G.InstancedBufferGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.instanceCount = source.instanceCount
do
return self
end
end
G.Vector4.__ctor = function(self, x, y, z, w)
if x == nil then
x = 0
end
if y == nil then
y = 0
end
if z == nil then
z = 0
end
if w == nil then
w = 1
end
G.Vector4.prototype.isVector4 = true
self.x = x
self.y = y
self.z = z
self.w = w
end
__ACC(G.Vector4, "width", 1, function(self)
do
return self.z
end
end)
__ACC(G.Vector4, "width", 2, function(self, value)
self.z = value
end)
__ACC(G.Vector4, "height", 1, function(self)
do
return self.w
end
end)
__ACC(G.Vector4, "height", 2, function(self, value)
self.w = value
end)
G.Vector4.set = function(self, x, y, z, w)
self.x = x
self.y = y
self.z = z
self.w = w
do
return self
end
end
G.Vector4.setScalar = function(self, scalar)
self.x = scalar
self.y = scalar
self.z = scalar
self.w = scalar
do
return self
end
end
G.Vector4.setY = function(self, y)
self.y = y
do
return self
end
end
G.Vector4.getComponent = function(self, index)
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
if _1 or index == 3 then
_1 = true
do
return self.w
end
end
do
error("thrown")
end
until true
end
end
G.Vector4.clone = function(self)
do
return __NEW(__CTOR(self), self.x, self.y, self.z, self.w)
end
end
G.Vector4.copy = function(self, v)
self.x = v.x
self.y = v.y
self.z = v.z
do
local _2 = v.w
local _1 = 0
self.w = (if ((_2 ~= nil)) then v.w else 1)
end
do
return self
end
end
G.Vector4.add = function(self, v)
self.x += v.x
self.y += v.y
self.z += v.z
self.w += v.w
do
return self
end
end
G.Vector4.addVectors = function(self, a, b)
self.x = (a.x + b.x)
self.y = (a.y + b.y)
self.z = (a.z + b.z)
self.w = (a.w + b.w)
do
return self
end
end
G.Vector4.addScaledVector = function(self, v, s)
self.x += (v.x * s)
self.y += (v.y * s)
self.z += (v.z * s)
self.w += (v.w * s)
do
return self
end
end
G.Vector4.sub = function(self, v)
self.x -= v.x
self.y -= v.y
self.z -= v.z
self.w -= v.w
do
return self
end
end
G.Vector4.subVectors = function(self, a, b)
self.x = (a.x - b.x)
self.y = (a.y - b.y)
self.z = (a.z - b.z)
self.w = (a.w - b.w)
do
return self
end
end
G.Vector4.multiply = function(self, v)
self.x *= v.x
self.y *= v.y
self.z *= v.z
self.w *= v.w
do
return self
end
end
G.Vector4.multiplyScalar = function(self, scalar)
self.x *= scalar
self.y *= scalar
self.z *= scalar
self.w *= scalar
do
return self
end
end
G.Vector4.applyMatrix4 = function(self, m)
local x = self.x
local y = self.y
local z = self.z
local w = self.w
local e = m.elements
self.x = ((((e[0] * x) + (e[4] * y)) + (e[8] * z)) + (e[12] * w))
self.y = ((((e[1] * x) + (e[5] * y)) + (e[9] * z)) + (e[13] * w))
self.z = ((((e[2] * x) + (e[6] * y)) + (e[10] * z)) + (e[14] * w))
self.w = ((((e[3] * x) + (e[7] * y)) + (e[11] * z)) + (e[15] * w))
do
return self
end
end
G.Vector4.divideScalar = function(self, scalar)
do
return self:multiplyScalar((1 / scalar))
end
end
G.Vector4.min = function(self, v)
self.x = math.min(self.x, v.x)
self.y = math.min(self.y, v.y)
self.z = math.min(self.z, v.z)
self.w = math.min(self.w, v.w)
do
return self
end
end
G.Vector4.max = function(self, v)
self.x = math.max(self.x, v.x)
self.y = math.max(self.y, v.y)
self.z = math.max(self.z, v.z)
self.w = math.max(self.w, v.w)
do
return self
end
end
G.Vector4.negate = function(self)
self.x = (-self.x)
self.y = (-self.y)
self.z = (-self.z)
self.w = (-self.w)
do
return self
end
end
G.Vector4.dot = function(self, v)
do
return ((((self.x * v.x) + (self.y * v.y)) + (self.z * v.z)) + (self.w * v.w))
end
end
G.Vector4.lengthSq = function(self)
do
return ((((self.x * self.x) + (self.y * self.y)) + (self.z * self.z)) + (self.w * self.w))
end
end
G.Vector4.length = function(self)
do
return math.sqrt(((((self.x * self.x) + (self.y * self.y)) + (self.z * self.z)) + (self.w * self.w)))
end
end
G.Vector4.normalize = function(self)
do
local _1 = self:length()
return self:divideScalar((if __T(_1) then _1 else 1))
end
end
G.Vector4.lerp = function(self, v, alpha)
self.x += ((v.x - self.x) * alpha)
self.y += ((v.y - self.y) * alpha)
self.z += ((v.z - self.z) * alpha)
self.w += ((v.w - self.w) * alpha)
do
return self
end
end
G.Vector4.fromArray = function(self, array, offset)
if offset == nil then
offset = 0
end
self.x = array[offset]
self.y = array[(offset + 1)]
self.z = array[(offset + 2)]
self.w = array[(offset + 3)]
do
return self
end
end
G.Vector4.toArray = function(self, array, offset)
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
local _3 = (offset + 3)
__SET(array, _3, self.w)
end
do
return array
end
end
G.Vector4.fromBufferAttribute = function(self, attribute, index)
self.x = attribute:getX(index)
self.y = attribute:getY(index)
self.z = attribute:getZ(index)
self.w = attribute:getW(index)
do
return self
end
end
G.MeshLambertMaterial.__ctor = function(self, parameters)
G.Material.__ctor(self)
self.isMeshLambertMaterial = true
self.type = "MeshLambertMaterial"
self.color = __NEW(G.Color, 16777215)
self.map = nil
self.lightMap = nil
self.lightMapIntensity = 1
self.aoMap = nil
self.aoMapIntensity = 1
self.emissive = __NEW(G.Color, 0)
self.emissiveIntensity = 1
self.emissiveMap = nil
self.bumpMap = nil
self.bumpScale = 1
self.normalMap = nil
self.normalMapType = G.TangentSpaceNormalMap
self.normalScale = __NEW(G.Vector2, 1, 1)
self.displacementMap = nil
self.displacementScale = 1
self.displacementBias = 0
self.specularMap = nil
self.alphaMap = nil
self.envMap = nil
self.envMapRotation = __NEW(G.Euler)
self.combine = G.MultiplyOperation
self.reflectivity = 1
self.refractionRatio = 0.98
self.wireframe = false
self.wireframeLinewidth = 1
self.wireframeLinecap = "round"
self.wireframeLinejoin = "round"
self.flatShading = false
self.fog = true
self:setValues(parameters)
end
G.MeshLambertMaterial.copy = function(self, source)
G.Material.copy(self, source)
self.color:copy(source.color)
self.map = source.map
self.lightMap = source.lightMap
self.lightMapIntensity = source.lightMapIntensity
self.aoMap = source.aoMap
self.aoMapIntensity = source.aoMapIntensity
self.emissive:copy(source.emissive)
self.emissiveMap = source.emissiveMap
self.emissiveIntensity = source.emissiveIntensity
self.bumpMap = source.bumpMap
self.bumpScale = source.bumpScale
self.normalMap = source.normalMap
self.normalMapType = source.normalMapType
self.normalScale:copy(source.normalScale)
self.displacementMap = source.displacementMap
self.displacementScale = source.displacementScale
self.displacementBias = source.displacementBias
self.specularMap = source.specularMap
self.alphaMap = source.alphaMap
self.envMap = source.envMap
self.envMapRotation:copy(source.envMapRotation)
self.combine = source.combine
self.reflectivity = source.reflectivity
self.refractionRatio = source.refractionRatio
self.wireframe = source.wireframe
self.wireframeLinewidth = source.wireframeLinewidth
self.wireframeLinecap = source.wireframeLinecap
self.wireframeLinejoin = source.wireframeLinejoin
self.flatShading = source.flatShading
self.fog = source.fog
do
return self
end
end
G.Object3D.__ctor = function(self)
local onRotationChange
local onQuaternionChange
onRotationChange = function(self)
quaternion:setFromEuler(rotation, false)
end
onQuaternionChange = function(self)
do
local _1 = 0
rotation:setFromQuaternion(quaternion, nil, false)
end
end
G.EventDispatcher.__ctor(self)
self.isObject3D = true
do
local _1 = G._object3DId
G._object3DId = _1 + 1
W.Object:defineProperty(self, "id", {value = _1})
end
self.uuid = G.generateUUID(nil)
self.name = ""
self.type = "Object3D"
self.parent = nil
self.children = __A({}, 0)
self.up = G.Object3D.DEFAULT_UP:clone()
local position = __NEW(G.Vector3)
local rotation = __NEW(G.Euler)
local quaternion = __NEW(G.Quaternion)
local scale = __NEW(G.Vector3, 1, 1, 1)
rotation:_onChange(onRotationChange)
quaternion:_onChange(onQuaternionChange)
W.Object:defineProperties(self, {position = {configurable = true, enumerable = true, value = position}, rotation = {configurable = true, enumerable = true, value = rotation}, quaternion = {configurable = true, enumerable = true, value = quaternion}, scale = {configurable = true, enumerable = true, value = scale}, modelViewMatrix = {value = __NEW(G.Matrix4)}, normalMatrix = {value = __NEW(G.Matrix3)}})
self.matrix = __NEW(G.Matrix4)
self.matrixWorld = __NEW(G.Matrix4)
self.matrixAutoUpdate = G.Object3D.DEFAULT_MATRIX_AUTO_UPDATE
self.matrixWorldAutoUpdate = G.Object3D.DEFAULT_MATRIX_WORLD_AUTO_UPDATE
self.matrixWorldNeedsUpdate = false
self.layers = __NEW(G.Layers)
self.visible = true
self.castShadow = false
self.receiveShadow = false
self.frustumCulled = true
self.renderOrder = 0
self.animations = __A({}, 0)
do
local _2 = 0
self.customDepthMaterial = nil
end
do
local _3 = 0
self.customDistanceMaterial = nil
end
self.userData = {}
end
G.Object3D.onBeforeRender = function(self)

end
G.Object3D.applyMatrix4 = function(self, matrix)
if __T(self.matrixAutoUpdate) then
self:updateMatrix()
end
self.matrix:premultiply(matrix)
self.matrix:decompose(self.position, self.quaternion, self.scale)
end
G.Object3D.localToWorld = function(self, vector)
self:updateWorldMatrix(true, false)
do
return vector:applyMatrix4(self.matrixWorld)
end
end
G.Object3D.lookAt = function(self, x, y, z)
if __T(__PROP(x, "isVector3")) then
G._target:copy(x)
else
G._target:set(x, y, z)
end
local parent = self.parent
self:updateWorldMatrix(true, false)
G._position_S3:setFromMatrixPosition(self.matrixWorld)
if (__T(__PROP(self, "isCamera")) or __T(__PROP(self, "isLight"))) then
G._m1_S1:lookAt(G._position_S3, G._target, self.up)
else
G._m1_S1:lookAt(G._target, G._position_S3, self.up)
end
self.quaternion:setFromRotationMatrix(G._m1_S1)
if __T(parent) then
G._m1_S1:extractRotation(parent.matrixWorld)
G._q1:setFromRotationMatrix(G._m1_S1)
self.quaternion:premultiply(G._q1:invert())
end
end
G.Object3D.add = function(self, object)
if ((__L(W.arguments) > 1)) then
for i = 0, math.ceil(__L(W.arguments)) - 1 do
self:add(W.arguments[i])
end
do
return self
end
end
if ((object == self)) then
W.console:error("THREE.Object3D.add: object can't be added as a child of itself.", object)
do
return self
end
end
if (__T(object) and __T(__PROP(object, "isObject3D"))) then
object:removeFromParent()
object.parent = self
self.children:push(object)
object:dispatchEvent(G._addedEvent)
G._childaddedEvent.child = object
self:dispatchEvent(G._childaddedEvent)
G._childaddedEvent.child = nil
else
W.console:error("THREE.Object3D.add: object not an instance of THREE.Object3D.", object)
end
do
return self
end
end
return {}
