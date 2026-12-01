local L0_117796 = require, "model.defs"
local L0_117796, L1_117797 = L0_117796("model.defs"), "model.defs"
L1_117797 = require
local L1_117797, L2_117798 = L1_117797("model.actions.simple"), "model.actions.simple"
L2_117798 = require
L2_117798 = L2_117798("utils.common")
local L3_117799 = L2_117798.class, L1_117797
local L3_117799, L4_117800 = L3_117799(L1_117797), L1_117797
L3_117799.name = "type_s"

function L4_117800()
  local L0_117801, L1_117802
  L0_117801 = L0_117796.settings
  L0_117801 = L0_117801.day_reset
  L0_117801 = L0_117801 or 0
  return L0_117801
end

L3_117799.day_reset_time = L4_117800

function L4_117800(A0_117803, A1_117804)
  local L2_117805, L3_117806 = A0_117803:get_def(), A0_117803
  L3_117806 = L0_117796.sales
  L3_117806 = L3_117806.by_id
  L3_117806 = L3_117806[L2_117805.sale_id]
  local L4_117807, L5_117808 = A0_117803.is_active, A0_117803, A1_117804
  local L4_117807, L6_117809 = L4_117807(L5_117808, A1_117804), A1_117804
  if L4_117807 then
    L4_117807 = {}
    L5_117808 = L2_117805.name
    L4_117807.name = L5_117808
    L4_117807.def = L2_117805
    L4_117807.sale_def = L3_117806
    L4_117807.mul = 1
    L4_117807.active = true
    L5_117808 = A0_117803.started_at
    L4_117807.start_at = L5_117808
    L5_117808 = A0_117803.started_at
    L6_117809 = L2_117805.length
    L5_117808 = L5_117808 + L6_117809
    L4_117807.end_at = L5_117808
    return L4_117807
  end
  L4_117807 = {}
  L5_117808 = L2_117805.name
  L4_117807.name = L5_117808
  L4_117807.def = L2_117805
  L4_117807.sale_def = L3_117806
  L4_117807.mul = 1
  L4_117807.active = false
  return L4_117807
end

L3_117799.get_info = L4_117800

function L4_117800(A0_117810, A1_117811)
  local L2_117812, L3_117813, L4_117814
  L2_117812 = L0_117796.actions
  L2_117812 = L2_117812.by_name
  L2_117812 = L2_117812.newbie_offer
  L3_117813 = A0_117810.started_at
  L3_117813 = 0 < L3_117813
  return L3_117813
end

L3_117799.is_active = L4_117800

function L4_117800(A0_117815, A1_117816)
  local L2_117817, L3_117818
  L2_117817 = A0_117815.started_at
  if L2_117817 then
    L2_117817 = A0_117815.started_at
    if 0 < L2_117817 then
      L2_117817 = false
      return L2_117817
    end
  end
  L2_117817 = A0_117815.root
  L2_117817 = L2_117817.user
  L2_117817 = L2_117817.team
  L2_117817 = L2_117817.level
  L3_117818 = L0_117796.settings
  L3_117818 = L3_117818.type_s_max_level
  if L2_117817 > L3_117818 then
    L2_117817 = false
    return L2_117817
  end
  L2_117817 = A0_117815.root
  L2_117817 = L2_117817.user
  L2_117817 = L2_117817.team
  L2_117817 = L2_117817.level
  L3_117818 = L0_117796.actions
  L3_117818 = L3_117818.by_name
  L3_117818 = L3_117818.type_s
  L3_117818 = L3_117818.level
  if L2_117817 < L3_117818 then
    L2_117817 = false
    return L2_117817
  end
  L2_117817 = A0_117815.root
  L2_117817 = L2_117817.user
  L2_117817 = L2_117817.tutorial
  L2_117817 = L2_117817.intro
  if L2_117817 < 100 then
    L2_117817 = false
    return L2_117817
  end
  L2_117817 = true
  return L2_117817
end

L3_117799.need_start = L4_117800

function L4_117800(A0_117819, A1_117820)
  A0_117819.started_at = A1_117820
end

L3_117799.start = L4_117800

function L4_117800(A0_117821, A1_117822)
  return false
end

L3_117799.was_used_recently = L4_117800
return L3_117799
