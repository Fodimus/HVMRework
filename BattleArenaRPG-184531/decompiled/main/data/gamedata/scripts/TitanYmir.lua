local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = 3001
L1_1 = 313
L2_1 = 304
L3_1 = require
L4_1 = "model.battle.buffs.retract"
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L4_2 = A1_2.unit
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L0_1
    L5_2 = L5_2[L6_2]
    L6_2 = A1_2.unit
    L6_2 = L6_2.battle
    L7_2 = L6_2
    L6_2 = L6_2.foreach_alive_unit
    L9_2 = A1_2
    L8_2 = A1_2.affected_camp
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L8_2(L9_2)
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    for L9_2 in L6_2, L7_2, L8_2 do
      if L9_2 ~= A1_2 then
        L10_2 = L9_2.def
        L10_2 = L10_2.no_retraction
        if not L10_2 then
          L11_2 = L9_2
          L10_2 = L9_2.is_invulnerable
          L10_2 = L10_2(L11_2)
          if not L10_2 then
            L11_2 = L9_2
            L10_2 = L9_2.is_stable
            L10_2 = L10_2(L11_2)
            if L10_2 then
            else
              L10_2 = {}
              L11_2 = L9_2.position
              L11_2 = L11_2[1]
              L12_2 = L4_2.position
              L12_2 = L12_2[2]
              L10_2[1] = L11_2
              L10_2[2] = L12_2
              L11_2 = L3_1.create
              L12_2 = L5_2
              L13_2 = L9_2
              L14_2 = L4_2
              L15_2 = 10
              L16_2 = {}
              L16_2.position = L10_2
              L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
              L13_2 = L9_2
              L12_2 = L9_2.add_buff
              L14_2 = L11_2
              L15_2 = L4_2
              L12_2(L13_2, L14_2, L15_2)
              L13_2 = L9_2
              L12_2 = L9_2.add_effect
              L14_2 = {}
              L15_2 = Defs
              L15_2 = L15_2.effects
              L15_2 = L15_2.by_name
              L15_2 = L15_2.HeroArchmage_ring_atk3
              L14_2.def = L15_2
              L12_2(L13_2, L14_2)
            end
          end
        end
      end
    end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  return L4_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.support_skills
  L4_2 = L4_2.TitanYmir_ult_support
  L5_2 = nil
  if L4_2 then
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = L2_1
    L6_2 = L6_2[L7_2]
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = A1_2.buff_def
    L9_2 = {}
    L10_2 = L4_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[2]
    L10_2 = L10_2 * 0.01
    L11_2 = A2_2.attribs
    L11_2 = L11_2.MAGIC_RESISTANCE
    L10_2 = L10_2 * L11_2
    L9_2.IGNORE_MAGIC_RESISTANCE = L10_2
    L9_2.time = 0.1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = L6_2
    L9_2 = A1_2.unit
    L10_2 = A1_2.unit
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L5_2 = L7_2
    L7_2 = A1_2.unit
    L8_2 = L7_2
    L7_2 = L7_2.add_buff
    L9_2 = L5_2
    L10_2 = A1_2.unit
    L7_2(L8_2, L9_2, L10_2)
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L5_2 then
    L7_2 = A1_2.unit
    L8_2 = L7_2
    L7_2 = L7_2.remove_buff
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  return L6_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.buff_def
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = A1_2.buff_def
  L7_2 = {}
  L8_2 = L4_2[2]
  L7_2.MAGIC_SPEEDER = L8_2
  L8_2 = L4_2[1]
  L7_2.time = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.buff_def = L5_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.buff_def = L3_2
  return L5_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = 1
  if A3_2 then
    L7_2 = A1_2.unit
    L7_2 = L7_2.attribs
    L7_2 = L7_2.MAGIC_STRENGTH
    L8_2 = A3_2.attribs
    L8_2 = L8_2.MAGIC_STRENGTH
    if L7_2 > L8_2 then
      L7_2 = A1_2.unit
      L7_2 = L7_2.support_skills
      L7_2 = L7_2.TitanYmir_ult_support
      L8_2 = L7_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[2]
      L8_2 = L8_2 * 0.01
      L6_2 = L6_2 + L8_2
    end
  end
  L7_2 = L4_2 * L6_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.buff_def
  if L3_2 then
    L3_2 = 50
    L4_2 = 1
    L5_2 = 10 * L4_2
    L5_2 = L5_2 - 1
    L5_2 = L5_2 * 0.04
    L4_2 = 1 + L5_2
    L5_2 = A1_2.level
    L5_2 = L5_2 * L3_2
    L5_2 = L5_2 * L4_2
    L2_2 = L2_2 + L5_2
  end
  return L2_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.TitanYmir_ult
  L4_2 = L2_2
  L3_2 = L2_2.gs_by_damage_type
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L4_2 = L3_2 * L4_2
  L4_2 = L4_2 * 0.01
  L3_2 = L4_2 * 0.5
  return L3_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = 0
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.TitanYmir_ult
  if not L3_2 then
    return L2_2
  end
  L5_2 = A1_2
  L4_2 = A1_2.gs_by_damage_type
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 + L4_2
  L5_2 = A1_2
  L4_2 = A1_2.gs_by_knock
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 + L4_2
  L5_2 = A1_2
  L4_2 = A1_2.gs_by_buff
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 + L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L4_2 = L4_2 * 0.01
  L4_2 = L4_2 * 0.5
  L6_2 = L3_2
  L5_2 = L3_2.calc_events_multiplier
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.calc_aoe_multiplier
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 * L4_2
  L8_2 = L3_2
  L7_2 = L3_2.calc_track_multiplier
  L7_2 = L7_2(L8_2)
  L8_2 = 0.2
  L9_2 = L3_2.gs_cd
  if L9_2 then
    L10_2 = L3_2
    L9_2 = L3_2.calc_skill_portion
    L9_2 = L9_2(L10_2)
    L8_2 = L9_2
  end
  L9_2 = L2_2 * L5_2
  L9_2 = L9_2 * L6_2
  L2_2 = L9_2 * L7_2
  return L2_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.buff_def
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L5_2 = L5_2 * 0.01
  L6_2 = A2_2.attribs
  L6_2 = L6_2.MAGIC_STRENGTH
  L6_2 = L6_2 * L5_2
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = L4_2
  L9_2 = {}
  L10_2 = -L6_2
  L9_2.MAGIC_STRENGTH = L10_2
  L9_2.time = 999
  L7_2 = L7_2(L8_2, L9_2)
  A1_2.buff_def = L7_2
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  A1_2.buff_def = L4_2
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = Defs
  L9_2 = L9_2.buffs
  L9_2 = L9_2.by_id
  L10_2 = L1_1
  L9_2 = L9_2[L10_2]
  L10_2 = {}
  L10_2.MAGIC_STRENGTH = L6_2
  L11_2 = Defs
  L11_2 = L11_2.effects
  L11_2 = L11_2.by_name
  L11_2 = L11_2.Lightning_sp2
  L10_2.effect = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = Buff
  L9_2 = L9_2.create
  L10_2 = L8_2
  L11_2 = L3_2
  L12_2 = L3_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L3_2
  L10_2 = L3_2.add_buff
  L12_2 = L9_2
  L13_2 = L3_2
  L10_2(L11_2, L12_2, L13_2)
  return L7_2
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanYmir_atk
  L3_2 = A1_2.support_skills
  L3_2 = L3_2.TitanYmir_atk_support
  if L2_2 and L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = assert
    L6_2 = L2_2.def
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = L3_2.def
    L7_2 = L7_2.damage_type
    L6_2.damage_type = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
  end
