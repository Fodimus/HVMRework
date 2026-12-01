local L0_305241, L5_305246 = require, "utils.common"
L0_305241 = L0_305241(L5_305246)
L5_305246 = require
local L5_305246, L2_305243 = L5_305246("model.constants"), "model.constants"
L2_305243 = require
local L2_305243, L3_305244 = L2_305243("client.utils"), "client.utils"
L3_305244 = require
local L3_305244, L4_305245 = L3_305244("client.context"), "client.context"
L4_305245 = L0_305241.class
local L6_305247 = require("window.vip.vip_cell_subscribe")
L4_305245 = L4_305245(L6_305247, require("window.vip.vip_cell_subscribe"))

function L6_305247(A0_305248, A1_305249, A2_305250, A3_305251)
  local L5_305252 = L4_305245.baseclass._init, A0_305248, A1_305249
  local L6_305253 = A0_305248, A1_305249, A2_305250
  L5_305252(L6_305253, A1_305249, A2_305250)
  local L7_305254 = A1_305249
  A0_305248.days_left = A3_305251
  A0_305248.layout = "ui/vip_shop/subscribe_item_cell.layout"
end

L4_305245._init = L6_305247

function L6_305247(A0_305255)
  local L1_305256
  L1_305256 = L1_305242.donate_type
  L1_305256 = L1_305256.subscribe
  return L1_305256
end

L4_305245.get_grouping_type = L6_305247

function L6_305247(A0_305257, A1_305258, A2_305259)
  local L3_305260
  L3_305260 = A1_305258.model
  L3_305260 = L3_305260.donate
  L3_305260 = L3_305260[A0_305257.def.id]
  A0_305257.state, A0_305257.days_left = L3_305260:state(A2_305259)
  A0_305257.gems_all, A0_305257.day_gems, A0_305257.total_days = L3_305260:quantum_by_categories(A2_305259)
  A0_305257.gems_all = A0_305257.gems_all + A0_305257.day_gems * A0_305257.total_days
  A0_305257:update_localized_price()
  local L4_305261 = A1_305258.model.quests_daily.get_active_donation_quest, A1_305258.model.quests_daily, A0_305257.def
  L4_305261 = L4_305261(A1_305258.model.quests_daily, A0_305257.def.id)
  if L4_305261 and L4_305261.state == L1_305242.quest_state.complete then
    A0_305257.has_reward = L4_305261.id
  else
    local L5_305262, L6_305263 = A1_305258.quests_processor.get_day_start, A1_305258.quests_processor, A2_305259
    local L5_305262, L7_305264 = L5_305262(L6_305263, A2_305259), A2_305259
    A0_305257.day_start_at = L5_305262
    A0_305257.has_reward = nil
  end
end

L4_305245.update_data = L6_305247

function L6_305247(A0_305265)
  local L1_305266
  L1_305266 = TRSTR
  L1_305266 = L1_305266.icon_legend_stone
  return L1_305266
end

L4_305245.get_resource_icon = L6_305247

function L6_305247(A0_305267)
  do return L2_305243.get_vip_shop_legend_subscribe_descr(A0_305267.def.id) end
  local L2_305268 = L2_305243.get_vip_shop_legend_subscribe_descr
end

L4_305245.get_description_text = L6_305247
return L4_305245
