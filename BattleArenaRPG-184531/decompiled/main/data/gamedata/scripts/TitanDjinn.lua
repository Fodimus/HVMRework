local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = {}
L1_1 = {}
L1_1.atk_goal = "TitanDjinn_goal"
L0_1.TitanDjinn = L1_1
L1_1 = {}
L1_1.atk_goal = "TitanDjinn_epic_1_goal"
L0_1.TitanDjinn_epic_1 = L1_1

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.TitanDjinn_ult_support
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    L6_2 = A2_2.self_camp
    L7_2 = L4_2.opp_camp
    if L6_2 == L7_2 then
      if L5_2 then
        L7_2 = L5_2
        L6_2 = L5_2.take_effect_on
        L8_2 = A2_2
        L9_2 = A3_2
        L6_2(L7_2, L8_2, L9_2)
      end
    else
      L7_2 = A2_2
      L6_2 = A2_2.take_heal
      L8_2 = A1_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L9_2 = "hp"
      L10_2 = L4_2
      L6_2(L7_2, L8_2, L9_2, L10_2)
      L7_2 = A2_2
      L6_2 = A2_2.add_effect
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.heal_plus
      L8_2.def = L9_2
      L8_2.external = true
      L6_2(L7_2, L8_2)
    end
  else
    L6_2 = A1_2.attack_counter
    if L6_2 == 2 then
      L6_2 = A2_2.self_camp
      L7_2 = L4_2.opp_camp
      if L6_2 == L7_2 then
        L6_2 = A0_2
        L7_2 = A1_2
        L8_2 = A2_2
        L6_2(L7_2, L8_2)
      elseif L5_2 then
        L7_2 = A2_2
        L6_2 = A2_2.take_heal
        L8_2 = L5_2.def
        L8_2 = L8_2.script_args
        L8_2 = L8_2[1]
        L9_2 = "hp"
        L10_2 = L4_2
        L6_2(L7_2, L8_2, L9_2, L10_2)
        L7_2 = A2_2
        L6_2 = A2_2.add_effect
        L8_2 = {}
        L9_2 = Defs
        L9_2 = L9_2.effects
        L9_2 = L9_2.by_name
        L9_2 = L9_2.heal_plus
        L8_2.def = L9_2
        L8_2.external = true
        L6_2(L7_2, L8_2)
      end
    end
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = nil
  L3_2 = A0_2
  L2_2 = A0_2.get_affected_camp
  L4_2 = A0_2.opp_camp
  L4_2 = -L4_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == A0_2 then
      L8_2 = table
      L8_2 = L8_2.remove
      L9_2 = L2_2
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
      break
    end
  end
  L3_2 = #L2_2
  if 0 < L3_2 then
    L3_2 = A0_2.battle
    L3_2 = L3_2.rand
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = #L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L1_2 = L2_2[L4_2]
  end
  return L1_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.TitanDjinn_atk_support
    L7_2 = L2_1
    L8_2 = A1_2.unit
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L9_2 = L6_2
      L8_2 = L6_2.take_effect_on
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv1_shield
  if L3_2 then
    L3_2 = A1_2.need_pasv1_shield
    L4_2 = A1_2.skills
    L4_2 = L4_2.TitanDjinn_pasv1
    L6_2 = L4_2
    L5_2 = L4_2.create_buff
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L3_2
    L6_2 = L3_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2
    L6_2(L7_2, L8_2, L9_2)
    A1_2.need_pasv1_shield = nil
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.walk_velocity = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_hp
  L4_2 = A0_2.attribs
  L4_2 = L4_2.HP
  L2_2(L3_2, L4_2)
  A0_2.mp = 0
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L3_2 = A0_2
  L2_2 = A0_2.remove_all_buffs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_revival_defend_buff
  L4_2 = A1_2.unit
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.birth
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_summon
  L4_2 = "Idle"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_info_popup
  L4_2 = {}
  L4_2.field = "cure"
  L4_2.key = "battle.popup.resurrection"
  L2_2(L3_2, L4_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = titan
  if A2_2 == L3_2 then
    A2_2.need_pasv1_shield = A1_2
  end
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = ipairs
  L2_2 = A0_2.battle
  L2_2 = L2_2.units_list
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 ~= A0_2 then
      L6_2 = L5_2.Djinn_skill_valid
      if L6_2 then
        L6_2 = L5_2.Djinn_skill_valid
        L6_2 = #L6_2
        L7_2 = L6_2
        L8_2 = 1
        L9_2 = -1
        for L10_2 = L7_2, L8_2, L9_2 do
          L11_2 = L5_2.Djinn_skill_valid
          L11_2 = L11_2[L10_2]
          if L11_2 == A0_2 then
            L12_2 = table
            L12_2 = L12_2.remove
            L13_2 = L5_2.Djinn_skill_valid
            L14_2 = L10_2
            L12_2(L13_2, L14_2)
          end
        end
        L7_2 = L5_2.Djinn_skill_valid
        L7_2 = L7_2[1]
        if not L7_2 then
          L5_2.Djinn_skill_valid = nil
        end
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = A1_2.Djinn_skill_valid
  if L4_2 then
    L4_2 = A1_2.Djinn_skill_valid
    L5_2 = A1_2.Djinn_skill_valid
    L5_2 = #L5_2
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2.skills
    L5_2 = L5_2.TitanDjinn_pasv1
    if L5_2 then
      L7_2 = L4_2
      L6_2 = L4_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = L5_1
        L7_2 = A1_2
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
      end
    end
    L6_2 = L7_1
    L7_2 = L4_2
    L6_2(L7_2)
    return
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.skill_applied
  if L3_2 then
    return
  end
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.get_affected_camp
  L6_2 = L3_2.self_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 ~= L3_2 then
      L10_2 = override_method
      L11_2 = L9_2.do_die
      L12_2 = L8_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.do_die = L10_2
      L10_2 = override_method
      L11_2 = L9_2.on_remove_revival_defend
      L12_2 = L6_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.on_remove_revival_defend = L10_2
      L10_2 = L9_2.Djinn_skill_valid
      if not L10_2 then
        L10_2 = {}
        L9_2.Djinn_skill_valid = L10_2
      end
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L9_2.Djinn_skill_valid
      L12_2 = L3_2
      L10_2(L11_2, L12_2)
    end
  end
  A1_2.skill_applied = true
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L7_1
  L5_2 = A1_2
  L4_2(L5_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanDjinn_pasv1
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.take_effect_on
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A1_2.skills
  L3_2 = L3_2.TitanDjinn_pasv1
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.take_effect_on
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = A1_2.def
  L4_2 = L4_2.skelet
  L5_2 = A1_2.skills
  L5_2 = L5_2.TitanDjinn_atk
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L4_2]
    L10_2 = L10_2.atk_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L4_2]
    L9_2 = L9_2.atk_impact
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
end

L12_1 = titan
L13_1 = override_method
L14_1 = titan
L14_1 = L14_1.reset
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = titan
L12_1 = L12_1.skills
L12_1 = L12_1.TitanDjinn_atk
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = titan
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.atk_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
end
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanDjinn_atk_support
if L13_1 then
  L14_1 = override_method
  L15_1 = L12_1.take_effect_on
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L12_1.take_effect_on = L14_1
end
L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanDjinn_ult
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L17_1 = L17_1.heal_plus
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L1_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
end
L15_1 = titan
L15_1 = L15_1.skills
L15_1 = L15_1.TitanDjinn_pasv1
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = 10030
  L16_1(L17_1, L18_1)
  L16_1 = titan
  L17_1 = override_method
  L18_1 = titan
  L18_1 = L18_1.do_delay_damage
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_delay_damage = L17_1
  L16_1 = titan
  L17_1 = override_method
  L18_1 = titan
  L18_1 = L18_1.do_die
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_die = L17_1
end
