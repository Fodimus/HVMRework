local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.unit
  L7_2 = L7_2.self_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L10_2 = L8_2
    L9_2 = L8_2.take_heal
    L11_2 = L4_2
    L12_2 = "hp"
    L13_2 = A1_2.unit
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L7_2 = A2_2.direction
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.skill
  L3_2 = L3_2.target
  if not L3_2 then
    return
  end
  L4_2 = A1_2.target
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.add_projectile
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = nil
  return L4_2
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 1
  L2_2 = 0
  L3_2 = 1
  L4_2 = #A0_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L8_2 = L7_2.attribs
    L8_2 = L8_2.INTELLIGENCE
    if L2_2 < L8_2 then
      L8_2 = L7_2.attribs
      L2_2 = L8_2.INTELLIGENCE
      L1_2 = L6_2
    end
  end
  return L1_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = {}
  L5_2 = {}
  L7_2 = A1_2
  L6_2 = A1_2.select_force_target
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L8_2 = A1_2
    L7_2 = A1_2.take_effect_on
    L9_2 = L6_2
    L10_2 = A1_2.unit
    L7_2(L8_2, L9_2, L10_2)
    return
  end
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L10_2 = A1_2
  L9_2 = A1_2.affected_camp
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L7_2 = #L4_2
  if L7_2 == 0 then
    return
  end
  L7_2 = 3
  L8_2 = #L4_2
  if L7_2 > L8_2 then
    L7_2 = #L4_2
  end
  L8_2 = 1
  L9_2 = L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L4_1
    L13_2 = L4_2
    L12_2 = L12_2(L13_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L5_2
    L15_2 = L4_2[L12_2]
    L13_2(L14_2, L15_2)
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L4_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L8_2 = A1_2.unit
  L8_2 = L8_2.battle
  L8_2 = L8_2.rand
  L10_2 = L8_2
  L9_2 = L8_2.random
  L11_2 = 1
  L12_2 = #L5_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = A1_2
  L10_2 = A1_2.take_effect_on
  L12_2 = L5_2[L9_2]
  L13_2 = A1_2.unit
  L10_2(L11_2, L12_2, L13_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.take_heal
  L6_2 = L3_2
  L7_2 = "mp"
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A2_2
  L4_2 = A2_2.take_damage
  L6_2 = {}
  L6_2.amount = L3_2
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "mp"
  L7_2 = A1_2.unit
  L6_2.source = L7_2
  L4_2(L5_2, L6_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A2_2 - L5_2
  if 0 < L6_2 then
    L8_2 = L4_2
    L7_2 = L4_2.take_heal
    L9_2 = L6_2
    L10_2 = "hp"
    L11_2 = L4_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = L4_2
    L7_2 = L4_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.heal_plus
    L9_2.def = L10_2
    L7_2(L8_2, L9_2)
  end
  return L5_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_damaged
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_damaged = L4_2
  return L3_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A2_2.self_camp
      L5_2 = A1_2.self_camp
      if L4_2 == L5_2 then
        L4_2 = A1_2.skills
        L4_2 = L4_2.HeroEnot_pasv
        L6_2 = L4_2
        L5_2 = L4_2.take_effect_on
        L7_2 = A1_2
        L8_2 = A1_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.config
    L8_2 = L8_2.is_summoned
    if L8_2 == true then
      L9_2 = A1_2
      L8_2 = A1_2.take_effect_on
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
      return
    end
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A2_2.attribs
  L5_2 = L5_2.HP
  L5_2 = L5_2 * L4_2
  L5_2 = L5_2 / 100
  L7_2 = A2_2
  L6_2 = A2_2.do_die
  L6_2(L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.take_heal
  L8_2 = L5_2
  L9_2 = "hp"
  L10_2 = L3_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroEnot_ult
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.create_buff
  L15_1 = L2_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.create_buff = L13_1
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L1_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroEnot_atk2
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.create_projectile
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.create_projectile = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroEnot_atk3
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroEnot_pasv
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L18_1 = L18_1.heal_plus
  L16_1(L17_1, L18_1)
  L16_1 = hero
  L17_1 = override_method
  L18_1 = hero
  L18_1 = L18_1.handle_unit_die_event
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.handle_unit_die_event = L17_1
  L16_1 = override_method
  L17_1 = L15_1.create_buff
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.create_buff = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroEnot_pasv2
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
end
