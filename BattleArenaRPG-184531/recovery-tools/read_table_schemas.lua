-- Run with the x86 Lua 5.2 interpreter. The input chunks can access only
-- their declarative schema functions and the packaged model.attribs lists.
local root = assert(arg[1], "expected normalized/main/data")
local attr_path = root .. "/scripts/model/attribs.luac"
local attrs = assert(loadfile(attr_path, "b", {}))()

local function quoted(s)
  return '"' .. s:gsub('[%z\1-\31\\"]', function(c)
    return string.format("\\u%04x", string.byte(c))
  end) .. '"'
end

local function json(value)
  local kind = type(value)
  if kind == "string" then return quoted(value) end
  if kind == "number" then return string.format("%.17g", value) end
  if kind == "boolean" then return tostring(value) end
  assert(kind == "table", "unsupported schema value " .. kind)
  local keys, array = {}, true
  for key in pairs(value) do
    keys[#keys + 1] = key
    if type(key) ~= "number" or key < 1 or key ~= math.floor(key) then array = false end
  end
  local items = {}
  if array and #keys > 0 and #keys == #value then
    for i = 1, #keys do items[i] = json(value[i]) end
    return "[" .. table.concat(items, ",") .. "]"
  end
  table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  for i, key in ipairs(keys) do items[i] = quoted(tostring(key)) .. ":" .. json(value[key]) end
  return "{" .. table.concat(items, ",") .. "}"
end

for name in io.lines() do
  local calls = {}
  local env = {ipairs = ipairs, require = function(module)
    assert(module == "model.attribs", "unknown schema module " .. module)
    return attrs
  end}
  for _, fn in ipairs({"base", "field", "enum", "value", "parent_field"}) do
    env[fn] = function(declaration)
      calls[#calls + 1] = {kind = fn, declaration = declaration}
    end
  end
  local path = root .. "/gamedata/specs/" .. name .. ".luac"
  assert(loadfile(path, "b", env))()
  io.write(json({name = name, declarations = calls}), "\n")
end
