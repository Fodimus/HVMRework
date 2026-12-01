local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = {}
L1_1 = {}
L1_1.atk3_impact = "HeroDemonHunter_sp3_explosion"
L0_1.HeroDemonHunter = L1_1
L1_1 = {}
L1_1.atk3_impact = "HeroDemonHunter_sp3_explosion"
L0_1.HeroDemonHunter_rare_1 = L1_1
L1_1 = {}
L1_1.atk3_impact = "HeroDemonHunter_epic_1_sp3_explosion"
L0_1.HeroDemonHunter_epic_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroDemonHunter_atk3
  L3_2 = A1_2.def
  L3_2 = L3_2.skelet
  if L2_2 then
    L4_2 = L2_2.def
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L3_2]
    L9_2 = L9_2.atk3_impact
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L3_2]
    L8_2 = L8_2.atk3_impact
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2.def = L5_2
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.affect_count
  if not L1_2 then
    L1_2 = 0
  end
  L2_2 = A0_2.skill
  L2_2 = L2_2.def
  L2_2 = L2_2.script_args
  if L1_2 == 0 then
    L3_2 = L2_2[2]
    L3_2 = L3_2 / 100
    return L3_2
  elseif L1_2 == 1 then
    L3_2 = L2_2[3]
    L3_2 = L3_2 / 100
    return L3_2
  else
    L3_2 = L2_2[4]
    L3_2 = L3_2 / 100
    return L3_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.position
  L3_2 = L3_2[1]
  L4_2 = A0_2.position
  L4_2 = L4_2[1]
  L3_2 = L3_2 - L4_2
  L4_2 = L2_2.direction
  L4_2 = -1 * L4_2
  L3_2 = L3_2 * L4_2
  L4_2 = 0 < L3_2
  return L4_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skill
  L4_2 = L3_2
  L3_2 = L3_2.take_effect_on
  L5_2 = A2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.affect_count
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 + 1
  A1_2.affect_count = L3_2
  L3_2 = A1_2.affect_times
  L4_2 = A1_2.affect_times
  L4_2 = L4_2[A2_2]
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 + 1
  L3_2[A2_2] = L4_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2
  L2_2 = A1_2.select_force_target
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = 0
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    if L3_2 <= L4_2 then
      break
    end
    L9_2 = L3_1
    L10_2 = L8_2
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L4_2 = L4_2 + 1
      L9_2 = L2_2 or L9_2
      if not L2_2 then
        L9_2 = L8_2
      end
      A1_2.target = L9_2
      L9_2 = A0_2
      L10_2 = A1_2
      L9_2 = L9_2(L10_2)
      L10_2 = override_method
      L11_2 = L9_2.hit
      L12_2 = L4_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.hit = L10_2
      L10_2 = A1_2.unit
      L10_2 = L10_2.battle
      L11_2 = L10_2
      L10_2 = L10_2.add_projectile
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L2_1
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2 * L3_2
  L5_2 = L3_2
  return L4_2, L5_2
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.manual_target
  if not L2_2 then
    L2_2 = A1_2.target
  end
  L3_2 = A1_2.real_target
  if not L3_2 then
    A1_2.real_target = L2_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = A1_2.attack_counter
  if L3_2 == 6 then
    A1_2.real_target = nil
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroDemonHunter_pasv2
  if L4_2 then
    L5_2 = true
    L6_2 = ipairs
    L7_2 = A2_2.buff_list
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.def
      L11_2 = L11_2.id
      if L11_2 == 299 then
        L5_2 = false
        break
      end
    end
    if L5_2 then
      L7_2 = L4_2
      L6_2 = L4_2.take_effect_on
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.real_target
  L3_2 = nil
  if L2_2 then
    L5_2 = L2_2
    L4_2 = L2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A0_2
      L5_2 = A1_2
      L4_2 = L4_2(L5_2)
      L3_2 = L4_2
      L5_2 = L3_2
      L4_2 = L3_2.enable_track
      L6_2 = L2_2
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.unit
      L4_2 = L4_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.add_projectile
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
  end
  else
    A1_2.manual_target = nil
    A1_2.manual_position = nil
    L5_2 = A1_2
    L4_2 = A1_2.select_target
    L6_2 = nil
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.target
    if L4_2 then
      L4_2 = A0_2
      L5_2 = A1_2
      L4_2 = L4_2(L5_2)
      L3_2 = L4_2
      L5_2 = L3_2
      L4_2 = L3_2.enable_track
      L6_2 = A1_2.target
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.target
      A1_2.real_target = L4_2
      L4_2 = A1_2.unit
      L4_2 = L4_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.add_projectile
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
  L4_2 = nil
  return L4_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.buff_def
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L4_2 = L4_2 / 100
  L5_2 = A2_2.attribs
  L5_2 = L5_2.MAGIC_STRENGTH
  L5_2 = -1 * L5_2
  L5_2 = L5_2 * L4_2
  L5_2 = L5_2 - 0.1
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L3_2
  L8_2 = {}
  L8_2.MAGIC_STRENGTH = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L6_2
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L3_2
  return L6_2
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L1_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroDemonHunter_atk2
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
  L13_1 = override_method
  L14_1 = L12_1.create_projectile
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.create_projectile = L13_1
  L13_1 = override_method
  L14_1 = L12_1.power
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.power = L13_1
  L13_1 = override_method
  L14_1 = L12_1.calc_events_multiplier
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_events_multiplier = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroDemonHunter_atk3
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L0_1[L17_1]
  L17_1 = L17_1.atk3_impact
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroDemonHunter_ult
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.on_attack_frame
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.on_attack_frame = L15_1
  L15_1 = override_method
  L16_1 = L14_1.create_projectile
  L17_1 = L10_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.create_projectile = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroDemonHunter_pasv2
if L14_1 and L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.create_buff
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.create_buff = L16_1
end
