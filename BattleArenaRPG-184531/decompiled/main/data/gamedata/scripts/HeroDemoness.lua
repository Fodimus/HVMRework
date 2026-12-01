local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.atk_bullet = "animation_Demoness_knife"
L3_1.red_atk = "animation_Demoness_red_knife"
L2_1.HeroDemoness = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_Demoness_rare_1_knife"
L3_1.red_atk = "animation_Demoness_rare_1_red_knife"
L2_1.HeroDemoness_rare_1 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDemoness_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDemoness_atk4
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.red_atk
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.attack_counter
  if 1 < L3_2 then
    L4_2 = A1_2.target
    return L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.unit
  if L4_2 then
    L7_2 = L4_2
    L6_2 = L4_2.is_force_target
    L8_2 = L5_2.position
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      A1_2.target = L4_2
      return L4_2
    end
  end
  L6_2 = A1_2.def
  L6_2 = L6_2.base_value
  L7_2 = A1_2.def
  L7_2 = L7_2.plus_mul
  L8_2 = L5_2.attribs
  L9_2 = A1_2.def
  L9_2 = L9_2.plus_attr
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2 * L8_2
  L6_2 = L6_2 + L7_2
  L6_2 = L6_2 * 2
  if L4_2 then
    L7_2 = L4_2.hp
    if L7_2 then
      goto lbl_37
    end
  end
  L7_2 = 0
  ::lbl_37::
  L8_2 = L4_2
  if L6_2 > L7_2 then
    L10_2 = L5_2
    L9_2 = L5_2.get_affected_camp
    L11_2 = L5_2.opp_camp
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.hp
      if L7_2 < L15_2 then
        L15_2 = L14_2.hp
        if L6_2 >= L15_2 then
          L8_2 = L14_2
          L7_2 = L14_2.hp
        end
      end
    end
  end
  A1_2.target = L8_2
  return L8_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    L7_2 = A1_2.target
    A1_2.orig_target = L7_2
    if L5_2 then
      L7_2 = L4_2.direction
      A1_2.init_dir = L7_2
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -60
      L11_2 = 1
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  elseif L6_2 == 2 then
    L7_2 = A1_2.orig_target
    A1_2.target = L7_2
    L7_2 = nil
    L8_2 = A1_2.orig_target
    if L8_2 then
      L8_2 = A1_2.target
      L7_2 = L8_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L7_2 = A1_2.def
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2
    L10_2 = {}
    L10_2.aoe_origin = "target"
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L11_2 = L11_2.Dawn_red_explosion
    L10_2.impact_effect = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    A1_2.def = L8_2
    L9_2 = A1_2
    L8_2 = A1_2.set_aoe_shape_function
    L8_2(L9_2)
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = A1_2.target
    L10_2 = L10_2.position
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
    A1_2.def = L7_2
    L9_2 = A1_2
    L8_2 = A1_2.set_aoe_shape_function
    L8_2(L9_2)
    L8_2 = {}
    L9_2 = L4_2.orig_position
    L9_2 = L9_2[1]
    L10_2 = L4_2.orig_position
    L10_2 = L10_2[2]
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L4_2.position = L8_2
    L8_2 = A1_2.init_dir
    if not L8_2 then
      L8_2 = L4_2.direction
    end
    L4_2.direction = L8_2
    A1_2.init_dir = nil
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.orig_position = L5_2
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

function L7_1(A0_2, A1_2)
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

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2
  L6_2 = {}
  L6_2.aoe_origin = "target"
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.Dawn_red_explosion
  L6_2.impact_effect = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  A1_2.def = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 + L4_2
  A1_2.def = L3_2
  return L2_2
end

