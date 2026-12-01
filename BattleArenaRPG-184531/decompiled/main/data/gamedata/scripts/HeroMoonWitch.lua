local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.unit
  L3_2 = 0
  L5_2 = A1_2
  L4_2 = A1_2.select_force_target
  L4_2 = L4_2(L5_2)
  if L4_2 then
    return L4_2
  end
  L5_2 = L2_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L8_2 = A1_2
  L7_2 = A1_2.target_camp
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.buff_effects
    L9_2 = L9_2.untargetable
    if not L9_2 then
      L9_2 = L8_2.attribs
      L9_2 = L9_2.PHYSICAL_DAMAGE
      if L3_2 < L9_2 then
        L9_2 = L8_2.attribs
        L3_2 = L9_2.PHYSICAL_DAMAGE
        L4_2 = L8_2
      end
    end
  end
  A1_2.target = L4_2
  return L4_2
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.delegate
    if L4_2 then
      L4_2 = A1_2.unit
      L5_2 = {}
      if A2_2 then
        L5_2 = A2_2.position
      end
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.HeroMoonWitch_Sp3
      L6_2.def = L7_2
      L6_2.origin = L5_2
      L7_2 = L4_2.battle
      L7_2 = L7_2.delegate
      L8_2 = L7_2
      L7_2 = L7_2.add_effect
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      A1_2.runa = L7_2
  end
  else
    L4_2 = A1_2.attack_counter
    if L4_2 == 2 then
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L7_2 = A3_2
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = 10020
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L5_2 = L5_2[L4_2]
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.runa
  if L2_2 then
    L2_2 = A1_2.runa
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    A1_2.runa = nil
  end
end

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
  L4_2.def = L5_2
  L4_2.external = true
  L6_2 = A2_2
  L5_2 = A2_2.add_effect
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.target
  if L2_2 == L3_2 then
    L4_2 = A1_2.def
    L5_2 = Constants
    L5_2 = L5_2.skill_track_type
    L5_2 = L5_2.basic
    L4_2.track_type = L5_2
  end
  L4_2 = A1_2.def
  L4_2 = L4_2.track_type
  L5_2 = Constants
  L5_2 = L5_2.skill_track_type
  L5_2 = L5_2.chain
  if L4_2 == L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.create_chain
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.battle
      L7_2 = L6_2
      L6_2 = L6_2.add_chain
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
      L7_2 = L5_2
      L6_2 = L5_2.start
      L6_2(L7_2)
    end
  else
    L5_2 = Constants
    L5_2 = L5_2.skill_track_type
    L5_2 = L5_2.basic
    if L4_2 == L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.take_effect_at
      L5_2(L6_2)
    else
      L5_2 = assert
      L6_2 = "unkonwn track_type: '"
      L7_2 = tostring
      L8_2 = L4_2
      L7_2 = L7_2(L8_2)
      L8_2 = "'"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L5_2(L6_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 or L4_2 == 3 then
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.heal_plus
    L5_2.def = L6_2
    L5_2.external = true
    L7_2 = A2_2
    L6_2 = A2_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  if L4_2 == 1 then
    L5_2 = Defs
    L5_2 = L5_2.skill_slots
    L5_2 = L5_2.by_id
    L6_2 = A1_2.unit
    L6_2 = L6_2.proto
    L6_2 = L6_2.id
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.groups
    L5_2 = L5_2[1]
    L5_2 = L5_2.growths
    L5_2 = L5_2[2]
    L5_2 = L5_2.value
    L6_2 = A1_2.level
    L6_2 = L5_2 * L6_2
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = Defs
    L8_2 = L8_2.buffs
    L8_2 = L8_2.by_id
    L8_2 = L8_2[10010]
    L9_2 = {}
    L9_2.shield_value = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A2_2
    L8_2 = A2_2.add_buff
    L10_2 = L7_2
    L11_2 = A1_2.unit
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 * 0.4
  return L2_2
end

L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroMoonWitch_ult
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_buff
  L11_1 = 10010
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.calc_aoe_multiplier
  L11_1 = L7_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.calc_aoe_multiplier = L9_1
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L6_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroMoonWitch_atk2
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L12_1 = L12_1.heal_plus
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
  L10_1 = override_method
  L11_1 = L9_1.do_attack
  L12_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.do_attack = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroMoonWitch_atk3
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.HeroMoonWitch_Sp3
  L11_1(L12_1, L13_1)
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_buff
  L13_1 = 10020
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.select_target
  L13_1 = L0_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.select_target = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L1_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
  L11_1 = override_method
  L12_1 = L10_1.interrupt
  L13_1 = L2_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.interrupt = L11_1
  L11_1 = override_method
  L12_1 = L10_1.calc_events_multiplier
  L13_1 = L3_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.calc_events_multiplier = L11_1
end
