local L0_299088 = require, "utils.common"
local L0_299088, L1_299089 = L0_299088("utils.common"), "utils.common"
L1_299089 = require
local L1_299089, L2_299090 = L1_299089("client.context"), "client.context"
L2_299090 = require
local L2_299090, L3_299091 = L2_299090("model.commands"), "model.commands"
L3_299091 = require
local L3_299091, L4_299092 = L3_299091("model.defs"), "model.defs"
L4_299092 = require
L4_299092 = L4_299092("window.trophy_road_base")
local L5_299093 = L0_299088.class, L4_299092
local L5_299093, L6_299094 = L5_299093(L4_299092), L4_299092

function L6_299094(A0_299095, A1_299096, A2_299097)
  A0_299095.text_pref = "eq_arena"
  A0_299095._mechanics = "eq_arena_road"
  A0_299095._popup_mechanics = "eq_arena"
  local L3_299098 = L5_299093.baseclass._init, A0_299095
  local L4_299099 = A0_299095, A1_299096
  local L5_299100 = A1_299096, A2_299097
  L3_299098(L4_299099, L5_299100, A2_299097)
  local L6_299101 = A2_299097
  A0_299095.item_size = 40
  A0_299095.is_mini = nil
  A0_299095.is_small = true
end

L5_299093._init = L6_299094

function L6_299094(A0_299102, A1_299103)
  local L2_299104 = L2_299090.event_take_trophy_reward, {
    reward_id = A1_299103.item_id
  }
  local L4_299106 = {
    reward_id = A1_299103.item_id
  }
  L4_299106.road = "equality_arena_road"
  return L2_299104(L4_299106)
end

L5_299093.create_take_reward_command = L6_299094

function L6_299094(A0_299107)
  local L1_299108
  L1_299108 = A0_299107.root
  L1_299108:findWidget("reward").image = A0_299107:get_pass_image()
  local L2_299109 = L1_299108.findWidget, L1_299108, "trophy_bg"
  L2_299109 = L2_299109(L1_299108, "trophy_bg")
  local L3_299110, L4_299111 = application.resources.GetDelayedImage, application.resources, "gamedata/art/eq_arena/trophy_bg.nxi"
  local L3_299110, L5_299112 = L3_299110(L4_299111, "gamedata/art/eq_arena/trophy_bg.nxi"), "gamedata/art/eq_arena/trophy_bg.nxi"
  L2_299109.image = L3_299110
end

L5_299093.load_bg = L6_299094

function L6_299094(A0_299113)
  local L2_299114 = application.resources.GetDelayedImage, application.resources, "gamedata/art/eq_arena/icon_pass.nxi"
  do return L2_299114(application.resources, "gamedata/art/eq_arena/icon_pass.nxi") end
  local L3_299115 = application.resources
end

L5_299093.get_pass_image = L6_299094

function L6_299094(A0_299116)
  local L2_299117 = application.resources.GetDelayedImage, application.resources, "gamedata/art/eq_arena/icon_pass_mini.nxi"
  do return L2_299117(application.resources, "gamedata/art/eq_arena/icon_pass_mini.nxi") end
  local L3_299118 = application.resources
end

L5_299093.get_pass_badge_image = L6_299094

function L6_299094(A0_299119)
  local L1_299120
  L1_299120 = L3_299091.eq_arena_settings
  L1_299120 = L1_299120.pass_donate_id
  return L1_299120
end

L5_299093.get_common_pass = L6_299094

function L6_299094(A0_299121)
  local L1_299122
  L1_299122 = L1_299089.instance
  L1_299122 = L1_299122.model
  L1_299122 = L1_299122.equality_arena_road
  return L1_299122
end

L5_299093.get_trophy_road_model = L6_299094

function L6_299094(A0_299123)
  local L1_299124
  L1_299124 = L1_299089.instance
  L1_299124 = L1_299124.model
  L1_299124 = L1_299124.equality_arena
  return L1_299124
end

L5_299093.get_model = L6_299094

function L6_299094(A0_299125)
  local L1_299126 = L1_299089.instance:server_time()
  local L2_299127 = L1_299089.instance.model.titans_arena.endless_bank_ready, L1_299089.instance.model.titans_arena, L1_299126
  L2_299127 = L2_299127(L1_299089.instance.model.titans_arena, L1_299126)
  local L3_299128, L4_299129 = A0_299125:get_trophy_road_model().has_avail_trophy_reward, A0_299125:get_trophy_road_model(), L1_299126
  local L3_299128, L5_299130 = L3_299128(L4_299129, L1_299126), L1_299126
  L3_299128 = L3_299128 or L2_299127
  return L3_299128
end

L5_299093.need_notification = L6_299094
return L5_299093
