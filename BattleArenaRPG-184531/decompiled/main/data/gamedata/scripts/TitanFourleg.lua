local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = 1300
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.pasv_timer
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.pasv_timer
      L3_2 = L3_2 - A2_2
      A1_2.pasv_timer = L3_2
      L3_2 = A1_2.pasv_timer
      if L3_2 <= 0 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.TitanFourleg_pasv1
        if L3_2 then
          L4_2 = A1_2.pasv_timer
          L5_2 = L3_2.def
          L5_2 = L5_2.script_args
          L5_2 = L5_2[2]
          L4_2 = L4_2 + L5_2
          A1_2.pasv_timer = L4_2
          L5_2 = L3_2
          L4_2 = L3_2.select_target
          L4_2(L5_2)
          L5_2 = L3_2
          L4_2 = L3_2.do_attack
          L4_2(L5_2)
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.unit
      L7_2 = A2_2
      L6_2 = A2_2.take_damage
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L8_2.amount = L9_2
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L8_2.field = "mp"
      L8_2.source = L5_2
      L6_2(L7_2, L8_2)
      L6_2 = {}
      L7_2 = -1
      L8_2 = 0
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L7_2 = A2_2.position
      L7_2 = L7_2[1]
      L8_2 = L5_2.position
      L8_2 = L8_2[1]
      if L7_2 == L8_2 then
        L7_2 = Engine
        L7_2 = L7_2.vec_normalize
        L8_2 = {}
        L9_2 = L5_2.direction
        L9_2 = -L9_2
        L10_2 = 0
        L8_2[1] = L9_2
        L8_2[2] = L10_2
        L7_2 = L7_2(L8_2)
        L6_2 = L7_2
      else
        L7_2 = Engine
        L7_2 = L7_2.vec_normalize
        L8_2 = Engine
        L8_2 = L8_2.vec_comp_mult
        L9_2 = {}
        L10_2 = -1
        L11_2 = 0
        L9_2[1] = L10_2
        L9_2[2] = L11_2
        L10_2 = Engine
        L10_2 = L10_2.vec_sub
        L11_2 = A2_2.position
        L12_2 = L5_2.position
        L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2)
        L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
        L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
        L6_2 = L7_2
      end
      L7_2 = math
      L7_2 = L7_2.abs
      L8_2 = L5_2.position
      L8_2 = L8_2[1]
      L9_2 = A2_2.position
      L9_2 = L9_2[1]
      L8_2 = L8_2 - L9_2
      L7_2 = L7_2(L8_2)
      L7_2 = L7_2 - 120
      L9_2 = A2_2
      L8_2 = A2_2.knock_up
      L10_2 = 0.5
      L11_2 = Engine
      L11_2 = L11_2.vec_mult
      L12_2 = L6_2
      L13_2 = L7_2
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L5_1(A0_2, A1_2, A2_2)
  return
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L1_1
  L4_2 = L4_2[L5_2]
  L5_2 = L2_1.create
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

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L4_2.ult_movement = true
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L5_2 = L4_2.step
      L6_2 = L0_1
      L5_2 = L5_2 - L6_2
      L4_2.step = L5_2
    end
  end
end

function L8_1(A0_2, A1_2)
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
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2.ult_movement = nil
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.affected_units = L3_2
  L2_2 = A1_2.unit
  L2_2.step = 0
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSwordMaster_ult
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

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.ult_movement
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
              L14_2(L15_2, L16_2, L17_2)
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

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.TitanFourleg_ult_support
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_at
      L9_2 = A1_2.unit
      L9_2 = L9_2.position
      L10_2 = A1_2.unit
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = A1_2.unit
    if A2_2 ~= L4_2 then
      L5_2 = A2_2
      L4_2 = A2_2.take_heal
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L7_2 = "mp"
      L8_2 = A3_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
    end
  end
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L7_2 = L6_2.skills
  L7_2 = L7_2.TitanFourleg_atk_support
  if L4_2 and L7_2 then
    L9_2 = A2_2
    L8_2 = A2_2.take_damage
    L10_2 = {}
    L11_2 = L7_2.def
    L11_2 = L11_2.script_args
    L11_2 = L11_2[1]
    L10_2.amount = L11_2
    L11_2 = Constants
    L11_2 = L11_2.damage_type
    L11_2 = L11_2.holy
    L10_2.damage_type = L11_2
    L10_2.field = "mp"
    L10_2.source = L6_2
    L8_2(L9_2, L10_2)
  end
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanFourleg_atk_support
  L8_2 = L6_2
  L7_2 = L6_2.power
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L4_2 + L7_2
  L9_2 = L5_2
  return L8_2, L9_2
end

L16_1 = titan
L16_1 = L16_1.skills
L16_1 = L16_1.TitanFourleg_ult
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.start
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.start = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L7_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L16_1.update
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.update = L17_1
  L17_1 = override_method
  L18_1 = L16_1.finish
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.finish = L17_1
  L17_1 = override_method
  L18_1 = L16_1.select_target
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.select_target = L17_1
  L17_1 = override_method
  L18_1 = L16_1.calc_events_multiplier
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_events_multiplier = L17_1
  L17_1 = titan
  L18_1 = override_method
  L19_1 = titan
  L19_1 = L19_1.on_end_battle
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.on_end_battle = L18_1
end
L17_1 = titan
L17_1 = L17_1.skills
L17_1 = L17_1.TitanFourleg_ult_support
if L16_1 and L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L13_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L16_1.take_effect_on
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L16_1.take_effect_on = L18_1
end
L18_1 = titan
L18_1 = L18_1.skills
L18_1 = L18_1.TitanFourleg_atk
L19_1 = titan
L19_1 = L19_1.skills
L19_1 = L19_1.TitanFourleg_atk_support
if L18_1 and L19_1 then
  L20_1 = override_method
  L21_1 = L18_1.take_effect_on
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L18_1.take_effect_on = L20_1
  L20_1 = override_method
  L21_1 = L18_1.power
  L22_1 = L15_1
  L20_1 = L20_1(L21_1, L22_1)
  L18_1.power = L20_1
end
L20_1 = titan
L20_1 = L20_1.skills
L20_1 = L20_1.TitanFourleg_pasv1
if L20_1 then
  L21_1 = titan
  L22_1 = L20_1.def
  L22_1 = L22_1.script_args
  L22_1 = L22_1[2]
  L21_1.pasv_timer = L22_1
  L21_1 = titan
  L22_1 = override_method
  L23_1 = titan
  L23_1 = L23_1.update
  L24_1 = L3_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.update = L22_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L4_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
end
