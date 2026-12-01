local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 693

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L7_2 = A1_2.unit
    L7_2 = L7_2.battle
    L8_2 = L7_2
    L7_2 = L7_2.foreach_alive_unit
    L10_2 = A1_2
    L9_2 = A1_2.affected_camp
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    for L10_2 in L7_2, L8_2, L9_2 do
      L11_2 = Engine
      L11_2 = L11_2.vec_sub
      L12_2 = L10_2.position
      L13_2 = L4_2.position
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = A1_2.test_point_in_shape
      L13_2 = L11_2
      L15_2 = A1_2
      L14_2 = A1_2.is_manual_aoe
      L14_2, L15_2 = L14_2(L15_2)
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      if L12_2 then
        L13_2 = A1_2
        L12_2 = A1_2.take_effect_on
        L14_2 = L10_2
        L15_2 = A3_2
        L12_2(L13_2, L14_2, L15_2)
      end
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.skills
  L4_2 = L4_2.HeroGorilla_pasv2
  L5_2 = A2_2.self_camp
  L6_2 = L3_2.opp_camp
  if L5_2 == L6_2 then
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 and L4_2 then
      L7_2 = A2_2
      L6_2 = A2_2.hurt
      L6_2(L7_2)
    end
  else
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if L4_2 then
      L6_2 = L4_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L5_2 = L5_2 + L6_2
    end
    L7_2 = A2_2
    L6_2 = A2_2.take_heal
    L8_2 = L5_2
    L9_2 = "hp"
    L10_2 = L3_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_effect
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.heal_plus
    L8_2.def = L9_2
    L6_2(L7_2, L8_2)
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroGorilla_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = 1.2
  L5_2 = A1_2.buff_def
  L5_2 = L5_2.shield_value
  L5_2 = L5_2 * L3_2
  L5_2 = L5_2 * L4_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroGorilla_atk2
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.affected_unit
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = A2_2
    L3_2 = A2_2.remove_buff
    L5_2 = A1_2.affected_unit
    L5_2 = L5_2[A2_2]
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = A1_2.affected_unit
  L4_2[A2_2] = L3_2
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  L5_2 = -L5_2
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L2_1
    L5_2 = L5_2[L6_2]
    L6_2 = A2_2
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A2_2
    L5_2 = A2_2.add_buff
    L7_2 = L4_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.take_heal
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = "hp"
  L8_2 = A1_2.unit
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.add_effect
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.heal_plus
  L6_2.def = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  if L3_2 == L4_2 then
    L3_2 = A1_2.need_cast_pasv
    if L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroGorilla_pasv
      L5_2 = A1_2
      L4_2 = A1_2.get_affected_camp
      L6_2 = A1_2.opp_camp
      L6_2 = -L6_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = ipairs
      L6_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L11_2 = L3_2
        L10_2 = L3_2.take_effect_on
        L12_2 = L9_2
        L13_2 = A1_2
        L10_2(L11_2, L12_2, L13_2)
      end
      A1_2.need_cast_pasv = nil
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  A1_2.need_cast_pasv = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroGorilla_ult
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L0_1
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.start
  L18_1 = L3_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.start = L16_1
  L16_1 = override_method
  L17_1 = L15_1.finish
  L18_1 = L5_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.finish = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L4_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L6_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroGorilla_atk2
if L16_1 then
  L17_1 = {}
  L16_1.affected_unit = L17_1
  L17_1 = override_method
  L18_1 = L16_1.gs_by_buff
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.gs_by_buff = L17_1
  L17_1 = override_method
  L18_1 = L16_1.create_buff
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.create_buff = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroGorilla_atk3
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroGorilla_pasv
if L18_1 then
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.set_death_action
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.set_death_action = L20_1
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.update
  L22_1 = L13_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.update = L20_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroGorilla_pasv2
if L19_1 then
  L20_1 = override_method
  L21_1 = L15_1.power
  L22_1 = L7_1
  L20_1 = L20_1(L21_1, L22_1)
  L15_1.power = L20_1
end
