local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = 604
L1_1 = 605
L2_1 = 390
L3_1 = {}
L4_1 = {}
L4_1.atk_goal = "HeroInsect_atk_goal"
L4_1.sp1_goal = "HeroInsect_sp1_goal"
L3_1.HeroInsect = L4_1
L4_1 = {}
L4_1.atk_goal = "HeroInsect_epic_1_atk_goal"
L4_1.sp1_goal = "HeroInsect_epic_1_sp1_goal"
L3_1.HeroInsect_epic_1 = L4_1
L4_1 = {}
L4_1.atk_goal = "HeroInsect_epic_2_atk_goal"
L4_1.sp1_goal = "HeroInsect_epic_2_sp1_goal"
L3_1.HeroInsect_epic_2 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroInsect_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.atk_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L3_1[L2_2]
    L7_2 = L7_2.atk_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A1_2.caster
    L4_2 = L3_2.skills
    L4_2 = L4_2.HeroInsect_pasv2
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_at
    L7_2 = L2_2.position
    L5_2(L6_2, L7_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L6_2 = L4_2.def
  L6_2 = L6_2.skelet
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L8_2 = A1_2.unit
  L8_2 = L8_2.skills
  L8_2 = L8_2.HeroInsect_pasv2
  if L8_2 then
    L9_2 = L8_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    L7_2 = L7_2 + L9_2
  end
  L9_2 = ipairs
  L10_2 = L5_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    if L13_2 ~= A1_2 then
      L14_2 = L13_2.buff_effects
      L14_2 = L14_2.untargetable
      if not L14_2 then
        L14_2 = Defs
        L14_2 = L14_2.buffs
        L14_2 = L14_2.by_id
        L15_2 = L0_1
        L14_2 = L14_2[L15_2]
        L15_2 = common
        L15_2 = L15_2.wraptable
        L16_2 = L14_2
        L17_2 = {}
        L17_2.HEALTH_SUPPLY = L7_2
        L15_2 = L15_2(L16_2, L17_2)
        L14_2 = L15_2
        L15_2 = Buff
        L15_2 = L15_2.create
        L16_2 = L14_2
        L17_2 = L13_2
        L18_2 = L4_2
        L15_2 = L15_2(L16_2, L17_2, L18_2)
        if L8_2 then
          L16_2 = override_method
          L17_2 = L15_2.on_removed
          L18_2 = L5_1
          L16_2 = L16_2(L17_2, L18_2)
          L15_2.on_removed = L16_2
        end
        L17_2 = L13_2
        L16_2 = L13_2.add_buff
        L18_2 = L15_2
        L19_2 = L4_2
        L16_2(L17_2, L18_2, L19_2)
        L17_2 = L13_2
        L16_2 = L13_2.add_effect
        L18_2 = {}
        L19_2 = Defs
        L19_2 = L19_2.effects
        L19_2 = L19_2.by_name
        L20_2 = L3_1[L6_2]
        L20_2 = L20_2.sp1_goal
        L19_2 = L19_2[L20_2]
        L18_2.def = L19_2
        L16_2(L17_2, L18_2)
        L16_2 = Defs
        L16_2 = L16_2.buffs
        L16_2 = L16_2.by_id
        L17_2 = L1_1
        L14_2 = L16_2[L17_2]
        L16_2 = Buff
        L16_2 = L16_2.create
        L17_2 = L14_2
        L18_2 = L13_2
        L19_2 = L4_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        L18_2 = L13_2
        L17_2 = L13_2.add_buff
        L19_2 = L16_2
        L20_2 = L4_2
        L17_2(L18_2, L19_2, L20_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroInsect_atk3
  L4_2 = L3_2.affected_debuff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if L4_2 and 0 < L4_2 then
    L5_2 = L3_2.affected_debuff_list
    L6_2 = A1_2.unit
    L7_2 = L4_2 - 1
    L5_2[L6_2] = L7_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroInsect_atk3
  L4_2 = L3_2.affected_debuff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.affected_debuff_list
  L6_2 = A1_2.unit
  L7_2 = L4_2 + 1
  L5_2[L6_2] = L7_2
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroInsect_atk3
  L4_2 = L3_2.affected_debuff_list
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 < L5_2 then
    L6_2 = L2_1
    L7_2 = A1_2.attribs
    L7_2 = L7_2.PHYSICAL_ARMOR
    L8_2 = L3_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L7_2 = L7_2 * L8_2
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L6_2]
    L10_2 = {}
    L11_2 = -L7_2
    L10_2.PHYSICAL_ARMOR = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = A1_2
    L12_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = override_method
    L11_2 = L9_2.on_removed
    L12_2 = L7_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_removed = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_added
    L12_2 = L8_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_added = L10_2
    L11_2 = A1_2
    L10_2 = A1_2.add_buff
    L12_2 = L9_2
    L13_2 = L2_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L9_1
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.buff_effects
  L3_2 = L3_2.frozen
  if L3_2 then
    L3_2 = L2_2.delegate
    if L3_2 then
      L3_2 = L2_2.delegate
      L4_2 = L3_2
      L3_2 = L3_2.set_action_elapsed
      L5_2 = A1_2.current_phase
      L5_2 = L5_2.duration
      L3_2(L4_2, L5_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L4_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroInsect_ult
L13_1 = override_method
L14_1 = L12_1.take_effect_at
L15_1 = L6_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.take_effect_at = L13_1
L14_1 = L12_1
L13_1 = L12_1.register_additional_buff
L15_1 = L0_1
L13_1(L14_1, L15_1)
L14_1 = L12_1
L13_1 = L12_1.register_additional_effect
L15_1 = Defs
L15_1 = L15_1.effects
L15_1 = L15_1.by_name
L16_1 = hero
L16_1 = L16_1.def
L16_1 = L16_1.skelet
L16_1 = L3_1[L16_1]
L16_1 = L16_1.sp1_goal
L15_1 = L15_1[L16_1]
L13_1(L14_1, L15_1)
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroInsect_atk
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L3_1[L17_1]
  L17_1 = L17_1.atk_goal
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroInsect_atk2
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.interrupt
  L17_1 = L11_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.interrupt = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroInsect_atk3
if L15_1 then
  L16_1 = {}
  L15_1.affected_debuff_list = L16_1
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L2_1
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
end
