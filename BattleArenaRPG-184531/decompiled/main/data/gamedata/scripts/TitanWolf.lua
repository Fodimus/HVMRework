local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = 14
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.reset_unit_manually_casting
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.attack_counter
  if L3_2 == 0 then
    L3_2 = A1_2.manual_target
    if not L3_2 then
      L3_2 = A1_2.target
      if not L3_2 then
        L4_2 = A1_2
        L3_2 = A1_2.select_target
        L3_2 = L3_2(L4_2)
      end
    end
    if not L3_2 then
      L5_2 = A1_2
      L4_2 = A1_2.interrupt
      L4_2(L5_2)
    end
    L4_2 = L2_2.direction
    if L4_2 == 1 then
      L4_2 = 60
      if L4_2 then
        goto lbl_24
      end
    end
    L4_2 = -60
    ::lbl_24::
    L5_2 = {}
    L6_2 = L3_2.position
    L6_2 = L6_2[1]
    L6_2 = L6_2 - L4_2
    L7_2 = L3_2.position
    L7_2 = L7_2[2]
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L2_2.position = L5_2
    L5_2 = A1_2.attack_counter
    L5_2 = L5_2 + 1
    A1_2.attack_counter = L5_2
  else
    L3_2 = A1_2.attack_counter
    if L3_2 == 1 then
      L3_2 = A1_2.target
      if L3_2 then
        L3_2 = A1_2.target
        A1_2.stun_target = L3_2
        L3_2 = common
        L3_2 = L3_2.wraptable
        L4_2 = Defs
        L4_2 = L4_2.buffs
        L4_2 = L4_2.by_id
        L5_2 = L0_1
        L4_2 = L4_2[L5_2]
        L5_2 = {}
        L5_2.time = 5
        L3_2 = L3_2(L4_2, L5_2)
        L4_2 = Buff
        L4_2 = L4_2.create
        L5_2 = L3_2
        L6_2 = A1_2.stun_target
        L7_2 = L2_2
        L4_2 = L4_2(L5_2, L6_2, L7_2)
        A1_2.stun_buff = L4_2
        L4_2 = A1_2.stun_target
        L5_2 = L4_2
        L4_2 = L4_2.add_buff
        L6_2 = A1_2.stun_buff
        L7_2 = L2_2
        L4_2(L5_2, L6_2, L7_2)
      end
    end
    L3_2 = A0_2
    L4_2 = A1_2
    L3_2(L4_2)
    L3_2 = A1_2.target
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.finish
      L3_2(L4_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L6_2 = L2_1.create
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

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.reset_unit_manually_casting
  L2_2(L3_2)
  L2_2 = A1_2.stun_buff
  if L2_2 then
    L2_2 = A1_2.stun_target
    if L2_2 then
      L2_2 = A1_2.stun_target
      L3_2 = L2_2
      L2_2 = L2_2.is_alive
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = A1_2.stun_target
        L3_2 = L2_2
        L2_2 = L2_2.has_buff_by_class
        L4_2 = A1_2.stun_buff
        L2_2 = L2_2(L3_2, L4_2)
        if L2_2 then
          L2_2 = A1_2.stun_target
          L3_2 = L2_2
          L2_2 = L2_2.remove_buff
          L4_2 = A1_2.stun_buff
          L2_2(L3_2, L4_2)
        end
      end
    end
  end
  A1_2.stun_buff = nil
  A1_2.stun_target = nil
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.support_skills
  L6_2 = L6_2.TitanWolf_ult_support
  L8_2 = L6_2
  L7_2 = L6_2.power
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L4_2 + L7_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 6
  return L2_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = 100
  L4_2 = 3
  L5_2 = 10 * L4_2
  L5_2 = L5_2 - 1
  L5_2 = L5_2 * 0.04
  L4_2 = 1 + L5_2
  L5_2 = A1_2.level
  L5_2 = L5_2 * L3_2
  L5_2 = L5_2 * L4_2
  L6_2 = L2_2 + L5_2
  return L6_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if A3_2 then
    L6_2 = A3_2.hp
    L7_2 = A3_2.attribs
    L7_2 = L7_2.HP
    L6_2 = L6_2 / L7_2
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = 1 - L6_2
    L8_2 = L8_2 * 100
    L7_2 = L7_2(L8_2)
    L4_2 = L4_2 * L7_2
  end
  return L4_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_invulnerable
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.add_invulnerable_popup
    L2_2(L3_2)
  else
    L2_2 = A0_2.attack_skill
    if L2_2 then
      L2_2 = A0_2.attack_skill
      L3_2 = L2_2
      L2_2 = L2_2.base_take_effect_on
      L4_2 = L1_2
      L5_2 = A0_2.caster
      L2_2(L3_2, L4_2, L5_2)
    end
  end
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 - A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  if L3_2 <= 0 then
    L3_2 = A1_2.attack_timer
    L3_2 = L3_2 + 1
    A1_2.attack_timer = L3_2
    L3_2 = L14_1
    L4_2 = A1_2
    L3_2(L4_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.attack_skill
  L2_2 = L2_2.affected_buffs
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.attack_skill
  L2_2 = L2_2.affected_buffs
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.support_skills
  L4_2 = L4_2.TitanWolf_atk_support
  L5_2 = L4_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L3_2.timer = L5_2
  L5_2 = L4_2.affected_buffs
  L5_2 = L5_2[A2_2]
  if L5_2 then
    L6_2 = A2_2
    L5_2 = A2_2.remove_buff
    L7_2 = L4_2.affected_buffs
    L7_2 = L7_2[A2_2]
    L5_2(L6_2, L7_2)
  end
  L3_2.attack_timer = 1
  L3_2.attack_skill = L4_2
  L5_2 = override_method
  L6_2 = L3_2.update
  L7_2 = L15_1
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.update = L5_2
  L5_2 = override_method
  L6_2 = L3_2.on_added
  L7_2 = L16_1
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.on_added = L5_2
  L5_2 = override_method
  L6_2 = L3_2.on_removed
  L7_2 = L17_1
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.on_removed = L5_2
  return L3_2
end

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanWolf_atk
  L3_2 = A1_2.support_skills
  L3_2 = L3_2.TitanWolf_atk_support
  if L2_2 and L3_2 then
    L4_2 = L3_2.buff_def
    L2_2.buff_def = L4_2
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = assert
    L6_2 = L2_2.def
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = L3_2.def
    L7_2 = L7_2.aoe_radius
    L6_2.aoe_radius = L7_2
    L7_2 = L3_2.def
    L7_2 = L7_2.aoe_form
    L6_2.aoe_form = L7_2
    L7_2 = L3_2.def
    L7_2 = L7_2.aoe_origin
    L6_2.aoe_origin = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
    L5_2 = L2_2
    L4_2 = L2_2.set_aoe_shape_function
    L4_2(L5_2)
    L3_2.buff_def = nil
  end
end

L20_1 = titan
L21_1 = override_method
L22_1 = titan
L22_1 = L22_1.reset
L23_1 = L19_1
L21_1 = L21_1(L22_1, L23_1)
L20_1.reset = L21_1
L20_1 = titan
L20_1 = L20_1.skills
L20_1 = L20_1.TitanWolf_ult
L21_1 = titan
L21_1 = L21_1.support_skills
L21_1 = L21_1.TitanWolf_ult_support
if L20_1 then
  L22_1 = override_method
  L23_1 = L20_1.select_target
  L24_1 = L3_1
  L22_1 = L22_1(L23_1, L24_1)
  L20_1.select_target = L22_1
  L22_1 = override_method
  L23_1 = L20_1.on_attack_frame
  L24_1 = L5_1
  L22_1 = L22_1(L23_1, L24_1)
  L20_1.on_attack_frame = L22_1
  L22_1 = override_method
  L23_1 = L20_1.take_effect_on
  L24_1 = L6_1
  L22_1 = L22_1(L23_1, L24_1)
  L20_1.take_effect_on = L22_1
  L22_1 = override_method
  L23_1 = L20_1.interrupt
  L24_1 = L4_1
  L22_1 = L22_1(L23_1, L24_1)
  L20_1.interrupt = L22_1
  L22_1 = override_method
  L23_1 = L20_1.start
  L24_1 = L7_1
  L22_1 = L22_1(L23_1, L24_1)
  L20_1.start = L22_1
  L22_1 = override_method
  L23_1 = L20_1.finish
  L24_1 = L8_1
  L22_1 = L22_1(L23_1, L24_1)
  L20_1.finish = L22_1
  L23_1 = L20_1
  L22_1 = L20_1.register_additional_buff
  L24_1 = L1_1
  L22_1(L23_1, L24_1)
  L23_1 = L20_1
  L22_1 = L20_1.register_additional_buff
  L24_1 = L0_1
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L20_1.gs_by_buff
  L24_1 = L11_1
  L22_1 = L22_1(L23_1, L24_1)
  L20_1.gs_by_buff = L22_1
  L22_1 = override_method
  L23_1 = L20_1.calc_events_multiplier
  L24_1 = L10_1
  L22_1 = L22_1(L23_1, L24_1)
  L20_1.calc_events_multiplier = L22_1
  if L21_1 then
    L22_1 = override_method
    L23_1 = L20_1.power
    L24_1 = L9_1
    L22_1 = L22_1(L23_1, L24_1)
    L20_1.power = L22_1
    L22_1 = override_method
    L23_1 = L21_1.power
    L24_1 = L12_1
    L22_1 = L22_1(L23_1, L24_1)
    L21_1.power = L22_1
  end
end
L22_1 = titan
L22_1 = L22_1.skills
L22_1 = L22_1.TitanWolf_atk
L23_1 = titan
L23_1 = L23_1.support_skills
L23_1 = L23_1.TitanWolf_atk_support
if L22_1 then
  L24_1 = override_method
  L25_1 = L22_1.take_effect_on
  L26_1 = L13_1
  L24_1 = L24_1(L25_1, L26_1)
  L22_1.take_effect_on = L24_1
  if L23_1 then
    L24_1 = {}
    L23_1.affected_buffs = L24_1
    L24_1 = override_method
    L25_1 = L22_1.create_buff
    L26_1 = L18_1
    L24_1 = L24_1(L25_1, L26_1)
    L22_1.create_buff = L24_1
  end
end
