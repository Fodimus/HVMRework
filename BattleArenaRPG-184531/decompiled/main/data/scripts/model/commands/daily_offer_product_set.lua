local L0_129799, L6_129805 = require, "utils.common"
L0_129799 = L0_129799(L6_129805)
L6_129805 = require
local L6_129805, L2_129801 = L6_129805("model.commands.base"), "model.commands.base"
L2_129801 = require
local L2_129801, L3_129802 = L2_129801("model.defs"), "model.defs"
L3_129802 = require
L3_129802 = L3_129802("model.constants")
local L4_129803 = L0_129799.class, L6_129805
local L4_129803, L5_129804 = L4_129803(L6_129805), L6_129805

function L5_129804(A0_129806, A1_129807)
  local L3_129808 = L4_129803.baseclass._init, A0_129806, "daily_offer_product_set"
  local L4_129809 = A0_129806, "daily_offer_product_set", A1_129807
  L3_129808(L4_129809, "daily_offer_product_set", A1_129807)
  local L5_129810 = "daily_offer_product_set"
end

L4_129803._init = L5_129804
L5_129804 = {}
L5_129804.pack_id = {type = "number"}
L4_129803.arguments_def = L5_129804

function L5_129804(A0_129811, A1_129812)
  local L2_129813, L3_129814
  L2_129813 = A0_129811.args
  L2_129813 = L2_129813.pack_id
  L3_129814 = L2_129801.daily_offer_items
  L3_129814 = L3_129814.by_pack_id
  L3_129814 = L3_129814[L2_129813]
  if not L3_129814 then
    local L4_129815 = A0_129811.throw, "pack def not exist"
    L4_129815("pack def not exist")
  end
  L4_129815 = L2_129801.donate
  L4_129815 = L4_129815.by_id
  L4_129815 = L4_129815[L3_129814.id]
  if not L4_129815 then
    A0_129811.throw("donate def not exist")
  end
  local L5_129816 = A1_129812.ds.offer_shop.get_for_donate, A1_129812.ds.offer_shop, L4_129815
  L5_129816 = L5_129816(A1_129812.ds.offer_shop, L4_129815)
  local L6_129817, L7_129818 = L5_129816.set_reward_pack, L5_129816, L2_129813
  L6_129817(L7_129818, L2_129813)
  local L8_129819 = L2_129813
end

L4_129803.execute_impl = L5_129804
return L4_129803
