local L0_128869, L5_128874 = require, "utils.common"
L0_128869 = L0_128869(L5_128874)
L5_128874 = require
local L5_128874, L2_128871 = L5_128874("model.commands.base"), "model.commands.base"
L2_128871 = require
L2_128871 = L2_128871("model.defs")
local L3_128872 = L0_128869.class, L5_128874
local L3_128872, L4_128873 = L3_128872(L5_128874), L5_128874

function L4_128873(A0_128875, A1_128876)
  local L3_128877 = L3_128872.baseclass._init, A0_128875, "choose_side_set"
  local L4_128878 = A0_128875, "choose_side_set", A1_128876
  L3_128877(L4_128878, "choose_side_set", A1_128876)
  local L5_128879 = "choose_side_set"
end

L3_128872._init = L4_128873
L4_128873 = {}
L4_128873.donate_id = {type = "number"}
L4_128873.soul_stone_id = {type = "number"}
L3_128872.arguments_def = L4_128873

function L4_128873(A0_128880, A1_128881)
  local L2_128882, L3_128883, L4_128884
  L2_128882 = A0_128880.args
  L2_128882 = L2_128882.donate_id
  L3_128883 = A0_128880.args
  L3_128883 = L3_128883.soul_stone_id
  L4_128884 = L2_128871.donate
  L4_128884 = L4_128884.by_id
  L4_128884 = L4_128884[L2_128882]
  if not L4_128884 then
    local L5_128885 = A0_128880.throw, "donate def not exist"
    L5_128885("donate def not exist")
  end
  L5_128885 = A1_128881.ds
  L5_128885 = L5_128885.actions
  L5_128885 = L5_128885.choose_side
  if L3_128883 ~= L5_128885.left_hero and L3_128883 ~= L5_128885.right_hero then
    A0_128880.throw("wrong soul stone id")
  end
  local L6_128886, L7_128887 = A1_128881.data_storage.set, A1_128881.data_storage, "actions"
  local L8_128888 = "actions", "choose_side"
  local L9_128889 = "choose_side", "soul_stone_id"
  local L10_128890 = "soul_stone_id", L3_128883
  L6_128886(L7_128887, L8_128888, L9_128889, L10_128890, L3_128883)
  local L11_128891 = L3_128883
end

L3_128872.execute_impl = L4_128873
return L3_128872
