--!nocheck
--!nolint
--!optimize 2
-- Written by tools/pack.mjs from the game's own source. Do not edit.
local rt = require("rt")
local G, F, W = rt.G, rt.F, rt.W
local __T, __S, __N, __L, __A, __SET, __UNP, __CAT, __LIST, __ASSIGN, __NEW, __CM, __ITER, __ROUND, __HYPOT, __TRUNC, __IMUL, __MOD, __TYPE, __CTOR, __RE, __BIND, __KEYS, __SHL, __SHR, __USHR, __BAND, __BOR, __BXOR, __IN, __PACK, __CLASS, __ACC, __PROP, __EXT, __IS, __OMIT = rt.T, rt.S, rt.N, rt.L, rt.A, rt.SET, rt.UNP, rt.CAT, rt.LIST, rt.ASSIGN, rt.NEW, rt.CM, rt.ITER, rt.ROUND, rt.HYPOT, rt.TRUNC, rt.IMUL, rt.MOD, rt.TYPE, rt.CTOR, rt.RE, rt.BIND, rt.KEYS, rt.SHL, rt.SHR, rt.USHR, rt.BAND, rt.BOR, rt.BXOR, rt.IN, rt.PACK, rt.CLASS, rt.ACC, rt.PROP, rt.EXT, rt.IS, rt.OMIT
G.Box3.__ctor = function(self, min8, max11)
if min8 == nil then
min8 = __NEW(G.Vector3, math.huge, math.huge, math.huge)
end
if max11 == nil then
max11 = __NEW(G.Vector3, (-math.huge), (-math.huge), (-math.huge))
end
self.isBox3 = true
self.min = min8
self.max = max11
end
G.Box3.set = function(self, min8, max11)
self.min:copy(min8)
self.max:copy(max11)
do
return self
end
end
G.Box3.setFromBufferAttribute = function(self, attribute)
self:makeEmpty()
do
local i = 0
local il = attribute.count
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
self:expandByPoint(G._vector_Sb:fromBufferAttribute(attribute, i))
end
end
do
return self
end
end
G.Box3.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.Box3.copy = function(self, box4)
self.min:copy(box4.min)
self.max:copy(box4.max)
do
return self
end
end
G.Box3.makeEmpty = function(self)
do
self.min.z = math.huge
local _1 = math.huge
self.min.y = _1
self.min.x = _1
end
do
local _2 = (-math.huge)
self.max.z = _2
local _3 = _2
self.max.y = _3
self.max.x = _3
end
do
return self
end
end
G.Box3.isEmpty = function(self)
do
return ((((self.max.x < self.min.x)) or ((self.max.y < self.min.y))) or ((self.max.z < self.min.z)))
end
end
G.Box3.getCenter = function(self, target)
do
return (if __T(self:isEmpty()) then target:set(0, 0, 0) else target:addVectors(self.min, self.max):multiplyScalar(0.5))
end
end
G.Box3.getSize = function(self, target)
do
return (if __T(self:isEmpty()) then target:set(0, 0, 0) else target:subVectors(self.max, self.min))
end
end
G.Box3.expandByPoint = function(self, point)
self.min:min(point)
self.max:max(point)
do
return self
end
end
G.Box3.union = function(self, box4)
self.min:min(box4.min)
self.max:max(box4.max)
do
return self
end
end
G.Box3.applyMatrix4 = function(self, matrix)
if __T(self:isEmpty()) then
do
return self
end
end
G._points[0]:set(self.min.x, self.min.y, self.min.z):applyMatrix4(matrix)
G._points[1]:set(self.min.x, self.min.y, self.max.z):applyMatrix4(matrix)
G._points[2]:set(self.min.x, self.max.y, self.min.z):applyMatrix4(matrix)
G._points[3]:set(self.min.x, self.max.y, self.max.z):applyMatrix4(matrix)
G._points[4]:set(self.max.x, self.min.y, self.min.z):applyMatrix4(matrix)
G._points[5]:set(self.max.x, self.min.y, self.max.z):applyMatrix4(matrix)
G._points[6]:set(self.max.x, self.max.y, self.min.z):applyMatrix4(matrix)
G._points[7]:set(self.max.x, self.max.y, self.max.z):applyMatrix4(matrix)
self:setFromPoints(G._points)
do
return self
end
end
G.Box3.translate = function(self, offset)
self.min:add(offset)
self.max:add(offset)
do
return self
end
end
G.Box3.equals = function(self, box4)
do
local _1 = box4.min:equals(self.min)
return (if __T(_1) then box4.max:equals(self.max) else _1)
end
end
G.Source.__ctor = function(self, data)
if data == nil then
data = nil
end
self.isSource = true
do
local _1 = G._sourceId
G._sourceId = _1 + 1
W.Object:defineProperty(self, "id", {value = _1})
end
self.uuid = G.generateUUID(nil)
self.data = data
self.dataReady = true
self.version = 0
end
G.Source.getSize = function(self, target)
local data = self.data
if (((__TYPE(W.HTMLVideoElement) ~= "undefined")) and (__IS(data, W.HTMLVideoElement))) then
target:set(data.videoWidth, data.videoHeight, 0)
else
if (__IS(data, W.VideoFrame)) then
target:set(data.displayHeight, data.displayWidth, 0)
else
if ((data ~= nil)) then
target:set(data.width, data.height, (if __T(data.depth) then data.depth else 0))
else
target:set(0, 0, 0)
end
end
end
do
return target
end
end
__ACC(G.Source, "needsUpdate", 2, function(self, value)
if ((value == true)) then
self.version += 1
end
end)
G.InterleavedBuffer.__ctor = function(self, array, stride)
self.isInterleavedBuffer = true
self.array = array
self.stride = stride
do
local _1 = 0
self.count = (if ((array ~= nil)) then (__L(array) / stride) else 0)
end
self.usage = G.StaticDrawUsage
self.updateRanges = __A({}, 0)
self.version = 0
self.uuid = G.generateUUID(nil)
end
__ACC(G.InterleavedBuffer, "needsUpdate", 2, function(self, value)
if ((value == true)) then
self.version += 1
end
end)
G.InterleavedBuffer.copy = function(self, source)
self.array = __NEW(__CTOR(source.array), source.array)
self.count = source.count
self.stride = source.stride
self.usage = source.usage
do
return self
end
end
G.InterleavedBuffer.set = function(self, value, offset)
if offset == nil then
offset = 0
end
self.array:set(value, offset)
do
return self
end
end
G.InterleavedBuffer.clone = function(self, data)
do
local _2 = data.arrayBuffers
local _1 = 0
if ((_2 == nil)) then
data.arrayBuffers = {}
end
end
do
local _4 = self.array.buffer._uuid
local _3 = 0
if ((_4 == nil)) then
self.array.buffer._uuid = G.generateUUID(nil)
end
end
do
local _6 = data.arrayBuffers[self.array.buffer._uuid]
local _5 = 0
if ((_6 == nil)) then
__SET(data.arrayBuffers, self.array.buffer._uuid, __CM(self.array, "slice", 0).buffer)
end
end
local array = __NEW(__CTOR(self.array), data.arrayBuffers[self.array.buffer._uuid])
local ib = __NEW(__CTOR(self), array, self.stride)
ib:setUsage(self.usage)
do
return ib
end
end
G.Shape.__ctor = function(self, points)
G.Path.__ctor(self, points)
self.uuid = G.generateUUID(nil)
self.type = "Shape"
self.holes = __A({}, 0)
end
G.Shape.extractPoints = function(self, divisions)
do
return {shape = self:getPoints(divisions), holes = self:getPointsHoles(divisions)}
end
end
G.Shape.copy = function(self, source)
G.Path.copy(self, source)
self.holes = __A({}, 0)
do
local i = 0
local l = __L(source.holes)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < l)) then break end
local hole = source.holes[i]
self.holes:push(hole:clone())
end
end
do
return self
end
end
G.ShapeUtils.isClockWise = function(self, pts)
do
return (G.ShapeUtils:area(pts) < 0)
end
end
G.ShapeUtils.triangulateShape = function(self, contour, holes)
local vertices = __A({}, 0)
local holeIndices = __A({}, 0)
local faces2 = __A({}, 0)
G.removeDupEndPts(nil, contour)
G.addContour(nil, vertices, contour)
local holeIndex = __L(contour)
holes:forEach(G.removeDupEndPts)
do
local i = 0
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < __L(holes))) then break end
holeIndices:push(holeIndex)
holeIndex += __L(holes[i])
G.addContour(nil, vertices, holes[i])
end
end
local triangles = G.Earcut:triangulate(vertices, holeIndices)
do
local i = 0
local _2 = false
while true do
if _2 then
i += 3
end
_2 = true
if not ((i < __L(triangles))) then break end
faces2:push(__CM(triangles, "slice", i, (i + 3)))
end
end
do
return faces2
end
end
G.Line.__ctor = function(self, geometry, material)
if geometry == nil then
geometry = __NEW(G.BufferGeometry)
end
if material == nil then
material = __NEW(G.LineBasicMaterial)
end
G.Object3D.__ctor(self)
self.isLine = true
self.type = "Line"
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
G.Line.copy = function(self, source, recursive)
G.Object3D.copy(self, source, recursive)
self.material = (if __T(W.Array:isArray(source.material)) then __CM(source.material, "slice") else source.material)
self.geometry = source.geometry
do
return self
end
end
G.Line.updateMorphTargets = function(self)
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
G.QuadraticBezierCurve3.__ctor = function(self, v0, v1, v2)
if v0 == nil then
v0 = __NEW(G.Vector3)
end
if v1 == nil then
v1 = __NEW(G.Vector3)
end
if v2 == nil then
v2 = __NEW(G.Vector3)
end
G.Curve.__ctor(self)
self.isQuadraticBezierCurve3 = true
self.type = "QuadraticBezierCurve3"
self.v0 = v0
self.v1 = v1
self.v2 = v2
end
G.QuadraticBezierCurve3.copy = function(self, source)
G.Curve.copy(self, source)
self.v0:copy(source.v0)
self.v1:copy(source.v1)
self.v2:copy(source.v2)
do
return self
end
end
G.Camera.__ctor = function(self)
G.Object3D.__ctor(self)
self.isCamera = true
self.type = "Camera"
self.matrixWorldInverse = __NEW(G.Matrix4)
self.projectionMatrix = __NEW(G.Matrix4)
self.projectionMatrixInverse = __NEW(G.Matrix4)
self.coordinateSystem = G.WebGLCoordinateSystem
self._reversedDepth = false
end
__ACC(G.Camera, "reversedDepth", 1, function(self)
do
return self._reversedDepth
end
end)
G.Camera.copy = function(self, source, recursive)
G.Object3D.copy(self, source, recursive)
self.matrixWorldInverse:copy(source.matrixWorldInverse)
self.projectionMatrix:copy(source.projectionMatrix)
self.projectionMatrixInverse:copy(source.projectionMatrixInverse)
self.coordinateSystem = source.coordinateSystem
do
return self
end
end
G.Camera.getWorldDirection = function(self, target)
do
return G.Object3D.getWorldDirection(self, target):negate()
end
end
G.Camera.updateMatrixWorld = function(self, force)
G.Object3D.updateMatrixWorld(self, force)
self.matrixWorldInverse:copy(self.matrixWorld):invert()
end
G.Camera.updateWorldMatrix = function(self, updateParents, updateChildren)
G.Object3D.updateWorldMatrix(self, updateParents, updateChildren)
self.matrixWorldInverse:copy(self.matrixWorld):invert()
end
G.Camera.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.Ramp.__ctor = function(self, day, night2, dusk2)
self.day = day:flatMap(function(_, h)
return G.want(nil, h)
end)
self.night = night2:flatMap(function(_, h)
return G.want(nil, h, 1, 0)
end)
self.dusk = (if __T(dusk2) then dusk2:flatMap(function(_, h)
return G.want(nil, h, 0.3, 1)
end) else self.night)
self.u = {value = __NEW(W.Float32Array, self.day)}
G.Ramp.all:add(self)
end
G.Ramp.at = function(self, n, dusk2)
local o = (if __T(dusk2) then self.dusk else self.night)
for i = 0, math.ceil(__L(self.day)) - 1 do
__SET(self.u.value, i, G.mix(nil, self.day[i], o[i], n))
end
end
G.Light.__ctor = function(self, color, intensity)
if intensity == nil then
intensity = 1
end
G.Object3D.__ctor(self)
self.isLight = true
self.type = "Light"
self.color = __NEW(G.Color, color)
self.intensity = intensity
end
G.Light.dispose = function(self)

