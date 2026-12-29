--!nocheck
--!nolint
--!optimize 2
-- Carries out drawings the game made with a pen (radar, dial, the scoreboard in the ground) with Rive's own paths and text.
local M = {} local V = Vector.xy local cos, sin, pi, max, min, floor = math.cos, math.sin, math.pi, math.max, math.min, math.floor
local colours, NAME = {}, { white = 0xffffffff, black = 0xff000000, transparent = 0 }
function M.colour(c)
	if type(c) == "number" then return c end if c == nil then return 0 end local v = colours[c] if v then return v end
	if string.sub(c, 1, 1) == "#" then local h = string.sub(c, 2) if #h <= 4 then h = string.gsub(h, ".", "%0%0") end local n = tonumber(string.sub(h, 1, 6), 16) or 0 v = n + (tonumber(string.sub(h, 7, 8), 16) or 255) * 16777216
	else local t = {} for x in string.gmatch(c, "[%d%.]+") do t[#t + 1] = tonumber(x) end if #t >= 3 then v = floor((t[4] or 1) * 255 + 0.5) * 16777216 + floor(t[1]) * 65536 + floor(t[2]) * 256 + floor(t[3]) else v = NAME[c] or 0xff000000 end end
	colours[c] = v return v
end
function M.fade(c, o) if o >= 1 then return c end local a = c // 16777216 return c - a * 16777216 + floor(a * o + 0.5) * 16777216 end
local paints = {}
function M.fill(c) local p = paints[c] if not p then p = Paint.with({ style = "fill", color = c }) paints[c] = p end return p end
function M.stroke(c, w, join, cap) local k = c .. "/" .. w .. (join or "") .. (cap or "") local p = paints[k] if not p then p = Paint.with({ style = "stroke", color = c, thickness = w, join = join or "round", cap = cap or "butt" }) paints[k] = p end return p end
local fonts, fam = {}, {}
function M.init(ctx) fam["Lilita One"] = ctx:font("Lilita") fam["Barlow Condensed"] = ctx:font("Barlow") fam["Caveat Brush"] = ctx:font("Caveat") fam["Figtree"] = ctx:font("Figtree") for k, v in { L = "Lilita One", B = "Barlow Condensed", C = "Caveat Brush", F = "Figtree" } do if not fam[v] then print("font missing", v) end end end
function M.font(name, weight) local k = name .. weight local f = fonts[k] if not f then f = fam[name] or fam["Figtree"] if (name == "Figtree" or not fam[name]) and f then f = f:withOptions({ wght = weight }) end fonts[k] = f end return f end
local texts, count = {}, 0
-- a piece of text laid out once and kept; x 0 is its left edge, y 0 its line
function M.text(s, name, weight, size, ls) local k = s .. "|" .. name .. weight .. "|" .. size .. "|" .. (ls or 0) local t = texts[k] if not t then if count > 900 then table.clear(texts) count = 0 end count += 1 local x = Text.new() x:append(s, { font = M.font(name, weight), size = size, letterSpacing = ls or 0 }) x.origin = "baseline" x.wrap = "noWrap" local l = x:line(1) t = { x, l and l.width or 0 } texts[k] = t end return t[1], t[2] end
local function grad(g) if g.made then return g.made end local st = {} for i, s in g.stops do st[i] = { position = s[1], color = M.colour(s[2]) } end table.sort(st, function(a, b) return a.position < b.position end) local a = g.at if #a == 4 then g.made = Gradient.linear(V(a[1], a[2]), V(a[3], a[4]), st) else g.made = Gradient.radial(V(a[4], a[5]), a[6], st) end return g.made end
local function painter(st, col, stroke) local w = st.lineWidth or 1 if type(col) == "table" then if #col.stops == 0 then return nil end return Paint.with({ style = stroke and "stroke" or "fill", color = M.fade(0xffffffff, st.globalAlpha or 1), gradient = grad(col), thickness = w }) end local c = M.fade(M.colour(col or "#000"), st.globalAlpha or 1) if stroke then return M.stroke(c, w, st.lineJoin or "miter", st.lineCap or "butt") end return M.fill(c) end
local function curve(p, x, y, rx, ry, rot, a0, a1, first) local d = a1 - a0 if d > 2 * pi then d = 2 * pi elseif d < -2 * pi then d = -2 * pi end local n = max(1, math.ceil(math.abs(d) / (pi / 2) - 0.001)) local s = d / n local k = 4 / 3 * math.tan(s / 4) local cr, sr = cos(rot), sin(rot) local function at(u, v) return V(x + u * rx * cr - v * ry * sr, y + u * rx * sr + v * ry * cr) end
	local c0, s0 = cos(a0), sin(a0) if first then p:moveTo(at(c0, s0)) else p:lineTo(at(c0, s0)) end for i = 1, n do local b = a0 + s * i local c1, s1 = cos(b), sin(b) p:cubicTo(at(c0 - k * s0, s0 + k * c0), at(c1 + k * s1, s1 - k * c1), at(c1, s1)) c0, s0 = c1, s1 end end
local function dashed(p, d) local out = Path.new() local ok, m = pcall(function() return p:measure() end) if not ok or not m then return p end local L, at, on, i = m.length, 0, true, 1 while at < L do local e = min(L, at + d[i]) if on then out:moveTo((m:positionAndTangent(at))) for q = 1, 3 do out:lineTo((m:positionAndTangent(at + (e - at) * q / 3))) end end on = not on at = e i = i % #d + 1 end return out end
local function font(st) local f = st.font or "10px Figtree" local sz = tonumber(string.match(f, "([%d%.]+)px")) or 10 local wt = tonumber(string.match(f, "%f[%d](%d00)%f[%s]")) or 400 local nm = string.match(f, 'px[/%d%.]*%s*"?([%a ]+)') or "Figtree" nm = string.gsub(nm, "%s+$", "") return nm, wt, sz, string.find(f, "italic") ~= nil end
function M.play(r, list)
	local st, stack = {}, {} local p, open = Path.new(), false r:save()
	for _, q in list do local k = q[1]
		if k == "=" then st[q[2]] = q[3] elseif k == "beginPath" then p = Path.new() open = false elseif k == "moveTo" then p:moveTo(V(q[2], q[3])) open = true elseif k == "lineTo" then if open then p:lineTo(V(q[2], q[3])) else p:moveTo(V(q[2], q[3])) open = true end
		elseif k == "quadraticCurveTo" then p:quadTo(V(q[2], q[3]), V(q[4], q[5])) elseif k == "bezierCurveTo" then p:cubicTo(V(q[2], q[3]), V(q[4], q[5]), V(q[6], q[7])) elseif k == "closePath" then p:close()
		elseif k == "arc" then local a, b = q[5], q[6] if q[7] and b > a then b -= 2 * pi end curve(p, q[2], q[3], q[4], q[4], 0, a, b, not open) open = true elseif k == "ellipse" then curve(p, q[2], q[3], q[4], q[5], q[6], q[7], q[8], not open) open = true
		elseif k == "rect" or k == "fillRect" or k == "strokeRect" or k == "roundRect" then local t = k == "rect" and p or k == "roundRect" and p or Path.new() local x, y, w, h = q[2], q[3], q[4], q[5] local rr = k == "roundRect" and min(type(q[6]) == "number" and q[6] or 0, w / 2, h / 2) or 0
			if rr > 0 then t:moveTo(V(x + rr, y)) t:lineTo(V(x + w - rr, y)) curve(t, x + w - rr, y + rr, rr, rr, 0, -pi / 2, 0) curve(t, x + w - rr, y + h - rr, rr, rr, 0, 0, pi / 2) curve(t, x + rr, y + h - rr, rr, rr, 0, pi / 2, pi) curve(t, x + rr, y + rr, rr, rr, 0, pi, pi * 1.5) else t:moveTo(V(x, y)) t:lineTo(V(x + w, y)) t:lineTo(V(x + w, y + h)) t:lineTo(V(x, y + h)) end t:close()
			if k == "fillRect" then local a = painter(st, st.fillStyle) if a then r:drawPath(t, a) end elseif k == "strokeRect" then local a = painter(st, st.strokeStyle, true) if a then r:drawPath(t, a) end end
		elseif k == "fill" then local a = painter(st, st.fillStyle) if a and #p > 0 then r:drawPath(p, a) end elseif k == "stroke" then local a = painter(st, st.strokeStyle, true) if a and #p > 0 then r:drawPath(st.dash and dashed(p, st.dash) or p, a) end
		elseif k == "clip" then r:clipPath(p) elseif k == "save" then r:save() stack[#stack + 1] = table.clone(st) elseif k == "restore" then if #stack > 0 then r:restore() st = table.remove(stack) end
		elseif k == "translate" then r:transform(Mat2D.withTranslation(q[2], q[3])) elseif k == "scale" then r:transform(Mat2D.withScale(q[2], q[3])) elseif k == "rotate" then local c, s = cos(q[2]), sin(q[2]) r:transform(Mat2D.values(c, s, -s, c, 0, 0))
		elseif k == "dash" then local d = q[2] if d and (d.n or #d) > 0 then st.dash = d[0] and { d[0], d[1] or d[0] } or d else st.dash = nil end
		elseif k == "fillText" or k == "strokeText" then local nm, wt, sz, it = font(st) local t, w = M.text(tostring(q[2]), nm, wt, sz, tonumber((string.gsub(tostring(st.letterSpacing or 0), "px", "")))) local x, y = q[3], q[4] local al = st.textAlign x -= al == "center" and w / 2 or (al == "right" or al == "end") and w or 0 if st.textBaseline == "middle" then local f = M.font(nm, wt) y -= (f.ascent + f.descent) * sz / 2 elseif st.textBaseline == "top" then y -= M.font(nm, wt).ascent * sz end
			local sx = q[5] and w > q[5] and q[5] / w or 1 local a = painter(st, k == "fillText" and st.fillStyle or st.strokeStyle, k == "strokeText") if a then r:save() r:transform(Mat2D.values(sx, 0, it and nm ~= "Barlow Condensed" and -0.249 or 0, 1, x, y)) t:draw(r, a) r:restore() end end
	end
	while #stack > 0 do r:restore() table.remove(stack) end r:restore()
end
return M
