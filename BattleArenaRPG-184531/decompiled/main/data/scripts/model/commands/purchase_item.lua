local L0_133859, L6_133865 = require, "model.shop"
L0_133859 = L0_133859(L6_133865)
L6_133865 = require
local L6_133865, L2_133861 = L6_133865("model.constants"), "model.constants"
L2_133861 = require
local L2_133861, L3_133862 = L2_133861("utils.common"), "utils.common"
L3_133862 = require
L3_133862 = L3_133862("model.commands.base")
local L4_133863 = L2_133861.class, L3_133862
local L4_133863, L5_133864 = L4_133863(L3_133862), L3_133862
L5_133864 = {}
L5_133864.category = {type = "string"}
L5_133864.shop_id = {type = "number", optional = true}
L5_133864.item_id = {type = "number"}
L5_133864.buy_all = {type = "boolean", optional = true}
L4_133863.arguments_def = L5_133864

function L5_133864(A0_133866, A1_133867)
  local L3_133868 = L4_133863.baseclass._init, A0_133866, "purchase_item"
  local L4_133869 = A0_133866, "purchase_item", A1_133867
  L3_133868(L4_133869, "purchase_item", A1_133867)
  local L5_133870 = "purchase_item"
end

L4_133863._init = L5_133864

function L5_133864(A0_133871, A1_133872)
  local L2_133873, L3_133874, L4_133875
  L2_133873 = A0_133871.args
  local L2_133873, L5_133876 = L2_133873.category, nil
  L3_133874 = A0_133871.args
  L3_133874 = L3_133874.shop_id
  L4_133875 = A0_133871.args
  L4_133875 = L4_133875.item_id
  L5_133876 = L0_133859.get_shop
  L5_133876 = L5_133876(A1_133872, {
    id = L3_133874,
    name = "shop_" .. L2_133873
  })
  if not L5_133876:is_unlocked() then
    A0_133871.throw("try use locked shop")
  end
  if not L5_133876:is_summoned(A1_133872.exec_time) then
    local L6_133877 = A0_133871.throw, "try use unsommoned shop"
    L6_133877("try use unsommoned shop")
  end
  L6_133877 = L5_133876[L4_133875]
  if L6_133877:get_remaining_buy_count() <= 0 then
    A0_133871.throw("given item id was not found in market or was already purchased")
  end
  local L7_133878 = L5_133876.get_cell_item, L5_133876, L4_133875
  L7_133878 = L7_133878(L5_133876, L4_133875)
  L7_133878:buy(A0_133871, A1_133872)
  if L7_133878:get_type() ~= L1_133860.shop_slot_type.chest then
    local L8_133879, L9_133880 = A0_133871.emmit_quest_event, A0_133871, "event_"
    local L12_133883 = "event_" .. L2_133873 .. "_purchase"
    L8_133879(L9_133880, L12_133883, {})
    local L11_133882 = {}
  end
end

L4_133863.execute_impl = L5_133864
return L4_133863
