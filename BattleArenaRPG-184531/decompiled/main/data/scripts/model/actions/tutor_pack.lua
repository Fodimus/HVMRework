local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.simple"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "tutor_pack"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = {}
    L4_2 = L2_2.name
    L3_2.name = L4_2
    L3_2.def = L2_2
    L3_2.mul = 1
    L3_2.active = true
    L4_2 = A0_2.started_at
    L3_2.start_at = L4_2
    L4_2 = A0_2.started_at
    L5_2 = L2_2.length
    L4_2 = L4_2 + L5_2
    L3_2.end_at = L4_2
    return L3_2
  end
  L3_2 = {}
  L4_2 = A0_2.name
  L3_2.name = L4_2
  L3_2.def = L2_2
  L3_2.active = false
  return L3_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.get_action_extra_data
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.donate_id
    if L4_2 then
      goto lbl_14
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_14::
  L4_2 = L2_1.donate
  L4_2 = L4_2.by_id
  L5_2 = L3_2.donate_id
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L6_2 = L3_2.donate_id
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_last_purchased_at
  L6_2 = L6_2(L7_2)
  if 0 < L6_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = A0_2.started_at
  if 0 < L7_2 then
    L7_2 = A0_2.started_at
    L8_2 = L2_2.length
    L7_2 = L7_2 + L8_2
    L7_2 = A1_2 <= L7_2
    return L7_2
  end
  L7_2 = false
  return L7_2
end

L4_1.is_active = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[tutor_pack] not active at purchased_at"
    L4_2(L5_2)
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_def
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1
  L6_2 = L5_2
  L5_2 = L5_2.get_action_extra_data
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[tutor_pack] no rewards"
    L6_2(L7_2)
    return
  end
  L6_2 = L5_2.hero_id
  L7_2 = L5_2.hero_level
  if not L7_2 then
    L7_2 = 1
  end
  L8_2 = L5_2.hero_stars
  if not L8_2 then
    L8_2 = 1
  end
  if L6_2 then
    L9_2 = L2_1.units
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L6_2]
    if L9_2 then
      goto lbl_45
    end
  end
  L9_2 = log
  L9_2 = L9_2.error
  L10_2 = "[tutor_pack] wrong hero_id"
  L9_2(L10_2)
  do return end
  ::lbl_45::
  L9_2 = A1_2.ds
  L9_2 = L9_2.heroes
  L9_2 = L9_2[L6_2]
  L11_2 = L9_2
  L10_2 = L9_2.is_unlocked
  L10_2 = L10_2(L11_2)
  if L10_2 then
    L10_2 = L2_1.evolve_levels
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L8_2]
    L11_2 = L10_2.summon_fragments
    if not L11_2 then
      L11_2 = 0
    end
    L13_2 = L9_2
    L12_2 = L9_2.get_stone_item_def
    L12_2 = L12_2(L13_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A2_2.rewards
    L15_2 = {}
    L16_2 = L3_1.reward_type
    L16_2 = L16_2.item
    L15_2.type = L16_2
    L16_2 = L12_2.id
    L15_2.id = L16_2
    L15_2.amount = L11_2
    L13_2(L14_2, L15_2)
    return
  end
  A2_2.aproved_hero = L6_2
  L10_2 = L9_2.get_ideal
  L11_2 = L6_2
  L12_2 = L7_2
  L13_2 = L7_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L10_2.level
  L9_2.level = L11_2
  L9_2.stars = L8_2
  L11_2 = L10_2.rank
  L9_2.rank = L11_2
  L11_2 = L2_1.skill_slots
  L11_2 = L11_2.by_id
  L11_2 = L11_2[L6_2]
  L12_2 = L11_2.groups
  L13_2 = 1
  L14_2 = #L12_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L17_2 = "skill"
    L18_2 = L16_2
    L19_2 = "_level"
    L17_2 = L17_2 .. L18_2 .. L19_2
    L18_2 = L10_2.skills
    L18_2 = L18_2[L16_2]
    if not L18_2 then
      L18_2 = 0
    end
    L9_2[L17_2] = L18_2
  end
end

L4_1.do_purchase = L5_1

function L5_1(A0_2, A1_2)
  A0_2.started_at = A1_2
end

L4_1.start = L5_1
return L4_1
