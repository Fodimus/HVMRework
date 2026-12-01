local L0_145021 = require, "utils.common"
local L0_145021, L1_145022 = L0_145021("utils.common"), "utils.common"
L1_145022 = require
local L1_145022, L2_145023 = L1_145022("model.defs"), "model.defs"
L2_145023 = require
local L2_145023, L3_145024 = L2_145023("model.depths_chaos.shop_slot_item"), "model.depths_chaos.shop_slot_item"
L3_145024 = require
L3_145024 = L3_145024("model.constants")
local L4_145025 = L0_145021.class, L2_145023
local L4_145025, L5_145026 = L4_145025(L2_145023), L2_145023

function L5_145026(A0_145027)
  local L1_145028, L2_145029 = A0_145027:get_id(), A0_145027
  L2_145029 = L1_145022.runes
  L2_145029 = L2_145029.by_id
  L2_145029 = L2_145029[L1_145028]
  return L2_145029
end

L4_145025.get_def = L5_145026

function L5_145026(A0_145030, A1_145031)
  local L2_145032 = A0_145030:get_amount_per_purchase()
  local L3_145033 = A0_145030:get_price()
  local L4_145034, L5_145035 = A0_145030:get_currency()
  local L6_145036 = A0_145030.root:get_command_exec_time()
  local L7_145037 = A0_145030:need_pass()
  if L7_145037 then
    local L8_145038 = A0_145030.root.depths_chaos.has_pass, A0_145030.root.depths_chaos, L6_145036
    L8_145038 = L8_145038(A0_145030.root.depths_chaos, L6_145036, L7_145037)
    if not L8_145038 then
    end
  end
  L8_145038 = A0_145030.root
  L8_145038 = L8_145038.user
  L8_145038["spend_" .. L5_145035](L8_145038, L3_145033, A1_145031)
  A1_145031.rewards = {}
  local L9_145039 = table.insert, A1_145031.rewards
  local L10_145040 = A1_145031.rewards, {
    type = L3_145024.reward_type.rune,
    id = A0_145030.id
  }
  local L12_145042 = {
    type = L3_145024.reward_type.rune,
    id = A0_145030.id
  }
  L12_145042.level = 1
  L12_145042.amount = L2_145032
  L9_145039(L10_145040, L12_145042)
  L9_145039 = A0_145030.buy_count
  L9_145039 = L9_145039 + 1
  A0_145030.buy_count = L9_145039
  A1_145031.currency = L4_145034
  A1_145031.spent_currency = L3_145033
end

L4_145025.buy = L5_145026
return L4_145025
