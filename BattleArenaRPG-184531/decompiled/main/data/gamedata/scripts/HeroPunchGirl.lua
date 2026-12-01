local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroPunchGirl_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = A1_2.attack_counter
  if 1 < L7_2 then
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L7_2 = L4_2 * L7_2
    L8_2 = A1_2.attack_counter
    L8_2 = L8_2 - 1
    L7_2 = L7_2 * L8_2
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.remove_positive_buffs
    L6_2(L7_2)
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroPunchGirl_pasv2
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.create_buff
      L9_2 = A2_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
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
  L3_2 = A1_2.unit
  A1_2.attack_counter = 0
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L0_1
  L4_2 = L4_2[L5_2]
  L5_2 = L1_1.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_hide_hp
  L6_2(L7_2)
  L6_2 = {}
  L3_2.affected_units = L6_2
  L3_2.step = 0
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.affected_units = L3_2
  L2_2 = A1_2.unit
  L2_2.step = 0
  L2_2 = A1_2.unit
  L2_2.atk2_casting = nil
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L4_2.atk2_casting = true
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L4_2.atk2_casting = nil
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroPunchGirl_atk2
  L4_2 = A1_2.current_skill
  if L4_2 then
    L4_2 = A1_2.current_skill
    if L4_2 == L3_2 then
      L4_2 = A1_2.current_skill
      L5_2 = L4_2
      L4_2 = L4_2.finish
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.atk2_casting
  if L4_2 then
    L4_2 = A1_2.def
    L5_2 = A1_2.unit
    L5_2 = L5_2.direction
    L6_2 = A1_2.unit
    L6_2 = L6_2.position
    L7_2 = A1_2.unit
    L8_2 = A1_2.unit
    L8_2 = L8_2.step
    L8_2 = L8_2 + 50
    L7_2.step = L8_2
    L7_2 = {}
    L8_2 = L6_2[1]
    L9_2 = A1_2.unit
    L9_2 = L9_2.step
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L4_2.x_shift
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L6_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = A1_2.unit
    L8_2 = L8_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A1_2
    L10_2 = A1_2.affected_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L11_2.buff_effects
      L12_2 = L12_2.untargetable
      if L12_2 then
      else
        L12_2 = A1_2.unit
        L12_2 = L12_2.affected_units
        L13_2 = L12_2[L11_2]
        if not L13_2 then
          L13_2 = Engine
          L13_2 = L13_2.calc_distance_linear
          L14_2 = L11_2.position
          L15_2 = L7_2
          L13_2 = L13_2(L14_2, L15_2)
          L14_2 = A1_2.min_range
          if L13_2 >= L14_2 then
            L14_2 = A1_2.def
            L14_2 = L14_2.aoe_radius
            if L13_2 <= L14_2 then
              L12_2[L11_2] = true
              L15_2 = A1_2
              L14_2 = A1_2.take_effect_on
              L16_2 = L11_2
              L17_2 = A1_2.unit
              L14_2 = L14_2(L15_2, L16_2, L17_2)
              if L14_2 then
                L15_2 = L11_2
                L14_2 = L11_2.hurt
                L14_2(L15_2)
              end
            end
          end
        end
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A1_2.target = nil
  A1_2.attack_counter = 0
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
  L7_2 = common
  L7_2 = L7_2.copy
  L8_2 = L4_2.position
  L7_2 = L7_2(L8_2)
  L4_2.orig_position = L7_2
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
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
  elseif L6_2 == 2 then
    if L5_2 then
      L8_2 = L5_2
      L7_2 = L5_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = A1_2
        L7_2 = A1_2.take_effect_on
        L9_2 = L5_2
        L7_2(L8_2, L9_2)
      end
    end
  elseif L6_2 == 3 then
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    L7_2 = L4_2.orig_position
    L4_2.position = L7_2
    A1_2.init_dir = nil
  end
end

function L12_1(A0_2, A1_2)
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

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroPunchGirl_pasv
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.take_effect_on
      L8_2 = A2_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
      L7_2 = A2_2
      L6_2 = A2_2.take_damage
      L8_2 = {}
      L9_2 = A2_2.mp
      L10_2 = L5_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[1]
      L9_2 = L9_2 * L10_2
      L8_2.amount = L9_2
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L8_2.field = "mp"
      L9_2 = A1_2.unit
      L8_2.source = L9_2
      L6_2(L7_2, L8_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroPunchGirl_ult
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.power
  L19_1 = L2_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.power = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L3_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroPunchGirl_atk2
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.start
  L20_1 = L4_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.start = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L17_1.update
  L20_1 = L8_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.update = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L5_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_events_multiplier
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_events_multiplier = L18_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.on_end_battle
  L21_1 = L7_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.on_end_battle = L19_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroPunchGirl_atk3
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L0_1
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_events_multiplier
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_events_multiplier = L19_1
  L19_1 = override_method
  L20_1 = L18_1.select_target
  L21_1 = L14_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.select_target = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroPunchGirl_pasv
if L19_1 then
  L20_1 = override_method
  L21_1 = L18_1.take_effect_on
  L22_1 = L15_1
  L20_1 = L20_1(L21_1, L22_1)
  L18_1.take_effect_on = L20_1
end
