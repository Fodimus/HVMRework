local L0_243125 = require, "utils.common"
local L0_243125, L1_243126 = L0_243125("utils.common"), "utils.common"
L1_243126 = require
local L1_243126, L2_243127 = L1_243126("client.context"), "client.context"
L2_243127 = require
local L2_243127, L3_243128 = L2_243127("model.commands"), "model.commands"
L3_243128 = require
local L3_243128, L4_243129 = L3_243128("model.defs"), "model.defs"
L4_243129 = require
L4_243129 = L4_243129("window.trophy_road_base")
local L5_243130 = L0_243125.class, L4_243129
local L5_243130, L6_243131 = L5_243130(L4_243129), L4_243129

function L6_243131(A0_243132, A1_243133, A2_243134)
  A0_243132.road_container = "trophy_road_panel"
  A0_243132.text_pref = "eq_arena"
  A0_243132._mechanics = "eq_arena_road"
  A0_243132._popup_mechanics = "eq_arena"
  local L3_243135 = L5_243130.baseclass._init, A0_243132
  local L4_243136 = A0_243132, A1_243133
  local L5_243137 = A1_243133, A2_243134
  L3_243135(L4_243136, L5_243137, A2_243134)
  local L6_243138 = A2_243134
end

L5_243130._init = L6_243131

function L6_243131(A0_243139, A1_243140)
  local L2_243141 = L2_243127.event_take_trophy_reward, {
    reward_id = A1_243140.item_id
  }
  local L4_243143 = {
    reward_id = A1_243140.item_id
  }
  L4_243143.road = "equality_arena_road"
  return L2_243141(L4_243143)
end

L5_243130.create_take_reward_command = L6_243131

function L6_243131(A0_243144)
  local L1_243145
  L1_243145 = A0_243144.root
  local L2_243146 = L1_243145.findWidget, L1_243145, "reward"
  L2_243146 = L2_243146(L1_243145, "reward")
  local L3_243147, L4_243148 = A0_243144:get_pass_image(), A0_243144
  L2_243146.image = L3_243147
end

L5_243130.load_bg = L6_243131

function L6_243131(A0_243149)
  local L2_243150 = application.resources.GetDelayedImage, application.resources, "gamedata/art/eq_arena/icon_pass.nxi"
  do return L2_243150(application.resources, "gamedata/art/eq_arena/icon_pass.nxi") end
  local L3_243151 = application.resources
end

L5_243130.get_pass_image = L6_243131

function L6_243131(A0_243152)
  local L2_243153 = application.resources.GetDelayedImage, application.resources, "gamedata/art/eq_arena/icon_pass_mini.nxi"
  do return L2_243153(application.resources, "gamedata/art/eq_arena/icon_pass_mini.nxi") end
  local L3_243154 = application.resources
end

L5_243130.get_pass_badge_image = L6_243131

function L6_243131(A0_243155)
  local L1_243156
  L1_243156 = L3_243128.eq_arena_settings
  L1_243156 = L1_243156.pass_donate_id
  return L1_243156
end

L5_243130.get_common_pass = L6_243131

function L6_243131(A0_243157)
  local L1_243158
  L1_243158 = L1_243126.instance
  L1_243158 = L1_243158.model
  L1_243158 = L1_243158.equality_arena_road
  return L1_243158
end

L5_243130.get_trophy_road_model = L6_243131

function L6_243131(A0_243159)
  local L1_243160
  L1_243160 = L1_243126.instance
  L1_243160 = L1_243160.model
  L1_243160 = L1_243160.equality_arena
  return L1_243160
end

L5_243130.get_model = L6_243131

function L6_243131(A0_243161)
  local L1_243162, L4_243165, L5_243166 = A0_243161:get_trophy_road_model(), A0_243161, nil
  L5_243166 = L1_243162
  L4_243165 = L1_243162.get_trophy_rewards
  L4_243165 = L4_243165(L5_243166)
  if L4_243165 then
    L5_243166 = L4_243165.by_id_sorted
    L5_243166 = #L5_243166
    if L5_243166 then
      goto lbl_12
    end
  end
  L5_243166 = 1.5
  ::lbl_12::
  A0_243161.item_size = 35
  local L6_243167 = L5_243166 - 1.5, A0_243161.root.width, A0_243161.root.findWidget, A0_243161.root, "pass_bnt"
  local L7_243168 = A0_243161.root.width, A0_243161.root:findWidget("pass_bnt"), A0_243161.root.findWidget, A0_243161.root, "trophy_rewards"
  local L8_243169 = A0_243161.root:findWidget("pass_bnt"), A0_243161.root:findWidget("trophy_rewards"), A0_243161.root.findWidget, A0_243161.root, "progress"
  A0_243161.root:findWidget("progress").size = MyGUI.IntSize(L7_243168 - L8_243169.width - 4 - 4 - 17, A0_243161.root:findWidget("progress").height)
  local L11_243172 = A0_243161.root:findWidget("trophy_rewards"), A0_243161.root:findWidget("progress"), MyGUI.IntSize(L7_243168 - L8_243169.width - 4 - 4, A0_243161.root:findWidget("trophy_rewards").height)
  L11_243172.size = MyGUI.IntSize(L7_243168 - L8_243169.width - 4 - 4, A0_243161.root:findWidget("trophy_rewards").height)
  A0_243161.reward_size = nil
  if A0_243161.root:findWidget("progress").width < A0_243161.item_size * L6_243167 then
    local L10_243171 = A0_243161.root:findWidget("progress"), math.ceil(A0_243161.root:findWidget("progress").width / L6_243167)
    if math.ceil(A0_243161.root:findWidget("progress").width / L6_243167) >= 29 and 35 > math.ceil(A0_243161.root:findWidget("progress").width / L6_243167) then
      A0_243161.reward_size = "is_mini_30"
    elseif 29 > 30 then
      A0_243161.reward_size = "is_mini_24"
    end
    A0_243161.item_size = 24
  end
end

L5_243130.resize = L6_243131

function L6_243131(A0_243173, A1_243174, A2_243175, A3_243176)
  local L4_243177 = math.floor, #A2_243175
  do return L4_243177(A1_243174 / (#A2_243175 + A3_243176)) end
  local L5_243178 = A1_243174 / (#A2_243175 + A3_243176)
end

L5_243130.get_rewards_step = L6_243131

function L6_243131(A0_243179)
  local L1_243180
  L1_243180 = A0_243179.root
  L1_243180.visible = false
end

L5_243130.do_no_rewards = L6_243131

function L6_243131(A0_243181, A1_243182)
  if A0_243181.reward_size then
    A1_243182[A0_243181.reward_size] = true
  else
    local L2_243183 = L5_243130.baseclass.apply_config_size, A0_243181
    local L3_243184 = A0_243181, A1_243182
    L2_243183(L3_243184, A1_243182)
    local L4_243185 = A1_243182
  end
end

L5_243130.apply_config_size = L6_243131

function L6_243131(A0_243186, A1_243187, A2_243188, A3_243189)
  local L4_243190 = math.floor, #A2_243188
  do return L4_243190(A1_243187 / (#A2_243188 + 1)) end
  local L5_243191 = A1_243187 / (#A2_243188 + 1)
end

L5_243130.get_rewards_step = L6_243131
return L5_243130
