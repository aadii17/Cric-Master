--!nocheck
--!nolint
--!optimize 2
-- Draws the menus, the scoreboard and the call-outs. data/book.bin says where each piece of the page sits and how it is painted; the words are the live ones.
local rt = require("rt") local page = require("page") local pen = require("pen")
local M = { ready = false } local V = Vector.xy local G, W = rt.G, rt.W local max, min, floor, abs = math.max, math.min, math.floor, math.abs
local book, loose, sprites, sheets, SHEET = {}, {}, {}, {}, { 2048 } local BW, BH = 1750, 899
local smooth local tri local n = tonumber
local function read(text) local E, T for _, l in string.split(text, "\n") do local k = string.sub(l, 1, 1)
	if k == "S" then local f = string.split(l, " ") sprites[#sprites + 1] = { sheet = n(f[2]) + 1, x = n(f[3]), y = n(f[4]), w = n(f[5]), h = n(f[6]) }
	elseif k == "N" then local f = string.split(l, " ") for i = 2, #f do SHEET[i - 1] = n(f[i]) end
	else local f = string.split(l, "\t") if k == "E" then E = { x = n(f[3]), y = n(f[4]), w = n(f[5]), h = n(f[6]), fx = n(f[7]), fy = n(f[8]), fw = n(f[9]), fh = n(f[10]), z = n(f[11]), op = n(f[12]), can = f[13] == "1", s = n(f[14]), t = {} } if E.s > 0 then E.sx, E.sy, E.sw, E.sh = n(f[15]), n(f[16]), n(f[17]), n(f[18]) end book[f[2]] = E local q = string.gsub(string.match(f[2], "|(.*)$"), "/%d+", "") q = string.gsub(q, "~[%d%.]+", "") loose[q] = loose[q] or E
		elseif k == "T" then T = { i = n(f[2]), x = n(f[3]), y = n(f[4]), w = n(f[5]), al = f[6], wrap = f[7] == "1", lh = n(f[8]), m = { n(f[9]), n(f[10]), n(f[11]), n(f[12]), n(f[13]), n(f[14]) }, sc = n(f[15]), sx = n(f[16]), sy = n(f[17]), runs = {} } T.flat = T.m[1] == 1 and T.m[2] == 0 and T.m[3] == 0 and T.m[4] == 1 and T.m[5] == 0 and T.m[6] == 0 E.t[#E.t + 1] = T
		elseif k == "R" then T.runs[#T.runs + 1] = { font = f[2], weight = n(f[3]), size = n(f[4]), ls = n(f[5]), col = n(f[6]), sw = n(f[7]), sc = n(f[8]), under = f[9] == "1", it = f[10] == "1" and f[2] ~= "Barlow Condensed", up = f[11] == "1", op = n(f[12]), ul = n(f[13]) } end end end end
function M.init(ctx)
	pen.init(ctx) smooth = ImageSampler("clamp", "clamp", "bilinear") tri = TriangleBuffer() tri:add(0, 1, 2) tri:add(0, 2, 3) read(buffer.tostring(ctx:blob("book").data)) for i = 1, #SHEET do sheets[i] = ctx:image("u" .. (i - 1)) end M.sheets = sheets
end
-- part of a painting, from a to b of its width, as a picture on two triangles
local function mesh(s, a, b) local k = a .. "-" .. b local q = s[k] if q then return q end local H = SHEET[s.sheet] local x0, x1, y0, y1 = (s.x + s.w * a) / 2048, (s.x + s.w * b) / 2048, s.y / H, (s.y + s.h) / H local v, u = VertexBuffer(), VertexBuffer() v:add(V(a, 0), V(b, 0), V(b, 1), V(a, 1)) u:add(V(x0, y0), V(x1, y0), V(x1, y1), V(x0, y1)) q = { v, u } s[k] = q return q end
local function paint(r, s, x, y, w, h, op, a, b) local q = mesh(s, a or 0, b or 1) r:save() r:transform(Mat2D.values(w, 0, 0, h, x, y)) r:drawImageMesh(sheets[s.sheet], smooth, q[1], q[2], tri, "srcOver", op or 1) r:restore() end

-- ---------- which entry of the book belongs to an element ----------
local BODY = { "vbowl", "lesson", "ptr", "lefty" } local sorted = {}
local function words(c) if c == "" then return "" end local s = sorted[c] if s then return s end local t = {} for w in string.gmatch(c, "%S+") do t[#t + 1] = w end table.sort(t) s = if #t > 0 then "." .. table.concat(t, ".") else "" sorted[c] = s return s end
local function tint(k) return (rawget(page.ids.score or {}, "style") or {})[k] or "" end
local function own(e) local s = e.tag .. words(e.cls) if e.attr["aria-selected"] == "true" then s ..= ":sel" end local c = rawget(e, "style")["--c"] if c then s ..= c end if e.cls == "mid" then s ..= tint("--a") end return s end
local tried = {} local miss = {}
local function find(ctxs, key) for _, c in ctxs do local e = book[c .. key] if e then return e end end if string.sub(key, 1, 3) == "ui/" then local e = book["vbowl|" .. key] if e then return e end end local q = string.gsub(key, "/%d+", "") q = string.gsub(q, "~[%d%.]+", "") local col = string.match(key, "#%x%x%x%x%x%x") if col and string.find(key, "div%.club#") then -- a team's card that was recorded in another team's colour: that place, this team's picture
		for _, o in { "#0c8a8a", "#f9501d", "#8a4a72", "#d9962a" } do local k = string.gsub(key, col, o) for c = 0, #ctxs do local g = book[(ctxs[c] or "vbowl|") .. k] if g then local p = loose[q] if p and p.s > 0 and g.s > 0 then g = table.clone(g) g.s = p.s end for _, c2 in { ctxs[1] } do book[c2 .. key] = g end return g end end end end
	local e = loose[q] if not e and M.debug and not miss[key] and not string.find(key, "keys") then miss[key] = true print("no page for", key) end return e end

-- ---------- laying out ----------
local ops, hits, scale, w, h = {}, {}, 1, BW, BH local OUT = { at = {} }
local seen, seenW, seenH = -1, 0, 0
local RT = {} -- where each block of the page holds on to: x and y of the recording that stay put, and which side of the window
local function root(kx, ky) local a = kx == "l" and 0 or kx == "r" and BW or BW / 2 local b = ky == "t" and 0 or ky == "b" and BH or BH / 2 return { a, b, kx == "l" and 0 or kx == "r" and w or w / 2, ky == "t" and 0 or ky == "b" and h or h / 2, scale, scale } end
local SIDE = { corner = "rt", hint = "ct", dials = "rb", score = "cb", lesson = "lt", call = "ct", rep = "lb", strip = "lt", logo = "lt", bar = "rt", dock = "cb", sheet = "lm", front = "cm" }
local function rootFor(e) local s = SIDE[rawget(e, "id") or ""] or SIDE[string.match(e.cls, "^%S+") or ""] or "cm" local r = root(string.sub(s, 1, 1), string.sub(s, 2, 2)) if e.cls == "dock" then r[5] = w / BW end return r end
local function px(v, d) if not v then return nil end local p = d and string.match(v, "^(-?[%d%.]+)%%$") if p then return n(p) / 100 * d end return n(string.match(v, "^(-?[%d%.]+)px$")) end
local CARRY = { bubble = true, stick = true }
local function kidsOf(e) local l = {} for i, k in e.kids do if k.tag then l[#l + 1] = k end end return l end
local function place(e, key, ctxs, R, group)
	if e.hide then return end local en = find(ctxs, key) local id = rawget(e, "id") local st = rawget(e, "style") if st.visibility == "hidden" or st.display == "none" then return end
	if en and (CARRY[id] or string.sub(e.cls, 1, 2) == "tb") and px(st.left, w) and px(st.top, h) then local k = px(st.width) k = k and en.fw > 0 and k / en.fw or scale R = { en.fx, en.fy, px(st.left, w), px(st.top, h), k, k } if group and string.sub(e.cls, 1, 2) == "tb" then R[3] = px(st.left) end end
	if en and e.tag == "i" and e.up and rawget(e.up, "id") == "stick" and st.transform then local x, y = string.match(st.transform or "", "translate%((-?[%d%.e%-]+)px,%s*(-?[%d%.e%-]+)px%)") if x then R = table.clone(R) R[3] += n(x) R[4] += n(y) end end
	if en and (id == "dk" or id == "dh") then local a, b = page.ids.dk, page.ids.dh local function wd(q) local _, x = pen.text(string.upper(page.textOf(q)), "Barlow Condensed", 700, 28, 0) return x end local wa, wb = wd(a), wd(b) R = table.clone(R) R[3] += ((341.5 - wa - wb) / 2 + (id == "dh" and wa - 63.28 or 0)) * R[5] en.t[1].al = "l" end
	local cap = 0 if en and e.up and rawget(e.up, "id") == "legend" then local k = e.kids[#e.kids] if k and k.tag == "kbd" then local ke = find(ctxs, key .. ">1/1kbd") if ke and ke.t[1] then local q = ke.t[1].runs[1] local _, tw = pen.text(page.textOf(k), q.font, q.weight, q.size, q.ls) cap = max(36, tw + 30) - ke.fw ke.t[1].al = "c" end end if en.t[1] then en.t[1].al = "r" end M.cap = cap R = table.clone(R) R[3] -= cap * R[5] elseif en and e.tag == "kbd" and e.up and e.up.tag == "li" and e.up.up and rawget(e.up.up, "id") == "legend" then cap = M.cap R = table.clone(R) R[3] += cap / 2 * R[5] end
	if en then
		if en.can then local g = rawget(e, "ctx") if g then ops[#ops + 1] = { "pen", R, en, g, n(e.attr.width) or 300, n(e.attr.height) or 150 } end end
		local wide = e.tag == "kbd" and cap or 0 local T = en.t
		if id == "hint" or id == "ovs" then local t = T[1] if t then local tw = 0 local rs = t.runs local i = 0 for _, k in e.kids do i += 1 local q = rs[1] local _, a = pen.text(page.textOf(k), q.font, q.weight, q.size, q.ls) tw += a end wide = tw - t.w end end
		if en.s > 0 then ops[#ops + 1] = { "img", R, en, wide, id == "ovs" and wide / 2 or 0 } end if id == "needle" then ops[#ops] = { "needle", R, en, e } elseif id == "timing" then ops[#ops + 1] = { "timing", R, en, e } end
		e.rect = { R[3] + (en.x - R[1]) * R[5], R[4] + (en.y - R[2]) * R[6], en.w * R[5], en.h * R[6] } if e.tag ~= "svg" and e.tag ~= "img" then hits[#hits + 1] = e end
		if en.fw < 2 then return end for _, t in T do if t.i > 0 then local k = e.kids[t.i] if k and k.text then ops[#ops + 1] = { "txt", R, t, { k.text }, en } end else local s = {} local rs = nil if id == "hint" then rs = {} end for i, k in e.kids do s[i] = page.textOf(k) if rs then for _, u in t.runs do if (u.ul ~= 0) == (k.tag ~= nil) then rs[i] = u end end rs[i] = rs[i] or t.runs[1] end end ops[#ops + 1] = { "txt", R, t, s, en, rs } end end if #T > 0 and T[1].i == 0 then return end
	end
	if e.tag == "svg" then return end
	local l = kidsOf(e) if #l == 0 then return end local list = {} for i, k in l do local q = rawget(k, "id") local kk = q and "#" .. q .. words(k.cls) or key .. ">" .. i .. "/" .. #l .. own(k) if q == "crestA" then kk ..= tint("--a") elseif q == "crestB" then kk ..= tint("--b") end local x = not k.hide and find(ctxs, kk) list[i] = { x and x.z or 0, i, k, kk } end
	table.sort(list, function(a, b) if a[1] ~= b[1] then return a[1] < b[1] end return a[2] < b[2] end) for _, q in list do place(q[3], q[4], ctxs, R, group) end
end
function M.dump() print("ops", #ops, "ver", page.version, seen, "hud", page.ids.hud and page.ids.hud.hide) for _, o in ops do print(o[1], o[3] and o[3].s, o[3] and o[3].x, o[4] and type(o[4]) == "table" and o[4][1]) end end
local function layout()
	ops, hits = {}, {} scale = min(w / BW, h / BH) local c = {} for _, k in BODY do if page.body.classList:contains(k) then c[#c + 1] = k end end local full = table.concat(c, ".") local ctxs = { full .. "|" } local vb = page.body.classList:contains("vbowl") for _, q in { vb and "vbowl" or "", vb and "vbowl.ptr" or "ptr", vb and "vbowl.lesson" or "lesson", vb and "vbowl.lefty" or "lefty", "" } do ctxs[#ctxs + 1] = q .. "|" end
	local ids, film = page.ids, page.body.classList:contains("film") ops[1] = { "film" }
	local function top(e, key) if e and not e.hide then e.rect = nil place(e, key or "#" .. rawget(e, "id") .. words(e.cls), ctxs, rootFor(e), e) end end
	if ids.hud and not ids.hud.hide and not film then for _, e in kidsOf(ids.hud) do local id = rawget(e, "id") if id then top(e) else top(e, "#hud>1/5" .. own(e)) end end end
	top(ids.lesson) if ids.touch and not ids.touch.hide then local R = root(string.find(ids.touch.cls, "left") and "l" or "r", "b") hits[#hits + 1] = ids.touch ids.touch.rect = { 0, 0, w, h } local e = ids.touch local l = kidsOf(e) for i, k in l do if i > 1 or string.find(ids.touch.cls, "touch") or string.find(k.cls, "live") then local q = rawget(k, "id") place(k, q and "#" .. q .. words(k.cls) or "#touch" .. words(e.cls) .. ">" .. i .. "/" .. #l .. own(k), ctxs, R, e) end end end top(ids.strip) top(ids.rep) ops[#ops + 1] = { "wipe" } top(ids.call)
	local u = ids.ui if u then if G.screen and G.screen ~= "title" and G.screen ~= "front" then ops[#ops + 1] = { "shade" } end local suf if G.screen == "help" then suf = tostring(G.tab) else local li, tr, sc = 0, "", "" page.walk(u, function(q) if q.tag == "li" then li += 1 elseif q.tag == "table" then local c = 0 page.walk(q, function(x) if x.tag == "tr" then c += 1 end end) tr ..= "." .. c elseif q.tag == "b" and q.up.tag == "div" and string.find(q.up.cls, "club") then sc ..= "." .. #kidsOf(q) end end) suf = li .. tr .. sc end for i, e in kidsOf(u) do place(e, "ui/" .. tostring(G.screen or "") .. "~" .. suf .. "/" .. (i - 1) .. own(e), ctxs, rootFor(e)) end end
end

-- ---------- drawing ----------
local function words2(r, o, en) -- one line or paragraph, possibly with several colours
	local t, s = o[3], o[4] local runs = o[6] or t.runs local q = runs[1] r:save() if not t.flat then local m = t.m r:transform(Mat2D.values(m[1], m[2], m[3], m[4], m[5], m[6])) end
	local lines = nil local function put(x, y, tx, u) r:save() r:transform(Mat2D.values(1, 0, u.it and -0.249 or 0, 1, x, y)) local op = u.op if t.sc ~= 0 then r:save() r:transform(Mat2D.withTranslation(t.sx, t.sy)) local c = pen.fade(t.sc, op) if u.sw > 0 then tx:draw(r, pen.stroke(c, u.sw)) end tx:draw(r, pen.fill(c)) r:restore() end if u.sw > 0 and u.under then tx:draw(r, pen.stroke(pen.fade(u.sc, op), u.sw)) end tx:draw(r, pen.fill(pen.fade(u.col, op))) if u.sw > 0 and not u.under then tx:draw(r, pen.stroke(pen.fade(u.sc, op), u.sw)) end r:restore() end
	if t.wrap then local k = table.concat(s, "\1") local c = t.made if not c or t.k ~= k then c = Text.new() for i, x in s do local u = runs[min(i, #runs)] c:append(u.up and string.upper(x) or x, { font = pen.font(u.font, u.weight), size = u.size, letterSpacing = u.ls, lineHeight = t.lh, paint = pen.fill(pen.fade(u.col, u.op)) }) end c.origin = "baseline" c.sizing = "autoHeight" c.maxWidth = t.w + 3 c.align = t.al == "c" and "center" or t.al == "r" and "right" or "left" t.made, t.k = c, k end r:transform(Mat2D.withTranslation(t.x - (t.al == "c" and 1.5 or t.al == "r" and 3 or 0), t.y)) if #runs > 1 then c:draw(r) else c:draw(r, pen.fill(pen.fade(q.col, q.op))) end r:restore() return end
	local parts, W0 = {}, 0 for i, x in s do local u = runs[min(i, #runs)] if i == 1 then x = string.gsub(x, "^%s+", "") end if i == #s then x = string.gsub(x, "%s+$", "") end if u.up then x = string.upper(x) end local tx, wd = pen.text(x, u.font, u.weight, u.size, u.ls) parts[i] = { tx, wd, u } W0 += wd end
	local x = t.al == "c" and t.x + (t.w - W0) / 2 or t.al == "r" and t.x + t.w - W0 or t.x
	for _, p in parts do if p[3].ul ~= 0 then local b = Path.new() b:moveTo(V(x, t.y + 5)) b:lineTo(V(x + p[2], t.y + 5)) b:lineTo(V(x + p[2], t.y + 8)) b:lineTo(V(x, t.y + 8)) b:close() r:drawPath(b, pen.fill(p[3].ul)) end put(x, t.y, p[1], p[3]) x += p[2] end r:restore()
end
local function box(r, x, y, a, b, c) local p = Path.new() p:moveTo(V(x, y)) p:lineTo(V(x + a, y)) p:lineTo(V(x + a, y + b)) p:lineTo(V(x, y + b)) p:close() r:drawPath(p, type(c) == "number" and pen.fill(c) or c) end
local callT, callK, wipeT, wipeK, filmH, last = 0, "", -9, "", 0, 0
local function ease(t) return 1 - (1 - t) ^ 4 end
local function wipe(r, t) if t < 0 or t >= 0.55 then return end local k = t / 0.55 local ww, hh = w * 2.2, h * 1.2 local x0, y0 = -0.6 * w + (k * 2 - 1) * ww, -0.1 * h local sn, cs = 0.98481, 0.17365 local L = ww * sn + hh * cs local cx, cy = x0 + ww / 2, y0 + hh / 2 for _, q in { { 0.22, 0.3, 0xffffc22e }, { 0.3, 0.38, 0xffff6a4d }, { 0.38, 0.62, 0xff16233f }, { 0.62, 0.7, 0xffff6a4d }, { 0.7, 0.78, 0xffffc22e } } do local p = Path.new() for i, e in { { q[1], -1 }, { q[2], -1 }, { q[2], 1 }, { q[1], 1 } } do local d, s = (e[1] - 0.5) * L, e[2] * hh local X, Y = cx + sn * d - cs * s, cy + cs * d + sn * s if i == 1 then p:moveTo(V(X, Y)) else p:lineTo(V(X, Y)) end end p:close() r:drawPath(p, pen.fill(q[3])) end end
local DOCK
function M.draw(r, ww, hh, now)
	w, h = ww, hh local ids = page.ids local wp, cl = ids.wipe, ids.call if wp and wp.cls ~= wipeK then wipeK = wp.cls if wipeK == "go" then wipeT = now end end if cl then local k = cl.cls .. page.textOf(cl) if k ~= callK then callK = k callT = now end end
	if page.version ~= seen or w ~= seenW or h ~= seenH or G.screen ~= M.was then seen, seenW, seenH, M.was = page.version, w, h, G.screen layout() end local film = page.body.classList:contains("film") filmH += ((film and 1 or 0) - filmH) * min(1, (now - last) * 9) last = now
	for _, o in ops do local k, R, en = o[1], o[2], o[3]
		if k == "film" then if filmH > 0.01 then box(r, 0, 0, w, h * 0.07 * filmH, 0xff16233f) box(r, 0, h - h * 0.07 * filmH, w, h, 0xff16233f) end elseif k == "wipe" then wipe(r, now - wipeT) elseif k == "shade" then if M.shade then box(r, 0, 0, w, h, M.shade) end
		else
			r:save() r:transform(Mat2D.values(R[5], 0, 0, R[6], R[3] - R[1] * R[5], R[4] - R[2] * R[6])) local isCall = k == "txt" and cl and o[5] and callK ~= "" and string.sub(cl.cls, 1, 4) == "show" and o[5] == M.callE
			if k == "img" then local s = sprites[en.s] local d = o[4] or 0 if abs(d) > 0.5 then if (o[5] or 0) ~= 0 then r:save() r:transform(Mat2D.withTranslation(o[5], 0)) end paint(r, s, en.sx - d / 2, en.sy, en.sw, en.sh, 1, 0, 0.3) paint(r, s, en.sx + d / 2, en.sy, en.sw, en.sh, 1, 0.7, 1) r:save() local m = en.sx + en.sw * 0.5 local f = (en.sw * 0.4 + d + 0.6) / (en.sw * 0.4) r:transform(Mat2D.values(f, 0, 0, 1, m - m * f, 0)) paint(r, s, en.sx, en.sy, en.sw, en.sh, 1, 0.3, 0.7) r:restore() if (o[5] or 0) ~= 0 then r:restore() end else paint(r, s, en.sx, en.sy, en.sw, en.sh, 1) end
			elseif k == "txt" then if string.sub(cl and cl.cls or "", 1, 4) == "show" and o[4][1] == page.textOf(cl) then local d = n(string.match(rawget(cl, "style")["--d"] or "1.3s", "[%d%.]+")) or 1.3 local t = (now - callT) / d if t < 1 then local a, q, rot, dy = 1, 1, -2, 0 if t < 0.18 then local e = ease(t / 0.18) a = e q = 0.6 + 0.4 * e rot = -5 + 3 * e elseif t > 0.82 then local e = ease((t - 0.82) / 0.18) a = 1 - e dy = -14 * e end local cx, cy = en.x + en.w / 2, en.y - 20 rot = math.rad(rot) local c, s = math.cos(rot) * q, math.sin(rot) * q r:transform(Mat2D.values(c, s, -s, c, cx - cx * c + cy * s, cy - cx * s - cy * c + dy)) r:modulateOpacity(a) words2(r, o) end else words2(r, o) end
			elseif k == "pen" then r:save() r:transform(Mat2D.values(en.w / o[5], 0, 0, en.h / o[6], en.x, en.y)) pen.play(r, o[4].list) r:restore()
			elseif k == "timing" then local b = rawget(o[4], "style").background if b then local v = {} for x in string.gmatch(b, "([%d%.]+)%%") do v[#v + 1] = n(x) / 100 end if #v >= 5 then local x, y, a, q = en.x + 2, en.y + 2, en.w - 4, en.h - 4 local at = 0 for i, c in { 0xfff43c20, 0xfffcc224, 0xff22b861, 0xffd8362a } do local to = ({ v[1], v[3], v[5], 1 })[i] box(r, x, y + q * (1 - to), a, q * (to - at), c) at = to end end end
			elseif k == "needle" then local e = o[4] local t = page.ids.timing local te = M.timingE local v = n(string.match(rawget(e, "style").bottom or "0", "[%d%.%-]+")) or 0 if te then local y = te.y + te.h - 2 - (te.h - 4) * v / 100 local s = sprites[en.s] local cy = en.sy + en.sh / 2 paint(r, s, en.sx, y - en.sh / 2, en.sw, en.sh, 1) end end
			r:restore() if k == "timing" then M.timingE = en end
		end end
end
-- the screen shown while the pictures are being unpacked
function M.loading(r, ww, hh, t) for i, s in sheets do if s.width == 0 then return end end local c = V(ww / 2, hh * 1.2) for _, q in { { 0, 0xff16233f }, { 0.6, 0xff2b8a8c }, { 0.44, 0xffe8602f }, { 0.3, 0xfff2b53a } } do if q[1] == 0 then box(r, 0, 0, ww, hh, q[2]) else local R = q[1] * math.sqrt(ww * ww / 4 + hh * hh * 1.44) local p = Path.new() for i = 0, 60 do local a = i / 60 * math.pi * 2 local v = V(c.x + R * math.cos(a), c.y + R * math.sin(a)) if i == 0 then p:moveTo(v) else p:lineTo(v) end end p:close() r:drawPath(p, pen.fill(q[2])) end end
	local L for k, e in book do if string.find(k, "ui/front", 1, true) and string.sub(k, -3) == "img" then L = e end end local k = min(ww / BW, hh / BH) if L then local s = sprites[L.s] local lw = 620 * k local lh = lw * s.h / s.w paint(r, s, (ww - lw) / 2, hh * 0.44 - lh / 2, lw, lh, 1) end local x, wd = pen.text("Rolling the pitch" .. string.rep(".", floor(t * 3) % 4), "Caveat Brush", 400, 30 * k, 0) r:save() r:transform(Mat2D.withTranslation(ww / 2 - 95 * k, hh * 0.72)) x:draw(r, pen.fill(0xfffff4dc)) r:restore() end

-- ---------- pointing ----------
function M.at(x, y) if page.version ~= seen then layout() end for i = #hits, 1, -1 do local e = hits[i] local q = e.rect if q and x >= q[1] and y >= q[2] and x <= q[1] + q[3] and y <= q[2] + q[4] and rawget(e, "id") ~= "call" and rawget(e, "id") ~= "bubble" and rawget(e, "id") ~= "hint" then return e end end return page.ids.c or page.body end
return M
