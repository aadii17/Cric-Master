--!nocheck
--!nolint
--!optimize 2
-- What the game's code expects from its surroundings: JavaScript's lists, maps, text and timers, and a small page.
local rt = { G = {}, F = {}, W = {}, order = setmetatable({}, { __mode = "k" }), log = {} }
local G, F, W = rt.G, rt.F, rt.W
local floor, ceil, abs, huge = math.floor, math.ceil, math.abs, math.huge

-- ---------- classes ----------
function rt.CLASS(name) local C = { __name = name, __g = {}, __s = {} } C.__index = C C.prototype = C return C end
function rt.EXT(C, B) setmetatable(C, { __index = B }) C.__base = B end
function rt.ACC(C, k, which, f) if which == 1 then C.__g[k] = f else C.__s[k] = f end end
-- classes with computed fields look those up first
function rt.seal()
	for _, C in G do if type(C) == "table" and rawget(C, "__g") then
		local g, s, B = {}, {}, C while B do for k, f in B.__g do if g[k] == nil then g[k] = f end end for k, f in B.__s do if s[k] == nil then s[k] = f end end B = rawget(B, "__base") end
		if next(g) then C.__index = function(t, k) local f = g[k] if f then return f(t) end return C[k] end end
		if next(s) then C.__newindex = function(t, k, v) local f = s[k] if f then f(t, v) else rawset(t, k, v) end end end
	end end
end
local function NEW(C, ...) local o if C.__make then return C.__make(...) end o = setmetatable({}, C) local f = C.__ctor if f then f(o, ...) end return o end
rt.NEW = NEW
rt.CTOR = function(o) return getmetatable(o) end
rt.IS = function(o, C) local m = type(o) == "table" and getmetatable(o) while m do if m == C then return true end m = rawget(m, "__base") end return false end

-- ---------- lists ----------
local Arr = { __name = "Array" } Arr.__index = Arr
local function A(t, n) t.n = n return setmetatable(t, Arr) end
rt.A, rt.Arr = A, Arr
local function T(x) return x ~= nil and x ~= false and x ~= 0 and x ~= "" and x == x end
rt.T = T
local function N(x) local t = type(x) if t == "number" then return x elseif t == "boolean" then return if x then 1 else 0 elseif t == "string" then if x == "" then return 0 end return tonumber(x) or 0 / 0 elseif x == nil then return 0 / 0 end return 0 / 0 end
rt.N = N
local function S(x)
	local t = type(x) if t == "string" then return x elseif t == "number" then if x == floor(x) and abs(x) < 1e15 then return string.format("%d", x) end if x ~= x then return "NaN" end if x == huge then return "Infinity" end return tostring(x) elseif x == nil then return "undefined" elseif t == "table" and getmetatable(x) == Arr then return x:join(",") end return tostring(x)
end
rt.S = S
function rt.L(x) if x == nil then error("length of nothing", 2) end if type(x) == "string" then return utf8.len(x) or #x end return x.n or x.length or 0 end
function rt.SET(o, k, v) o[k] = v if type(k) == "number" then local n = rawget(o, "n") if n and k >= n and k == floor(k) and getmetatable(o) == Arr then o.n = k + 1 end end end
function rt.UNP(a) a = rt.LIST(a) return table.unpack(a, 0, a.n - 1) end
function rt.PACK(...) local n = select("#", ...) local t = A({}, n) for i = 1, n do t[i - 1] = (select(i, ...)) end return t end
local function LIST(x)
	if type(x) == "table" then if x.n and getmetatable(x) == Arr then return x end if x.__items then return x:__items() end if x.n then local r = A({}, x.n) for i = 0, x.n - 1 do r[i] = x[i] end return r end end
	if type(x) == "string" then local r, n = A({}, 0), 0 for _, c in utf8.codes(x) do r[n] = utf8.char(c) n += 1 end r.n = n return r end if x == nil then error("not a list", 3) end return A({}, 0)
