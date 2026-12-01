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
L4_1.name = "tutor_multy_pack"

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
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[tutor_multy_pack] not active at purchased_at"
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
  if L5_2 then
    L6_2 = L5_2.heroes
    if L6_2 then
      goto lbl_27
    end
  end
  L6_2 = log
  L6_2 = L6_2.error
  L7_2 = "[tutor_multy_pack] no rewards"
  L6_2(L7_2)
  do return end
  ::lbl_27::
  L6_2 = L5_2.heroes
  L7_2 = L5_2.hero_level
  if not L7_2 then
    L7_2 = 1
  end
  L8_2 = L5_2.hero_stars
  if not L8_2 then
    L8_2 = 1
  end
  L9_2 = ipairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L2_1.units
    L14_2 = L14_2.by_id
    L14_2 = L14_2[L13_2]
    if not L14_2 then
      L14_2 = log
      L14_2 = L14_2.error
      L15_2 = "[tutor_multy_pack] wrong hero_id"
      L14_2(L15_2)
      return
    end
  end
  L9_2 = {}
  A2_2.aproved_heroes = L9_2
  L9_2 = ipairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = A1_2.ds
    L14_2 = L14_2.heroes
    L14_2 = L14_2[L13_2]
    L16_2 = L14_2
    L15_2 = L14_2.is_unlocked
    L15_2 = L15_2(L16_2)
    if not L15_2 then
      L15_2 = L14_2.get_ideal
      L16_2 = L13_2
      L17_2 = L7_2
      L18_2 = L7_2
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      L16_2 = L15_2.level
      L14_2.level = L16_2
      L14_2.stars = L8_2
      L16_2 = L15_2.rank
      L14_2.rank = L16_2
      L16_2 = L2_1.skill_slots
      L16_2 = L16_2.by_id
      L16_2 = L16_2[L13_2]
      L17_2 = L16_2.groups
      L18_2 = 1
      L19_2 = #L17_2
      L20_2 = 1
      for L21_2 = L18_2, L19_2, L20_2 do
        L22_2 = "skill"
        L23_2 = L21_2
        L24_2 = "_level"
        L22_2 = L22_2 .. L23_2 .. L24_2
        L23_2 = L15_2.skills
        L23_2 = L23_2[L21_2]
        if not L23_2 then
          L23_2 = 0
        end
        L14_2[L22_2] = L23_2
      end
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A2_2.aproved_heroes
      L20_2 = L13_2
      L18_2(L19_2, L20_2)
    else
      L15_2 = L2_1.evolve_levels
      L15_2 = L15_2.by_id
      L15_2 = L15_2[L8_2]
      L16_2 = L15_2.summon_fragments
      if not L16_2 then
        L16_2 = 0
      end
      L18_2 = L14_2
      L17_2 = L14_2.get_stone_item_def
      L17_2 = L17_2(L18_2)
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A2_2.rewards
      L20_2 = {}
      L21_2 = L3_1.reward_type
      L21_2 = L21_2.item
      L20_2.type = L21_2
      L21_2 = L17_2.id
      L20_2.id = L21_2
      L20_2.amount = L16_2
      L18_2(L19_2, L20_2)
    end
  end
  L9_2 = L5_2.energy
  if L9_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A2_2.rewards
    L11_2 = {}
    L12_2 = L3_1.reward_type
    L12_2 = L12_2.energy
    L11_2.type = L12_2
    L12_2 = L5_2.energy
    L11_2.amount = L12_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = L5_2.gold
  if L9_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A2_2.rewards
    L11_2 = {}
    L12_2 = L3_1.reward_type
    L12_2 = L12_2.money
    L11_2.type = L12_2
    L12_2 = L5_2.gold
    L11_2.amount = L12_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = L5_2.item_id
  if L9_2 then
    L9_2 = L5_2.item_amount
    if L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A2_2.rewards
      L11_2 = {}
      L12_2 = L3_1.reward_type
      L12_2 = L12_2.item
      L11_2.type = L12_2
      L12_2 = L5_2.item_id
      L11_2.id = L12_2
      L12_2 = L5_2.item_amount
      L11_2.amount = L12_2
      L9_2(L10_2, L11_2)
    end
  end
  L9_2 = L5_2.skillpoints
  if L9_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A2_2.rewards
    L11_2 = {}
    L12_2 = L3_1.extra_reward_type
    L12_2 = L12_2.skillpoints
    L11_2.type = L12_2
    L12_2 = L5_2.skillpoints
    L11_2.amount = L12_2
    L9_2(L10_2, L11_2)
  end
end

L4_1.do_purchase = L5_1

function L5_1(A0_2, A1_2)
  A0_2.started_at = A1_2
end

L4_1.start = L5_1
return L4_1
