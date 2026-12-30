--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
G.Object3D.remove = function(self, object)
if ((__L(W.arguments) > 1)) then
for i = 0, math.ceil(__L(W.arguments)) - 1 do
self:remove(W.arguments[i])
end
do
return self
end
end
local index = __CM(self.children, "indexOf", object)
if ((index ~= (-1))) then
object.parent = nil
self.children:splice(index, 1)
object:dispatchEvent(G._removedEvent)
G._childremovedEvent.child = object
self:dispatchEvent(G._childremovedEvent)
G._childremovedEvent.child = nil
end
do
return self
end
end
G.Object3D.removeFromParent = function(self)
local parent = self.parent
if ((parent ~= nil)) then
parent:remove(self)
end
do
return self
end
end
G.Object3D.clear = function(self)
do
return self:remove(__UNP(self.children))
end
end
G.Object3D.getWorldPosition = function(self, target)
self:updateWorldMatrix(true, false)
do
return target:setFromMatrixPosition(self.matrixWorld)
end
end
G.Object3D.getWorldDirection = function(self, target)
self:updateWorldMatrix(true, false)
local e = self.matrixWorld.elements
do
return target:set(e[8], e[9], e[10]):normalize()
end
end
G.Object3D.updateMatrix = function(self)
self.matrix:compose(self.position, self.quaternion, self.scale)
self.matrixWorldNeedsUpdate = true
end
G.Object3D.updateMatrixWorld = function(self, force)
if __T(self.matrixAutoUpdate) then
self:updateMatrix()
end
if (__T(self.matrixWorldNeedsUpdate) or __T(force)) then
if ((self.matrixWorldAutoUpdate == true)) then
if ((self.parent == nil)) then
self.matrixWorld:copy(self.matrix)
else
self.matrixWorld:multiplyMatrices(self.parent.matrixWorld, self.matrix)
end
end
self.matrixWorldNeedsUpdate = false
force = true
end
local children = self.children
do
local i = 0
local l = __L(children)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
local child = children[i]
child:updateMatrixWorld(force)
end
end
end
G.Object3D.updateWorldMatrix = function(self, updateParents, updateChildren)
local parent = self.parent
if (((updateParents == true)) and ((parent ~= nil))) then
parent:updateWorldMatrix(true, false)
end
if __T(self.matrixAutoUpdate) then
self:updateMatrix()
end
if ((self.matrixWorldAutoUpdate == true)) then
if ((self.parent == nil)) then
self.matrixWorld:copy(self.matrix)
else
self.matrixWorld:multiplyMatrices(self.parent.matrixWorld, self.matrix)
end
end
do
if ((updateChildren == true)) then
local children = self.children
do
local i = 0
local l = __L(children)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
local child = children[i]
child:updateWorldMatrix(false, true)
end
end
end
end
end
G.Object3D.clone = function(self, recursive)
do
return __NEW(__CTOR(self)):copy(self, recursive)
end
end
G.Object3D.copy = function(self, source, recursive)
if recursive == nil then
recursive = true
end
self.name = source.name
self.up:copy(source.up)
self.position:copy(source.position)
self.rotation.order = source.rotation.order
self.quaternion:copy(source.quaternion)
self.scale:copy(source.scale)
self.matrix:copy(source.matrix)
self.matrixWorld:copy(source.matrixWorld)
self.matrixAutoUpdate = source.matrixAutoUpdate
self.matrixWorldAutoUpdate = source.matrixWorldAutoUpdate
self.matrixWorldNeedsUpdate = source.matrixWorldNeedsUpdate
self.layers.mask = source.layers.mask
self.visible = source.visible
self.castShadow = source.castShadow
self.receiveShadow = source.receiveShadow
self.frustumCulled = source.frustumCulled
self.renderOrder = source.renderOrder
self.animations = __CM(source.animations, "slice")
self.userData = W.JSON:parse(W.JSON:stringify(source.userData))
do
if ((recursive == true)) then
do
for i = 0, math.ceil(__L(source.children)) - 1 do
local child = source.children[i]
self:add(child:clone())
end
end
end
end
do
return self
end
end
G.Sprite.__ctor = function(self, material)
if material == nil then
material = __NEW(G.SpriteMaterial)
end
G.Object3D.__ctor(self)
self.isSprite = true
self.type = "Sprite"
do
local _2 = G._geometry
local _1 = 0
if ((_2 == nil)) then
G._geometry = __NEW(G.BufferGeometry)
local float32Array = __NEW(W.Float32Array, __A({[0]=(-0.5), (-0.5), 0, 0, 0, 0.5, (-0.5), 0, 1, 0, 0.5, 0.5, 0, 1, 1, (-0.5), 0.5, 0, 0, 1}, 20))
local interleavedBuffer = __NEW(G.InterleavedBuffer, float32Array, 5)
G._geometry:setIndex(__A({[0]=0, 1, 2, 0, 2, 3}, 6))
G._geometry:setAttribute("position", __NEW(G.InterleavedBufferAttribute, interleavedBuffer, 3, 0, false))
G._geometry:setAttribute("uv", __NEW(G.InterleavedBufferAttribute, interleavedBuffer, 2, 3, false))
end
end
self.geometry = G._geometry
self.material = material
self.center = __NEW(G.Vector2, 0.5, 0.5)
self.count = 1
end
G.Sprite.copy = function(self, source, recursive)
G.Object3D.copy(self, source, recursive)
do
local _2 = source.center
local _1 = 0
if ((_2 ~= nil)) then
self.center:copy(source.center)
end
end
self.material = source.material
do
return self
end
end
G.SpriteMaterial.__ctor = function(self, parameters)
G.Material.__ctor(self)
self.isSpriteMaterial = true
self.type = "SpriteMaterial"
self.color = __NEW(G.Color, 16777215)
self.map = nil
self.alphaMap = nil
self.rotation = 0
self.sizeAttenuation = true
self.transparent = true
self.fog = true
self:setValues(parameters)
end
G.SpriteMaterial.copy = function(self, source)
G.Material.copy(self, source)
self.color:copy(source.color)
self.map = source.map
self.alphaMap = source.alphaMap
self.rotation = source.rotation
self.sizeAttenuation = source.sizeAttenuation
self.fog = source.fog
do
return self
end
end
G.InterleavedBufferAttribute.__ctor = function(self, interleavedBuffer, itemSize, offset, normalized)
if normalized == nil then
normalized = false
end
self.isInterleavedBufferAttribute = true
self.name = ""
self.data = interleavedBuffer
self.itemSize = itemSize
self.offset = offset
self.normalized = normalized
end
__ACC(G.InterleavedBufferAttribute, "count", 1, function(self)
do
return self.data.count
end
end)
__ACC(G.InterleavedBufferAttribute, "array", 1, function(self)
do
return self.data.array
end
end)
__ACC(G.InterleavedBufferAttribute, "needsUpdate", 2, function(self, value)
self.data.needsUpdate = value
end)
G.InterleavedBufferAttribute.applyMatrix4 = function(self, m)
do
local i = 0
local l = self.data.count
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
G._vector_S7:fromBufferAttribute(self, i)
G._vector_S7:applyMatrix4(m)
self:setXYZ(i, G._vector_S7.x, G._vector_S7.y, G._vector_S7.z)
end
end
do
return self
end
end
G.InterleavedBufferAttribute.applyNormalMatrix = function(self, m)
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
G._vector_S7:fromBufferAttribute(self, i)
G._vector_S7:applyNormalMatrix(m)
self:setXYZ(i, G._vector_S7.x, G._vector_S7.y, G._vector_S7.z)
end
end
do
return self
end
end
G.InterleavedBufferAttribute.transformDirection = function(self, m)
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
G._vector_S7:fromBufferAttribute(self, i)
G._vector_S7:transformDirection(m)
self:setXYZ(i, G._vector_S7.x, G._vector_S7.y, G._vector_S7.z)
end
end
do
return self
end
end
G.InterleavedBufferAttribute.getComponent = function(self, index, component)
local value = self.array[(((index * self.data.stride) + self.offset) + component)]
if __T(self.normalized) then
value = G.denormalize(nil, value, self.array)
end
do
return value
end
end
G.InterleavedBufferAttribute.setY = function(self, index, y)
if __T(self.normalized) then
y = G.normalize(nil, y, self.array)
end
do
local _1 = (((index * self.data.stride) + self.offset) + 1)
__SET(self.data.array, _1, y)
end
do
return self
end
end
G.InterleavedBufferAttribute.getX = function(self, index)
local x = self.data.array[((index * self.data.stride) + self.offset)]
if __T(self.normalized) then
x = G.denormalize(nil, x, self.array)
end
do
return x
end
end
G.InterleavedBufferAttribute.getY = function(self, index)
local y = self.data.array[(((index * self.data.stride) + self.offset) + 1)]
if __T(self.normalized) then
y = G.denormalize(nil, y, self.array)
end
do
return y
end
end
G.InterleavedBufferAttribute.getZ = function(self, index)
local z = self.data.array[(((index * self.data.stride) + self.offset) + 2)]
if __T(self.normalized) then
z = G.denormalize(nil, z, self.array)
end
do
return z
end
end
G.InterleavedBufferAttribute.getW = function(self, index)
local w = self.data.array[(((index * self.data.stride) + self.offset) + 3)]
if __T(self.normalized) then
w = G.denormalize(nil, w, self.array)
end
do
return w
end
end
G.InterleavedBufferAttribute.setXYZ = function(self, index, x, y, z)
index = ((index * self.data.stride) + self.offset)
if __T(self.normalized) then
x = G.normalize(nil, x, self.array)
y = G.normalize(nil, y, self.array)
z = G.normalize(nil, z, self.array)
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
return self
end
end
G.InterleavedBufferAttribute.clone = function(self, data)
do
local _1 = 0
if ((data == nil)) then
W.console:log("THREE.InterleavedBufferAttribute.clone(): Cloning an interleaved buffer attribute will de-interleave buffer data.")
local array = __A({}, 0)
do
local i = 0
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i < self.count)) then break end
local index = ((i * self.data.stride) + self.offset)
do
local j = 0
local _3 = false
while true do
if _3 then
j += 1
end
_3 = true
if not ((j < self.itemSize)) then break end
array:push(self.data.array[(index + j)])
end
end
end
end
do
return __NEW(G.BufferAttribute, __NEW(__CTOR(self.array), array), self.itemSize, self.normalized)
end
else
do
local _5 = data.interleavedBuffers
local _4 = 0
if ((_5 == nil)) then
data.interleavedBuffers = {}
end
end
do
local _7 = data.interleavedBuffers[self.data.uuid]
local _6 = 0
if ((_7 == nil)) then
__SET(data.interleavedBuffers, self.data.uuid, self.data:clone(data))
end
end
do
return __NEW(G.InterleavedBufferAttribute, data.interleavedBuffers[self.data.uuid], self.itemSize, self.offset, self.normalized)
end
end
end
end
G.ConeGeometry.__ctor = function(self, radius, height, radialSegments, heightSegments, openEnded, thetaStart, thetaLength)
if radius == nil then
radius = 1
end
if height == nil then
height = 1
end
if radialSegments == nil then
radialSegments = 32
end
if heightSegments == nil then
heightSegments = 1
end
if openEnded == nil then
openEnded = false
end
if thetaStart == nil then
thetaStart = 0
end
if thetaLength == nil then
thetaLength = (math.pi * 2)
end
G.CylinderGeometry.__ctor(self, 0, radius, height, radialSegments, heightSegments, openEnded, thetaStart, thetaLength)
self.type = "ConeGeometry"
self.parameters = {radius = radius, height = height, radialSegments = radialSegments, heightSegments = heightSegments, openEnded = openEnded, thetaStart = thetaStart, thetaLength = thetaLength}
end
G.ShapeGeometry.__ctor = function(self, shapes, curveSegments)
if shapes == nil then
shapes = __NEW(G.Shape, __A({[0]=__NEW(G.Vector2, 0, 0.5), __NEW(G.Vector2, (-0.5), (-0.5)), __NEW(G.Vector2, 0.5, (-0.5))}, 3))
end
if curveSegments == nil then
curveSegments = 12
end
local addShape
addShape = function(self, shape)
local indexOffset = (__L(vertices) / 3)
local points = shape:extractPoints(curveSegments)
local shapeVertices = points.shape
local shapeHoles = points.holes
if ((G.ShapeUtils:isClockWise(shapeVertices) == false)) then
shapeVertices = shapeVertices:reverse()
end
do
local i = 0
local l = __L(shapeHoles)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
local shapeHole = shapeHoles[i]
if ((G.ShapeUtils:isClockWise(shapeHole) == true)) then
__SET(shapeHoles, i, shapeHole:reverse())
end
end
end
local faces2 = G.ShapeUtils:triangulateShape(shapeVertices, shapeHoles)
do
local i = 0
local l = __L(shapeHoles)
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i < l)) then break end
local shapeHole = shapeHoles[i]
shapeVertices = __CM(shapeVertices, "concat", shapeHole)
end
end
do
local i = 0
local l = __L(shapeVertices)
local _3 = false
while true do
if _3 then
i += 1
end
_3 = true
if not ((i < l)) then break end
local vertex2 = shapeVertices[i]
vertices:push(vertex2.x, vertex2.y, 0)
normals:push(0, 0, 1)
uvs:push(vertex2.x, vertex2.y)
end
end
do
local i = 0
local l = __L(faces2)
local _4 = false
while true do
if _4 then
i += 1
end
_4 = true
if not ((i < l)) then break end
local face = faces2[i]
local a = (face[0] + indexOffset)
local b = (face[1] + indexOffset)
local c_ = (face[2] + indexOffset)
indices:push(a, b, c_)
groupCount += 3
end
end
end
G.BufferGeometry.__ctor(self)
self.type = "ShapeGeometry"
self.parameters = {shapes = shapes, curveSegments = curveSegments}
local indices = __A({}, 0)
local vertices = __A({}, 0)
local normals = __A({}, 0)
local uvs = __A({}, 0)
local groupStart = 0
local groupCount = 0
if ((W.Array:isArray(shapes) == false)) then
addShape(nil, shapes)
else
for i = 0, math.ceil(__L(shapes)) - 1 do
addShape(nil, shapes[i])
self:addGroup(groupStart, groupCount, i)
groupStart += groupCount
groupCount = 0
end
end
self:setIndex(indices)
self:setAttribute("position", __NEW(G.Float32BufferAttribute, vertices, 3))
self:setAttribute("normal", __NEW(G.Float32BufferAttribute, normals, 3))
self:setAttribute("uv", __NEW(G.Float32BufferAttribute, uvs, 2))
end
G.ShapeGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.parameters = W.Object:assign({}, source.parameters)
do
return self
end
end
G.CylinderGeometry.__ctor = function(self, radiusTop, radiusBottom, height, radialSegments, heightSegments, openEnded, thetaStart, thetaLength)
if radiusTop == nil then
radiusTop = 1
end
if radiusBottom == nil then
radiusBottom = 1
end
if height == nil then
height = 1
end
if radialSegments == nil then
radialSegments = 32
end
if heightSegments == nil then
heightSegments = 1
end
if openEnded == nil then
openEnded = false
end
if thetaStart == nil then
thetaStart = 0
end
if thetaLength == nil then
thetaLength = (math.pi * 2)
end
local generateTorso
local generateCap
generateTorso = function(self)
local normal = __NEW(G.Vector3)
local vertex2 = __NEW(G.Vector3)
local groupCount = 0
local slope = ((radiusBottom - radiusTop) / height)
do
local y = 0
local _1 = false
while true do
if _1 then
y += 1
end
_1 = true
if not ((y <= heightSegments)) then break end
local indexRow = __A({}, 0)
local v = (y / heightSegments)
local radius = ((v * (radiusBottom - radiusTop)) + radiusTop)
do
local x = 0
local _2 = false
while true do
if _2 then
x += 1
end
_2 = true
if not ((x <= radialSegments)) then break end
local u = (x / radialSegments)
local theta = ((u * thetaLength) + thetaStart)
local sinTheta = math.sin(theta)
local cosTheta = math.cos(theta)
vertex2.x = (radius * sinTheta)
vertex2.y = (((-v) * height) + halfHeight)
vertex2.z = (radius * cosTheta)
vertices:push(vertex2.x, vertex2.y, vertex2.z)
normal:set(sinTheta, slope, cosTheta):normalize()
normals:push(normal.x, normal.y, normal.z)
uvs:push(u, (1 - v))
do
local _3 = index
index = _3 + 1
indexRow:push(_3)
end
end
end
indexArray:push(indexRow)
end
end
do
local x = 0
local _4 = false
while true do
if _4 then
x += 1
end
_4 = true
if not ((x < radialSegments)) then break end
do
local y = 0
local _5 = false
while true do
if _5 then
y += 1
end
_5 = true
if not ((y < heightSegments)) then break end
local a = indexArray[y][x]
local b = indexArray[(y + 1)][x]
local c_ = indexArray[(y + 1)][(x + 1)]
local d = indexArray[y][(x + 1)]
if (((radiusTop > 0)) or ((y ~= 0))) then
indices:push(a, b, d)
groupCount += 3
end
if (((radiusBottom > 0)) or ((y ~= (heightSegments - 1)))) then
indices:push(b, c_, d)
groupCount += 3
end
end
end
end
end
scope:addGroup(groupStart, groupCount, 0)
groupStart += groupCount
end
generateCap = function(self, top)
local centerIndexStart = index
local uv = __NEW(G.Vector2)
local vertex2 = __NEW(G.Vector3)
local groupCount = 0
local radius = (if ((top == true)) then radiusTop else radiusBottom)
local sign2 = (if ((top == true)) then 1 else (-1))
do
local x = 1
local _1 = false
while true do
if _1 then
x += 1
end
_1 = true
if not ((x <= radialSegments)) then break end
vertices:push(0, (halfHeight * sign2), 0)
normals:push(0, sign2, 0)
uvs:push(0.5, 0.5)
index += 1
end
end
local centerIndexEnd = index
do
local x = 0
local _2 = false
while true do
if _2 then
x += 1
end
_2 = true
if not ((x <= radialSegments)) then break end
local u = (x / radialSegments)
local theta = ((u * thetaLength) + thetaStart)
local cosTheta = math.cos(theta)
local sinTheta = math.sin(theta)
vertex2.x = (radius * sinTheta)
vertex2.y = (halfHeight * sign2)
vertex2.z = (radius * cosTheta)
vertices:push(vertex2.x, vertex2.y, vertex2.z)
normals:push(0, sign2, 0)
uv.x = ((cosTheta * 0.5) + 0.5)
uv.y = (((sinTheta * 0.5) * sign2) + 0.5)
uvs:push(uv.x, uv.y)
index += 1
end
end
do
local x = 0
local _3 = false
while true do
if _3 then
x += 1
end
_3 = true
if not ((x < radialSegments)) then break end
local c_ = (centerIndexStart + x)
local i = (centerIndexEnd + x)
if ((top == true)) then
indices:push(i, (i + 1), c_)
else
indices:push((i + 1), i, c_)
end
groupCount += 3
end
end
scope:addGroup(groupStart, groupCount, (if ((top == true)) then 1 else 2))
groupStart += groupCount
end
G.BufferGeometry.__ctor(self)
self.type = "CylinderGeometry"
self.parameters = {radiusTop = radiusTop, radiusBottom = radiusBottom, height = height, radialSegments = radialSegments, heightSegments = heightSegments, openEnded = openEnded, thetaStart = thetaStart, thetaLength = thetaLength}
local scope = self
radialSegments = math.floor(radialSegments)
heightSegments = math.floor(heightSegments)
local indices = __A({}, 0)
local vertices = __A({}, 0)
local normals = __A({}, 0)
local uvs = __A({}, 0)
local index = 0
local indexArray = __A({}, 0)
local halfHeight = (height / 2)
local groupStart = 0
generateTorso(nil)
if ((openEnded == false)) then
if ((radiusTop > 0)) then
generateCap(nil, true)
end
if ((radiusBottom > 0)) then
generateCap(nil, false)
end
end
self:setIndex(indices)
self:setAttribute("position", __NEW(G.Float32BufferAttribute, vertices, 3))
self:setAttribute("normal", __NEW(G.Float32BufferAttribute, normals, 3))
self:setAttribute("uv", __NEW(G.Float32BufferAttribute, uvs, 2))
end
G.CylinderGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.parameters = W.Object:assign({}, source.parameters)
do
return self
end
end
G.BoxGeometry.__ctor = function(self, width, height, depth2, widthSegments, heightSegments, depthSegments)
if width == nil then
width = 1
end
if height == nil then
height = 1
end
if depth2 == nil then
depth2 = 1
end
if widthSegments == nil then
widthSegments = 1
end
if heightSegments == nil then
heightSegments = 1
end
if depthSegments == nil then
depthSegments = 1
end
local buildPlane
buildPlane = function(self, u, v, w, udir, vdir, width2, height2, depth3, gridX, gridY, materialIndex)
local segmentWidth = (width2 / gridX)
local segmentHeight = (height2 / gridY)
local widthHalf = (width2 / 2)
local heightHalf = (height2 / 2)
local depthHalf = (depth3 / 2)
local gridX1 = (gridX + 1)
local gridY1 = (gridY + 1)
local vertexCounter = 0
local groupCount = 0
local vector = __NEW(G.Vector3)
do
for iy = 0, math.ceil(gridY1) - 1 do
local y = ((iy * segmentHeight) - heightHalf)
do
for ix = 0, math.ceil(gridX1) - 1 do
local x = ((ix * segmentWidth) - widthHalf)
__SET(vector, u, (x * udir))
__SET(vector, v, (y * vdir))
__SET(vector, w, depthHalf)
vertices:push(vector.x, vector.y, vector.z)
__SET(vector, u, 0)
__SET(vector, v, 0)
__SET(vector, w, (if ((depth3 > 0)) then 1 else (-1)))
normals:push(vector.x, vector.y, vector.z)
uvs:push((ix / gridX))
uvs:push((1 - (iy / gridY)))
vertexCounter += 1
end
end
end
end
do
for iy = 0, math.ceil(gridY) - 1 do
do
for ix = 0, math.ceil(gridX) - 1 do
local a = ((numberOfVertices + ix) + (gridX1 * iy))
local b = ((numberOfVertices + ix) + (gridX1 * (iy + 1)))
local c_ = ((numberOfVertices + (ix + 1)) + (gridX1 * (iy + 1)))
local d = ((numberOfVertices + (ix + 1)) + (gridX1 * iy))
indices:push(a, b, d)
indices:push(b, c_, d)
groupCount += 6
end
end
end
end
scope:addGroup(groupStart, groupCount, materialIndex)
groupStart += groupCount
numberOfVertices += vertexCounter
end
G.BufferGeometry.__ctor(self)
self.type = "BoxGeometry"
self.parameters = {width = width, height = height, depth = depth2, widthSegments = widthSegments, heightSegments = heightSegments, depthSegments = depthSegments}
local scope = self
widthSegments = math.floor(widthSegments)
heightSegments = math.floor(heightSegments)
depthSegments = math.floor(depthSegments)
local indices = __A({}, 0)
local vertices = __A({}, 0)
local normals = __A({}, 0)
local uvs = __A({}, 0)
local numberOfVertices = 0
local groupStart = 0
buildPlane(nil, "z", "y", "x", (-1), (-1), depth2, height, width, depthSegments, heightSegments, 0)
buildPlane(nil, "z", "y", "x", 1, (-1), depth2, height, (-width), depthSegments, heightSegments, 1)
buildPlane(nil, "x", "z", "y", 1, 1, width, depth2, height, widthSegments, depthSegments, 2)
buildPlane(nil, "x", "z", "y", 1, (-1), width, depth2, (-height), widthSegments, depthSegments, 3)
buildPlane(nil, "x", "y", "z", 1, (-1), width, height, depth2, widthSegments, heightSegments, 4)
buildPlane(nil, "x", "y", "z", (-1), (-1), width, height, (-depth2), widthSegments, heightSegments, 5)
self:setIndex(indices)
self:setAttribute("position", __NEW(G.Float32BufferAttribute, vertices, 3))
self:setAttribute("normal", __NEW(G.Float32BufferAttribute, normals, 3))
self:setAttribute("uv", __NEW(G.Float32BufferAttribute, uvs, 2))
end
G.BoxGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.parameters = W.Object:assign({}, source.parameters)
do
return self
end
end
G.CapsuleGeometry.__ctor = function(self, radius, height, capSegments, radialSegments, heightSegments)
if radius == nil then
radius = 1
end
if height == nil then
height = 1
end
if capSegments == nil then
capSegments = 4
end
if radialSegments == nil then
radialSegments = 8
end
if heightSegments == nil then
heightSegments = 1
end
G.BufferGeometry.__ctor(self)
self.type = "CapsuleGeometry"
self.parameters = {radius = radius, height = height, capSegments = capSegments, radialSegments = radialSegments, heightSegments = heightSegments}
height = math.max(0, height)
capSegments = math.max(1, math.floor(capSegments))
radialSegments = math.max(3, math.floor(radialSegments))
heightSegments = math.max(1, math.floor(heightSegments))
local indices = __A({}, 0)
local vertices = __A({}, 0)
local normals = __A({}, 0)
local uvs = __A({}, 0)
local halfHeight = (height / 2)
local capArcLength = ((math.pi / 2) * radius)
local cylinderPartLength = height
local totalArcLength = ((2 * capArcLength) + cylinderPartLength)
local numVerticalSegments = ((capSegments * 2) + heightSegments)
local verticesPerRow = (radialSegments + 1)
local normal = __NEW(G.Vector3)
local vertex2 = __NEW(G.Vector3)
do
for iy = 0, numVerticalSegments do
local currentArcLength = 0
local profileY = 0
local profileRadius = 0
local normalYComponent = 0
do
if ((iy <= capSegments)) then
local segmentProgress = (iy / capSegments)
local angle = ((segmentProgress * math.pi) / 2)
profileY = ((-halfHeight) - (radius * math.cos(angle)))
profileRadius = (radius * math.sin(angle))
normalYComponent = ((-radius) * math.cos(angle))
currentArcLength = (segmentProgress * capArcLength)
else
do
if ((iy <= (capSegments + heightSegments))) then
local segmentProgress = ((iy - capSegments) / heightSegments)
profileY = ((-halfHeight) + (segmentProgress * height))
profileRadius = radius
normalYComponent = 0
currentArcLength = (capArcLength + (segmentProgress * cylinderPartLength))
else
local segmentProgress = (((iy - capSegments) - heightSegments) / capSegments)
local angle = ((segmentProgress * math.pi) / 2)
profileY = (halfHeight + (radius * math.sin(angle)))
profileRadius = (radius * math.cos(angle))
normalYComponent = (radius * math.sin(angle))
currentArcLength = ((capArcLength + cylinderPartLength) + (segmentProgress * capArcLength))
end
end
end
end
local v = math.max(0, math.min(1, (currentArcLength / totalArcLength)))
local uOffset = 0
if ((iy == 0)) then
uOffset = (0.5 / radialSegments)
else
if ((iy == numVerticalSegments)) then
uOffset = ((-0.5) / radialSegments)
end
end
do
local ix = 0
local _1 = false
while true do
if _1 then
ix += 1
end
_1 = true
if not ((ix <= radialSegments)) then break end
local u = (ix / radialSegments)
local theta = ((u * math.pi) * 2)
local sinTheta = math.sin(theta)
local cosTheta = math.cos(theta)
vertex2.x = ((-profileRadius) * cosTheta)
vertex2.y = profileY
vertex2.z = (profileRadius * sinTheta)
vertices:push(vertex2.x, vertex2.y, vertex2.z)
normal:set(((-profileRadius) * cosTheta), normalYComponent, (profileRadius * sinTheta))
normal:normalize()
normals:push(normal.x, normal.y, normal.z)
uvs:push((u + uOffset), v)
end
end
do
if ((iy > 0)) then
local prevIndexRow = ((iy - 1) * verticesPerRow)
do
local ix = 0
local _2 = false
while true do
if _2 then
ix += 1
end
_2 = true
if not ((ix < radialSegments)) then break end
local i1 = (prevIndexRow + ix)
local i2 = ((prevIndexRow + ix) + 1)
local i3 = ((iy * verticesPerRow) + ix)
local i4 = (((iy * verticesPerRow) + ix) + 1)
indices:push(i1, i2, i3)
indices:push(i2, i4, i3)
end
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
G.CapsuleGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.parameters = W.Object:assign({}, source.parameters)
do
return self
end
end
G.LineSegments.__ctor = function(self, geometry, material)
G.Line.__ctor(self, geometry, material)
self.isLineSegments = true
self.type = "LineSegments"
end
G.LineBasicMaterial.__ctor = function(self, parameters)
G.Material.__ctor(self)
self.isLineBasicMaterial = true
self.type = "LineBasicMaterial"
self.color = __NEW(G.Color, 16777215)
self.map = nil
self.linewidth = 1
self.linecap = "round"
self.linejoin = "round"
self.fog = true
self:setValues(parameters)
end
G.LineBasicMaterial.copy = function(self, source)
G.Material.copy(self, source)
self.color:copy(source.color)
self.map = source.map
self.linewidth = source.linewidth
self.linecap = source.linecap
self.linejoin = source.linejoin
self.fog = source.fog
do
return self
end
end
G.RingGeometry.__ctor = function(self, innerRadius, outerRadius, thetaSegments, phiSegments, thetaStart, thetaLength)
if innerRadius == nil then
innerRadius = 0.5
end
if outerRadius == nil then
outerRadius = 1
end
if thetaSegments == nil then
thetaSegments = 32
end
if phiSegments == nil then
phiSegments = 1
end
if thetaStart == nil then
thetaStart = 0
end
if thetaLength == nil then
thetaLength = (math.pi * 2)
end
G.BufferGeometry.__ctor(self)
self.type = "RingGeometry"
self.parameters = {innerRadius = innerRadius, outerRadius = outerRadius, thetaSegments = thetaSegments, phiSegments = phiSegments, thetaStart = thetaStart, thetaLength = thetaLength}
thetaSegments = math.max(3, thetaSegments)
phiSegments = math.max(1, phiSegments)
local indices = __A({}, 0)
local vertices = __A({}, 0)
local normals = __A({}, 0)
local uvs = __A({}, 0)
local radius = innerRadius
local radiusStep = ((outerRadius - innerRadius) / phiSegments)
local vertex2 = __NEW(G.Vector3)
local uv = __NEW(G.Vector2)
do
local j = 0
local _1 = false
while true do
if _1 then
j += 1
end
_1 = true
if not ((j <= phiSegments)) then break end
do
local i = 0
local _2 = false
while true do
if _2 then
i += 1
end
_2 = true
if not ((i <= thetaSegments)) then break end
local segment = (thetaStart + ((i / thetaSegments) * thetaLength))
vertex2.x = (radius * math.cos(segment))
vertex2.y = (radius * math.sin(segment))
vertices:push(vertex2.x, vertex2.y, vertex2.z)
normals:push(0, 0, 1)
uv.x = (((vertex2.x / outerRadius) + 1) / 2)
uv.y = (((vertex2.y / outerRadius) + 1) / 2)
uvs:push(uv.x, uv.y)
end
end
radius += radiusStep
end
end
do
local j = 0
local _3 = false
while true do
if _3 then
j += 1
end
_3 = true
if not ((j < phiSegments)) then break end
local thetaSegmentLevel = (j * (thetaSegments + 1))
do
local i = 0
local _4 = false
while true do
if _4 then
i += 1
end
_4 = true
if not ((i < thetaSegments)) then break end
local segment = (i + thetaSegmentLevel)
local a = segment
local b = ((segment + thetaSegments) + 1)
local c_ = ((segment + thetaSegments) + 2)
local d = (segment + 1)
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
G.RingGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.parameters = W.Object:assign({}, source.parameters)
do
return self
end
end
G.TubeGeometry.__ctor = function(self, path, tubularSegments, radius, radialSegments, closed)
if path == nil then
path = __NEW(G.QuadraticBezierCurve3, __NEW(G.Vector3, (-1), (-1), 0), __NEW(G.Vector3, (-1), 1, 0), __NEW(G.Vector3, 1, 1, 0))
end
if tubularSegments == nil then
tubularSegments = 64
end
if radius == nil then
radius = 1
end
if radialSegments == nil then
radialSegments = 8
end
if closed == nil then
closed = false
end
local generateBufferData
local generateSegment
local generateIndices
local generateUVs
generateBufferData = function(self)
for i = 0, math.ceil(tubularSegments) - 1 do
generateSegment(nil, i)
end
generateSegment(nil, (if ((closed == false)) then tubularSegments else 0))
generateUVs(nil)
generateIndices(nil)
end
generateSegment = function(self, i)
P3 = path:getPointAt((i / tubularSegments), P3)
local N3 = frames.normals[i]
local B2 = frames.binormals[i]
do
for j = 0, radialSegments do
local v = (((j / radialSegments) * math.pi) * 2)
local sin11 = math.sin(v)
local cos11 = (-math.cos(v))
normal.x = ((cos11 * N3.x) + (sin11 * B2.x))
normal.y = ((cos11 * N3.y) + (sin11 * B2.y))
normal.z = ((cos11 * N3.z) + (sin11 * B2.z))
normal:normalize()
normals:push(normal.x, normal.y, normal.z)
vertex2.x = (P3.x + (radius * normal.x))
vertex2.y = (P3.y + (radius * normal.y))
vertex2.z = (P3.z + (radius * normal.z))
vertices:push(vertex2.x, vertex2.y, vertex2.z)
end
end
end
generateIndices = function(self)
do
for j = 1, tubularSegments do
do
for i = 1, radialSegments do
local a = (((radialSegments + 1) * (j - 1)) + (i - 1))
local b = (((radialSegments + 1) * j) + (i - 1))
local c_ = (((radialSegments + 1) * j) + i)
local d = (((radialSegments + 1) * (j - 1)) + i)
indices:push(a, b, d)
indices:push(b, c_, d)
end
end
end
end
end
generateUVs = function(self)
for i = 0, tubularSegments do
for j = 0, radialSegments do
uv.x = (i / tubularSegments)
uv.y = (j / radialSegments)
uvs:push(uv.x, uv.y)
end
end
end
G.BufferGeometry.__ctor(self)
self.type = "TubeGeometry"
self.parameters = {path = path, tubularSegments = tubularSegments, radius = radius, radialSegments = radialSegments, closed = closed}
local frames = path:computeFrenetFrames(tubularSegments, closed)
self.tangents = frames.tangents
self.normals = frames.normals
self.binormals = frames.binormals
local vertex2 = __NEW(G.Vector3)
local normal = __NEW(G.Vector3)
local uv = __NEW(G.Vector2)
local P3 = __NEW(G.Vector3)
local vertices = __A({}, 0)
local normals = __A({}, 0)
local uvs = __A({}, 0)
local indices = __A({}, 0)
generateBufferData(nil)
self:setIndex(indices)
self:setAttribute("position", __NEW(G.Float32BufferAttribute, vertices, 3))
self:setAttribute("normal", __NEW(G.Float32BufferAttribute, normals, 3))
self:setAttribute("uv", __NEW(G.Float32BufferAttribute, uvs, 2))
end
G.TubeGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.parameters = W.Object:assign({}, source.parameters)
do
return self
end
end
G.LatheGeometry.__ctor = function(self, points, segments, phiStart, phiLength)
if points == nil then
points = __A({[0]=__NEW(G.Vector2, 0, (-0.5)), __NEW(G.Vector2, 0.5, 0), __NEW(G.Vector2, 0, 0.5)}, 3)
end
if segments == nil then
segments = 12
end
if phiStart == nil then
phiStart = 0
end
if phiLength == nil then
phiLength = (math.pi * 2)
end
G.BufferGeometry.__ctor(self)
self.type = "LatheGeometry"
self.parameters = {points = points, segments = segments, phiStart = phiStart, phiLength = phiLength}
segments = math.floor(segments)
phiLength = G.clamp(nil, phiLength, 0, (math.pi * 2))
local indices = __A({}, 0)
local vertices = __A({}, 0)
local uvs = __A({}, 0)
local initNormals = __A({}, 0)
local normals = __A({}, 0)
local inverseSegments = (1 / segments)
local vertex2 = __NEW(G.Vector3)
local uv = __NEW(G.Vector2)
local normal = __NEW(G.Vector3)
local curNormal = __NEW(G.Vector3)
local prevNormal = __NEW(G.Vector3)
local dx = 0
local dy = 0
do
local j = 0
local _1 = false
while true do
if _1 then
j += 1
end
_1 = true
if not ((j <= (__L(points) - 1))) then break end
do
local _2 = false
repeat
if _2 or j == 0 then
_2 = true
dx = (points[(j + 1)].x - points[j].x)
dy = (points[(j + 1)].y - points[j].y)
normal.x = (dy * 1)
normal.y = (-dx)
normal.z = (dy * 0)
prevNormal:copy(normal)
normal:normalize()
initNormals:push(normal.x, normal.y, normal.z)
do break end
end
if _2 or j == (__L(points) - 1) then
_2 = true
initNormals:push(prevNormal.x, prevNormal.y, prevNormal.z)
do break end
end
do
dx = (points[(j + 1)].x - points[j].x)
dy = (points[(j + 1)].y - points[j].y)
normal.x = (dy * 1)
normal.y = (-dx)
normal.z = (dy * 0)
curNormal:copy(normal)
normal.x += prevNormal.x
normal.y += prevNormal.y
normal.z += prevNormal.z
normal:normalize()
initNormals:push(normal.x, normal.y, normal.z)
prevNormal:copy(curNormal)
end
until true
end
end
end
do
local i = 0
local _3 = false
while true do
if _3 then
i += 1
end
_3 = true
if not ((i <= segments)) then break end
local phi = (phiStart + ((i * inverseSegments) * phiLength))
local sin11 = math.sin(phi)
local cos11 = math.cos(phi)
do
local j = 0
local _4 = false
while true do
if _4 then
j += 1
end
_4 = true
if not ((j <= (__L(points) - 1))) then break end
vertex2.x = (points[j].x * sin11)
vertex2.y = points[j].y
vertex2.z = (points[j].x * cos11)
vertices:push(vertex2.x, vertex2.y, vertex2.z)
uv.x = (i / segments)
uv.y = (j / (__L(points) - 1))
uvs:push(uv.x, uv.y)
local x = (initNormals[((3 * j) + 0)] * sin11)
local y = initNormals[((3 * j) + 1)]
local z = (initNormals[((3 * j) + 0)] * cos11)
normals:push(x, y, z)
end
end
end
end
do
local i = 0
local _5 = false
while true do
if _5 then
i += 1
end
_5 = true
if not ((i < segments)) then break end
do
local j = 0
local _6 = false
while true do
if _6 then
j += 1
end
_6 = true
if not ((j < (__L(points) - 1))) then break end
local base2 = (j + (i * __L(points)))
local a = base2
local b = (base2 + __L(points))
local c_ = ((base2 + __L(points)) + 1)
local d = (base2 + 1)
indices:push(a, b, d)
indices:push(c_, d, b)
end
end
end
end
self:setIndex(indices)
self:setAttribute("position", __NEW(G.Float32BufferAttribute, vertices, 3))
self:setAttribute("uv", __NEW(G.Float32BufferAttribute, uvs, 2))
self:setAttribute("normal", __NEW(G.Float32BufferAttribute, normals, 3))
end
G.LatheGeometry.copy = function(self, source)
G.BufferGeometry.copy(self, source)
self.parameters = W.Object:assign({}, source.parameters)
do
return self
end
end
G.Avatar.pose = function(self, _p0, dt, time)
local x = _p0[0]
local z = _p0[1]
local face = _p0[2]
local sp = _p0[3]
local act2 = _p0[4]
local t = _p0[5]
local dur = _p0[6]
local side = _p0[7]
local stun = _p0[8]
local lead = _p0[9]
local plant
local r = self.root
local b = self.body
local u = self.up
local _1 = self.arms
local aL = _1[0]
local aR = _1[1]
local aL_ = aL
local aR_ = aR
local _2 = self.legs
local lL = _2[0]
local lR = _2[1]
local k = (if __T(dur) then math.min(1, (t / dur)) else 0)
local J = self.joints
local far2 = (((self.px == nil)) or (((math.abs((x - self.px)) + math.abs((z - self.pz))) > 2.5)))
do
if __T(far2) then
self.qx = x
self.qz = z
self.uz = 0
self.ux = 0
else
do
if ((dt > 0)) then
local vx = ((x - self.px) / dt)
local vz = ((z - self.pz) / dt)
if ((__HYPOT(vx, vz) > 12)) then
vz = 0
vx = vz
end
local n = math.ceil((dt / 0.02))
local h = (dt / n)
local W2 = (if __T(self.batG) then 6.5 else 13)
do
for i = 1, n do
local tx = (self.px + (((x - self.px) * i) / n))
local tz = (self.pz + (((z - self.pz) * i) / n))
self.ux += ((((W2 * W2) * (tx - self.qx)) + ((2 * W2) * (vx - self.ux))) * h)
self.uz += ((((W2 * W2) * (tz - self.qz)) + ((2 * W2) * (vz - self.uz))) * h)
self.qx += (self.ux * h)
self.qz += (self.uz * h)
end
end
sp = __HYPOT(self.ux, self.uz)
if ((sp < 0.12)) then
sp = 0
end
end
end
end
end
self.px = x
self.pz = z
x = self.qx
z = self.qz
local way = (if ((((self.ux * math.cos((if self.fy ~= nil then self.fy else face))) + (self.uz * math.sin((if self.fy ~= nil then self.fy else face)))) < ((-0.3) * sp))) then (-1) else 1)
do
if ((act2 ~= self.was)) then
local old = self.was
self.was = act2
self.mixD = (if (((old == "shot")) and not __T(act2)) then 0.34 else (if ((act2 == "shot")) then 0.05 else (if ((((act2 == "bowl")) or ((act2 == "throw"))) or ((act2 == "dive"))) then 0.09 else 0.2)))
self.mixT = (if __T(far2) then 9 else 0)
J:forEach(function(_, j, i)
self.from[i][0]:copy(j.quaternion)
self.from[i][1]:copy(j.position)
end)
end
end
if __T(far2) then
self.mixT = 9
end
self.mixT += dt
if self.fy == nil then
self.fy = face
end
local quick
do
local _3 = (if __T(far2) then far2 else (act2 == "shot"))
local _4 = (if __T(_3) then _3 else (act2 == "stance"))
local _5 = (if __T(_4) then _4 else (act2 == "bowl"))
quick = (if __T(_5) then _5 else (act2 == "dive"))
end
local turn = math.atan2(math.sin((face - (if self.fy ~= nil then self.fy else face))), math.cos((face - (if self.fy ~= nil then self.fy else face))))
self.fy = (if __T(quick) then face else (self.fy + (turn * (1 - math.exp(((-dt) * 10))))))
local heel = (if __T(quick) then 0 else math.max((-0.28), math.min(0.28, ((turn * math.min(1, (sp / 5))) * 0.5))))
r.position:set(x, 0, z)
r.rotation:set(0, (-self.fy), 0)
b.rotation:set(0, 0, 0)
b.position:set(0, G.HIP, 0)
u.rotation:set(0, 0, 0)
self.head.rotation:set(0, 0, 0)
if (__T(stun) and ((__TYPE(stun) == "object"))) then
lead = stun
end
if ((__TYPE(stun) ~= "number")) then
stun = 0
end
if (__T(far2) or ((self.v == nil))) then
self.v = sp
self.acc = 0
end
do
local q = (1 - math.exp(((-dt) * 18)))
local a = ((sp - self.v) * 18)
self.v += ((sp - self.v) * q)
self.acc += ((a - self.acc) * (1 - math.exp(((-dt) * 9))))
end
local strolls = (((((act2 == "walk")) or ((act2 == "offer"))) or ((act2 == "push"))) or ((act2 == "carry")))
local free
do
local _6 = (not __T(act2))
local _7 = (if _6 then _6 else strolls)
free = (if __T(_7) then _7 else (act2 == "held"))
end
local run = math.min(1, (self.v / 5))
local idle = (math.sin(__MOD((time * 2.4), r.id)) * (1 - run))
local rest = (1 - run)
local w = self:gait(self.v, (dt * way), time, free, (if ((act2 == "held")) then 0.12 else 0.105))
do
do
local _ = rest
end
end
self:trail(self.v, dt, time, turn)
local leg = function(_, _p0, a, bend2, out2)
local h = _p0[0]
local s = _p0[1]
local zz = _p0[2]
local ft = _p0[3]
if out2 == nil then
out2 = 0.05
end
h.rotation:set(((-out2) * zz), 0, a)
s.rotation:set(0, 0, (-bend2))
ft.rotation:set(0, 0, 0)
ft.rotation.z = math.max((-0.45), math.min(0.6, ((bend2 - a) * (if ((bend2 > 0.9)) then 0.25 else 0.8))))
end
local arm = function(_, _p0, a, bend2, out2)
local h = _p0[0]
local f = _p0[1]
local zz = _p0[2]
if out2 == nil then
out2 = 0.12
end
h.rotation:set(((-out2) * zz), 0, a)
f.rotation:set(0, 0, bend2)
end
if not __T(free) then
b.position.z = 0
b.rotation.x = 0
u.rotation.x = 0
self.head.rotation.x = 0
end
if ((act2 == "offer")) then
arm(nil, aL, 0.3, 1.2, 0.3)
end
if ((act2 == "carry")) then
arm(nil, aL, 0.05, 0.75, 0.62)
end
if ((act2 == "push")) then
u.rotation.z -= 0.1
self.head.rotation.z += 0.08
end
do
if (((act2 == "sit")) or ((act2 == "chair"))) then
local c_ = (act2 == "chair")
b.position.y = (if __T(c_) then 0.6 else 0.13)
u.rotation.z = (if __T(c_) then (-0.08) else (-0.2))
self.head.rotation:set(0, (math.sin(__MOD((time * 0.5), r.id)) * 0.35), 0.12)
leg(nil, lL, (if __T(c_) then 1.5 else 2.15), (if __T(c_) then 1.5 else 1.95), 0.1)
leg(nil, lR, (if __T(c_) then 1.42 else 1.95), (if __T(c_) then 1.42 else 1.6), 0.16)
if __T(c_) then
arm(nil, aL, 0.75, 0.8, 0.1)
arm(nil, aR, 1, (1.2 + (math.sin(__MOD((time * 0.8), r.id)) * 0.2)), 0.1)
else
self:reach(aL_, G.V2(nil, 0.36, 0.22, (-0.06)), G.P1)
self:reach(aR_, G.V2(nil, 0.36, 0.22, 0.04), G.P2)
end
end
end
do
if ((act2 == "hug")) then
b.position.y = (-0.01)
u.rotation.z = (-0.1)
self.head.rotation:set((math.sin((time * 0.4)) * 0.05), (math.sin(__MOD((time * 0.5), r.id)) * 0.12), 0.05)
leg(nil, lL, 2.265, 1.438, 0.142)
leg(nil, lR, 2.085, 1.038, 0.172)
do
for _8, l in __ITER(self.legs) do
do
local _9 = l[0].position
_9.x = (-0.1)
end
do
local _10 = l[3].rotation
_10.z = (-1)
end
end
end
local y = (math.sin((time * 1.6)) * 0.004)
self:reach(aL_, G.V2(nil, 0.15, (0.2 + y), (-0.035)), G.V2(nil, (-0.23), (-0.5), (-0.7)))
self:reach(aR_, G.V2(nil, 0.19, (0.2 + y), 0.03), G.V2(nil, (-0.32), (-0.5), 0.75))
end
end
do
if (((act2 == "kick")) or ((act2 == "volley"))) then
local s = (if ((k < 0.3)) then ((-k) / 0.3) else ((-1) + (((k - 0.3) / 0.35) * 2.5)))
leg(nil, lR, math.min(1.5, (s * (if ((act2 == "volley")) then 1.5 else 1.1))), (if ((k < 0.45)) then 1 else 0.1))
leg(nil, lL, 0.1, 0.25)
arm(nil, aL, 0.9, 0.3, 0.9)
arm(nil, aR, (-0.9), 0.3, 0.7)
u.rotation.z = 0.12
end
end
if (((act2 == "slide")) or (((((act2 == "")) and ((stun > 0.2))) and ((stun < 0.36))) and ((sp > 2)))) then
b.position.y = 0.2
b.rotation.z = 1.05
leg(nil, lR, 0.55, 0.05)
leg(nil, lL, 0.2, 1.3)
arm(nil, aL, (-1), 0.2, 0.7)
arm(nil, aR, (-0.7), 0.2, 0.8)
end
do
if ((act2 == "fall")) then
local d = math.sin((math.min(1, (k * 1.25)) * math.pi))
b.rotation.z = ((-1.45) * d)
b.position.y = (G.HIP - (0.72 * d))
arm(nil, aL, (2.4 * d), 0.3, 0.4)
arm(nil, aR, (2.2 * d), 0.3, 0.5)
end
end
do
if ((act2 == "dive")) then
local d = math.min(1, (k * 3.2))
local e = (if ((k > 0.75)) then (1 - ((k - 0.75) * 4)) else 1)
b.rotation.x = (((((side * math.cos(face)) * 1.35) * d) * e) * (if ((math.cos(face) < 0)) then 1 else 1))
b.position.y = ((G.HIP - ((0.45 * d) * e)) + (math.sin((k * math.pi)) * 0.35))
local o = (1 - e)
local tuck = math.sin((o * math.pi))
local off = math.sin((d * math.pi))
b.position.y -= (0.2 * tuck)
u.rotation:set(0, (((side * 0.25) * d) * e), (((0.12 * d) * e) - (0.7 * tuck)))
do
for _11, _12 in __ITER(__A({[0]=__A({[0]=aL, side}, 2), __A({[0]=aR, (-side)}, 2)}, 2)) do
local l = _12[0]
local s = _12[1]
arm(nil, l, ((0.6 + ((2.3 * d) * e)) + ((0.12 * s) * e)), (0.1 + (0.8 * o)), (0.1 - (0.15 * e)))
end
end
leg(nil, lL, ((0.25 + ((0.75 * (if ((side > 0)) then 1 else 0.2)) * off)) + (1.1 * tuck)), ((0.5 + (0.8 * off)) + (1.4 * tuck)))
leg(nil, lR, (((-0.1) + ((0.75 * (if ((side > 0)) then 0.2 else 1)) * off)) + (0.8 * tuck)), ((0.3 + (0.8 * off)) + (1.5 * tuck)))
end
end
do
if ((act2 == "bicycle")) then
local j = math.min(1, (k / 0.72))
local h = math.sin((j * math.pi))
local tilt = (if ((k < 0.62)) then (math.sin(((math.min(1, (k / 0.32)) * math.pi) / 2)) * 1.95) else (1.95 * (1 - ((k - 0.62) / 0.38))))
r.rotation.y = ((-face) + math.pi)
b.rotation.z = math.max(0, tilt)
b.position.y = math.max((0.3 + (0.5 * math.min(1, (math.abs((k - 0.72)) * 3.5)))), ((G.HIP + (h * 0.72)) - (if ((k > 0.6)) then 0.2 else 0)))
local c_ = ((k - 0.12) / 0.26)
leg(nil, lR, (if ((c_ < 0)) then (-0.5) else math.min(1.75, ((-0.5) + (c_ * 2.4)))), 0.12)
leg(nil, lL, (if ((c_ < 0.4)) then 1.35 else math.max(0.1, (1.35 - ((c_ - 0.4) * 2)))), 0.65)
arm(nil, aL, (-0.7), 0.3, 1.2)
arm(nil, aR, (-0.7), 0.3, 1.2)
end
end
local E3 = function(_, v)
v = G.clamp01(nil, v)
do
return ((v * v) * (3 - (2 * v)))
end
end
local crouch = function(_, d, out2)
if out2 == nil then
out2 = 0.16
end
return plant(nil, 0, 0, d, (0.02 + (out2 * 0.7)))
end
plant = function(_, xL, xR, d, z2, yL, yR, gL, gR)
if z2 == nil then
z2 = 0.1
end
if yL == nil then
yL = 0
end
if yR == nil then
yR = 0
end
if gL == nil then
gL = 0
end
if gR == nil then
gR = 0
end
local Y
do
local _1 = (math.min(G.HIP, (0.13 + (0.809 * self.legK))) - d)
b.position.y = _1
Y = _1
end
local a = function(_, g)
return ((0.1 * math.cos(g)) - (math.min(0, g) * 0.15))
end
self:foot(lL, xL, ((a(nil, gL) + yL) - Y), (lL[2] * z2), gL, 0.15)
self:foot(lR, xR, ((a(nil, gR) + yR) - Y), (lR[2] * z2), gR, 0.15)
end
do
if ((act2 == "ready")) then
local k2 = E3(nil, (t * 3))
local o = ((time * 3.4) + (r.id * 1.9))
local n = math.sin(o)
local up = function(_, v)
return (((math.max(0, v) ^ 1.5) * 0.055) * k2)
end
plant(nil, (0.03 * n), ((-0.03) * n), ((0.15 + (0.028 * math.sin(((o * 2) + 0.6)))) * k2), 0.15, up(nil, n), up(nil, (-n)), ((((-0.5) * up(nil, n)) / 0.055) * 0.5), ((((-0.5) * up(nil, (-n))) / 0.055) * 0.5))
b.position.z = ((n * 0.035) * k2)
u.rotation:set(((n * 0.06) * k2), 0, (((-0.56) + (0.05 * math.sin((o * 2)))) * k2))
self.head.rotation:set(((-n) * 0.05), (math.sin(__MOD((time * 0.6), r.id)) * 0.2), (0.46 * k2))
arm(nil, aL, ((0.75 * k2) + (n * 0.13)), (0.6 + (0.12 * math.sin(((o * 2) + 1)))), 0.3)
arm(nil, aR, ((0.75 * k2) - (n * 0.13)), (0.6 + (0.12 * math.sin((o * 2)))), 0.3)
end
end
do
if ((act2 == "squat")) then
local n = math.sin(__MOD((time * 1.7), r.id))
local o = math.sin(((time * 3.4) + 0.7))
plant(nil, 0.19, 0.19, (0.41 + (0.03 * o)), 0.31)
b.position.z = (n * 0.04)
u.rotation:set(((-n) * 0.08), (n * 0.07), ((-0.42) + (0.04 * o)))
self.head.rotation:set((n * 0.05), ((-n) * 0.1), 0.38)
local y = (o * 0.035)
self:reach(aL_, G.V2(nil, 0.36, (0.08 + y), (-0.06)), G.P1)
self:reach(aR_, G.V2(nil, 0.36, (0.08 + y), 0.06), G.P2)
end
end
if ((act2 == "gather")) then
crouch(nil, (0.12 * math.sin((k * math.pi))))
self:reach(aL_, G.V2(nil, 0.34, 0.3, (-0.05)), G.P1)
self:reach(aR_, G.V2(nil, 0.34, 0.3, 0.05), G.P2)
end
do
if ((act2 == "pick")) then
local h = math.sin((E3(nil, k) * math.pi))
plant(nil, (0.24 * h), ((-0.3) * h), (0.4 * h), 0.1, 0, 0, 0, ((-0.75) * h))
u.rotation:set(0, (0.35 * h), ((-0.85) * h))
self.head.rotation.z = (0.25 * h)
arm(nil, aR, (0.95 * h), 0.15, 0.05)
arm(nil, aL, (0.1 - (0.5 * h)), 0.7, 0.45)
end
end
do
if ((act2 == "catch")) then
local h = E3(nil, (t / 0.3))
crouch(nil, (0.1 * h))
u.rotation.z = (0.12 * h)
self.head.rotation.z = (0.3 * h)
local y = (0.46 + (if ((t > 0.45)) then ((-0.22) * E3(nil, ((t - 0.45) / 0.4))) else 0))
self:reach(aL_, G.V2(nil, 0.34, y, (-0.055)), G.P1)
self:reach(aR_, G.V2(nil, 0.34, y, 0.055), G.P2)
end
end
do
if ((act2 == "throw")) then
local q = E3(nil, (k * 1.6))
local p = E3(nil, (k / 0.28))
local n = E3(nil, ((k - 0.5) / 0.5))
arm(nil, aR, (((-2.6) + (q * 4)) - (n * 0.7)), ((1.5 * (1 - q)) + (n * 0.5)), (0.35 - (n * 0.6)))
arm(nil, aL, ((1.4 * (1 - q)) - (0.5 * q)), (0.3 + q), 0.4)
b.rotation.y = (0.35 - (0.7 * q))
u.rotation.y = (0.5 - (q * 1.1))
u.rotation.z = ((0.2 - (0.6 * q)) + (n * 0.1))
self.head.rotation:set(0, ((-(b.rotation.y + u.rotation.y)) * 0.85), ((-u.rotation.z) * 0.7))
plant(nil, ((0.42 * p) - (0.3 * n)), ((-0.4) + (0.62 * n)), ((0.09 + (0.07 * math.sin((q * math.pi)))) - (0.03 * n)), 0.1, ((1 - p) * 0.22), (0.2 * math.sin((n * math.pi))), 0, (((-0.85) * q) * (1 - n)))
end
end
do
if ((act2 == "bowl")) then
local a = (if ((k < 0.26)) then 0 else (if ((k < 0.5)) then E3(nil, ((k - 0.26) / 0.24)) else (1 + ((k - 0.5) * 2.2))))
local up = (if ((k < 0.3)) then E3(nil, (k / 0.3)) else math.max(0, (1 - ((k - 0.3) / 0.2))))
arm(nil, aR, (0.35 - (a * 3.6)), (0.12 + (0.6 * (1 - math.min(1, (a * 2))))), 0.1)
arm(nil, aL, ((0.4 + (up * 2.3)) - (if ((k > 0.5)) then ((k - 0.5) * 2.4) else 0)), (0.15 + (if ((k > 0.5)) then 0.9 else 0)), 0.18)
u.rotation.z = ((0.24 * up) - (if ((k > 0.42)) then (math.min(1, ((k - 0.42) / 0.3)) * 0.85) else 0))
u.rotation.y = ((0.75 * up) - (if ((k > 0.42)) then (math.min(1, ((k - 0.42) / 0.2)) * 0.6) else 0))
self.head.rotation.z = ((-u.rotation.z) * 0.7)
self.head.rotation.y = ((-u.rotation.y) * 0.8)
do
if ((k < 0.3)) then
b.position.y = (G.HIP + (math.sin(((k / 0.3) * math.pi)) * 0.24))
leg(nil, lL, (0.95 * up), (1.1 * up))
leg(nil, lR, (-0.15), 0.5)
else
do
if ((k < 0.62)) then
b.position.y = (G.HIP - 0.05)
leg(nil, lL, 0.52, 0.04)
leg(nil, lR, ((-0.55) + (if ((k > 0.5)) then ((k - 0.5) * 6) else 0)), (0.45 + (if ((k > 0.5)) then ((k - 0.5) * 6) else 0)))
b.position.y -= (0.05 * math.sin((G.clamp01(nil, ((k - 0.4) / 0.22)) * math.pi)))
else
local q = ((k - 0.62) / 0.38)
local e = E3(nil, (q * 1.25))
local n = E3(nil, ((q - 0.55) / 0.45))
plant(nil, (0.38 - (0.8 * q)), ((-0.2) + (0.64 * e)), (0.08 + (0.05 * math.sin((q * math.pi)))), 0.08, (0.05 * n), ((0.24 * (1 - e)) * (1 - (0.4 * q))), ((-0.95) * q), 0)
u.rotation.z += (0.45 * n)
self.head.rotation.z = ((-u.rotation.z) * 0.75)
b.rotation.y = ((-0.22) * math.sin((q * math.pi)))
end
end
end
end
end
end
do
if (((act2 == "lean")) or ((act2 == "wait"))) then
local f = (act2 == "lean")
do
if __T(f) then
local n = math.sin((time * 1.5))
local o = math.sin(((time * 3) + 0.5))
crouch(nil, (0.13 + (0.03 * o)), 0.2)
b.position.z = (n * 0.035)
u.rotation:set(((-n) * 0.06), 0, ((-0.5) + (0.05 * o)))
self.head.rotation:set(0, (math.sin((time * 0.55)) * 0.3), (0.42 - (0.04 * o)))
self.root:updateMatrixWorld(true)
do
for _13, _14 in __ITER(__A({[0]=__A({[0]=lL, aL_, G.P1}, 3), __A({[0]=lR, aR_, G.P2}, 3)}, 2)) do
local q = _14[0]
local a = _14[1]
local p = _14[2]
self:reach(a, u:worldToLocal(q[1]:getWorldPosition(__NEW(G.Vector3))):add(G.T8:set(0.09, 0.13, ((-q[2]) * 0.03))), p)
end
end
else
local n = math.tanh((math.sin((time * 1.05)) * 2.6))
local o = math.sin((time * 2.3))
local e = math.max(0, n)
local g = math.max(0, (-n))
plant(nil, (0.02 + (0.1 * g)), (0 + (0.1 * e)), (0.035 + (0.008 * o)), 0.12, 0, 0, ((-0.3) * g), ((-0.3) * e))
b.position.z = ((-n) * 0.05)
u.rotation:set(((-n) * 0.1), 0, ((-0.05) + (0.02 * o)))
self.head.rotation:set((n * 0.05), (math.sin(((time * 0.6) + 1)) * 0.35), 0)
arm(nil, aL, (0.06 + (0.06 * o)), 0.3, 0.3)
arm(nil, aR, (0.02 - (0.06 * o)), 0.3, 0.3)
end
end
end
end
do
if __T(self.batG) then
local away = (((act2 == "lean")) or ((act2 == "wait")))
self.batG.scale:setScalar((if __T(away) then 0.0001 else 1))
if not __T(away) then
self:bat(act2, t, k, run, side, stun, lead, idle, w, leg, lL, lR)
end
end
end
do
if ((((((act2 == "stance")) or ((act2 == "squat"))) or ((act2 == "ready"))) or ((act2 == "lean"))) or ((act2 == "wait"))) then
do
for _15, _16 in __ITER(self.legs) do
local h = _16[0]
local s = _16[1]
local zz = _16[2]
local ft = _16[3]
ft.quaternion:copy(h.quaternion):multiply(s.quaternion):invert():multiply(G.Q2:setFromAxisAngle(G.UP, ((-zz) * (if ((act2 == "stance")) then 0.1 else 0.32))))
end
end
end
end
if (((act2 == "shot")) and __T(self.soles)) then
self.legs:forEach(function(_, _p0, i)
local h = _p0[0]
local s = _p0[1]
local ft = _p0[3]
local _1 = self.soles[i]
local turn2 = _1[0]
local tip = _1[1]
ft.quaternion:copy(b.quaternion):multiply(h.quaternion):multiply(s.quaternion):invert():multiply(G.Q2:setFromAxisAngle(G.UP, turn2)):multiply(G.Q2:setFromAxisAngle(G.FWD, tip))
end)
end
do
if ((act2 == "four")) then
arm(nil, aL, 0.1, 0.2, 0.15)
local s = math.sin((t * 9))
self:reach(aR_, G.V2(nil, 0.4, (0.42 + (s * 0.05)), (0.05 + (s * 0.3))), G.P2)
end
end
if ((act2 == "six")) then
arm(nil, aL, 3, 0.05, (-0.12))
arm(nil, aR, 3, 0.05, (-0.12))
end
do
if ((act2 == "out")) then
local q = E3(nil, (t / 0.5))
arm(nil, aR, (3 * q), 0.05, 0.05)
end
end
do
if ((act2 == "wide")) then
local q = E3(nil, (t / 0.35))
arm(nil, aL, 0, 0.02, (1.5 * q))
arm(nil, aR, 0, 0.02, (1.5 * q))
end
end
do
if ((act2 == "noball")) then
local q = E3(nil, (t / 0.35))
arm(nil, aR, 0, 0.02, (1.5 * q))
end
end
do
if ((act2 == "cheer")) then
local h = math.abs(math.sin((t * 7)))
local way2 = (if __T(self.batG) then 0 else math.fmod(r.id, 3))
local c_ = math.fmod(((t * 1.2) + (r.id * 0.17)), 1)
local dip = (if ((c_ < 0.3)) then math.sin(((c_ / 0.3) * math.pi)) else (if ((c_ > 0.82)) then (math.sin((((c_ - 0.82) / 0.18) * math.pi)) * 0.7) else 0))
local q = G.clamp01(nil, ((c_ - 0.24) / 0.58))
local air = ((4 * q) * (1 - q))
local lift2 = (E3(nil, ((c_ - 0.16) / 0.2)) * (1 - E3(nil, ((c_ - 0.8) / 0.2))))
b.rotation:set(0, 0, 0)
do
if ((way2 == 0)) then
crouch(nil, (0.03 + (dip * 0.17)), 0.12)
b.position.y += (air * 0.36)
u.rotation.z = (((-0.3) * dip) + (0.14 * air))
self.head.rotation.z = (0.12 + (0.2 * air))
do
for _17, _18 in __ITER(__A({[0]=__A({[0]=aL, 0}, 2), __A({[0]=aR, 0.12}, 2)}, 2)) do
local a = _18[0]
local s = _18[1]
arm(nil, a, ((0.5 + (lift2 * 2.35)) - s), (1 - (lift2 * 0.75)), (0.25 - (0.75 * lift2)))
end
end
if ((air > 0.02)) then
leg(nil, lL, (0.25 + (0.35 * air)), (0.3 + (1.1 * air)))
leg(nil, lR, (0.02 - (0.2 * air)), (0.25 + (0.95 * air)))
end
end
end
if ((way2 == 1)) then
crouch(nil, (0.03 + (dip * 0.12)), 0.1)
b.position.y += (air * 0.16)
b.rotation.y = ((-0.25) * lift2)
u.rotation:set(0, (0.35 * lift2), (0.1 - (0.3 * dip)))
self.head.rotation.z = 0.2
arm(nil, aR, (0.6 + (lift2 * 2.2)), (1.9 - (lift2 * 1.5)), (0.2 - (0.45 * lift2)))
arm(nil, aL, (0.35 - (0.5 * lift2)), 1.6, 0.25)
if ((air > 0.02)) then
leg(nil, lL, (0.3 + (0.8 * air)), (0.3 + (1.3 * air)))
end
end
do
if ((way2 == 2)) then
local n = math.sin((t * 5.4))
local o = math.abs(n)
crouch(nil, (0.05 + (0.05 * o)), 0.16)
b.position.z = ((-n) * 0.06)
b.rotation.y = (n * 0.22)
u.rotation:set((n * 0.16), ((-n) * 0.3), 0.05)
self.head.rotation:set(((-n) * 0.12), (n * 0.1), 0.16)
arm(nil, aL, (2.45 + (n * 0.4)), (0.5 - (n * 0.3)), (-0.5))
arm(nil, aR, (2.45 - (n * 0.4)), (0.5 + (n * 0.3)), (-0.5))
end
end
end
end
b.rotation.x -= heel
do
if ((self.mixT < self.mixD)) then
local m = (self.mixT / self.mixD)
local e = ((m * m) * (3 - (2 * m)))
J:forEach(function(_, j, i)
local _1 = self.from[i]
local q = _1[0]
local p = _1[1]
G.Q2:copy(j.quaternion)
j.quaternion:copy(q):slerp(G.Q2, e)
j.position:lerpVectors(p, G.T8:copy(j.position), e)
end)
end
end
do
local h = self.hem.rotation
local c_ = function(_, v, l)
return math.max((-l), math.min(l, v))
end
h.x += c_(nil, ((-u.rotation.x) * 0.7), 0.16)
h.y = c_(nil, ((-u.rotation.y) * 0.6), 0.35)
h.z += (c_(nil, ((-u.rotation.z) * 0.4), 0.26) + (0.2 * G.clamp01(nil, (math.max(lL[0].rotation.z, lR[0].rotation.z) - (b.rotation.z * 0.5)))))
end
do
for _19, _20 in __ITER(self.mids) do
local m = _20[0]
local q = _20[1]
m.quaternion:identity():slerp(q.quaternion, 0.5)
end
end
do
if __T(self.faces) then
local F2 = self.faces
local w2 = math.fmod(((time * 0.26) + (r.id * 0.37)), 1)
F2.m.map = (if ((act2 == "sad")) then F2[4] else (if ((((((act2 == "cheer")) or ((act2 == "dive"))) or (((act2 == "shot")) and ((t < 0.45)))) or (((act2 == "bowl")) and ((k > 0.3)))) or (((act2 == "throw")) and ((k < 0.6)))) then F2[3] else (if ((w2 < 0.028)) then F2[2] else F2.own)))
end
end
end
G.Avatar.bat = function(self, act2, t, k, run, side, stun, s, idle, w, leg, lL, lR)
local E3 = function(_, v)
v = G.clamp01(nil, v)
do
return ((v * v) * (3 - (2 * v)))
end
end
local b = self.body
local u = self.up
local h = self.head
if (((act2 == "stance")) or ((act2 == "shot"))) then
h.rotation.y = 1.25
end
do
if ((act2 == "stance")) then
local q = (if (__T(s) and __T(s.lift)) then s.lift else 0)
local low2 = (if (__T(s) and __T(s.low)) then s.low else 0)
local c_ = math.fmod((t * 0.19), 1)
local d = (math.max(low2, (E3(nil, (c_ / 0.07)) * (1 - E3(nil, ((c_ - 0.34) / 0.08))))) * (1 - E3(nil, (q * 3))))
local beat2 = (math.abs(math.sin((((if ((low2 > 0.5)) then math.fmod((t * 0.5), 1) else c_) * math.pi) / 0.105))) ^ 1.6)
local rock = math.sin((t * 2.1))
local bob = math.sin(((t * 4.2) + 0.6))
local step2 = math.sin((G.clamp01(nil, q) * math.pi))
b.position:set(((-0.045) + (0.012 * bob)), (((G.HIP - 0.12) - (0.022 * bob)) - (0.03 * q)), (((rock * 0.045) * (1 - (0.6 * q))) + (0.03 * q)))
local Y = b.position.y
local X = b.position.x
local Z = b.position.z
self:foot(lL, (0.1 - X), (((0.1 + (step2 * 0.05)) + ((math.max(0, rock) ^ 3) * 0.012)) - Y), (((-0.215) - (step2 * 0.03)) - Z), 0)
self:foot(lR, (0.09 - X), ((0.1 + ((math.max(0, (-rock)) ^ 3) * 0.012)) - Y), (0.235 - Z), 0)
u.rotation:set(((-rock) * 0.07), ((0.05 * math.sin(((t * 2.1) + 0.8))) + (0.12 * q)), (((-0.34) - (0.03 * bob)) - (0.05 * d)))
h.quaternion:setFromAxisAngle(G.FWD, (0.22 + (0.05 * d))):multiply(G.Q2:setFromAxisAngle(G.UP, (1.25 - ((0.45 * E3(nil, ((math.sin(((t * 0.43) + 2)) - 0.72) / 0.2))) * (1 - E3(nil, (q * 3)))))))
h.rotation.x += (rock * 0.05)
local m = (if ((d > 0.001)) then G.mixK(nil, "guard", "rest", d) else G.mixK(nil, "guard", "lift", q))
local wag = ((1 - d) * (1 - (0.35 * q)))
do
local _1 = m[0]
_1.y += (((beat2 * 0.075) * d) + ((wag * 0.022) * math.sin(((t * 4.2) + 1.4))))
end
do
local _2 = m[0]
_2.x += ((wag * 0.016) * math.sin((t * 4.2)))
end
do
local _3 = m[0]
_3.z += ((wag * 0.02) * math.sin(((t * 2.1) + 2)))
end
do
local _4 = m[1]
_4.x += ((wag * 0.17) * math.sin(((t * 4.2) + 0.4)))
end
do
local _5 = m[1]
_5.z += (((wag * 0.2) * math.sin(((t * 4.2) + 1.9))) + ((beat2 * 0.12) * d))
end
self:hold(__UNP(m))
do return end
end
end
do
if (((act2 == "shot")) and __T(s)) then
do
local hit2 = math.max(0.09, math.min(0.36, (0.2 + (if __T(s.early) then s.early else 0))))
t = (if ((t < hit2)) then ((t * 0.2) / hit2) else ((t - hit2) + 0.2))
end
local a = math.abs(s.ang)
local leg_ = (s.ang > 0)
local back2 = (((s.y > 0.95)) or (((a > 1.25)) and ((s.y > 0.45))))
local kind = (if ((s.type == "defend")) then "block" else (if (((s.type == "loft")) and ((a < 1.2))) then "loft" else (if ((a > 2.1)) then (if __T(leg_) then "glance" else "cut") else (if (((a > 0.95)) or ((s.y > 1.05))) then (if __T(leg_) then "pull" else "cut") else "drive"))))
local soft = (if ((kind == "block")) then 0.35 else 1)
local turn = (if ((kind == "pull")) then 1 else (if ((kind == "cut")) then (-0.3) else (if ((kind == "loft")) then 0.55 else (if __T(leg_) then 0.5 else 0.14))))
local st = E3(nil, (t / 0.17))
local up = math.sin((G.clamp01(nil, (t / 0.17)) * math.pi))
local thr = (E3(nil, ((t - 0.15) / 0.3)) * soft)
local low2 = (E3(nil, (t / 0.19)) * (1 - E3(nil, ((t - 0.24) / 0.4))))
local rest = E3(nil, ((t - 0.5) / 0.45))
local yaw = ((0.62 * turn) * E3(nil, ((t - 0.09) / 0.34)))
local cy = math.cos(yaw)
local sy2 = math.sin(yaw)
local BX = ((-0.03) + (0.09 * st))
local BY = ((((G.HIP - 0.13) - (0.075 * low2)) + (0.045 * rest)) + (if ((kind == "loft")) then (0.05 * thr) else 0))
local BZ = (if __T(back2) then ((0.15 * st) - (0.1 * thr)) else ((((-0.16) * st) * (0.6 + (0.4 * soft))) - (0.1 * thr)))
b.position:set(BX, BY, BZ)
b.rotation:set(0, yaw, 0)
local put = function(_, l, x, z, y, tip2)
local X = (x - BX)
local Z = (z - BZ)
self:foot(l, ((X * cy) - (Z * sy2)), ((((0.1 * math.cos(tip2)) - (math.min(0, tip2) * 0.15)) + y) - BY), ((X * sy2) + (Z * cy)), 0)
end
local tip = (if __T(back2) then ((-0.25) * thr) else ((-0.85) * thr))
put(nil, lL, (0.1 + (0.05 * st)), (if __T(back2) then ((-0.215) + (0.06 * st)) else ((-0.215) - ((0.3 * st) * (0.65 + (0.35 * soft))))), (up * (if __T(back2) then 0.03 else 0.075)), 0)
put(nil, lR, (0.09 - (0.02 * thr)), (if __T(back2) then (0.235 + (0.17 * st)) else (0.235 - (0.09 * thr))), (if __T(back2) then (up * 0.06) else 0), tip)
self.soles = __A({[0]=__A({[0]=((0.12 + (0.35 * st)) + (yaw * 0.3)), (if __T(back2) then 0 else (0.35 * up))}, 2), __A({[0]=(0.05 + ((0.85 * thr) * (if __T(back2) then 0.4 else 1))), tip}, 2)}, 2)
local coil = (E3(nil, (t / 0.08)) * (1 - E3(nil, ((t - 0.08) / 0.12))))
local sh = (((((-0.3) * coil) + (0.22 * E3(nil, ((t - 0.06) / 0.12)))) + ((0.7 * turn) * E3(nil, ((t - 0.09) / 0.32)))) + ((0.22 * thr) * (if ((kind == "cut")) then 0 else 1)))
u.rotation:set(((0.1 * low2) * (if __T(back2) then (-1) else 1)), sh, ((((-0.32) - (0.12 * low2)) + ((if ((kind == "loft")) then 0.5 else 0.17) * thr)) + (0.05 * rest)))
h.rotation:set(0, ((1.25 - (sh * 0.75)) - (yaw * 0.7)), ((0.1 - (0.16 * low2)) + ((if ((kind == "loft")) then 0.42 else 0.16) * thr)))
local m = G.swing(nil, kind, t)
do
local _6 = m[0]
_6.y -= (0.05 * rest)
end
do
local _7 = m[0]
_7.x += (0.02 * rest)
end
self:hold(__UNP(m))
do return end
end
end
do
if ((act2 == "sad")) then
local e = E3(nil, (t / 0.5))
local n = (math.sin((t * 1.6)) * 0.06)
h.rotation:set(0, (n * 2), ((-0.5) * e))
u.rotation.z = ((-0.3) * e)
b.position.y = (G.HIP - 0.02)
leg(nil, lL, (0.05 + ((w * 0.4) * run)), 0.1)
leg(nil, lR, (((-w) * 0.4) * run), 0.1)
local p2 = G.V2(nil, 0.16, (-0.02), 0.22)
self.batG.quaternion:setFromUnitVectors(G.DOWN, G.V2(nil, 0.25, (-1), 0.1):normalize())
self.batG.position:copy(p2):add(G.V2(nil, 0, (-0.1), 0))
self:reach(self.arms[1], p2, G.P2)
do return end
end
end
do
if ((act2 == "held")) then
h.rotation.y = 0.5
local m = G.mixK(nil, "loose", "loose", 0)
leg(nil, lL, 0.08, 0.1, 0.12)
leg(nil, lR, 0, 0.1, 0.12)
b.position.y = (G.HIP - 0.01)
u.rotation.z = (-0.06)
self:hold(__UNP(m))
do return end
end
end
if ((act2 == "cheer")) then
self.batG.position:set(0.05, 0.98, 0.32)
self.batG.rotation:set(0, 0, math.pi)
self:reach(self.arms[1], G.V2(nil, 0.06, 0.88, 0.3), G.P2)
do return end
end
local g = ((run * run) * (3 - (2 * run)))
local sw = (math.sin((self.phase - 0.35)) * g)
local br = (G.clamp01(nil, ((-self.acc) / 10)) * G.clamp01(nil, (self.v / 2.5)))
local p = G.V2(nil, ((0.2 - (0.06 * g)) + (0.19 * sw)), (((0.02 + (0.05 * g)) + ((0.05 * sw) * sw)) + (0.04 * sw)), 0.24):lerp(G.T8:set(0.42, 0.04, 0.2), br)
local D = G.V2(nil, ((0.55 - (0.05 * g)) + (0.75 * sw)), (((-1) + (0.28 * g)) + (0.42 * math.max(0, sw))), (0.08 + (0.05 * g))):lerp(G.T8:set(1, (-0.62), 0.02), br)
u.rotation.z -= (0.22 * br)
self.batG.quaternion:setFromUnitVectors(G.DOWN, D:normalize())
self.batG.position:copy(p):addScaledVector(G.V2(nil, 0, (-0.1), 0), 1)
self:reach(self.arms[1], p, G.P2)
end
return {}