end
rt.LIST = LIST
function rt.CAT(...) local r, n = A({}, 0), 0 for i = 1, select("#", ...) do local a = (select(i, ...)) for j = 0, a.n - 1 do r[n] = a[j] n += 1 end end r.n = n return r end
function Arr.push(a, ...) local c = select("#", ...) local n = a.n if c == 1 then a[n] = (...) a.n = n + 1 return n + 1 end for i = 1, c do a[n + i - 1] = (select(i, ...)) end a.n = n + c return a.n end
function Arr.pop(a) local n = a.n if n == 0 then return nil end local v = a[n - 1] a[n - 1] = nil a.n = n - 1 return v end
function Arr.shift(a) local n = a.n if n == 0 then return nil end local v = a[0] if n > 1 then a[0] = a[1] table.move(a, 2, n - 1, 1) end a[n - 1] = nil a.n = n - 1 return v end
function Arr.unshift(a, ...) local c, n = select("#", ...), a.n for i = n - 1, 0, -1 do a[i + c] = a[i] end for i = 1, c do a[i - 1] = (select(i, ...)) end a.n = n + c return a.n end
function Arr.splice(a, s, d, ...) local n = a.n if s < 0 then s = math.max(0, n + s) end s = math.min(s, n) d = math.min(d or n - s, n - s) local r = A({}, d) for i = 0, d - 1 do r[i] = a[s + i] end local ins, rest = { ... }, {} local c = select("#", ...) for i = s + d, n - 1 do rest[i - s - d] = a[i] end for i = s, n - 1 do a[i] = nil end for i = 1, c do a[s + i - 1] = ins[i] end for i = 0, n - s - d - 1 do a[s + c + i] = rest[i] end a.n = n - d + c return r end
function Arr.slice(a, s, e) local n = a.n s = s or 0 e = e or n if s < 0 then s = math.max(0, n + s) end if e < 0 then e = n + e end e = math.min(e, n) local r, k = A({}, 0), 0 for i = s, e - 1 do r[k] = a[i] k += 1 end r.n = k return r end
function Arr.map(a, f) local n = a.n local r = A({}, n) for i = 0, n - 1 do r[i] = f(nil, a[i], i, a) end return r end
function Arr.forEach(a, f) for i = 0, a.n - 1 do f(nil, a[i], i, a) end end
function Arr.filter(a, f) local r, k = A({}, 0), 0 for i = 0, a.n - 1 do local v = a[i] if T(f(nil, v, i, a)) then r[k] = v k += 1 end end r.n = k return r end
function Arr.some(a, f) for i = 0, a.n - 1 do if T(f(nil, a[i], i, a)) then return true end end return false end
function Arr.every(a, f) for i = 0, a.n - 1 do if not T(f(nil, a[i], i, a)) then return false end end return true end
function Arr.find(a, f) for i = 0, a.n - 1 do if T(f(nil, a[i], i, a)) then return a[i] end end return nil end
function Arr.findIndex(a, f) for i = 0, a.n - 1 do if T(f(nil, a[i], i, a)) then return i end end return -1 end
function Arr.indexOf(a, v) for i = 0, a.n - 1 do if a[i] == v then return i end end return -1 end
function Arr.includes(a, v) return Arr.indexOf(a, v) >= 0 end
function Arr.join(a, s) local t = table.create(a.n) for i = 0, a.n - 1 do t[i + 1] = if a[i] == nil then "" else S(a[i]) end return table.concat(t, s or ",") end
function Arr.concat(a, ...) local r = Arr.slice(a) for i = 1, select("#", ...) do local v = (select(i, ...)) if type(v) == "table" and getmetatable(v) == Arr then for j = 0, v.n - 1 do r:push(v[j]) end else r:push(v) end end return r end
function Arr.reverse(a) local n = a.n for i = 0, n // 2 - 1 do a[i], a[n - 1 - i] = a[n - 1 - i], a[i] end return a end
-- keeps the order of equals, as the web does
function Arr.sort(a, f) local n = a.n for i = 1, n - 1 do local v, j = a[i], i - 1 while j >= 0 and (if f then N(f(nil, a[j], v)) > 0 else S(a[j]) > S(v)) do a[j + 1] = a[j] j -= 1 end a[j + 1] = v end return a end
function Arr.reduce(a, f, ...) local v, s = (...), 0 if select("#", ...) == 0 then v = a[0] s = 1 end for i = s, a.n - 1 do v = f(nil, v, a[i], i, a) end return v end
function Arr.flat(a) local r = A({}, 0) for i = 0, a.n - 1 do local v = a[i] if type(v) == "table" and getmetatable(v) == Arr then for j = 0, v.n - 1 do r:push(v[j]) end else r:push(v) end end return r end
function Arr.flatMap(a, f) return Arr.flat(Arr.map(a, f)) end
function Arr.fill(a, v) for i = 0, a.n - 1 do a[i] = v end return a end
function Arr.at(a, i) return a[if i < 0 then a.n + i else i] end
function Arr.entries(a) return Arr.map(a, function(_, v, i) return A({ [0] = i, v }, 2) end) end
function Arr.keys(a) return Arr.map(a, function(_, v, i) return i end) end
Arr.set = function(a, b, o) o = o or 0 for i = 0, b.n - 1 do a[o + i] = b[i] end end

