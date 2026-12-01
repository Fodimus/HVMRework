local L0_291928 = require, "utils.common"
local L0_291928, L1_291929 = L0_291928("utils.common"), "utils.common"
L1_291929 = require
local L1_291929, L2_291930 = L1_291929("window.new_skin_modal"), "window.new_skin_modal"
L2_291930 = require
local L2_291930, L3_291931 = L2_291930("model.defs"), "model.defs"
L3_291931 = require
local L3_291931, L4_291932 = L3_291931("client.utils"), "client.utils"
L4_291932 = require
L4_291932 = L4_291932("model.constants")
local L5_291933 = L0_291928.class, L1_291929
local L5_291933, L6_291934 = L5_291933(L1_291929), L1_291929
L5_291933.name = "new_titan_skin"

function L6_291934(A0_291935, A1_291936, A2_291937, A3_291938)
  local L4_291939 = L5_291933.baseclass._init, A0_291935
  L4_291939(A0_291935, A1_291936, A2_291937, A3_291938)
  local L8_291943 = A0_291935
  L4_291939 = L2_291930.titans_skins
  L4_291939 = L4_291939.by_id
  L8_291943 = A0_291935.skin_id
  L4_291939 = L4_291939[L8_291943]
  L8_291943 = L2_291930
  L8_291943 = L8_291943.get_animations_info
  local L6_291941 = L8_291943, L4_291939.skelet
  local L8_291943, L7_291942 = L8_291943(L6_291941, L4_291939.skelet), L4_291939.skelet
  L8_291943 = L8_291943.scale
  A0_291935.scale_hero = L8_291943
end

L5_291933._init = L6_291934

function L6_291934(A0_291944)
  local L1_291945
  L1_291945 = L2_291930.titans_skins
  L1_291945 = L1_291945.by_id
  L1_291945 = L1_291945[A0_291944.skin_id]
  A0_291944.root:findWidget("name").caption = L3_291931.get_unit_name(L1_291945.hero_id)
  local L2_291946 = L3_291931.skin_type_to_color
  L2_291946 = L2_291946(L1_291945.type)
  local L6_291950 = A0_291944.root:findWidget("skin_name"), L2_291946, L3_291931.get_skin_name(A0_291944.skin_id, true), " - ", L2_291946
  local L7_291951 = L2_291946, L3_291931.get_skin_name(A0_291944.skin_id, true), " - ", L2_291946, TRSTR
  local L10_291954 = L3_291931.get_skin_name(A0_291944.skin_id, true), " - ", L2_291946, TRSTR, "hero_skin.", L4_291932.skin_types._tostring[L1_291945.type], "_skin"
  local L11_291955 = " - ", L2_291946, TRSTR, "hero_skin." .. L4_291932.skin_types._tostring[L1_291945.type] .. "_skin"
  L7_291951 = L7_291951 .. L10_291954 .. L11_291955 .. L2_291946 .. TRSTR["hero_skin." .. L4_291932.skin_types._tostring[L1_291945.type] .. "_skin"]
  L6_291950.caption = L7_291951
  L6_291950 = A0_291944.root
  L7_291951 = L6_291950
  L6_291950 = L6_291950.findWidget
  L10_291954 = "type"
  L6_291950 = L6_291950(L7_291951, L10_291954)
  L6_291950.visible = false
  L6_291950 = L1_291945
  L7_291951 = L2_291946
  return L6_291950, L7_291951
end

L5_291933.fill_text_info = L6_291934

function L6_291934(A0_291956, A1_291957)
  local L2_291958
  L2_291958 = A0_291956.animation
  if L2_291958 then
    L2_291958 = A0_291956.animation
    if L2_291958 and L2_291930.units.by_id[A1_291957.hero_id] then
      local L4_291959, L5_291960 = L2_291930.units.by_id[A1_291957.hero_id], L2_291958.controller.AddAnimation, L2_291958.controller, "Idle"
      local L6_291961 = L2_291958.controller, "Idle", 0
      L5_291960(L6_291961, "Idle", 0)
      local L7_291962 = "Idle"
    end
  end
end

L5_291933.on_hero_click = L6_291934
return L5_291933
