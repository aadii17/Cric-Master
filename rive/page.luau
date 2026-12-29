--!nocheck
--!nolint
--!optimize 2
-- The page the game writes its menus and scores into: a small tree of elements. ui.luau draws it.
local rt = require("rt")
local W, A, S = rt.W, rt.A, rt.S
local page = { ids = {}, version = 0, listeners = {} }
local VOID = { img = true, br = true, i_ = true, input = true, circle = false, path = false }
local ENT = { amp = "&", lt = "<", gt = ">", nbsp = " ", quot = '"', apos = "'", rsquo = "’", times = "×" }
local El = {}
local get, set = {}, {}
El.__index = function(t, k) local g = get[k] if g then return g(t) end return El[k] end
El.__newindex = function(t, k, v) local f = set[k] if f then f(t, v) else rawset(t, k, v) end end
local Cl = {} Cl.__index = Cl
local function has(s, c) return string.find(" " .. s .. " ", " " .. c .. " ", 1, true) ~= nil end
function Cl.contains(l, c) return has(l.e.cls, c) end
function Cl.toggle(l, c, on) local h = has(l.e.cls, c) if on == nil then on = not h end if on == h then return on end page.version += 1 if on then l.e.cls = if l.e.cls == "" then c else l.e.cls .. " " .. c else local t = {} for w in string.gmatch(l.e.cls, "%S+") do if w ~= c then t[#t + 1] = w end end l.e.cls = table.concat(t, " ") end return on end
function Cl.add(l, c) l:toggle(c, true) end function Cl.remove(l, c) l:toggle(c, false) end
local St = {} St.__index = St
function St.setProperty(s, k, v) if s[k] ~= v then rawset(s, k, v) page.version += 1 end end
St.__newindex = function(s, k, v) page.version += 1 if k == "cssText" then for q in s do s[q] = nil end for n, x in string.gmatch(v, "([%w%-]+)%s*:%s*([^;]+)") do rawset(s, n, x) end else rawset(s, k, v) end end
local function make(tag) local e = setmetatable({ tag = tag, kids = {}, cls = "", attr = {}, data = {} }, El) rawset(e, "dataset", e.data) rawset(e, "style", setmetatable({}, St)) rawset(e, "classList", setmetatable({ e = e }, Cl)) return e end
page.make = make
local function styleOf(e, v) for n, x in string.gmatch(v, "([%w%-]+)%s*:%s*([^;]+)") do rawset(e.style, n, x) end end
local function text(s) return (string.gsub(string.gsub(s, "&(%a+);", ENT), "&#(%d+);", function(n) return utf8.char(tonumber(n)) end)) end
local function parse(e, h)
	e.kids = {} local at, n, p = e, #h, 1
	while p <= n do
		local a = string.find(h, "<", p, true) local t = string.sub(h, p, (a or n + 1) - 1)
		if string.find(t, "%S") then at.kids[#at.kids + 1] = { text = text(string.gsub(t, "%s+", " ")), up = at } end if not a then break end
		if string.sub(h, a + 1, a + 1) == "/" then local z = string.find(h, ">", a, true) local nm = string.lower(string.sub(h, a + 2, z - 1)) local q = at while q ~= e and q.tag ~= nm do q = q.up end if q ~= e then at = q.up end p = z + 1
		elseif string.sub(h, a + 1, a + 3) == "!--" then p = (select(2, string.find(h, "-->", a, true)) or n) + 1
		else
			local q = a + 1 local s, z = string.find(h, "^[%w%-]+", q) local x = make(string.lower(string.sub(h, s, z))) q = z + 1 local shut = false
			-- cells and list items close the one before them
			if x.tag == "td" or x.tag == "th" then while at ~= e and at.tag ~= "tr" do at = at.up end elseif x.tag == "tr" then while at ~= e and at.tag ~= "table" do at = at.up end if at.tag == "table" then local b = at.kids[#at.kids] if not b or b.tag ~= "tbody" then b = make("tbody") rawset(b, "up", at) at.kids[#at.kids + 1] = b end at = b end elseif x.tag == "li" then local u = at while u ~= e and u.tag ~= "ul" do u = u.up end if u.tag == "ul" then at = u end end
			while true do
				local _, w = string.find(h, "^%s*", q) q = w + 1 local c = string.sub(h, q, q) if c == ">" then q += 1 break elseif c == "/" then shut = true q += 1 elseif c == "" then break
				else local s1, e1 = string.find(h, "^[%w%-:@]+", q) if not s1 then q += 1 else local k, v = string.sub(h, s1, e1), "" q = e1 + 1 if string.sub(h, q, q) == "=" then local d = string.sub(h, q + 1, q + 1) if d == '"' or d == "'" then local z2 = string.find(h, d, q + 2, true) or n v = string.sub(h, q + 2, z2 - 1) q = z2 + 1 else local s2, z2 = string.find(h, "^[^%s>]+", q + 1) v = string.sub(h, s2, z2) q = z2 + 1 end end
					if k == "class" then x.cls = v elseif k == "id" then rawset(x, "id", v) page.ids[v] = x elseif k == "hidden" then x.hide = true elseif k == "style" then styleOf(x, v) elseif string.sub(k, 1, 5) == "data-" then x.data[string.sub(k, 6)] = v x.attr[k] = v else x.attr[k] = text(v) end end end
			end
			rawset(x, "up", at) at.kids[#at.kids + 1] = x if not shut and not VOID[x.tag] then at = x end p = q
		end
	end
end
page.parse = parse
local function textOf(e) if e.text then return e.text end local t = {} for i, k in e.kids do t[i] = textOf(k) end return table.concat(t) end
page.textOf = textOf
get.innerHTML = function(e) return rawget(e, "html") or "" end set.innerHTML = function(e, h) h = S(h) if rawget(e, "html") == h then return end rawset(e, "html", h) page.version += 1 parse(e, h) end
get.textContent = textOf set.textContent = function(e, t) t = if t == nil then "" else S(t) if #e.kids == 1 and e.kids[1].text == t then return end page.version += 1 rawset(e, "html", nil) e.kids = if t == "" then {} else { { text = t, up = e } } end
get.className = function(e) return e.cls end set.className = function(e, c) if e.cls ~= c then e.cls = c page.version += 1 end end
get.hidden = function(e) return e.hide == true end set.hidden = function(e, h) h = rt.T(h) if (e.hide == true) ~= h then e.hide = h page.version += 1 end end
get.children = function(e) local r = A({}, 0) for _, k in e.kids do if k.tag then r:push(k) end end return r end get.childNodes = function(e) local r = A({}, 0) for _, k in e.kids do r:push(k) end return r end
get.firstChild = function(e) return e.kids[1] end get.firstElementChild = function(e) for _, k in e.kids do if k.tag then return k end end return nil end get.parentElement = function(e) return rawget(e, "up") end get.offsetWidth = function() page.version += 1 return 0 end
get.width = function(e) return tonumber(e.attr.width) end get.height = function(e) return tonumber(e.attr.height) end set.width = function(e, v) e.attr.width = v end set.height = function(e, v) e.attr.height = v end
get.src = function(e) return e.attr.src end get.id = function() return nil end get.hide = function() return nil end get.up = function() return nil end get.text = function() return nil end get.ctx = function() return nil end get.rect = function() return nil end
local function one(e, s) if not e.tag then return false end local tag = string.match(s, "^[%a][%w]*") if tag and e.tag ~= tag then return false end for c in string.gmatch(s, "%.([%w_%-]+)") do if not has(e.cls, c) then return false end end local id = string.match(s, "#([%w_%-]+)") if id and rawget(e, "id") ~= id then return false end for a in string.gmatch(s, "%[([%w%-]+)%]") do if e.attr[a] == nil then return false end end return true end
local function fits(e, sel) for s in string.gmatch(sel, "[^,]+") do local parts = {} for w in string.gmatch(s, "%S+") do parts[#parts + 1] = w end if one(e, parts[#parts]) then local i, u = #parts - 1, rawget(e, "up") while i > 0 and u do if one(u, parts[i]) then i -= 1 end u = rawget(u, "up") end if i == 0 then return true end end end return false end
local function walk(e, f) for _, k in e.kids do if k.tag then f(k) walk(k, f) end end end
page.walk = walk
function El.querySelectorAll(e, s) local r = A({}, 0) walk(e, function(k) if s == "*" or fits(k, s) then r:push(k) end end) return r end
function El.querySelector(e, s) return El.querySelectorAll(e, s)[0] end
function El.closest(e, s) while e do if e.tag and fits(e, s) then return e end e = rawget(e, "up") end return nil end
function El.getBoundingClientRect(e) local r = rawget(e, "rect") or { 0, 0, 0, 0 } return { left = r[1], top = r[2], width = r[3], height = r[4], right = r[1] + r[3], bottom = r[2] + r[4] } end
function El.setAttribute(e, k, v) e.attr[k] = v end function El.getAttribute(e, k) return e.attr[k] end
function El.addEventListener(e, t, f) page.listeners[#page.listeners + 1] = { e, t, f } end
for _, k in { "blur", "focus", "setPointerCapture", "scrollIntoView", "remove", "appendChild", "releasePointerCapture" } do El[k] = function() end end

-- drawings made with a pen: kept as a list of strokes, drawn by ui.luau
local Pen = {} for _, k in { "beginPath", "moveTo", "lineTo", "arc", "ellipse", "quadraticCurveTo", "bezierCurveTo", "closePath", "fill", "stroke", "fillRect", "strokeRect", "save", "restore", "clip", "translate", "rotate", "scale", "fillText", "strokeText", "rect", "roundRect", "drawImage", "setTransform" } do Pen[k] = function(g, ...) local l = g.list l[#l + 1] = { k, ... } end end
local PROP = { fillStyle = true, strokeStyle = true, lineWidth = true, lineCap = true, lineJoin = true, font = true, textAlign = true, textBaseline = true, globalAlpha = true, letterSpacing = true, filter = true, globalCompositeOperation = true, shadowColor = true, shadowBlur = true }
function Pen.clearRect(g) table.clear(g.list) g.version += 1 end function Pen.setLineDash(g, a) local l = g.list l[#l + 1] = { "dash", a } end
function Pen.measureText(g, s) return { width = #s * 10 } end function Pen.createLinearGradient(g, ...) return { stops = {}, at = { ... }, addColorStop = function(q, o, c) q.stops[#q.stops + 1] = { o, c } end } end Pen.createRadialGradient = Pen.createLinearGradient
Pen.__index = Pen Pen.__newindex = function(g, k, v) if PROP[k] then local l = g.list l[#l + 1] = { "=", k, v } else rawset(g, k, v) end end
function page.pen(w, h) return setmetatable({ list = {}, version = 0, w = w, h = h }, Pen) end
function El.getContext(e) local c = rawget(e, "ctx") if not c then c = page.pen(tonumber(e.attr.width) or 300, tonumber(e.attr.height) or 150) rawset(e, "ctx", c) end return c end

-- ---------- the document ----------
local body = make("body") page.body = body
local doc = { body = body, documentElement = make("html"), activeElement = nil, hidden = false, listeners = {} } W.document = doc
function doc.getElementById(_, id) local e = page.ids[id] if not e then e = make("div") rawset(e, "id", id) page.ids[id] = e end return e end
function doc.querySelector(_, s) return body:querySelector(s) end function doc.querySelectorAll(_, s) return body:querySelectorAll(s) end function doc.createElement(_, t) return make(t) end function doc.addEventListener(_, t, f) page.listeners[#page.listeners + 1] = { doc, t, f } end
W.window = { __hk = { speed = 1 }, close = function() page.closed = true end } W.location = { hash = "" }
function page.node(s, R) if s == "window" then return W.window elseif s == "document" then return doc elseif s == "R" then return R end local id, i = string.match(s, "^#([^>]+)>(%-?%d+)$") if id then return page.ids[id] and page.ids[id]:querySelectorAll("*")[tonumber(i)] end id = string.match(s, "^#(.+)$") if id then return doc:getElementById(id) end local w, h = string.match(s, "^canvas(%d+)x(%d+)$") if w then local e = make("canvas") e.attr.width, e.attr.height = w, h return e end return if s == "BODY" then body else make(string.lower(s)) end
-- sends an event to an element, then upwards, then to the window
function page.fire(e, kind, ev) ev.target = e ev.stop = false ev.preventDefault = ev.preventDefault or function() end local u = e local path = {} while u do path[#path + 1] = u u = rawget(u, "up") end if e ~= W.window then path[#path + 1] = doc path[#path + 1] = W.window end for _, t in path do for _, l in page.listeners do if l[1] == t and l[2] == kind then l[3](t, ev) end end end end
return page
