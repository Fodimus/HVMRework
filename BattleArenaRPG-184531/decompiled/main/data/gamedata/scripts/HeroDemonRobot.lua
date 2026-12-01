local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroDemonRobot_pasv2
  if L2_2 then
    L3_2 = A1_2.buff_effects
    L3_2 = L3_2.stun
    if L3_2 then
      L3_2 = L2_2.def
      L3_2 = L3_2.base_value
      return L3_2
    end
  end
  L3_2 = 0
  return L3_2
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L0_1
  L7_2 = A1_2.unit
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2 = L4_2 + L6_2
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.rocket_time
  L3_2 = L3_2 + A2_2
  A1_2.rocket_time = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L2_2.rocket_time = 0
  L3_2 = override_method
  L4_2 = L2_2.update
  L5_2 = L2_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.update = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.target
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_projectile
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if A2_2 then
    L6_2 = A2_2.rocket_time
    if L6_2 then
      L6_2 = A2_2.rocket_time
      if 0 < L6_2 then
        L6_2 = A1_2.def
        L6_2 = L6_2.script_args
        L6_2 = L6_2[1]
        L7_2 = A2_2.rocket_time
        L6_2 = L6_2 * L7_2
        L6_2 = L6_2 * L4_2
        L4_2 = L4_2 + L6_2
      end
    end
  end
  L6_2 = L0_1
  L7_2 = A1_2.unit
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2 = L4_2 + L6_2
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  A1_2.affected_targets = 0
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.affected_targets
  if 0 < L3_2 then
    L3_2 = A1_2.def
    L3_2 = L3_2.script_args
    L3_2 = L3_2[1]
    L4_2 = A1_2.affected_targets
    L3_2 = L3_2 * L4_2
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.take_heal
    L6_2 = L3_2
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
  end
  A1_2.affected_targets = 0
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = L3_2
    L6_2 = L4_2
    return L5_2, L6_2
  end
  L5_2 = A1_2.affected_targets
  L5_2 = L5_2 + 1
  A1_2.affected_targets = L5_2
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroDemonRobot_ult
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.power
  L11_1 = L4_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.power = L9_1
  L9_1 = override_method
  L10_1 = L8_1.create_projectile
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_projectile = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroDemonRobot_atk2
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.power
  L12_1 = L1_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.power = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroDemonRobot_atk3
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.heal_plus
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.start
  L13_1 = L5_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.start = L11_1
  L11_1 = override_method
  L12_1 = L10_1.finish
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.finish = L11_1
  L11_1 = override_method
  L12_1 = L10_1.power
  L13_1 = L1_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.power = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L7_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
end