end
G.Light.copy = function(self, source, recursive)
G.Object3D.copy(self, source, recursive)
self.color:copy(source.color)
self.intensity = source.intensity
do
return self
end
end
G.LightShadow.__ctor = function(self, camera2)
self.camera = camera2
self.intensity = 1
self.bias = 0
self.normalBias = 0
self.radius = 1
self.blurSamples = 8
self.mapSize = __NEW(G.Vector2, 512, 512)
self.mapType = G.UnsignedByteType
self.map = nil
self.mapPass = nil
self.matrix = __NEW(G.Matrix4)
self.autoUpdate = true
self.needsUpdate = false
self._frustum = __NEW(G.Frustum)
self._frameExtents = __NEW(G.Vector2, 1, 1)
self._viewportCount = 1
self._viewports = __A({[0]=__NEW(G.Vector4, 0, 0, 1, 1)}, 1)
end
G.LightShadow.dispose = function(self)
if __T(self.map) then
self.map:dispose()
end
if __T(self.mapPass) then
self.mapPass:dispose()
end
end
G.LightShadow.copy = function(self, source)
self.camera = source.camera:clone()
self.intensity = source.intensity
self.bias = source.bias
self.radius = source.radius
self.autoUpdate = source.autoUpdate
self.needsUpdate = source.needsUpdate
self.normalBias = source.normalBias
self.blurSamples = source.blurSamples
self.mapSize:copy(source.mapSize)
do
return self
end
end
G.LightShadow.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.RenderTarget.__ctor = function(self, width, height, options)
if width == nil then
width = 1
end
if height == nil then
height = 1
end
if options == nil then
options = {}
end
G.EventDispatcher.__ctor(self)
options = W.Object:assign({generateMipmaps = false, internalFormat = nil, minFilter = G.LinearFilter, depthBuffer = true, stencilBuffer = false, resolveDepthBuffer = true, resolveStencilBuffer = true, depthTexture = nil, samples = 0, count = 1, depth = 1, multiview = false}, options)
self.isRenderTarget = true
self.width = width
self.height = height
self.depth = options.depth
self.scissor = __NEW(G.Vector4, 0, 0, width, height)
self.scissorTest = false
self.viewport = __NEW(G.Vector4, 0, 0, width, height)
local image = {width = width, height = height, depth = options.depth}
local texture = __NEW(G.Texture, image)
self.textures = __A({}, 0)
local count = options.count
do
for i = 0, math.ceil(count) - 1 do
__SET(self.textures, i, texture:clone())
do
local _1 = self.textures[i]
_1.isRenderTargetTexture = true
end
do
local _2 = self.textures[i]
_2.renderTarget = self
end
end
end
self:_setTextureOptions(options)
self.depthBuffer = options.depthBuffer
self.stencilBuffer = options.stencilBuffer
self.resolveDepthBuffer = options.resolveDepthBuffer
self.resolveStencilBuffer = options.resolveStencilBuffer
self._depthTexture = nil
self.depthTexture = options.depthTexture
self.samples = options.samples
self.multiview = options.multiview
end
G.RenderTarget._setTextureOptions = function(self, options)
if options == nil then
options = {}
end
local values = {minFilter = G.LinearFilter, generateMipmaps = false, flipY = false, internalFormat = nil}
do
local _2 = options.mapping
local _1 = 0
if ((_2 ~= nil)) then
values.mapping = options.mapping
end
end
do
local _4 = options.wrapS
local _3 = 0
if ((_4 ~= nil)) then
values.wrapS = options.wrapS
end
end
do
local _6 = options.wrapT
local _5 = 0
if ((_6 ~= nil)) then
values.wrapT = options.wrapT
end
end
do
local _8 = options.wrapR
local _7 = 0
if ((_8 ~= nil)) then
values.wrapR = options.wrapR
end
end
do
local _10 = options.magFilter
local _9 = 0
if ((_10 ~= nil)) then
values.magFilter = options.magFilter
end
end
do
local _12 = options.minFilter
local _11 = 0
if ((_12 ~= nil)) then
values.minFilter = options.minFilter
end
end
do
local _14 = options.format
local _13 = 0
if ((_14 ~= nil)) then
values.format = options.format
end
end
do
local _16 = options.type
local _15 = 0
if ((_16 ~= nil)) then
values.type = options.type
end
end
do
local _18 = options.anisotropy
local _17 = 0
if ((_18 ~= nil)) then
values.anisotropy = options.anisotropy
end
end
do
local _20 = options.colorSpace
local _19 = 0
if ((_20 ~= nil)) then
values.colorSpace = options.colorSpace
end
end
do
local _22 = options.flipY
local _21 = 0
if ((_22 ~= nil)) then
values.flipY = options.flipY
end
end
do
local _24 = options.generateMipmaps
local _23 = 0
if ((_24 ~= nil)) then
values.generateMipmaps = options.generateMipmaps
end
end
do
local _26 = options.internalFormat
local _25 = 0
if ((_26 ~= nil)) then
values.internalFormat = options.internalFormat
end
end
do
for i = 0, math.ceil(__L(self.textures)) - 1 do
local texture = self.textures[i]
texture:setValues(values)
end
end
end
__ACC(G.RenderTarget, "texture", 1, function(self)
do
return self.textures[0]
end
end)
__ACC(G.RenderTarget, "texture", 2, function(self, value)
__SET(self.textures, 0, value)
end)
__ACC(G.RenderTarget, "depthTexture", 2, function(self, current)
if ((self._depthTexture ~= nil)) then
self._depthTexture.renderTarget = nil
end
if ((current ~= nil)) then
current.renderTarget = self
end
self._depthTexture = current
end)
__ACC(G.RenderTarget, "depthTexture", 1, function(self)
do
return self._depthTexture
end
end)
G.RenderTarget.setSize = function(self, width, height, depth2)
if depth2 == nil then
depth2 = 1
end
do
if ((((self.width ~= width)) or ((self.height ~= height))) or ((self.depth ~= depth2))) then
self.width = width
self.height = height
self.depth = depth2
do
local i = 0
local il = __L(self.textures)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
do
local _2 = self.textures[i].image
_2.width = width
end
do
local _3 = self.textures[i].image
_3.height = height
end
do
local _4 = self.textures[i].image
_4.depth = depth2
end
do
local _5 = self.textures[i]
_5.isArrayTexture = (self.textures[i].image.depth > 1)
end
end
end
self:dispose()
end
end
self.viewport:set(0, 0, width, height)
self.scissor:set(0, 0, width, height)
end
G.RenderTarget.clone = function(self)
do
return __NEW(__CTOR(self)):copy(self)
end
end
G.RenderTarget.copy = function(self, source)
self.width = source.width
self.height = source.height
self.depth = source.depth
self.scissor:copy(source.scissor)
self.scissorTest = source.scissorTest
self.viewport:copy(source.viewport)
self.textures.n = 0
do
local i = 0
local il = __L(source.textures)
local _1 = false
while true do
if _1 then
i += 1
end
_1 = true
if not ((i < il)) then break end
__SET(self.textures, i, source.textures[i]:clone())
do
local _2 = self.textures[i]
_2.isRenderTargetTexture = true
end
do
local _3 = self.textures[i]
_3.renderTarget = self
end
local image = W.Object:assign({}, source.textures[i].image)
do
local _4 = self.textures[i]
_4.source = __NEW(G.Source, image)
end
end
end
self.depthBuffer = source.depthBuffer
self.stencilBuffer = source.stencilBuffer
self.resolveDepthBuffer = source.resolveDepthBuffer
self.resolveStencilBuffer = source.resolveStencilBuffer
if ((source.depthTexture ~= nil)) then
self.depthTexture = source.depthTexture:clone()
end
self.samples = source.samples
do
return self
end
end
G.RenderTarget.dispose = function(self)
self:dispatchEvent({type = "dispose"})
end
G.Color.equals = function(self, c_)
do
return ((((c_.r == self.r)) and ((c_.g == self.g))) and ((c_.b == self.b)))
end
end
G.Vector3.setLength = function(self, length)
do
return self:normalize():multiplyScalar(length)
end
end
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
local y = G.mix3(nil, (e - 1), 1060, ((j / ny) ^ 1.3))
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
one(nil, x, (e + ((G.mix3(nil, y0, y1, ((i + G.rnd4(nil)) / n)) * (G.PH - e)) / 81)), 1)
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
end
return {}
