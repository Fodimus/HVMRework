local L0_309136, L1_309137, L2_309138
L0_309136 = "http://support-portal.test.default.rbwtech.net:8080"
L1_309137 = {}

function L2_309138(A0_309139, A1_309140)
  local L2_309141, L6_309145, L7_309146 = require, "loader.url", nil
  L2_309141 = L2_309141(L6_309145)
  L6_309145 = require
  L7_309146 = "loader.version"
  L6_309145 = L6_309145(L7_309146)
  L7_309146 = require
  local L7_309146, L5_309144 = L7_309146("loader.localization"), "loader.localization"
  L5_309144 = application
  L5_309144 = L5_309144.app
  L5_309144 = L5_309144.OpenSupportPortal
  local L13_309152 = L5_309144
  local L10_309149 = setmetatable
  L10_309149 = L10_309149({
    server = L0_309136,
    start_url = L0_309136 .. "?" .. L2_309141.buildQuery({
      uid = A1_309140.user_id,
      lang = L7_309146.language
    }),
    request_data = {},
    uid = A1_309140.user_id,
    name = A1_309140:get_user_name(),
    level = A1_309140.model.user.team.level,
    content_version = L6_309145.static(),
    language = L7_309146.language
  }, {__index = L1_309137})
  L5_309144 = L5_309144(L13_309152, L10_309149, L10_309149({
    server = L0_309136,
    start_url = L0_309136 .. "?" .. L2_309141.buildQuery({
      uid = A1_309140.user_id,
      lang = L7_309146.language
    }),
    request_data = {},
    uid = A1_309140.user_id,
    name = A1_309140:get_user_name(),
    level = A1_309140.model.user.team.level,
    content_version = L6_309145.static(),
    language = L7_309146.language
  }, {__index = L1_309137}))
  return L5_309144
end

L1_309137.open = L2_309138

function L2_309138(A0_309153, A1_309154)
  local L2_309155 = log.debug, "[support]"
  L2_309155("[support]", "handle_url", A1_309154)
  L2_309155 = require
  L2_309155 = L2_309155("loader.url")
  local L3_309156 = L2_309155.parse, A1_309154
  L3_309156 = L3_309156(A1_309154)
  if L3_309156.path == "/app_close" then
    if A0_309153.ui then
      A0_309153.ui:close()
    end
    return true
  elseif L3_309156.path == "/app_create_ticket" then
    if A0_309153.ui then
      log.debug("[support]", "create_ticket", L3_309156.fragment)
      local L7_309160 = log.debug
      L7_309160 = A0_309153.ui
      L7_309160 = L7_309160.create_ticket
      local L5_309158 = L7_309160, L3_309156.fragment
      L7_309160(L5_309158, L3_309156.fragment)
      local L6_309159 = L3_309156.fragment
    end
    L7_309160 = true
    return L7_309160
  end
  L7_309160 = false
  return L7_309160
end

L1_309137.handle_url = L2_309138

function L2_309138(A0_309161)
  if A0_309161.ui then
    local L2_309162 = A0_309161.ui.redirect, A0_309161.ui, L0_309136
    local L4_309164 = A0_309161.ui, L0_309136, "/", A0_309161.request_data
    local L5_309165 = L0_309136, "/", A0_309161.request_data.user_id, "/tickets/"
    local L5_309165, L6_309166 = L5_309165 .. "/" .. A0_309161.request_data.user_id .. "/tickets/", "/"
    L2_309162(L4_309164, L5_309165)
  end
end

L1_309137.on_create_ticket_done = L2_309138

function L2_309138(A0_309167, A1_309168)
  local L3_309169 = A0_309167.ui.load_html, A0_309167.ui, [[
<html>
<head>
</head>
<body>
<h1>error</h1>
]]
  local L5_309171 = A0_309167.ui, [[
<html>
<head>
</head>
<body>
<h1>error</h1>
]], A1_309168, [[
</body>
</html>
]]
  local L6_309172 = [[
<html>
<head>
</head>
<body>
<h1>error</h1>
]] .. A1_309168 .. [[
</body>
</html>
]]
  L3_309169(L5_309171, L6_309172)
end

L1_309137.on_error = L2_309138
return L1_309137