-- ---------- maps and sets, in the order things went in ----------
local Map = { __name = "Map" } Map.__index = Map
function Map.__make(x) local m = setmetatable({ size = 0, k = {}, v = {}, at = {}, c = 0 }, Map) if x then for _, e in rt.ITER(x) do m:set(e[0], e[1]) end end return m end
function Map.set(m, k, v) local i = m.at[k] if i then m.v[i] = v return m end m.c += 1 m.at[k] = m.c m.k[m.c] = k m.v[m.c] = v m.size += 1 return m end
function Map.get(m, k) if k == nil then return nil end local i = m.at[k] return if i then m.v[i] else nil end
function Map.has(m, k) return k ~= nil and m.at[k] ~= nil end
Map["delete"] = function(m, k) local i = k ~= nil and m.at[k] if not i then return false end m.at[k] = nil m.k[i] = nil m.v[i] = nil m.size -= 1 return true end
function Map.clear(m) m.k, m.v, m.at, m.c, m.size = {}, {}, {}, 0, 0 end
function Map.values(m) local r = A({}, 0) for i = 1, m.c do if m.k[i] ~= nil then r:push(m.v[i]) end end return r end
function Map.keys(m) local r = A({}, 0) for i = 1, m.c do if m.k[i] ~= nil then r:push(m.k[i]) end end return r end
function Map.entries(m) local r = A({}, 0) for i = 1, m.c do if m.k[i] ~= nil then r:push(A({ [0] = m.k[i], m.v[i] }, 2)) end end return r end
Map.__items = Map.entries function Map.forEach(m, f) for i = 1, m.c do if m.k[i] ~= nil then f(nil, m.v[i], m.k[i]) end end end
local Set = setmetatable({ __name = "Set" }, { __index = Map }) Set.__index = Set
function Set.__make(x) local m = setmetatable({ size = 0, k = {}, v = {}, at = {}, c = 0 }, Set) if x then for _, e in rt.ITER(x) do if e ~= nil then m:add(e) end end end return m end
function Set.add(m, k) if k ~= nil then Map.set(m, k, k) end return m end Set.__items = Map.keys
W.Map, W.Set, W.WeakMap = Map, Set, Map
function rt.ITER(x) x = LIST(x) local i = -1 return function() i += 1 if i < x.n then return i, x[i] end return nil end end
local function keysOf(t) local o, r, seen = rt.order[t], A({}, 0), {} if o then for _, k in o do if t[k] ~= nil then r:push(k) seen[k] = true end end end local e = {} for k in t do if not seen[k] and not (k == "n" and getmetatable(t) == Arr) then e[#e + 1] = k end end table.sort(e, function(a, b) if type(a) == type(b) then return a < b end return type(a) == "number" end) for _, k in e do r:push(k) end return r end
rt.keysOf = keysOf
function rt.KEYS(t) if t == nil then return function() return nil end end return rt.ITER(keysOf(t)) end
function rt.ASSIGN(t, ...) for i = 1, select("#", ...) do local s = (select(i, ...)) if type(s) == "table" then for k, v in s do t[k] = v end end end return t end
function rt.OMIT(t, no) local r = {} for k, v in t do if not no[k] then r[k] = v end end return r end
W.Object = { keys = function(_, t) return keysOf(t):map(function(_, k) return S(k) end) end, values = function(_, t) return keysOf(t):map(function(_, k) return t[k] end) end, entries = function(_, t) return keysOf(t):map(function(_, k) return A({ [0] = k, t[k] }, 2) end) end, assign = function(_, t, ...) return rt.ASSIGN(t, ...) end, fromEntries = function(_, l) local r = {} for _, e in rt.ITER(l) do r[e[0]] = e[1] end return r end, hasOwn = function(_, t, k) return rawget(t, k) ~= nil end, defineProperty = function() end }
rt.num = nil W.Array = setmetatable({ from = function(_, x, f) local a if type(x) == "table" and getmetatable(x) == nil and x.length then a = A({}, x.length) else a = LIST(x) end return if f then a:map(f) else Arr.slice(a) end, isArray = function(_, x) return type(x) == "table" and getmetatable(x) == Arr end, __make = function(n) return A({}, n or 0) end }, { __call = function(_, _, n) return A({}, n or 0) end })
for _, k in { "Float32Array", "Uint16Array", "Uint32Array", "Uint8Array", "Int32Array", "Int16Array", "Int8Array", "Float64Array" } do W[k] = { __name = k, __make = function(x) if type(x) == "number" then local a = A(table.create(x, 0), x) if x > 0 then a[0] = 0 end return a end return Arr.slice(LIST(x)) end } end

-- ---------- text ----------
local str = {} local num = {} local MAGIC = "[%^%$%(%)%%%.%[%]%*%+%-%?]"
local function plain(s) return (string.gsub(s, MAGIC, "%%%0")) end
function str.slice(s, a, b) local n = #s a = a or 0 b = b or n if a < 0 then a = math.max(0, n + a) end if b < 0 then b = n + b end return string.sub(s, a + 1, b) end
function str.split(s, d, _) local r = A({}, 0) if d == "" then return LIST(s) end if type(d) == "table" then d = d.sep or " " end for _, p in string.split(s, d) do r:push(p) end return r end
function str.replace(s, a, b) if type(a) == "table" then return a:sub(s, b) end local i, j = string.find(s, a, 1, true) if not i then return s end return string.sub(s, 1, i - 1) .. (if type(b) == "function" then S(b(nil, a)) else S(b)) .. string.sub(s, j + 1) end
function str.startsWith(s, a) return string.sub(s, 1, #a) == a end function str.endsWith(s, a) return a == "" or string.sub(s, -#a) == a end
str.toUpperCase = string.upper str.toLowerCase = string.lower str["repeat"] = string.rep
function str.includes(s, a) return string.find(s, S(a), 1, true) ~= nil end function str.indexOf(s, a) local i = string.find(s, a, 1, true) return if i then i - 1 else -1 end
function str.padStart(s, n, c) c = c or " " while #s < n do s = c .. s end return s end function str.padEnd(s, n, c) c = c or " " while #s < n do s ..= c end return s end
function str.trim(s) return (string.match(s, "^%s*(.-)%s*$")) end function str.charCodeAt(s, i) return string.byte(s, (i or 0) + 1) end function str.charAt(s, i) return string.sub(s, i + 1, i + 1) end str.at = str.charAt str.toString = function(s) return s end
function str.match(s, re) return re:exec(s) end function str.concat(s, ...) return s .. table.concat({ ... }) end
function num.toFixed(x, d) return (string.format("%." .. (d or 0) .. "f", x)) end function num.toString(x, b) if b == 16 then return string.format("%x", x) end return S(x) end
function rt.CM(o, k, ...) local t = type(o) if t == "string" then return str[k](o, ...) elseif t == "number" then return num[k](o, ...) end local f = o[k] if f == nil then error("no " .. k .. " on " .. t) end return f(o, ...) end
-- the few patterns the game tests for, by hand
local Re = {} Re.__index = Re rt.patterns = {}
function rt.RE(src, flags) local r = rt.patterns[src] if not r then r = setmetatable({ src = src, flags = flags }, Re) rt.patterns[src] = r end return r end
local LUA = { ["^Arrow|Space|Slash|Quote"] = { "^Arrow", "Space", "Slash", "Quote" }, ["^Digit[1-9]$"] = { "^Digit[1-9]$" }, ["^lv"] = { "^lv" }, ["^(Key|Digit)"] = { "^Key", "^Digit" }, ["^(hit|stumps|edge)$"] = { "^hit$", "^stumps$", "^edge$" }, ["^(release|bounce|hit|edge|stumps|field1|drop|six|four|wicket)$"] = { "^release$", "^bounce$", "^hit$", "^edge$", "^stumps$", "^field1$", "^drop$", "^six$", "^four$", "^wicket$" }, ["^(Tab|Enter|Meta|F\\d+)"] = { "^Tab", "^Enter", "^Meta", "^F%d+" } }
function Re.test(r, s) local p = LUA[r.src] if not p then if not r.told then r.told = true print("pattern?", r.src) end return false end s = S(s) for _, q in p do if string.find(s, q) then return true end end return false end
function Re.sub(r, s, b) local p = LUA[r.src] if not p then if not r.told then r.told = true print("pattern?", r.src) end return s end for _, q in p do local t, c = string.gsub(s, q, (string.gsub(S(b), "%%", "%%%%")), if string.find(r.flags, "g") then nil else 1) if c > 0 then return t end end return s end
function Re.exec(r, s) return nil end

-- ---------- numbers ----------
function rt.ROUND(x) return floor(x + 0.5) end function rt.TRUNC(x) if x ~= x or x == nil then return 0 end if x == true then return 1 elseif x == false then return 0 end return if x >= 0 then floor(x) else ceil(x) end
function rt.HYPOT(a, b, c) return math.sqrt(a * a + (b or 0) * (b or 0) + (c or 0) * (c or 0)) end
local function i32(x) x = x % 4294967296 return if x >= 2147483648 then x - 4294967296 else x end local function u(x) return (if x >= 0 then floor(x) else ceil(x)) % 4294967296 end
function rt.IMUL(a, b) a, b = u(a), u(b) local ah, al = a // 65536, a % 65536 return i32((ah * b % 65536) * 65536 + al * b) end
function rt.BOR(a, b) return i32(bit32.bor(u(N(a)), u(N(b)))) end function rt.BAND(a, b) return i32(bit32.band(u(N(a)), u(N(b)))) end function rt.BXOR(a, b) return i32(bit32.bxor(u(N(a)), u(N(b)))) end
function rt.SHL(a, b) return i32(bit32.lshift(u(a), b)) end function rt.SHR(a, b) return i32(bit32.arshift(u(a), b)) end function rt.USHR(a, b) return bit32.rshift(u(a), b) end
W.Math = { min = function(_, ...) return math.min(...) end, max = function(_, ...) return math.max(...) end, asinh = function(_, x) return math.log(x + math.sqrt(x * x + 1)) end, log2 = function(_, x) return math.log(x, 2) end, random = function() return math.random() end, round = function(_, x) return floor(x + 0.5) end, hypot = function(_, ...) return rt.HYPOT(...) end, PI = math.pi, trunc = function(_, x) return rt.TRUNC(x) end }
for _, k in { "abs", "floor", "ceil", "sqrt", "sin", "cos", "tan", "asin", "acos", "atan", "atan2", "exp", "log", "pow", "sign" } do local f = (math :: any)[k] W.Math[k] = function(_, ...) return f(...) end end
rt.TYPE = function(x) local t = type(x) return if t == "nil" then "undefined" elseif t == "table" then "object" else t end rt.BIND = function(f, o) return function(_, ...) return f(o, ...) end end
function rt.MOD(a, b) if type(a) == "number" and type(b) == "number" then return a + b end return S(a) .. S(b) end
function rt.PROP(o, k) if type(o) == "table" then return o[k] end return nil end
W.parseFloat = function(_, s) return tonumber(string.match(S(s), "^%s*%-?[%d%.]+") or "") or 0 / 0 end W.parseInt = function(_, s, b) if b == 16 then return tonumber(string.match(S(s), "^%s*(%x+)") or "", 16) or 0 / 0 end return tonumber(string.match(S(s), "^%s*%-?%d+") or "") or 0 / 0 end W.isNaN = function(_, x) x = N(x) return x ~= x end W.Number = { isFinite = function(_, x) return x == x and abs(x) < huge end, EPSILON = 2.220446049250313e-16, MAX_VALUE = 1.7976931348623157e308, isInteger = function(_, x) return x == floor(x) end } W.Boolean = function(_, x) return T(x) end
local function json(v) local t = type(v) if v == nil then return "null" elseif t == "number" or t == "boolean" then return S(v) elseif t == "string" then return '"' .. string.gsub(string.gsub(v, "\\", "\\\\"), '"', '\\"') .. '"' elseif getmetatable(v) == Arr then local r = {} for i = 0, v.n - 1 do r[i + 1] = json(v[i]) end return "[" .. table.concat(r, ",") .. "]" end local r = {} for _, k in rt.KEYS(v) do r[#r + 1] = json(S(k)) .. ":" .. json(v[k]) end return "{" .. table.concat(r, ",") .. "}" end
W.JSON = { stringify = function(_, v) return json(v) end, parse = function() return {} end }

-- ---------- time ----------
rt.now = 0 local jobs, jid = {}, 0 W.performance = { now = function() return rt.now * 1000 end } W.Date = W.performance
W.setTimeout = function(_, f, ms) jid += 1 jobs[jid] = { rt.now + (ms or 0) / 1000, f } return jid end W.clearTimeout = function(_, i) if i then jobs[i] = nil end end
W.requestAnimationFrame = function(_, f) rt.frame = f end
function rt.timers() for i, j in table.clone(jobs) do if rt.now >= j[1] and jobs[i] then jobs[i] = nil j[2](nil) end end end
W.console = { warn = function(_, ...) print(...) end, error = function(_, ...) print("error", ...) end, log = function(_, ...) print(...) end }
W.localStorage = { getItem = function() return nil end, setItem = function() end } W.navigator = {} W.devicePixelRatio = 1 W.innerWidth, W.innerHeight = 1750, 899
W.Promise = { resolve = function() return { ["then"] = function(p, f) f(nil) return p end } end }
W.Error = { __make = function(m) return m end }

-- ---------- bringing the recorded state back ----------
function rt.wake(b, node)
	local p, rd, r32, rf64, rf32, ru8 = 0, buffer.readstring, buffer.readu32, buffer.readf64, buffer.readf32, buffer.readu8
	local ns, body = r32(b, 0), r32(b, 4) p = 8 local s = table.create(ns) for i = 1, ns do local l = r32(b, p) s[i] = rd(b, p + 4, l) p += 4 + l end p = body
	local n = r32(b, p) p += 4 local o, kind, fc, cs = table.create(n), table.create(n), table.create(n), {}
	for i = 1, n do local k, x = ru8(b, p), r32(b, p + 1) p += 5 kind[i] = k if k == 1 or k == 2 then o[i] = setmetatable({}, Arr) elseif k == 3 then o[i] = Map.__make() elseif k == 4 then o[i] = Set.__make() elseif k == 5 then local c = {} fc[i] = c local f = F[x] if f then o[i] = f(c) else o[i] = function() if not cs[x] then cs[x] = true print("missing function", x) end end end elseif k == 6 then o[i] = {} else local nm = s[x + 1] o[i] = {} fc[i] = G[nm] if not G[nm] then print("no class", nm) end end end
	local special = { ["NaN"] = 0 / 0, ["Infinity"] = huge, ["-Infinity"] = -huge }
	local function val() local t = ru8(b, p) p += 1 if t == 0 then return nil elseif t == 10 then p += 1 return ru8(b, p - 1) - 128 elseif t == 6 then p += 4 return o[r32(b, p - 4) + 1] elseif t == 4 then p += 8 return rf64(b, p - 8) elseif t == 2 then return true elseif t == 1 then return false elseif t == 3 then p += 4 return buffer.readi32(b, p - 4) end p += 4 local x = s[r32(b, p - 4) + 1] if t == 5 then return x elseif t == 7 then return special[x] elseif t == 8 then return G[x] end return node(x) end
	local function pairs_(t) local c = r32(b, p) p += 4 for _ = 1, c do local k = s[r32(b, p) + 1] p += 4 local v = val() rawset(t, tonumber(k) or k, v) end end
	for i = 1, n do local k, t = kind[i], o[i] if k == 1 then local ln, c = r32(b, p), r32(b, p + 4) p += 8 for j = 0, c - 1 do t[j] = val() end t.n = ln elseif k == 2 then local ln = r32(b, p) local has = ru8(b, p + 4) p += 5 if has == 1 then for j = 0, ln - 1 do t[j] = rf32(b, p) p += 4 end else t.empty = true end t.n = ln elseif k == 3 then local c = r32(b, p) p += 4 for _ = 1, c do local a = val() local v = val() if a ~= nil then t:set(a, v) end end elseif k == 4 then local c = r32(b, p) p += 4 for _ = 1, c do t:add(val()) end elseif k == 5 then pairs_(fc[i]) elseif k == 6 then pairs_(t) local c = r32(b, p) p += 4 if c > 0 then local q = table.create(c) for j = 1, c do q[j] = s[r32(b, p) + 1] p += 4 end rt.order[t] = q end else pairs_(t) if fc[i] then setmetatable(t, fc[i]) end end end
	local c = r32(b, p) p += 4 for _ = 1, c do local C = G[s[r32(b, p) + 1]] or {} p += 4 pairs_(C) end
	c = r32(b, p) p += 4 for _ = 1, c do local k = string.gsub(s[r32(b, p) + 1], "%$", "_S") p += 4 local v = val() if G[k] == nil then G[k] = v end end
	local ls = {} c = r32(b, p) p += 4 for i = 1, c do local t = val() local k = s[r32(b, p) + 1] p += 4 ls[i] = { t, k, val() } end return ls, n
end
-- the few pieces written by hand because they lean on how many values were passed
function rt.patch()
	local O = G.Object3D
	function O.add(o, ...) for i = 1, select("#", ...) do local c = (select(i, ...)) if c then if c.parent then c.parent:remove(c) end c.parent = o o.children:push(c) end end return o end
	function O.remove(o, ...) for i = 1, select("#", ...) do local c = (select(i, ...)) local k = o.children:indexOf(c) if k >= 0 then c.parent = nil o.children:splice(k, 1) end end return o end
end
return rt
