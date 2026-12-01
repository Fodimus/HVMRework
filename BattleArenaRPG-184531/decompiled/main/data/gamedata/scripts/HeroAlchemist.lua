local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 4.5

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.def
  L2_2 = A0_2.unit
  L3_2 = L2_2.direction
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.is_manual_aoe
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L4_2 = A0_2.manual_position
  else
    L4_2 = L2_2.position
  end
  if not L4_2 then
    L5_2 = A0_2.target
    if L5_2 then
      L5_2 = A0_2.target
      L4_2 = L5_2.position
    end
  end
  if not L4_2 then
    return
  end
  L5_2 = {}
  L6_2 = L4_2[1]
  L7_2 = L1_2.x_shift
  L7_2 = L7_2 * L3_2
  L6_2 = L6_2 + L7_2
  L7_2 = L4_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L2_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = A0_2
  L8_2 = A0_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = L1_2.damage_type
    L11_2 = Constants
    L11_2 = L11_2.damage_type
    L11_2 = L11_2.phisical
    if L10_2 ~= L11_2 then
      L10_2 = L1_2.damage_type
      L11_2 = Constants
      L11_2 = L11_2.damage_type
      L11_2 = L11_2.magic
    end
    if L10_2 == L11_2 and L9_2 == L2_2 then
    else
      L10_2 = Engine
      L10_2 = L10_2.vec_sub
      L11_2 = L9_2.position
      L12_2 = L5_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L10_2[1]
      L11_2 = L11_2 * L3_2
      L10_2[1] = L11_2
      L11_2 = A0_2.test_point_in_shape
      L12_2 = L10_2
      L14_2 = A0_2
      L13_2 = A0_2.is_manual_aoe
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
      if L11_2 then
        L11_2 = A0_2.reflected_damage
        L13_2 = A0_2
        L12_2 = A0_2.power
        L14_2 = L2_2
        L15_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L11_2[L9_2] = L12_2
      end
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 0 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.manually_casting
    if L2_2 then
      L2_2 = A1_2.unit
      L2_2 = L2_2.battle
      L3_2 = L2_2
      L2_2 = L2_2.unfreeze
      L2_2(L3_2)
    end
    L2_2 = A1_2.unit
    L2_2.manually_casting = false
    L2_2 = A1_2.current_phase_elapsed
    A1_2.ultbegin = L2_2
    A1_2.attack_counter = 1
  else
    L2_2 = A1_2.attack_counter
    if L2_2 == 1 then
      L2_2 = A1_2.current_phase_elapsed
      L3_2 = A1_2.ultbegin
      L2_2 = L2_2 - L3_2
      A1_2.ultcharge = L2_2
      L2_2 = math
      L2_2 = L2_2.min
      L3_2 = 5
      L4_2 = A1_2.ultcharge
      L2_2 = L2_2(L3_2, L4_2)
      L2_2 = L2_2 / 5
      A1_2.ultcharge = L2_2
      L2_2 = A0_2
      L3_2 = A1_2
      L2_2(L3_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.target
  if L4_2 then
    L4_2 = A1_2.target
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.search_target
      L4_2 = L4_2(L5_2)
      A1_2.target = L4_2
      L4_2 = A1_2.target
      if not L4_2 then
        return
      end
    end
  end
  L4_2 = A1_2.target
  if not L4_2 then
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.search_target
    L4_2 = L4_2(L5_2)
    A1_2.target = L4_2
    L4_2 = A1_2.target
    if not L4_2 then
      return
    end
  end
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroAlchemist_pasv2
  L5_2 = A1_2.attack_counter
  L6_2 = A1_2.unit
  L6_2 = L6_2.buff_effects
  L6_2 = L6_2.frozen
  L6_2 = not L6_2
  if L4_2 and L5_2 == 1 and L6_2 then
    L7_2 = A1_2.timer_mp
    L7_2 = L7_2 + A2_2
    A1_2.timer_mp = L7_2
    L7_2 = A1_2.timer_mp
    L8_2 = A1_2.timer_mp_interval
    if L7_2 >= L8_2 then
      L7_2 = A1_2.unit
      L7_2 = L7_2.battle
      L8_2 = L7_2
      L7_2 = L7_2.foreach_alive_unit
      L9_2 = A1_2.unit
      L9_2 = L9_2.self_camp
      L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
      for L10_2 in L7_2, L8_2, L9_2 do
        L11_2 = A1_2.unit
        if L10_2 ~= L11_2 then
          L12_2 = L10_2
          L11_2 = L10_2.take_heal
          L13_2 = L4_2.def
          L13_2 = L13_2.script_args
          L13_2 = L13_2[2]
          L14_2 = "mp"
          L15_2 = A1_2.unit
          L11_2(L12_2, L13_2, L14_2, L15_2)
        end
      end
      A1_2.timer_mp = 0
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A1_2.unit
    L2_2.change_damage = true
    L2_2 = A1_2.current_phase_elapsed
    L3_2 = A1_2.ultbegin
    L2_2 = L2_2 - L3_2
    A1_2.ultcharge = L2_2
    L2_2 = math
    L2_2 = L2_2.min
    L3_2 = 5
    L4_2 = A1_2.ultcharge
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2 / 5
    A1_2.ultcharge = L2_2
    L2_2 = L1_1
    L3_2 = A1_2
    L2_2(L3_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.attack_counter = 2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.ultcharge
  if not L4_2 then
    L4_2 = 1
  end
  L3_2 = L3_2 * L4_2
  L4_2 = 1
  return L3_2, L4_2
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  if A2_2 == "Damaged" then
    L5_2 = A1_2.change_damage
    if L5_2 then
      A2_2 = "Damaged2"
      A1_2.change_damage = nil
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.Alchemist_explosion
    L5_2.def = L6_2
    L5_2.origin = A2_2
    L6_2 = A1_2.unit
    L6_2 = L6_2.direction
    L5_2.dir = L6_2
    L3_2(L4_2, L5_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroAlchemist_pasv2
  if L3_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    if L4_2 then
      L4_2 = A1_2.skill_5_cast
      if not L4_2 then
        L4_2 = A1_2.unit
        L4_2 = L4_2.battle
        L5_2 = L4_2
        L4_2 = L4_2.foreach_alive_unit
        L7_2 = L3_2
        L6_2 = L3_2.affected_camp
        L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
        L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
        for L7_2 in L4_2, L5_2, L6_2 do
          L9_2 = L3_2
          L8_2 = L3_2.take_effect_on
          L10_2 = L7_2
          L11_2 = A1_2.unit
          L8_2(L9_2, L10_2, L11_2)
        end
        A1_2.skill_5_cast = true
      end
    end
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAlchemist_ult
  L4_2 = pairs
  L5_2 = L3_2.reflected_damage
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L7_2
    L9_2 = L7_2.is_alive
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L10_2 = L7_2
      L9_2 = L7_2.take_damage
      L11_2 = {}
      L11_2.amount = L8_2
      L12_2 = Constants
      L12_2 = L12_2.damage_type
      L12_2 = L12_2.magic
      L11_2.damage_type = L12_2
      L11_2.field = "hp"
      L11_2.source = A1_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = {}
  L3_2.reflected_damage = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroAlchemist_atk3
if L11_1 ~= nil then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L14_1 = L14_1.Alchemist_explosion
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroAlchemist_ult
if L12_1 ~= nil then
  L13_1 = L12_1.def
  L13_1.no_speeder = true
  L13_1 = override_method
  L14_1 = L12_1.on_attack_frame
  L15_1 = L2_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.on_attack_frame = L13_1
  L13_1 = override_method
  L14_1 = L12_1.interrupt
  L15_1 = L4_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.interrupt = L13_1
  L13_1 = override_method
  L14_1 = L12_1.power
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.power = L13_1
  L13_1 = override_method
  L14_1 = L12_1.update
  L15_1 = L3_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.update = L13_1
  L13_1 = override_method
  L14_1 = L12_1.calc_events_multiplier
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_events_multiplier = L13_1
  L13_1 = {}
  L12_1.reflected_damage = L13_1
  L13_1 = hero
  L14_1 = override_method
  L15_1 = hero
  L15_1 = L15_1.update
  L16_1 = L10_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.update = L14_1
end
L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.set_action
L16_1 = L7_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.set_action = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroAlchemist_pasv2
if L12_1 and L13_1 then
  L14_1 = override_method
  L15_1 = L12_1.take_effect_at
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L12_1.take_effect_at = L14_1
  L12_1.timer_mp = 0
  L14_1 = math
  L14_1 = L14_1.max
  L15_1 = L13_1.def
  L15_1 = L15_1.script_args
  L15_1 = L15_1[3]
  L16_1 = 1
  L14_1 = L14_1(L15_1, L16_1)
  L14_1 = L0_1 / L14_1
  L12_1.timer_mp_interval = L14_1
end
