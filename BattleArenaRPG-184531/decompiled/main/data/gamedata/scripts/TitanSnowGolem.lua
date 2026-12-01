local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 5019
L1_1 = 529
L2_1 = 155
L3_1 = 31
L4_1 = 10
L5_1 = require
L6_1 = "model.battle.buffs.defend"
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = {}
  L5_2.position = A2_2
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    L6_2 = A1_2.manual_position
    if L6_2 then
      L6_2 = A1_2.manual_position
      L5_2.position = L6_2
    else
      L6_2 = A1_2.target
      if L6_2 then
        L6_2 = A1_2.target
        L6_2 = L6_2.position
        L6_2 = L6_2[1]
        if L6_2 <= 700 then
          L6_2 = 1
          if L6_2 then
            goto lbl_25
          end
        end
        L6_2 = -1
        ::lbl_25::
        L7_2 = {}
        L8_2 = A1_2.target
        L8_2 = L8_2.position
        L8_2 = L8_2[1]
        L9_2 = L6_2 * 65
        L8_2 = L8_2 + L9_2
        L9_2 = A1_2.target
        L9_2 = L9_2.position
        L9_2 = L9_2[2]
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        L5_2.position = L7_2
      end
    end
    L6_2 = L5_2.position
    if L6_2 then
      L7_2 = L4_2
      L6_2 = L4_2.set_position_near_target
      L8_2 = L5_2
      L9_2 = 0
      L10_2 = 1
      L11_2 = 100
      L12_2 = 1
      L13_2 = nil
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    end
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = L0_1
    L6_2 = L6_2[L7_2]
    L7_2 = L5_1.create
    L8_2 = L6_2
    L9_2 = L4_2
    L10_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = L4_2
    L8_2 = L4_2.add_buff
    L10_2 = L7_2
    L11_2 = L4_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.attack_counter
    if L6_2 == 2 then
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = assert
      L8_2 = Defs
      L8_2 = L8_2.buffs
      L8_2 = L8_2.by_id
      L9_2 = L1_1
      L8_2 = L8_2[L9_2]
      L7_2 = L7_2(L8_2)
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[3]
      L8_2.HEALTH_SUPPLY = L9_2
      L8_2.time = 3
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = L4_2
      L10_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L4_2
      L8_2 = L4_2.add_buff
      L10_2 = L7_2
      L11_2 = L4_2
      L8_2(L9_2, L10_2, L11_2)
    else
      L6_2 = A1_2.attack_counter
      if L6_2 == 5 then
        L7_2 = L4_2
        L6_2 = L4_2.remove_buff_by_id
        L8_2 = L0_1
        L6_2(L7_2, L8_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
  else
    L5_2 = A1_2
    L4_2 = A1_2.base_take_effect_on
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L7_2 = A2_2
      L6_2 = A2_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = A1_2.unit
        L7_2 = A1_2.attack_counter
        if L7_2 == 2 then
          L8_2 = A2_2
          L7_2 = A2_2.is_stable
          L7_2 = L7_2(L8_2)
          if L7_2 then
            goto lbl_110
          end
          L8_2 = A2_2
          L7_2 = A2_2.hurt
          L7_2(L8_2)
          L7_2 = A1_2.def
          L7_2 = L7_2.script_args
          L7_2 = L7_2[2]
          L8_2 = A1_2.def
          L8_2 = L8_2.script_args
          L8_2 = L8_2[1]
          L9_2 = {}
          L10_2 = L6_2.position
          L10_2 = L10_2[1]
          L11_2 = A2_2.position
          L11_2 = L11_2[1]
          if L10_2 <= L11_2 then
            L10_2 = 1
            if L10_2 then
              goto lbl_42
            end
          end
          L10_2 = -1
          ::lbl_42::
          L11_2 = 0
          L9_2[1] = L10_2
          L9_2[2] = L11_2
          L11_2 = A2_2
          L10_2 = A2_2.knock_up
          L12_2 = L7_2
          L13_2 = Engine
          L13_2 = L13_2.vec_mult
          L14_2 = L9_2
          L15_2 = L8_2
          L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
          L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        else
          L7_2 = A1_2.attack_counter
          if L7_2 == 6 then
            L7_2 = common
            L7_2 = L7_2.wraptable
            L8_2 = Defs
            L8_2 = L8_2.buffs
            L8_2 = L8_2.by_id
            L9_2 = L2_1
            L8_2 = L8_2[L9_2]
            L9_2 = {}
            L10_2 = A1_2.def
            L10_2 = L10_2.script_args
            L10_2 = L10_2[5]
            L9_2.time = L10_2
            L10_2 = A1_2.def
            L10_2 = L10_2.script_args
            L10_2 = L10_2[4]
            L9_2.MAGIC_SPEEDER = L10_2
            L7_2 = L7_2(L8_2, L9_2)
            L8_2 = Buff
            L8_2 = L8_2.create
            L9_2 = L7_2
            L10_2 = A2_2
            L11_2 = L6_2
            L8_2 = L8_2(L9_2, L10_2, L11_2)
            L10_2 = A2_2
            L9_2 = A2_2.add_buff
            L11_2 = L8_2
            L12_2 = L6_2
            L9_2(L10_2, L11_2, L12_2)
            L9_2 = A1_2.unit
            L9_2 = L9_2.support_skills
            L9_2 = L9_2.TitanSnowGolem_ult_support
            if L9_2 then
              L10_2 = common
              L10_2 = L10_2.wraptable
              L11_2 = Defs
              L11_2 = L11_2.buffs
              L11_2 = L11_2.by_id
              L12_2 = L4_1
              L11_2 = L11_2[L12_2]
              L12_2 = {}
              L13_2 = L9_2.def
              L13_2 = L13_2.script_args
              L13_2 = L13_2[1]
              L12_2.time = L13_2
              L12_2.MAGIC_SPEEDER = 0
              L13_2 = A1_2.def
              L13_2 = L13_2.script_args
              L13_2 = L13_2[2]
              L12_2.HEALTH_SUPPLY = L13_2
              L13_2 = {}
              L14_2 = "stun"
              L13_2[1] = L14_2
              L12_2.control_effects = L13_2
              L10_2 = L10_2(L11_2, L12_2)
            end
          end
        end
      end
    end
    ::lbl_110::
    L6_2 = L4_2
    L7_2 = L5_2
    return L6_2, L7_2
  end
end

function L8_1(A0_2, A1_2)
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

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = 5
  return L2_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 < 0 then
    L4_2 = A1_2.hp
    L5_2 = A1_2.attribs
    L5_2 = L5_2.HP
    L4_2 = L4_2 / L5_2
    L5_2 = A1_2.pasv1_trigger
    if L4_2 <= L5_2 then
      L5_2 = A1_2.pasv1_trigger
      L5_2 = L5_2 - L4_2
      L6_2 = A1_2.pasv1_step
      L6_2 = L5_2 / L6_2
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      L8_2 = 1 + L7_2
      A1_2.pasv1_shield = L8_2
      L8_2 = A1_2.pasv1_trigger
      L9_2 = A1_2.pasv1_step
      L10_2 = A1_2.pasv1_shield
      L9_2 = L9_2 * L10_2
      L8_2 = L8_2 - L9_2
      A1_2.pasv1_trigger = L8_2
    end
  end
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pasv1_shield
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.is_alive
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.TitanSnowGolem_pasv1
        L4_2 = common
        L4_2 = L4_2.wraptable
        L5_2 = Defs
        L5_2 = L5_2.buffs
        L5_2 = L5_2.by_id
        L6_2 = L3_1
        L5_2 = L5_2[L6_2]
        L6_2 = {}
        L6_2.time = 999
        L7_2 = L3_2.def
        L7_2 = L7_2.script_args
        L7_2 = L7_2[2]
        L8_2 = A1_2.pasv1_shield
        L7_2 = L7_2 * L8_2
        L6_2.shield_value = L7_2
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = Buff
        L5_2 = L5_2.create
        L6_2 = L4_2
        L7_2 = A1_2
        L8_2 = A1_2
        L5_2 = L5_2(L6_2, L7_2, L8_2)
        L7_2 = A1_2
        L6_2 = A1_2.add_buff
        L8_2 = L5_2
        L9_2 = A1_2
        L6_2(L7_2, L8_2, L9_2)
      end
    end
  end
  A1_2.pasv1_shield = nil
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and L5_2 and 0 < L5_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.support_skills
    L6_2 = L6_2.TitanSnowGolem_atk_support
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = Defs
    L8_2 = L8_2.buffs
    L8_2 = L8_2.by_id
    L9_2 = L3_1
    L8_2 = L8_2[L9_2]
    L9_2 = {}
    L9_2.time = 999
    L10_2 = L6_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L10_2 = L5_2 * L10_2
    L10_2 = L10_2 * 0.01
    L9_2.shield_value = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = L7_2
    L10_2 = A1_2.unit
    L11_2 = A1_2.unit
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = A1_2.unit
    L10_2 = L9_2
    L9_2 = L9_2.add_buff
    L11_2 = L8_2
    L12_2 = A1_2.unit
    L9_2(L10_2, L11_2, L12_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanSnowGolem_atk
  L3_2 = A1_2.support_skills
  L3_2 = L3_2.TitanSnowGolem_atk_support
  if L2_2 and L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.build_phase_list
    L6_2 = A1_2.def
    L6_2 = L6_2.skelet
    L4_2(L5_2, L6_2)
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = assert
    L6_2 = L2_2.def
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = L3_2.def
    L7_2 = L7_2.actions
    L6_2.actions = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
    L4_2 = L3_2.phase_list
    L2_2.phase_list = L4_2
  end
end

L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanSnowGolem_atk
L15_1 = titan
L15_1 = L15_1.support_skills
L15_1 = L15_1.TitanSnowGolem_atk_support
if L14_1 and L15_1 then
  L16_1 = titan
  L17_1 = override_method
  L18_1 = titan
  L18_1 = L18_1.reset
  L19_1 = L13_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.reset = L17_1
  L16_1 = override_method
  L17_1 = L14_1.take_effect_on
  L18_1 = L12_1
  L16_1 = L16_1(L17_1, L18_1)
  L14_1.take_effect_on = L16_1
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L3_1
  L16_1(L17_1, L18_1)
end
L16_1 = titan
L16_1 = L16_1.skills
L16_1 = L16_1.TitanSnowGolem_ult
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L7_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L16_1.finish
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.finish = L17_1
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L0_1
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L1_1
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L2_1
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.calc_events_multiplier
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_events_multiplier = L17_1
end
L17_1 = titan
L17_1 = L17_1.support_skills
L17_1 = L17_1.TitanSnowGolem_ult_support
if L17_1 and L16_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L4_1
  L18_1(L19_1, L20_1)
end
L18_1 = titan
L18_1 = L18_1.skills
L18_1 = L18_1.TitanSnowGolem_pasv1
if L18_1 then
  L19_1 = L18_1.def
  L19_1 = L19_1.script_args
  L19_1 = L19_1[1]
  L19_1 = L19_1 * 0.01
  L20_1 = titan
  L21_1 = 1 - L19_1
  L20_1.pasv1_trigger = L21_1
  L20_1 = titan
  L20_1.pasv1_step = L19_1
  L20_1 = titan
  L21_1 = override_method
  L22_1 = titan
  L22_1 = L22_1.set_hp
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.set_hp = L21_1
  L20_1 = titan
  L21_1 = override_method
  L22_1 = titan
  L22_1 = L22_1.do_delay_damage
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.do_delay_damage = L21_1
  L21_1 = L18_1
  L20_1 = L18_1.register_additional_buff
  L22_1 = L3_1
  L20_1(L21_1, L22_1)
end
