local L0_305212, L5_305217 = require, "utils.common"
L0_305212 = L0_305212(L5_305217)
L5_305217 = require
local L5_305217, L2_305214 = L5_305217("model.constants"), "model.constants"
L2_305214 = require
local L2_305214, L3_305215 = L2_305214("client.utils"), "client.utils"
L3_305215 = require
local L3_305215, L4_305216 = L3_305215("client.context"), "client.context"
L4_305216 = L0_305212.class
local L6_305218 = require("window.vip.vip_cell_subscribe")
L4_305216 = L4_305216(L6_305218, require("window.vip.vip_cell_subscribe"))

function L6_305218(A0_305219, A1_305220, A2_305221, A3_305222)
  local L5_305223 = L4_305216.baseclass._init, A0_305219, A1_305220
  local L6_305224 = A0_305219, A1_305220, A2_305221
  L5_305223(L6_305224, A1_305220, A2_305221)
  local L7_305225 = A1_305220
  A0_305219.days_left = A3_305222
  A0_305219.layout = "ui/vip_shop/subscribe_item_cell.layout"
end

L4_305216._init = L6_305218

function L6_305218(A0_305226)
  local L1_305227
  L1_305227 = L1_305213.donate_type
  L1_305227 = L1_305227.subscribe
  return L1_305227
end

L4_305216.get_grouping_type = L6_305218

function L6_305218(A0_305228, A1_305229, A2_305230)
  local L3_305231
  L3_305231 = A1_305229.model
  L3_305231 = L3_305231.donate
  L3_305231 = L3_305231[A0_305228.def.id]
  A0_305228.state, A0_305228.days_left = L3_305231:state(A2_305230)
  A0_305228.gems_all, A0_305228.day_gems, A0_305228.total_days = L3_305231:energy_by_categories(A2_305230)
  A0_305228.gems_all = A0_305228.gems_all + A0_305228.day_gems * A0_305228.total_days
  A0_305228:update_localized_price()
  local L4_305232 = A1_305229.model.quests_daily.get_active_donation_quest, A1_305229.model.quests_daily, A0_305228.def
  L4_305232 = L4_305232(A1_305229.model.quests_daily, A0_305228.def.id)
  if L4_305232 and L4_305232.state == L1_305213.quest_state.complete then
    A0_305228.has_reward = L4_305232.id
  else
    local L5_305233, L6_305234 = A1_305229.quests_processor.get_day_start, A1_305229.quests_processor, A2_305230
    local L5_305233, L7_305235 = L5_305233(L6_305234, A2_305230), A2_305230
    A0_305228.day_start_at = L5_305233
    A0_305228.has_reward = nil
  end
end

L4_305216.update_data = L6_305218

function L6_305218(A0_305236)
  local L1_305237
  L1_305237 = TRSTR
  L1_305237 = L1_305237.icon_energy
  return L1_305237
end

L4_305216.get_resource_icon = L6_305218

function L6_305218(A0_305238)
  return "energy"
end

L4_305216.get_fireworks = L6_305218

function L6_305218(A0_305239)
  do return L2_305214.get_vip_shop_energy_subscribe_descr(A0_305239.def.id) end
  local L2_305240 = L2_305214.get_vip_shop_energy_subscribe_descr
end

L4_305216.get_description_text = L6_305218
return L4_305216
