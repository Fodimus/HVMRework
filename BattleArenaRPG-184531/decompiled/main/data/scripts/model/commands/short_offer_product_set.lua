local L0_136768, L5_136773 = require, "utils.common"
L0_136768 = L0_136768(L5_136773)
L5_136773 = require
local L5_136773, L2_136770 = L5_136773("model.commands.base"), "model.commands.base"
L2_136770 = require
L2_136770 = L2_136770("model.defs")
local L3_136771 = L0_136768.class, L5_136773
local L3_136771, L4_136772 = L3_136771(L5_136773), L5_136773

function L4_136772(A0_136774, A1_136775)
  local L3_136776 = L3_136771.baseclass._init, A0_136774, "short_offer_product_set"
  local L4_136777 = A0_136774, "short_offer_product_set", A1_136775
  L3_136776(L4_136777, "short_offer_product_set", A1_136775)
  local L5_136778 = "short_offer_product_set"
end

L3_136771._init = L4_136772
L4_136772 = {}
L4_136772.donate_id = {type = "number"}
L4_136772.offer_id = {type = "number"}
L3_136771.arguments_def = L4_136772

function L4_136772(A0_136779, A1_136780)
  local L2_136781, L3_136782, L4_136783
  L2_136781 = A0_136779.args
  L2_136781 = L2_136781.donate_id
  L3_136782 = A0_136779.args
  L3_136782 = L3_136782.offer_id
  L4_136783 = L2_136770.donate
  L4_136783 = L4_136783.by_id
  L4_136783 = L4_136783[L2_136781]
  if not L4_136783 then
    local L5_136784 = A0_136779.throw, "donate def not exist"
    L5_136784("donate def not exist")
  end
  L5_136784 = L2_136770.short_offers
  L5_136784 = L5_136784.by_id
  L5_136784 = L5_136784[L3_136782]
  if not L5_136784 then
    A0_136779.throw("offer def not exist")
  end
  local L6_136785 = A1_136780.ds.short_offers.get, A1_136780.ds.short_offers, L5_136784.offer_name
  L6_136785 = L6_136785(A1_136780.ds.short_offers, L5_136784.offer_name)
  if not L6_136785:is_active(A1_136780.exec_time) then
    A0_136779.throw("offer not active")
  end
  local L7_136786, L8_136787 = A1_136780.data_storage.set, A1_136780.data_storage, "short_offers"
  local L9_136788 = "short_offers", "offer_products"
  local L10_136789 = "offer_products", L2_136781
  local L11_136790 = L2_136781, L3_136782
  L7_136786(L8_136787, L9_136788, L10_136789, L11_136790, L3_136782)
  local L12_136791 = L3_136782
end

L3_136771.execute_impl = L4_136772
return L3_136771
