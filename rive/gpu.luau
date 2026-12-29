--!nocheck
--!nolint
--!optimize 2
-- Draws the game's 3D world with Rive's GPU canvas. The game asks for pictures (R.render) while it thinks; they are carried out in paint().
local rt = require("rt")
local M = { ready = false, calls = 0 }
local wf, wi, r32 = buffer.writef32, buffer.writei32, buffer.readu32
local floor, max, min, sqrt, abs, huge = math.floor, math.max, math.min, math.sqrt, math.abs, math.huge
local progs, pipes, bufs, texs, recs, order = {}, {}, {}, {}, { {}, {}, {}, {} }, {}
recs[0] = {}
local ctx, screen, target, needShadow = nil, nil, nil, true
local HDR, LDR, Z = "rgba16float", "rgba8unorm", "depth32float"

-- ---------- reading the table written by tools/exp.mjs ----------
local function read(text)
	local P, n = nil, tonumber
	for _, line in string.split(text, "\n") do
		local f = string.split(line, " ") local k = f[1]
		if k == "P" then P = { name = f[2], size = n(f[3]), tex = {}, ops = {} } for i = 1, n(f[4]) do P.tex[i] = f[4 + i] end progs[#progs + 1] = P
		elseif k == "U" then P.ops[#P.ops + 1] = { f[2], f[3], n(f[4]), n(f[5]), n(f[6]) }
		elseif k == "L" then local L = { prog = progs[n(f[2]) + 1], pass = n(f[3]), cull = n(f[4]), test = f[5] == "1", write = f[6] == "1", blend = n(f[7]), bias = f[8] == "1", lines = f[9] == "1", title = f[10] == "1", at = {} } for i = 1, n(f[11]) do local o = 7 + i * 5 L.at[i] = { f[o], n(f[o + 1]), n(f[o + 2]), f[o + 3] == "1", f[o + 4] } end pipes[#pipes + 1] = L
		elseif k == "B" then bufs[#bufs + 1] = { n(f[2]), n(f[3]), f[4] }
		elseif k == "T" then texs[f[2]] = { id = f[2], w = n(f[3]), h = n(f[4]), mip = f[5] == "1", lin = f[6] == "1", ru = f[7], rv = f[8], al = f[9] == "1" }
		elseif k == "D" then local d = { o = n(f[2]), m = n(f[3]), pass = n(f[5]), pipe = pipes[n(f[6]) + 1], solid = pipes[n(f[7]) + 1], count = n(f[8]), inst = n(f[9]), ix = n(f[10]) + 1, wide = f[11] == "1" and "uint32" or "uint16", vb = {}, an = {}, tx = {}, bg = {} } local c = n(f[12]) for i = 1, c do d.vb[i] = n(f[11 + i * 2]) + 1 d.an[i] = f[12 + i * 2] end for i = 13 + c * 2, #f - 1, 2 do d.tx[f[i]] = f[i + 1] end
			local a = recs[d.pass] local b = a[d.o] if not b then b = {} a[d.o] = b end local l = b[d.m] if not l then l = {} b[d.m] = l end l[#l + 1] = d end
	end
end

-- ---------- making things on the graphics card ----------
local BL = { [1] = { "src-alpha", "one-minus-src-alpha", "one", "one-minus-src-alpha" }, [2] = { "src-alpha", "one", "one", "one" }, [3] = { "src-alpha", "one-minus-src-alpha", "zero", "one" }, [4] = { "one", "one-minus-src-alpha", "zero", "one" } }
local function layouts(P) if P.lay then return end local v, f = ctx:shader(P.name .. "_v"), ctx:shader(P.name .. "_f") P.v, P.f, P.lay = v, f, {} local g = math.ceil(#P.tex / 4) for i = 0, g do P.lay[i + 1] = GPUBindGroupLayout.new({ shader = v, fragment = f, groupIndex = i, dynamicUBOs = i == 0 and P.size > 0 and { 0 } or nil }) end end
local function build(L)
	if L.gpu then return end local P = L.prog layouts(P) local vl, scene = {}, L.pass == 2
	for i, a in L.at do vl[i] = { stride = a[2], stepMode = a[4] and "instance" or "vertex", attributes = { { format = a[1], slot = i - 1, offset = a[3] } } } end
	local b = BL[L.blend] local blend if b then local za, zb = b[3], b[4] if scene and not L.title then za, zb = "zero", "one" end blend = { srcColor = b[1], dstColor = b[2], srcAlpha = za, dstAlpha = zb } end
	local ct = { { format = (scene or L.pass == 5) and HDR or LDR, blend = blend, writeMask = (scene and not L.title and not b and not L.write) and "rgb" or nil } } if L.title and scene then ct[2] = { format = HDR, writeMask = L.write and "all" or "none" } end
	L.gpu = GPUPipeline.new({ vertex = P.v, fragment = P.f, vertexLayout = vl, bindGroupLayouts = P.lay, colorTargets = ct, cullMode = L.cull == 1 and "front" or L.cull == 2 and "back" or "none", topology = L.lines and "line-list" or "triangle-list", sampleCount = scene and 4 or 1,
		depthStencil = (scene or L.pass == 1) and { format = Z, compare = L.test and "less-equal" or "always", write = L.write, depthBias = L.bias and -2 or nil, depthBiasSlopeScale = L.bias and -2 or nil } or nil })
end
local samp = {}
local WR = { ["1"] = "repeat", ["2"] = "mirror-repeat" }
local function sampler(lin, mip, ru, rv) local k = (lin and "l" or "n") .. (mip and "m" or "-") .. (ru or "0") .. (rv or "0") local s = samp[k] if not s then local f = lin and "linear" or "nearest" s = GPUSampler.new({ min = f, mag = f, mipmap = mip and "linear" or "nearest", wrapU = WR[ru] or "clamp-to-edge", wrapV = WR[rv] or "clamp-to-edge", maxAnisotropy = (lin and mip) and 8 or 1 }) samp[k] = s end return s end
local mp = {}
local function mips(tex, w, h, n, fmt) -- each size is made from the one above it
	local p = mp[fmt] if not p then local s = ctx:shader("mip") local l = GPUBindGroupLayout.new({ shader = s, groupIndex = 0 }) p = { l, GPUPipeline.new({ vertex = s, fragment = s, vertexLayout = {}, bindGroupLayouts = { l }, colorTargets = { { format = fmt } } }) } mp[fmt] = p end
	local out = {} for l = 1, n - 1 do out[l] = { view = tex:view({ baseMipLevel = l, mipCount = 1 }), bg = GPUBindGroup.new({ layout = p[1], textures = { { slot = 0, view = tex:view({ baseMipLevel = l - 1, mipCount = 1 }) } }, samplers = { { slot = 1, sampler = sampler(true, false) } } }), pipe = p[2] } end return out
end
local function runMips(c, list) for _, l in list do local q = c:beginRenderPass({ color = { { view = l.view, loadOp = "clear", storeOp = "store", clearColor = { 0, 0, 0, 0 } } } }) q:setPipeline(l.pipe) q:setBindGroup(0, l.bg) q:draw(3) q:finish() end end
local mg
local function picture(c, t) -- colour and see-through part come as two pictures
	local a, b = t.img, t.alp if not mg then mg = {} for _, k in { "merge", "plain" } do local s = ctx:shader(k) local l = GPUBindGroupLayout.new({ shader = s, groupIndex = 0 }) mg[k] = { l, GPUPipeline.new({ vertex = s, fragment = s, vertexLayout = {}, bindGroupLayouts = { l }, colorTargets = { { format = LDR } } }) } end end
	local n = 1 if t.mip then local s = max(t.w, t.h) while s > 1 do s = s // 2 n += 1 end end
	if not t.tex then t.tex = GPUTexture.new({ width = t.w, height = t.h, format = LDR, renderTarget = true, mipmaps = n }) t.view = t.tex:view() t.top = t.tex:view({ baseMipLevel = 0, mipCount = 1 }) t.samp = sampler(t.lin, t.mip, t.ru, t.rv) t.mips = mips(t.tex, t.w, t.h, n, LDR) end
	local m = mg[b and "merge" or "plain"] local tx = { { slot = 0, view = a:view() } } if b then tx[2] = { slot = 1, view = b:view() } end
	local q = c:beginRenderPass({ color = { { view = t.top, loadOp = "clear", storeOp = "store", clearColor = { 0, 0, 0, 1 } } } }) q:setPipeline(m[2]) q:setBindGroup(0, GPUBindGroup.new({ layout = m[1], textures = tx })) q:draw(3) q:finish() runMips(c, t.mips)
end
M.picture = picture M.texs = texs
-- the scoreboard standing in the ground: drawn with Rive's pen, then shown on its screen
local pad, padV
function M.board() local w = M.world if not w or not w.boardT or not M.ready then return end if w.boardT.version == padV then return end local t = texs[tostring(w.boardT.__gl)] if not t then if not M.toldB then M.toldB = true print("board picture missing", w.boardT.__gl) end return end
	local g = rawget(w.boardC, "ctx") if not g then return end padV = w.boardT.version pad = pad or ctx:canvas({ width = t.w, height = t.h }) local sx, sy = t.w / (tonumber(w.boardC.attr.width) or t.w), t.h / (tonumber(w.boardC.attr.height) or t.h) local r = pad:beginFrame({ clearColor = 0xff000000 }) r:save() r:transform(Mat2D.values(sx, 0, 0, -sy, 0, t.h)) require("pen").play(r, g.list) r:restore() pad:endFrame() picture(screen, { img = pad.image, tex = t.tex, view = t.view, top = t.top, mips = t.mips, w = t.w, h = t.h, mip = t.mip }) end

-- ---------- per frame numbers ----------
local CAP = 1048576 local ub, ubuf, uo = nil, nil, 0
local cmds = {} -- pictures asked for this frame
local cur = {} -- camera, lights, fog of the picture being asked for
local function mat(b, o, e) for i = 0, 15 do wf(b, o + i * 4, e[i]) end end
local function mulTo(b, o, A, B) -- A (flat 1-based) * B (elements)
	for c = 0, 3 do local x, y, z, w = B[c * 4], B[c * 4 + 1], B[c * 4 + 2], B[c * 4 + 3] wf(b, o, A[1] * x + A[5] * y + A[9] * z + A[13] * w) wf(b, o + 4, A[2] * x + A[6] * y + A[10] * z + A[14] * w) wf(b, o + 8, A[3] * x + A[7] * y + A[11] * z + A[15] * w) wf(b, o + 12, A[4] * x + A[8] * y + A[12] * z + A[16] * w) o += 16 end
end
local function mulBone(b, o, A, B) -- both 0-based, last row 0 0 0 1
	local a0, a1, a2, a4, a5, a6, a8, a9, a10 = A[0], A[1], A[2], A[4], A[5], A[6], A[8], A[9], A[10] for c = 0, 12, 4 do local x, y, z = B[c], B[c + 1], B[c + 2] local w = c == 12 and 1 or 0 wf(b, o, a0 * x + a4 * y + a8 * z + A[12] * w) wf(b, o + 4, a1 * x + a5 * y + a9 * z + A[13] * w) wf(b, o + 8, a2 * x + a6 * y + a10 * z + A[14] * w) wf(b, o + 12, w) o += 16 end end
local function mul(A, B) local r = table.create(16) for c = 0, 3 do local x, y, z, w = B[c * 4 + 1], B[c * 4 + 2], B[c * 4 + 3], B[c * 4 + 4] r[c * 4 + 1] = A[1] * x + A[5] * y + A[9] * z + A[13] * w r[c * 4 + 2] = A[2] * x + A[6] * y + A[10] * z + A[14] * w r[c * 4 + 3] = A[3] * x + A[7] * y + A[11] * z + A[15] * w r[c * 4 + 4] = A[4] * x + A[8] * y + A[12] * z + A[16] * w end return r end
local function flat(e) local r = table.create(16) for i = 0, 15 do r[i + 1] = e[i] end return r end
local function put(b, o, ty, v, k)
	if ty == "float" then wf(b, o, v == true and 1 or v or 0) elseif ty == "int" or ty == "bool" then wi(b, o, v == true and 1 or v or 0)
	elseif ty == "mat4" then local e = v.elements or v for i = 0, 15 do wf(b, o + i * 4, e[i]) end elseif ty == "mat3" then local e = v.elements or v for c = 0, 2 do wf(b, o + c * 16, e[c * 3]) wf(b, o + c * 16 + 4, e[c * 3 + 1]) wf(b, o + c * 16 + 8, e[c * 3 + 2]) end
	elseif v == nil then return elseif v.isColor then wf(b, o, v.r) wf(b, o + 4, v.g) wf(b, o + 8, v.b) elseif v.isVector2 or v.isVector3 or v.isVector4 or v.x ~= nil then wf(b, o, v.x) wf(b, o + 4, v.y) if v.z then wf(b, o + 8, v.z) end if v.w and ty == "vec4" then wf(b, o + 12, v.w) end
	else local n = ty == "vec2" and 2 or ty == "vec3" and 3 or 4 local s = (k or 0) * n for i = 0, n - 1 do wf(b, o + i * 4, v[s + i] or 0) end end
end
local function v3(b, o, a, c, d) wf(b, o, a) wf(b, o + 4, c) wf(b, o + 8, d) end
local function uv(b, o, t) if t.matrixAutoUpdate then t:updateMatrix() end put(b, o, "mat3", t.matrix) end
local built
built = {
	modelMatrix = function(b, o, q) mat(b, o, q.matrixWorld.elements) end,
	modelViewMatrix = function(b, o, q) mulTo(b, o, cur.view, q.matrixWorld.elements) end,
	projectionMatrix = function(b, o) mat(b, o, cur.proj) end, viewMatrix = function(b, o) mat(b, o, cur.viewE) end,
	cameraPosition = function(b, o) v3(b, o, cur.x, cur.y, cur.z) end, isOrthographic = function(b, o) wi(b, o, cur.ortho and 1 or 0) end,
	normalMatrix = function(b, o, q) local V, e = cur.view, q.matrixWorld.elements local m = {} for c = 0, 2 do local x, y, z = e[c * 4], e[c * 4 + 1], e[c * 4 + 2] m[c * 3 + 1] = V[1] * x + V[5] * y + V[9] * z m[c * 3 + 2] = V[2] * x + V[6] * y + V[10] * z m[c * 3 + 3] = V[3] * x + V[7] * y + V[11] * z end
		local a, d, g, h, i, j, k, l, n = m[1], m[2], m[3], m[4], m[5], m[6], m[7], m[8], m[9] local A, B, C = i * n - j * l, j * k - h * n, h * l - i * k local D = a * A + d * B + g * C if D == 0 then D = 1 else D = 1 / D end
		v3(b, o, A * D, B * D, C * D) v3(b, o + 16, (g * l - d * n) * D, (a * n - g * k) * D, (d * k - a * l) * D) v3(b, o + 32, (d * j - g * i) * D, (g * h - a * j) * D, (a * i - d * h) * D) end,
	bindMatrixInverse = function(b, o, q) mat(b, o, q.bindMatrixInverse.elements) end, bindMatrix = function(b, o, q) mat(b, o, q.bindMatrix.elements) end,
	receiveShadow = function(b, o, q) wi(b, o, q.receiveShadow and 1 or 0) end,
	fogColor = function(b, o) local c = cur.fog v3(b, o, c.color.r, c.color.g, c.color.b) end, fogNear = function(b, o) wf(b, o, cur.fog.near) end, fogFar = function(b, o) wf(b, o, cur.fog.far) end,
	ambientLightColor = function(b, o) v3(b, o, cur.amb[1], cur.amb[2], cur.amb[3]) end,
	["directionalLights[0].direction"] = function(b, o) local d = cur.sun v3(b, o, d[1], d[2], d[3]) end, ["directionalLights[0].color"] = function(b, o) local d = cur.sun v3(b, o, d[4], d[5], d[6]) end,
	["hemisphereLights[0].direction"] = function(b, o) local d = cur.hemi v3(b, o, d[1], d[2], d[3]) end, ["hemisphereLights[0].skyColor"] = function(b, o) local d = cur.hemi v3(b, o, d[4], d[5], d[6]) end, ["hemisphereLights[0].groundColor"] = function(b, o) local d = cur.hemi v3(b, o, d[7], d[8], d[9]) end,
	["directionalLightShadows[0].shadowIntensity"] = function(b, o) wf(b, o, cur.sh.intensity) end, ["directionalLightShadows[0].shadowBias"] = function(b, o) wf(b, o, cur.sh.bias) end, ["directionalLightShadows[0].shadowNormalBias"] = function(b, o) wf(b, o, cur.sh.normalBias) end, ["directionalLightShadows[0].shadowRadius"] = function(b, o) wf(b, o, cur.sh.radius) end, ["directionalLightShadows[0].shadowMapSize"] = function(b, o) wf(b, o, 2048) wf(b, o + 4, 2048) end,
	directionalShadowMatrix = function(b, o) local m = cur.shM for i = 1, 16 do wf(b, o + i * 4 - 4, m[i]) end end,
	uBones = function(b, o, q) local s = q.skeleton if s.at ~= M.frame then s.at = M.frame s.buf = s.buf or buffer.create(42 * 64) local B, I = s.bones, s.boneInverses for i = 0, B.n - 1 do mulBone(s.buf, i * 64, B[i].matrixWorld.elements, I[i].elements) end end buffer.copy(b, o, s.buf, 0, 2688) end,
}
-- values kept by the material itself
local own = {
	diffuse = function(b, o, q, m) local c = m.color v3(b, o, c.r, c.g, c.b) end, opacity = function(b, o, q, m) wf(b, o, m.opacity) end, alphaTest = function(b, o, q, m) wf(b, o, m.alphaTest or 0) end,
	emissive = function(b, o, q, m) local c, k = m.emissive, m.emissiveIntensity or 1 v3(b, o, c.r * k, c.g * k, c.b * k) end,
	mapTransform = function(b, o, q, m) if m.map then uv(b, o, m.map) end end, emissiveMapTransform = function(b, o, q, m) uv(b, o, m.emissiveMap) end,
	rotation = function(b, o, q, m) wf(b, o, m.rotation or 0) end, center = function(b, o, q) wf(b, o, q.center.x) wf(b, o + 4, q.center.y) end, size = function(b, o, q, m) wf(b, o, m.size * cur.h * 0.5) end, scale = function(b, o) wf(b, o, cur.h * 0.5) end,
}
local MAPS = { map = true, emissiveMap = true, gradientMap = true, alphaMap = true }
local lost = {}
local function values(d, P, q, m) -- one block of settings; returns where it starts
	local at = uo uo += (P.size + 255) // 256 * 256 if uo > CAP then uo = at return 0 end local ops = d.ops
	if not ops then ops = {} d.ops = ops local free = m.type ~= "ShaderMaterial" for _, u in P.ops do local n, ty, o, c, st = u[1], u[2], u[3], u[4], u[5] local f = built[n] or (free and own[n]) if f then ops[#ops + 1] = { f, o } else local s = (m.uniforms and m.uniforms[n]) or (m.__un and m.__un[n]) or M.shared[n] if s then ops[#ops + 1] = { nil, o, ty, c, st, s } elseif not lost[n .. m.type] then lost[n .. m.type] = true print("no value for", n, P.name, m.type) end end end end
	for _, u in ops do local f = u[1] if f then f(ub, at + u[2], q, m) else local v = u[6].value if u[4] == 1 then if type(v) == "table" and type(v[0]) == "table" then v = v[0] end put(ub, at + u[2], u[3], v) elseif v ~= nil then local each = type(v[0]) == "table" for i = 0, u[4] - 1 do if each then if v[i] then put(ub, at + u[2] + i * u[5], u[3], v[i]) end elseif u[3] == "float" then wf(ub, at + u[2] + i * u[5], v[i] or 0) else put(ub, at + u[2] + i * u[5], u[3], v, i) end end end end end
	return at
end
-- what each picture slot shows right now
local rtv = {}
local function groups(d, P, m)
	local n = #P.tex if n == 0 then return nil end local key, ids = "", {}
	for i, s in P.tex do local r = d.tx[s] or "-1" local id = r if not rtv[r] then local t if MAPS[s] and m.type ~= "ShaderMaterial" then t = m[s] else local u = (m.uniforms and m.uniforms[s]) or (m.__un and m.__un[s]) t = u and u.value if t and t[0] then t = t[0] end end local g = t and t.__gl if g and (rtv[g] or texs[tostring(g)]) then id = tostring(g) end end ids[i] = id key ..= id .. "," end
	local b = d.bg[key] if b and b.gen == M.gen then return b end b = { gen = M.gen } d.bg[key] = b
	for g = 0, (n - 1) // 4 do local tx, sm = {}, {} for k = 0, min(3, n - g * 4 - 1) do local id = ids[g * 4 + k + 1] local t = rtv[id] or texs[id] if not t or not t.view then if not lost[id .. P.tex[g * 4 + k + 1]] then lost[id .. P.tex[g * 4 + k + 1]] = true print("no picture", id, P.tex[g * 4 + k + 1], P.name) end t = M.blank end tx[k + 1] = { slot = k * 2, view = t.view } sm[k + 1] = { slot = k * 2 + 1, sampler = t.samp } end b[g + 1] = GPUBindGroup.new({ layout = P.lay[g + 2], textures = tx, samplers = sm }) end
	return b
end
local dyn = {}
local function attribute(q, n) if n == "instanceMatrix" then return q.instanceMatrix elseif n == "instanceColor" then return q.instanceColor end local a = q.geometry.attributes[n] return a and (a.data or a) end
local function moving(d, q) -- shapes the game changes while playing
	local v = d.live if not v then v = {} for i, n in d.an do local a = attribute(q, n) if a and a.array and (not a.array.empty or n == "instanceMatrix" or n == "instanceColor") and a.version then v[#v + 1] = { i, a } if not dyn[a] then dyn[a] = { a.version } end end end d.live = v end
	for _, e in v do local a = e[2] local s = dyn[a] if s[1] ~= a.version then s[1] = a.version local r = a.array local n = r.n if not s[2] then s[2] = buffer.create(n * 4) s[3] = GPUBuffer.new({ size = n * 4, usage = "vertex" }) end for i = 0, n - 1 do wf(s[2], i * 4, r[i] or 0) end s[3]:write(s[2]) end if s[3] then d.vb[e[1]] = s[3] end end
end
local function queue(list, d, q, m, title)
	local L = d.pipe if d.solid and (L.pass == 3 and title or L.pass == 2 and m.opacity == 1) then L = d.solid end if not L.gpu then build(L) end moving(d, q)
	local inst = 1 if d.inst > 0 then local g = q.geometry inst = q.isInstancedMesh and q.count or g.instanceCount or d.inst if inst > d.inst and not q.isInstancedMesh then inst = d.inst end if inst <= 0 then return end if inst == huge then inst = d.inst end end
	list[#list + 1] = { L, values(d, L.prog, q, m), groups(d, L.prog, m), d, inst }
end

-- ---------- choosing what to draw ----------
local function planes(p) local r = {} for i = 1, 3 do for _, s in { 1, -1 } do local a, b, c, d = p[4] + s * p[i], p[8] + s * p[4 + i], p[12] + s * p[8 + i], p[16] + s * p[12 + i] local l = 1 / sqrt(a * a + b * b + c * c) r[#r + 1] = { a * l, b * l, c * l, d * l } end end return r end
local function seen(q, P)
	if q.frustumCulled == false then return true end local g = q.geometry local s = q.boundingSphere or g.boundingSphere if not s then if q.isSprite then s = { center = { x = 0, y = 0, z = 0 }, radius = 0.75 } else return true end end
	local e, c = q.matrixWorld.elements, s.center local x, y, z = c.x, c.y, c.z local X, Y, Zz = e[0] * x + e[4] * y + e[8] * z + e[12], e[1] * x + e[5] * y + e[9] * z + e[13], e[2] * x + e[6] * y + e[10] * z + e[14]
	local r = -s.radius * sqrt(max(e[0] * e[0] + e[1] * e[1] + e[2] * e[2], e[4] * e[4] + e[5] * e[5] + e[6] * e[6], e[8] * e[8] + e[9] * e[9] + e[10] * e[10])) for i = 1, 6 do local p = P[i] if p[1] * X + p[2] * Y + p[3] * Zz + p[4] < r then return false end end return true
end
local function byA(a, b) if a[1] ~= b[1] then return a[1] < b[1] elseif a[2] ~= b[2] then return a[2] < b[2] elseif a[3] ~= b[3] then return a[3] < b[3] elseif a[4] ~= b[4] then return a[4] < b[4] end return a[5] < b[5] end
local function byB(a, b) if a[1] ~= b[1] then return a[1] < b[1] elseif a[2] ~= b[2] then return a[2] < b[2] elseif a[4] ~= b[4] then return a[4] > b[4] end return a[5] < b[5] end
local function camera(c) local v = c.matrixWorldInverse.elements local e = c.matrixWorld.elements cur.viewE = v cur.view = flat(v) cur.proj = c.projectionMatrix.elements cur.pv = mul(flat(cur.proj), cur.view) cur.planes = planes(cur.pv) cur.x, cur.y, cur.z = e[12], e[13], e[14] cur.ortho = c.isOrthographicCamera end
local function turn(x, y, z) local V = cur.view local a, b, c = V[1] * x + V[5] * y + V[9] * z, V[2] * x + V[6] * y + V[10] * z, V[3] * x + V[7] * y + V[11] * z local l = 1 / sqrt(a * a + b * b + c * c) return a * l, b * l, c * l end
local function sunView(l) -- the sun's own camera
	local s, a, t = l.shadow, l.matrixWorld.elements, l.target.matrixWorld.elements local c = s.camera local px, py, pz = a[12], a[13], a[14] local zx, zy, zz = px - t[12], py - t[13], pz - t[14] local k = 1 / sqrt(zx * zx + zy * zy + zz * zz) zx *= k zy *= k zz *= k
	local xx, xy, xz = zz, 0, -zx k = 1 / sqrt(xx * xx + xz * xz) xx *= k xz *= k local yx, yy, yz = zy * xz - zz * xy, zz * xx - zx * xz, zx * xy - zy * xx
	local V = { xx, yx, zx, 0, xy, yy, zy, 0, xz, yz, zz, 0, -(xx * px + xy * py + xz * pz), -(yx * px + yy * py + yz * pz), -(zx * px + zy * py + zz * pz), 1 } local p = flat(c.projectionMatrix.elements) local pv = mul(p, V) return V, p, pv, mul({ 0.5, 0, 0, 0, 0, 0.5, 0, 0, 0, 0, 0.5, 0, 0.5, 0.5, 0.5, 1 }, pv)
end
local function zero(t) local r = {} for i = 1, 16 do r[i - 1] = t[i] end return r end
local function shadowPass(scene, l)
	local V, p, pv, m = sunView(l) cur.shM = m if not needShadow then return end needShadow = false local keep = cur cur = { view = V, viewE = zero(V), proj = zero(p), pv = pv, planes = planes(pv), x = 0, y = 0, z = 0, ortho = true, fog = keep.fog, amb = keep.amb, h = 2048 }
	local list, A = {}, recs[1] local function go(q) if q.visible == false then return end if q.castShadow and q.geometry and q.__sh then local r = A[q.id] r = r and r[q.__sh.id] if r and seen(q, cur.planes) then local s, m = q.__sh, q.material s.map = m.map s.alphaTest = m.alphaTest for _, d in r do queue(list, d, q, s) end end end local c = q.children for i = 0, c.n - 1 do go(c[i]) end end go(scene) cur = keep cmds[#cmds + 1] = { "shadow", list }
end
-- Works out where everything is. Same sums as three.js, but what is hidden or has not moved is left alone.
local O3 local function inv(o, e) -- turned and moved shapes only: the last row is always 0 0 0 1
	local a, b, c, d, f, g, h, i, j, x, y, z = e[0], e[1], e[2], e[4], e[5], e[6], e[8], e[9], e[10], e[12], e[13], e[14] local A, B, C = f * j - g * i, g * h - d * j, d * i - f * h local D = a * A + b * B + c * C if D == 0 then return end D = 1 / D
	local p, q, r, s, t, u, v, w, k = A * D, (c * i - b * j) * D, (b * g - c * f) * D, B * D, (a * j - c * h) * D, (c * d - a * g) * D, C * D, (b * h - a * i) * D, (a * f - b * d) * D
	o[0] = p o[1] = q o[2] = r o[3] = 0 o[4] = s o[5] = t o[6] = u o[7] = 0 o[8] = v o[9] = w o[10] = k o[11] = 0 o[12] = -(p * x + s * y + v * z) o[13] = -(q * x + t * y + w * z) o[14] = -(r * x + u * y + k * z) o[15] = 1
end
local function move(q, force, up)
	if q.visible == false then q.__off = true return end if q.__off then q.__off = false force = true end local own = q.updateMatrixWorld local skin = q.isSkinnedMesh if own ~= O3 and not skin then own(q, force) return end
	local we = q.matrixWorld.elements local m if q.matrixAutoUpdate then
		local p, r, s = q.position, q.quaternion, q.scale local px, py, pz, x, y, z, w, sx, sy, sz = p.x, p.y, p.z, r._x, r._y, r._z, r._w, s.x, s.y, s.z local k = q.__at
		if not k or k[1] ~= px or k[2] ~= py or k[3] ~= pz or k[4] ~= x or k[5] ~= y or k[6] ~= z or k[7] ~= w or k[8] ~= sx or k[9] ~= sy or k[10] ~= sz then if k then k[1] = px k[2] = py k[3] = pz k[4] = x k[5] = y k[6] = z k[7] = w k[8] = sx k[9] = sy k[10] = sz else q.__at = { px, py, pz, x, y, z, w, sx, sy, sz } end
			local x2, y2, z2 = x + x, y + y, z + z local xx, xy, xz, yy, yz, zz, wx, wy, wz = x * x2, x * y2, x * z2, y * y2, y * z2, z * z2, w * x2, w * y2, w * z2 m = q.matrix.elements
			m[0] = (1 - (yy + zz)) * sx m[1] = (xy + wz) * sx m[2] = (xz - wy) * sx m[3] = 0 m[4] = (xy - wz) * sy m[5] = (1 - (xx + zz)) * sy m[6] = (yz + wx) * sy m[7] = 0 m[8] = (xz + wy) * sz m[9] = (yz - wx) * sz m[10] = (1 - (xx + yy)) * sz m[11] = 0 m[12] = px m[13] = py m[14] = pz m[15] = 1 force = true end
	end
	if q.matrixWorldNeedsUpdate and not q.matrixAutoUpdate then force = true end
	if force and q.matrixWorldAutoUpdate ~= false then q.matrixWorldNeedsUpdate = false m = m or q.matrix.elements
		if not up then for i = 0, 15 do we[i] = m[i] end else local a0, a1, a2, a4, a5, a6, a8, a9, a10 = up[0], up[1], up[2], up[4], up[5], up[6], up[8], up[9], up[10] for c = 0, 12, 4 do local x, y, z = m[c], m[c + 1], m[c + 2] we[c] = a0 * x + a4 * y + a8 * z we[c + 1] = a1 * x + a5 * y + a9 * z we[c + 2] = a2 * x + a6 * y + a10 * z we[c + 3] = 0 end we[12] += up[12] we[13] += up[13] we[14] += up[14] we[15] = 1 end
		if skin and q.bindMode == "attached" then inv(q.bindMatrixInverse.elements, we) end end
	local c = q.children for i = 0, c.n - 1 do move(c[i], force, we) end
end
local missing = {}
function M.render(R, scene, cam)
	if not M.ready then return end if scene.matrixWorldAutoUpdate ~= false then O3 = rt.G.Object3D.updateMatrixWorld move(scene, false, nil) end if cam.parent == nil then cam:updateMatrixWorld() end
	local T = target local name = T and (T.__rt or M.name(T)) or "screen" local pass = name == "scene" and 2 or name == "pano" and 0 or name == "lo" and 3 or 4 cur = { amb = { 0, 0, 0 }, fog = scene.fog, h = T and T.height or M.H } camera(cam) local title = M.painter.m.uniforms.fr.value > 0.5 if pass == 2 then M.targets(T.width, T.height) end local lights, list = nil, {}
	if pass == 2 then local sun local function go(q) if q.visible == false then return end if q.isLight then local c, k = q.color, q.intensity if q.isDirectionalLight then sun = q local a, t = q.matrixWorld.elements, q.target.matrixWorld.elements local x, y, z = turn(a[12] - t[12], a[13] - t[13], a[14] - t[14]) cur.sun = { x, y, z, c.r * k, c.g * k, c.b * k } cur.sh = q.shadow elseif q.isHemisphereLight then local a, g = q.matrixWorld.elements, q.groundColor local x, y, z = turn(a[12], a[13], a[14]) cur.hemi = { x, y, z, c.r * k, c.g * k, c.b * k, g.r * k, g.g * k, g.b * k } else cur.amb[1] += c.r * k cur.amb[2] += c.g * k cur.amb[3] += c.b * k end end end local c = scene.children for i = 0, c.n - 1 do go(c[i]) end if sun and not title then shadowPass(scene, sun) end end
	local op, tr, A, pv = {}, {}, recs[pass], cur.pv
	local function go(q, g) if q.visible == false then return end if q.isGroup then g = q.renderOrder or 0 end local m = q.material
		if m and m.visible ~= false and seen(q, cur.planes) then local r = A[q.id] r = r and r[m.id] if r then local e = q.matrixWorld.elements local x, y, z = e[12], e[13], e[14] local w = pv[4] * x + pv[8] * y + pv[12] * z + pv[16] local n = (pv[3] * x + pv[7] * y + pv[11] * z + pv[15]) / (w == 0 and 1e-9 or w) local k = m.transparent and tr or op k[#k + 1] = { g, q.renderOrder or 0, m.id, n, q.id, q, m, r } elseif m.colorWrite ~= false and not missing[q.id .. "/" .. m.id] then missing[q.id .. "/" .. m.id] = true print("never seen", pass, q.type, q.id, m.type, m.id, q.name) end end
		local c = q.children for i = 0, c.n - 1 do go(c[i], g) end end
	go(scene, 0) table.sort(op, byA) table.sort(tr, byB) for _, l in { op, tr } do for _, e in l do for _, d in e[8] do queue(list, d, e[6], e[7], title) end end end
	R.info.render.calls = #list cmds[#cmds + 1] = { name, list, title }
end
M.R = { shadowMap = { needsUpdate = true }, info = { render = { calls = 0, triangles = 0 } }, render = M.render, setRenderTarget = function(_, t) target = t end, setPixelRatio = function(_, p) M.pr = p end, setSize = function(_, w, h) M.W, M.H = floor(w * (M.pr or 1)), floor(h * (M.pr or 1)) end, initTexture = function() end }
setmetatable(M.R.shadowMap, { __newindex = function(_, k, v) if k == "needsUpdate" and v then needShadow = true end end }) M.R.shadowMap.needsUpdate = nil

-- ---------- setting up ----------
function M.init(c)
	ctx = c read(buffer.tostring(c:blob("draw").data)) local geo = c:blob("geo").data
	for i, b in bufs do local d = buffer.create(b[2]) buffer.copy(d, 0, geo, b[1], b[2]) bufs[i] = GPUBuffer.new({ size = b[2], usage = b[3] == "i" and "index" or "vertex", data = d, immutable = true }) end
	for _, A in recs do for _, a in A do for _, l in a do for _, d in l do for i, k in d.vb do d.vb[i] = bufs[k] end d.ix = bufs[d.ix] end end end end
	ub = buffer.create(CAP) ubuf = GPUBuffer.new({ size = CAP, usage = "uniform" }) screen = c:gpuCanvas({ width = 64, height = 64 }) M.canvas = screen for _, P in progs do layouts(P) if P.size > 0 then P.bg = GPUBindGroup.new({ layout = P.lay[1], ubos = { { slot = 0, buffer = ubuf, offset = 0, size = P.size } } }) end end
	for id, t in texs do t.img = c:image("t" .. id) if t.al then t.alp = c:image("a" .. id) end end
	local T = GPUTexture.new({ width = 1, height = 1, format = LDR }) local d = buffer.create(4) buffer.writeu32(d, 0, 0xffffffff) T:upload({ data = d }) M.blank = { view = T:view(), samp = sampler(true, false) }
	local near, lin = sampler(false, false), sampler(true, false) M.gen = 1
	local s = GPUTexture.new({ width = 2048, height = 2048, format = LDR, renderTarget = true }) M.shT, M.shZ = s:view(), GPUTexture.new({ width = 2048, height = 2048, format = Z, renderTarget = true }):view() rtv.shadow = { view = M.shT, samp = near }
	local p = GPUTexture.new({ width = 8192, height = 1664, format = LDR, renderTarget = true }) rtv.pano = { view = p:view(), samp = sampler(true, false, "1", "0") }
end
function M.warm(ms) -- get every way of drawing ready, a little at a time
	local t = os.clock() for _, L in pipes do if not L.gpu then build(L) if (os.clock() - t) * 1000 > ms then return false end end end return true
end
local big = {}
local function targets(w, h) if big.w == w and big.h == h then return end big = { w = w, h = h } M.gen += 1 local n, s = 1, max(w, h) while s > 1 and n < 8 do s = s // 2 n += 1 end local function tex(f, sc, mm) return GPUTexture.new({ width = w, height = h, format = f, renderTarget = true, sampleCount = sc or 1, mipmaps = mm or 1 }) end
	big.ms, big.z, big.md = tex(HDR, 4):view(), tex(Z, 4):view(), tex(HDR, 4):view() local a = tex(HDR, 1, n) big.top = a:view({ baseMipLevel = 0, mipCount = 1 }) big.mips = mips(a, w, h, n, HDR) big.d = tex(HDR):view() big.lo = tex(LDR):view()
	rtv.scene = { view = a:view(), samp = sampler(true, true) } rtv.depth = { view = big.d, samp = sampler(false, false) } rtv.lo = { view = big.lo, samp = sampler(true, false) } end
M.targets = targets
local function run(q, list) local lp, lg0, li for _, e in list do local L, d = e[1], e[4] if L ~= lp then q:setPipeline(L.gpu) lp = L end if L.prog.bg then q:setBindGroup(0, L.prog.bg, { e[2] }) end local g = e[3] if g then for i, b in ipairs(g) do q:setBindGroup(i, b) end end for i, b in d.vb do q:setVertexBuffer(i - 1, b) end if d.ix then q:setIndexBuffer(d.ix, d.wide) q:drawIndexed(d.count, e[5]) else q:draw(d.count, e[5]) end end end
function M.begin() for _, k in cmds do if k[1] == "shadow" then needShadow = true elseif k[1] == "pano" then M.world.skyDirty = true end end cmds = {} uo = 0 M.frame = (M.frame or 0) + 1 end
function M.paint()
	if #cmds == 0 then return end local c = screen if c.width ~= M.W or c.height ~= M.H then c:resize(M.W, M.H) end if uo > 0 then ubuf:write(ub, 0, 0, uo) end M.calls = 0
	for _, k in cmds do local n, list = k[1], k[2] M.calls += #list local q
		if n == "shadow" then q = c:beginRenderPass({ color = { { view = M.shT, loadOp = "clear", storeOp = "store", clearColor = { 1, 1, 1, 1 } } }, depthStencil = { view = M.shZ, depthLoadOp = "clear", depthStoreOp = "discard", depthClearValue = 1 } }) run(q, list) q:finish()
		elseif n == "pano" then q = c:beginRenderPass({ color = { { view = rtv.pano.view, loadOp = "clear", storeOp = "store", clearColor = { 0, 0, 0, 1 } } } }) run(q, list) q:finish()
		elseif n == "scene" then local col = { { view = big.ms, resolveTarget = big.top, loadOp = "clear", storeOp = "discard", clearColor = { 0, 0, 0, 0 } } } if k[3] then col[2] = { view = big.md, resolveTarget = big.d, loadOp = "clear", storeOp = "discard", clearColor = { 0, 0, 0, 0 } } end q = c:beginRenderPass({ color = col, depthStencil = { view = big.z, depthLoadOp = "clear", depthStoreOp = "discard", depthClearValue = 1 } }) run(q, list) q:finish() runMips(c, big.mips)
		else q = c:beginRenderPass({ color = { { view = n == "lo" and big.lo or c:colorView(), loadOp = "clear", storeOp = "store", clearColor = { 0, 0, 0, 1 } } } }) run(q, list) q:finish() end end
	if (M.raw or 0) > 0 and big.top then local m = mg.plain local v = M.raw == 2 and big.d or M.raw == 3 and big.lo or M.raw == 4 and big.mips[2].view or big.top local q = c:beginRenderPass({ color = { { view = c:colorView(), loadOp = "clear", storeOp = "store" } } }) q:setPipeline(m[2]) q:setBindGroup(0, GPUBindGroup.new({ layout = m[1], textures = { { slot = 0, view = v } } })) q:draw(3) q:finish() end
	cmds = {}
end
return M