end

L15_1 = titan
L16_1 = override_method
L17_1 = titan
L17_1 = L17_1.reset
L18_1 = L14_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.reset = L16_1
L15_1 = titan
L15_1 = L15_1.skills
L15_1 = L15_1.TitanYmir_ult
L16_1 = titan
L16_1 = L16_1.support_skills
L16_1 = L16_1.TitanYmir_ult_support
if L15_1 then
  L18_1 = L15_1
  L17_1 = L15_1.register_additional_buff
  L19_1 = L0_1
  L17_1(L18_1, L19_1)
  L18_1 = L15_1
  L17_1 = L15_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.HeroArchmage_ring_atk3
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L15_1.take_effect_at
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L15_1.take_effect_on
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L15_1.base_take_effect_on
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.base_take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L15_1.create_buff
  L19_1 = L7_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.create_buff = L17_1
  L17_1 = override_method
  L18_1 = L15_1.calc_events_multiplier
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.calc_events_multiplier = L17_1
  L17_1 = override_method
  L18_1 = L15_1.gs_by_buff
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.gs_by_buff = L17_1
  if L16_1 then
    L17_1 = override_method
    L18_1 = L15_1.power
    L19_1 = L8_1
    L17_1 = L17_1(L18_1, L19_1)
    L15_1.power = L17_1
    L17_1 = override_method
    L18_1 = L16_1.gs_by_damage_type
    L19_1 = L11_1
    L17_1 = L17_1(L18_1, L19_1)
    L16_1.gs_by_damage_type = L17_1
    L17_1 = override_method
    L18_1 = L16_1.calc_support_gs
    L19_1 = L12_1
    L17_1 = L17_1(L18_1, L19_1)
    L16_1.calc_support_gs = L17_1
  end
end
L17_1 = titan
L17_1 = L17_1.support_skills
L17_1 = L17_1.TitanYmir_atk_support
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L1_1
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.Lightning_sp2
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.create_buff
  L20_1 = L13_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.create_buff = L18_1
end
