local L0_128824, L5_128829 = require, "utils.common"
L0_128824 = L0_128824(L5_128829)
L5_128829 = require
local L5_128829, L2_128826 = L5_128829("model.commands.base"), "model.commands.base"
L2_128826 = require
L2_128826 = L2_128826("model.defs")
local L3_128827 = L0_128824.class, L5_128829
local L3_128827, L4_128828 = L3_128827(L5_128829), L5_128829

function L4_128828(A0_128830, A1_128831)
  local L3_128832 = L3_128827.baseclass._init, A0_128830, "choice_legend_hero_set"
  local L4_128833 = A0_128830, "choice_legend_hero_set", A1_128831
  L3_128832(L4_128833, "choice_legend_hero_set", A1_128831)
  local L5_128834 = "choice_legend_hero_set"
end

L3_128827._init = L4_128828
L4_128828 = {}
L4_128828.donate_id = {type = "number"}
L4_128828.stone_id = {type = "number"}
L3_128827.arguments_def = L4_128828

function L4_128828(A0_128835, A1_128836)
  local L2_128837, L3_128838, L4_128839
  L2_128837 = A0_128835.args
  L2_128837 = L2_128837.donate_id
  L3_128838 = A0_128835.args
  L3_128838 = L3_128838.stone_id
  L4_128839 = L2_128826.donate
  L4_128839 = L4_128839.by_id
  L4_128839 = L4_128839[L2_128837]
  if not L4_128839 then
    local L5_128840 = A0_128835.throw, "donate def not exist"
    L5_128840("donate def not exist")
  end
  L5_128840 = L2_128826.items
  L5_128840 = L5_128840.by_id
  L5_128840 = L5_128840[L3_128838]
  if not L5_128840 then
    local L6_128841 = A0_128835.throw, "stone def not exist"
    L6_128841("stone def not exist")
  end
  L6_128841 = A1_128836.ds
  L6_128841 = L6_128841.actions
  L6_128841 = L6_128841.choice_legend_hero
  local L7_128842 = L6_128841.get_reward_data, L6_128841, A1_128836.exec_time
  L7_128842 = L7_128842(L6_128841, A1_128836.exec_time)
  if not L0_128824.is_element_in_table(L7_128842.heroes, L3_128838) then
    A0_128835.throw("stone not in sale")
  end
  local L8_128843 = L6_128841.get_info, L6_128841, A1_128836.exec_time
  L8_128843 = L8_128843(L6_128841, A1_128836.exec_time)
  if not L8_128843.active then
    A0_128835.throw("action not active")
  end
  local L9_128844, L10_128845 = L6_128841.set_stone, L6_128841, L3_128838
  L9_128844(L10_128845, L3_128838)
  local L11_128846 = L3_128838
end

L3_128827.execute_impl = L4_128828
return L3_128827
