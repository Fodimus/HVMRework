local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = {}
L1_1 = {}
L1_1.sp2_goal = "HeroAdventurer_sp2_goal"
L0_1.HeroAdventurer = L1_1
L1_1 = {}
L1_1.sp2_goal = "HeroAdventurer_epic_1_sp2_goal"
L0_1.HeroAdventurer_epic_1 = L1_1
L1_1 = {}
L1_1.sp2_goal = "HeroAdventurer_epic_2_sp2_goal"
L0_1.HeroAdventurer_epic_2 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAdventurer_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.sp2_goal
    L6_2.impact_effect_name = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroAdventurer_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroAdventurer_pasv2
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.take_heal
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L8_2 = "hp"
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroAdventurer_atk3
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroAdventurer_atk3
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2
    L5_2 = L5_2.remove_buff
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = L3_2.affected_unit
  L6_2 = A1_2.unit
  L5_2[L6_2] = A1_2
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L6_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  return L3_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = {}
  A1_2.targets = L4_2
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.get_affected_camp
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A1_2.targets = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.targets
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.battle
    L3_2 = L3_2.rand
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = A1_2.targets
    L7_2 = #L7_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = A1_2.targets
    L5_2 = L5_2[L4_2]
    A1_2.target = L5_2
    L5_2 = table
    L5_2 = L5_2.remove
    L6_2 = A1_2.targets
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    return L3_2(L4_2, L5_2)
  end
  L3_2 = A1_2.target
  return L3_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A1_2.target
  L6_2 = L6_2.position
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  A1_2.target = nil
end

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.reset
L14_1 = L1_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.reset = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroAdventurer_atk2
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L0_1[L15_1]
  L15_1 = L15_1.sp2_goal
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroAdventurer_atk3
if L12_1 then
  L13_1 = {}
  L12_1.targets = L13_1
  L13_1 = {}
  L12_1.affected_unit = L13_1
  L13_1 = override_method
  L14_1 = L12_1.start
  L15_1 = L8_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.start = L13_1
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L10_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
  L13_1 = override_method
  L14_1 = L12_1.select_target
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.select_target = L13_1
  L13_1 = override_method
  L14_1 = L12_1.create_buff
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.create_buff = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroAdventurer_ult
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroAdventurer_pasv2
if L14_1 then
  L15_1 = override_method
  L16_1 = L13_1.power
  L17_1 = L2_1
  L15_1 = L15_1(L16_1, L17_1)
  L13_1.power = L15_1
  L15_1 = override_method
  L16_1 = L13_1.take_effect_on
  L17_1 = L3_1
  L15_1 = L15_1(L16_1, L17_1)
  L13_1.take_effect_on = L15_1
end
