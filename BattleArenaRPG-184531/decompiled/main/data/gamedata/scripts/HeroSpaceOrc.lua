local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 655
L3_1 = 50

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSpaceOrc_pasv2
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

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2.relic_ban = true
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

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = L4_2.battle
    L5_2 = L5_2.stage_rect
    L5_2 = L5_2.maxX
    L6_2 = L4_2.direction
    if L6_2 == 1 then
      L6_2 = L4_2.position
      L6_2 = L6_2[1]
      L6_2 = L5_2 - L6_2
      if L6_2 then
        goto lbl_18
      end
    end
    L6_2 = L4_2.position
    L6_2 = L6_2[1]
    ::lbl_18::
    L7_2 = L3_1
    L6_2 = L6_2 - L7_2
    L7_2 = 1.5
    L8_2 = L6_2 / L7_2
    L9_2 = {}
    L10_2 = L4_2.direction
    L10_2 = L10_2 * L8_2
    L11_2 = 0
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L4_2.walk_velocity = L9_2
    L10_2 = L4_2
    L9_2 = L4_2.update_velocity
    L9_2(L10_2)
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2.walk_velocity = L5_2
      L6_2 = L4_2
      L5_2 = L4_2.update_velocity
      L5_2(L6_2)
    else
      L5_2 = A1_2.attack_counter
      if L5_2 == 3 then
        L5_2 = A0_2
        L6_2 = A1_2
        L7_2 = A2_2
        L8_2 = A3_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = L4_2
    L5_2 = L4_2.get_affected_camp
    L7_2 = L4_2.opp_camp
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = Engine
      L11_2 = L11_2.calc_distance_linear
      L12_2 = L10_2.position
      L13_2 = L4_2.position
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L3_1
      if L11_2 <= L12_2 then
        L13_2 = L10_2
        L12_2 = L10_2.is_stable
        L12_2 = L12_2(L13_2)
        if not L12_2 then
          L13_2 = L10_2
          L12_2 = L10_2.hurt
          L12_2(L13_2)
          L13_2 = L10_2
          L12_2 = L10_2.knock_up
          L14_2 = 0.1
          L15_2 = {}
          L16_2 = A1_2.unit
          L16_2 = L16_2.direction
          L16_2 = L16_2 * 40
          L17_2 = A1_2.unit
          L17_2 = L17_2.speeder
          L16_2 = L16_2 * L17_2
          L17_2 = 0.5
          L15_2[1] = L16_2
          L15_2[2] = L17_2
          L12_2(L13_2, L14_2, L15_2)
        end
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroSpaceOrc_ult
  L2_2.sheild_buff = A1_2
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroSpaceOrc_ult
  L2_2.sheild_buff = nil
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = L0_1
  L3_2(L4_2, L5_2)
  L2_2.relic_ban = false
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroSpaceOrc_pasv2
  if L3_2 then
    L5_2 = L2_2
    L4_2 = L2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.sheild_buff
      if L4_2 then
        L5_2 = L2_2
        L4_2 = L2_2.remove_buff
        L6_2 = A1_2.sheild_buff
        L4_2(L5_2, L6_2)
      end
      L4_2 = common
      L4_2 = L4_2.wraptable
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L6_2 = L2_1
      L5_2 = L5_2[L6_2]
      L6_2 = {}
      L7_2 = A1_2.def
      L7_2 = L7_2.base_value
      L6_2.shield_value = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = Buff
      L5_2 = L5_2.create
      L6_2 = L4_2
      L7_2 = L2_2
      L8_2 = L2_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = override_method
      L7_2 = L5_2.on_removed
      L8_2 = L9_1
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.on_removed = L6_2
      L6_2 = override_method
      L7_2 = L5_2.on_added
      L8_2 = L8_1
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.on_added = L6_2
      L7_2 = L2_2
      L6_2 = L2_2.add_buff
      L8_2 = L5_2
      L9_2 = L2_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A2_2
  L4_2 = A2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.remove_positive_buffs
    L5_2(L6_2)
  end
end

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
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

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L3_2
    L5_2 = L3_2.take_heal
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L8_2 = "hp"
    L9_2 = L3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A1_2.position
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L18_1(A0_2, A1_2)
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

L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroSpaceOrc_ult
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_buff
  L22_1 = L0_1
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.start
  L22_1 = L5_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.start = L20_1
  L20_1 = override_method
  L21_1 = L19_1.update
  L22_1 = L7_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.update = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_at
  L22_1 = L6_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_at = L20_1
  L20_1 = override_method
  L21_1 = L19_1.calc_events_multiplier
  L22_1 = L11_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.calc_events_multiplier = L20_1
  L20_1 = override_method
  L21_1 = L19_1.finish
  L22_1 = L10_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.finish = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroSpaceOrc_atk2
if L20_1 then
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroSpaceOrc_atk3
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_buff
  L24_1 = L0_1
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L15_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L17_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_on
  L24_1 = L16_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_on = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L18_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
  L22_1 = override_method
  L23_1 = L21_1.select_target
  L24_1 = L14_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.select_target = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroSpaceOrc_pasv2
if L22_1 then
  L24_1 = L19_1
  L23_1 = L19_1.register_additional_buff
  L25_1 = L2_1
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L19_1.power
  L25_1 = L4_1
  L23_1 = L23_1(L24_1, L25_1)
  L19_1.power = L23_1
end