L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroDemoness_ult
L12_1 = L10_1
L11_1 = L10_1.register_additional_effect
L13_1 = Defs
L13_1 = L13_1.effects
L13_1 = L13_1.by_name
L13_1 = L13_1.Dawn_red_explosion
L11_1(L12_1, L13_1)
L12_1 = L10_1
L11_1 = L10_1.register_additional_buff
L13_1 = L0_1
L11_1(L12_1, L13_1)
L11_1 = override_method
L12_1 = L10_1.start
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.start = L11_1
L11_1 = override_method
L12_1 = L10_1.select_target
L13_1 = L4_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.select_target = L11_1
L11_1 = override_method
L12_1 = L10_1.take_effect_at
L13_1 = L5_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.take_effect_at = L11_1
L11_1 = override_method
L12_1 = L10_1.calc_events_multiplier
L13_1 = L8_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.calc_events_multiplier = L11_1
L11_1 = override_method
L12_1 = L10_1.calc_gs
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.calc_gs = L11_1
L11_1 = override_method
L12_1 = L10_1.finish
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.finish = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A3_2 == A1_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A1_2.skills
      L4_2 = L4_2.HeroDemoness_atk2
      if L4_2 then
        L4_2.cd_remaining = 0
      end
    end
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.def
  L5_2 = A1_2.unit
  if A2_2 <= 0 then
    L6_2 = A1_2.refraction
    if L6_2 then
      L6_2 = A1_2.refraction
      if L6_2 <= 0 then
        L7_2 = L5_2
        L6_2 = L5_2.remove_buff
        L8_2 = A1_2
        L6_2(L7_2, L8_2)
      end
    end
    L6_2 = 0
    return L6_2
  end
  L6_2 = A1_2.shield
  if L6_2 then
    L6_2 = false
    L7_2 = L4_2.shield_type
    L8_2 = Buff
    L8_2 = L8_2.is_shield_affected
    L9_2 = L7_2
    L10_2 = A3_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = A1_2
      L8_2 = A1_2.add_absorb_stat
      L10_2 = A2_2
      L8_2(L9_2, L10_2)
      L8_2 = A1_2.shield
      L8_2 = L8_2 - A2_2
      A1_2.shield = L8_2
      L8_2 = A1_2.shield
      L9_2 = A1_2.refraction
      L9_2 = L9_2 - 1
      A1_2.refraction = L9_2
      L9_2 = L4_2.shield_value
      A1_2.shield = L9_2
      L9_2 = A1_2.refraction
      if L9_2 <= 0 then
        L10_2 = L5_2
        L9_2 = L5_2.remove_buff
        L11_2 = A1_2
        L9_2(L10_2, L11_2)
      end
      L9_2 = L5_2.skills
      L9_2 = L9_2.HeroDemoness_atk2
      L9_2 = L9_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[3]
      L11_2 = L5_2
      L10_2 = L5_2.take_heal
      L12_2 = L9_2
      L13_2 = "mp"
      L14_2 = L5_2
      L10_2(L11_2, L12_2, L13_2, L14_2)
      if L8_2 < 0 then
        L10_2 = -L8_2
        return L10_2
      end
      L10_2 = {}
      L11_2 = Constants
      L11_2 = L11_2.shield_type
      L11_2 = L11_2.phisical
      L10_2[L11_2] = "physical_immune"
      L11_2 = Constants
      L11_2 = L11_2.shield_type
      L11_2 = L11_2.magic
      L10_2[L11_2] = "magic_immune"
      L11_2 = Constants
      L11_2 = L11_2.shield_type
      L11_2 = L11_2.all
      L10_2[L11_2] = "immune"
      L11_2 = L10_2[L7_2]
      if not L11_2 then
        L11_2 = "immune"
      end
      L13_2 = L5_2
      L12_2 = L5_2.add_info_popup
      L14_2 = {}
      L14_2.field = "damage"
      L15_2 = "battle.popup."
      L16_2 = L11_2
      L15_2 = L15_2 .. L16_2
      L14_2.key = L15_2
      L12_2(L13_2, L14_2)
      L12_2 = 0
      return L12_2
    end
  end
  return A2_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L3_2.refraction = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_damaged
  L6_2 = L12_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_damaged = L4_2
  return L3_2
end

L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroDemoness_atk2
if L14_1 then
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.handle_unit_die_event
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.handle_unit_die_event = L16_1
  L15_1 = override_method
  L16_1 = L14_1.create_buff
  L17_1 = L13_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.create_buff = L15_1
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.target
  if A3_2 ~= L6_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[2]
    L6_2 = L4_2 * L6_2
    L6_2 = L6_2 / 100
    L7_2 = L5_2
    return L6_2, L7_2
  else
    L6_2 = L4_2
    L7_2 = L5_2
    return L6_2, L7_2
  end
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 200
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L3_2 = L3_2 * L2_2
  L5_2 = A1_2
  L4_2 = A1_2.calc_events_multiplier
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.calc_aoe_multiplier
  L5_2 = L5_2(L6_2)
  L7_2 = A1_2
  L6_2 = A1_2.calc_track_multiplier
  L6_2 = L6_2(L7_2)
  L8_2 = A1_2
  L7_2 = A1_2.calc_skill_portion
  L7_2 = L7_2(L8_2)
  L8_2 = L3_2 * L4_2
  L8_2 = L8_2 * L5_2
  L8_2 = L8_2 * L7_2
  L3_2 = L8_2 * L6_2
  return L3_2
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L2_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L2_1[L3_2]
  L6_2 = L6_2.red_atk
  L4_2(L5_2, L6_2)
end

L19_1 = hero
L20_1 = override_method
L21_1 = hero
L21_1 = L21_1.reset
L22_1 = L3_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.reset = L20_1
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroDemoness_atk
if L19_1 then
  L20_1 = override_method
  L21_1 = L19_1.preload_resources
  L22_1 = L17_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.preload_resources = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroDemoness_atk4
if L20_1 then
  L21_1 = override_method
  L22_1 = L20_1.power
  L23_1 = L15_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.power = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_gs
  L23_1 = L16_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_gs = L21_1
  L21_1 = override_method
  L22_1 = L20_1.preload_resources
  L23_1 = L18_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.preload_resources = L21_1
end
