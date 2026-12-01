local L0_139793, L4_139797 = require, "utils.common"
L0_139793 = L0_139793(L4_139797)
L4_139797 = require
L4_139797 = L4_139797("model.commands.base")
local L2_139795 = L0_139793.class, L4_139797
local L2_139795, L3_139796 = L2_139795(L4_139797), L4_139797

function L3_139796(A0_139798, A1_139799)
  local L3_139800 = L2_139795.baseclass._init, A0_139798, "twiste_choose_fortune_roll"
  local L4_139801 = A0_139798, "twiste_choose_fortune_roll", A1_139799
  L3_139800(L4_139801, "twiste_choose_fortune_roll", A1_139799)
  local L5_139802 = "twiste_choose_fortune_roll"
end

L2_139795._init = L3_139796
L3_139796 = {}
L3_139796.multy = {type = "boolean"}
L2_139795.arguments_def = L3_139796

function L3_139796(A0_139803, A1_139804)
  local L2_139805, L3_139806
  L2_139805 = A0_139803.args
  L2_139805 = L2_139805.multy
  A0_139803.is_multy = L2_139805
  L3_139806 = A1_139804.ds
  L3_139806 = L3_139806.actions
  L3_139806 = L3_139806.twiste_choose
  if not L3_139806:is_active(A1_139804.exec_time) then
    local L4_139807 = A0_139803.throw, "action not active"
    L4_139807("action not active")
  end
  L4_139807 = A1_139804.ds
  L4_139807 = L4_139807.twiste_choose
  local L5_139808 = L4_139807.get_spin_price, L4_139807, L2_139805
  L5_139808 = L5_139808(L4_139807, L2_139805)
  local L6_139809 = L4_139807.get_tickets, L4_139807, A1_139804.exec_time
  L6_139809 = L6_139809(L4_139807, A1_139804.exec_time)
  if L5_139808 > L6_139809 then
    A0_139803.throw("not enough tickets")
  end
  local L7_139810, L8_139811 = L4_139807.collect_fortune_roll, L4_139807, A1_139804
  local L9_139812 = A1_139804, L5_139808
  local L10_139813 = L5_139808, A0_139803
  L7_139810(L8_139811, L9_139812, L10_139813, A0_139803)
  local L11_139814 = A0_139803
  A0_139803.currency_price = L5_139808
  L7_139810 = {}
  L7_139810.twiste_tickets = true
  A0_139803.dnt_show_spent = L7_139810
end

L2_139795.execute_impl = L3_139796
return L2_139795
