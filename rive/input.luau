--!nocheck
--!nolint
-- Keyboard, mouse, touch and gamepad: turned into the events the game listens for.
local rt = require("rt") local page = require("page") local ui = require("ui") local W, A = rt.W, rt.A
local M = {}
local CODE = { [32] = "Space", [39] = "Quote", [44] = "Comma", [45] = "Minus", [46] = "Period", [47] = "Slash", [59] = "Semicolon", [61] = "Equal", [91] = "BracketLeft", [92] = "Backslash", [93] = "BracketRight", [96] = "Backquote", [256] = "Escape", [257] = "Enter", [258] = "Tab", [259] = "Backspace", [261] = "Delete", [262] = "ArrowRight", [263] = "ArrowLeft", [264] = "ArrowDown", [265] = "ArrowUp", [320] = "Numpad0", [335] = "Enter", [340] = "ShiftLeft", [341] = "ControlLeft", [342] = "AltLeft", [343] = "MetaLeft", [344] = "ShiftRight", [345] = "ControlRight", [346] = "AltRight" }
for i = 48, 57 do CODE[i] = "Digit" .. string.char(i) end for i = 65, 90 do CODE[i] = "Key" .. string.char(i) end for i = 321, 329 do CODE[i] = "Numpad" .. (i - 320) end
function M.key(e) local c = CODE[e.key] if not c then return false end page.fire(W.window, e.phase == "up" and "keyup" or "keydown", { code = c, key = c, ["repeat"] = e.phase == "repeat", repeat_ = e.phase == "repeat", ctrlKey = e.control, shiftKey = e.shift, altKey = e.alt, metaKey = e.meta }) return true end
local down, over = {}, nil
local function ev(e) return { clientX = e.position.x, clientY = e.position.y, pointerId = e.id, pointerType = "mouse", button = 0, buttons = 1 } end
function M.down(e) local t = ui.at(e.position.x, e.position.y) down[e.id] = t page.fire(t, "pointerdown", ev(e)) end
function M.move(e) local x, y = e.position.x, e.position.y local t = down[e.id] or ui.at(x, y) if t ~= over then over = t page.fire(t, "pointerover", ev(e)) end page.fire(t, "pointermove", ev(e)) end
function M.up(e) local t = down[e.id] down[e.id] = nil if not t then return end page.fire(t, "pointerup", ev(e)) if ui.at(e.position.x, e.position.y) == t then page.fire(t, "click", ev(e)) end end
function M.exit(e) if down[e.id] then local t = down[e.id] down[e.id] = nil page.fire(t, "pointercancel", ev(e)) end end
local pads = A({}, 0) W.navigator = W.navigator or {} rawset(W.navigator, "getGamepads", function() return pads end)
local function pad(e) local b, a = A({}, 0), A({}, 0) local s = { e.south, e.east, e.west, e.north, e.leftShoulder, e.rightShoulder, e.leftTriggerPressed, e.rightTriggerPressed, e.back, e.start, e.leftStickButton, e.rightStickButton, e.dpadUp, e.dpadDown, e.dpadLeft, e.dpadRight } for i = 1, 16 do b:push({ pressed = s[i] == true, value = s[i] and 1 or 0 }) end for _, v in { e.leftStick.x, e.leftStick.y, e.rightStick.x, e.rightStick.y } do a:push(v) end return { buttons = b, axes = a, connected = true, index = 0, mapping = "standard" } end
function M.pad(e) if pads.n == 0 then pads:push(pad(e)) else pads[0] = pad(e) end end function M.unpad() pads = A({}, 0) end
return M
