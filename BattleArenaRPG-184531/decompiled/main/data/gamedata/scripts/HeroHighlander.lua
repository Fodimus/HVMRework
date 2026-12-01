local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = {}
L1_1 = {}
L1_1.atk_fireball = "animation_HeroHighlander_bullet"
L1_1.atk_goal = "HeroHighlander_explosion"
L1_1.sp1_goal = "HeroHighlander_sp1_lighting"
L1_1.sp3_clone = "HeroHighlander_explosion_sp3"
L0_1.HeroHighlander = L1_1
L1_1 = {}
L1_1.atk_fireball = "animation_HeroHighlander_rare_1_bullet"
L1_1.atk_goal = "HeroHighlander_rare_1_goal"
L1_1.sp1_goal = "HeroHighlander_rare_1_sp1"
L1_1.sp3_clone = "HeroHighlander_rare_1_goal_sp3"
L0_1.HeroHighlander_rare_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroHighlander_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.atk_fireball
    L6_2.tile_art = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.atk_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.def
  L5_2 = A1_2.unit
  L5_2 = L5_2.skills
  L5_2 = L5_2.HeroHighlander_pasv
  if not L5_2 then
    L6_2 = A1_2.set_new_aoe
    if not L6_2 then
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = L4_2
      L8_2 = {}
      L8_2.aoe_origin = ""
      L8_2.aoe_form = ""
      L8_2.aoe_radius = 0
      L6_2 = L6_2(L7_2, L8_2)
      A1_2.def = L6_2
      A1_2.set_new_aoe = true
    end
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.skills
  L4_2 = L4_2.HeroHighlander_pasv
  if L4_2 then
    L5_2 = L4_2.def
    L5_2 = L5_2.base_value
    L2_2 = L2_2 + L5_2
  end
  return L2_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.reset_unit_manually_casting
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = A1_2.def
  L4_2 = A1_2.attack_counter
  L5_2 = A1_2.unit
  L7_2 = A1_2
  L6_2 = A1_2.on_attack_frame_select_target
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    return
  end
  L6_2 = A1_2.manual_target
  if not L6_2 then
    L6_2 = A1_2.target
  end
  if 2 <= L4_2 and L4_2 <= 8 then
    L7_2 = A1_2.target_ult
    if L7_2 == L6_2 then
      L8_2 = A1_2
      L7_2 = A1_2.do_attack
      L9_2 = A0_2
      L10_2 = A1_2
      L7_2(L8_2, L9_2, L10_2)
      if L4_2 == 8 then
        L7_2 = 10002
        L8_2 = Defs
        L8_2 = L8_2.buffs
        L8_2 = L8_2.by_id
        L8_2 = L8_2[L7_2]
        L9_2 = Buff
        L9_2 = L9_2.create
        L10_2 = L8_2
        L11_2 = A1_2.target_ult
        L12_2 = L5_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L10_2 = A1_2.target_ult
        L11_2 = L10_2
        L10_2 = L10_2.add_buff
        L12_2 = L9_2
        L13_2 = L5_2
        L10_2(L11_2, L12_2, L13_2)
      end
  end
  elseif L4_2 == 1 then
    L7_2 = L5_2.def
    L7_2 = L7_2.skelet
    A1_2.target_ult = L6_2
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L3_2
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = L0_1[L7_2]
    L12_2 = L12_2.sp1_goal
    L11_2 = L11_2[L12_2]
    L10_2.impact_effect = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    A1_2.def = L8_2
    L9_2 = A1_2
    L8_2 = A1_2.do_attack
    L10_2 = A0_2
    L11_2 = A1_2
    L8_2(L9_2, L10_2, L11_2)
    A1_2.def = L3_2
    L8_2 = A1_2.target_ult
    L8_2 = L8_2.mp
    if L8_2 then
      L8_2 = A1_2.target_ult
      L8_2 = L8_2.mp
      if 0 < L8_2 then
        L8_2 = A1_2.target_ult
        L9_2 = L8_2
        L8_2 = L8_2.take_damage
        L10_2 = {}
        L10_2.amount = L2_2
        L11_2 = Constants
        L11_2 = L11_2.damage_type
        L11_2 = L11_2.holy
        L10_2.damage_type = L11_2
        L10_2.field = "mp"
        L11_2 = A1_2.unit
        L10_2.source = L11_2
        L8_2(L9_2, L10_2)
      end
    end
    L8_2 = 237
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    L10_2 = Buff
    L10_2 = L10_2.create
    L11_2 = L9_2
    L12_2 = L5_2
    L13_2 = L5_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = L5_2
    L11_2 = L5_2.add_buff
    L13_2 = L10_2
    L14_2 = L5_2
    L11_2(L12_2, L13_2, L14_2)
  end
  if L4_2 == 8 then
    L7_2 = A1_2.target_ult
    if L7_2 then
      L7_2 = A1_2.target_ult
      L8_2 = L7_2
      L7_2 = L7_2.is_alive
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        L7_2 = 10001
        L8_2 = Defs
        L8_2 = L8_2.buffs
        L8_2 = L8_2.by_id
        L8_2 = L8_2[L7_2]
        L9_2 = A1_2.buff_def
        A1_2.buff_def = L8_2
        L11_2 = L5_2
        L10_2 = L5_2.add_buff
        L13_2 = A1_2
        L12_2 = A1_2.create_buff
        L14_2 = L5_2
        L15_2 = true
        L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2, L15_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        A1_2.buff_def = L9_2
      end
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.battle
    L2_2 = L2_2.delegate
    if L2_2 then
      L2_2 = A1_2.unit
      L4_2 = A1_2
      L3_2 = A1_2.select_target
      L5_2 = nil
      L3_2 = L3_2(L4_2, L5_2)
      A1_2.target_atk3 = L3_2
      L4_2 = {}
      if L3_2 then
        L5_2 = L2_2.def
        L5_2 = L5_2.skelet
        L6_2 = {}
        L7_2 = L3_2.position
        L7_2 = L7_2[1]
        L8_2 = L3_2.position
        L8_2 = L8_2[2]
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L4_2 = L6_2
        L6_2 = {}
        L7_2 = Defs
        L7_2 = L7_2.effects
        L7_2 = L7_2.by_name
        L8_2 = L0_1[L5_2]
        L8_2 = L8_2.sp3_clone
        L7_2 = L7_2[L8_2]
        L6_2.def = L7_2
        L6_2.origin = L4_2
        L7_2 = L2_2.battle
        L7_2 = L7_2.delegate
        L8_2 = L7_2
        L7_2 = L7_2.add_effect
        L9_2 = L6_2
        L7_2 = L7_2(L8_2, L9_2)
        A1_2.mirror1 = L7_2
      end
  end
  else
    L2_2 = A1_2.attack_counter
    if L2_2 == 2 then
      L2_2 = A1_2.target_atk3
      if L2_2 then
        L2_2 = A1_2.target_atk3
        L3_2 = L2_2
        L2_2 = L2_2.is_alive
        L2_2 = L2_2(L3_2)
        if L2_2 then
          L2_2 = A0_2
          L3_2 = A1_2
          L4_2 = A1_2.target_atk3
          L4_2 = L4_2.position
          L2_2(L3_2, L4_2)
          A1_2.target_atk3 = nil
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 * 0.3
  return L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroHighlander_ult
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.def
  L5_2 = L5_2.aoe_radius
  if not L5_2 or L5_2 == 0 then
    L5_2 = 50
  end
  if 0 < L5_2 then
    L6_2 = L5_2 - 50
    L6_2 = L6_2 * 0.25
    L5_2 = 50 + L6_2
  end
  L5_2 = L5_2 / 50
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 0
  L8_2 = L5_2 - 1
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2 * L6_2
  L7_2 = L3_2 + L7_2
  return L7_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroHighlander_ult
  L3_2 = A0_2
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  return L3_2
end

function L10_1(A0_2, A1_2, A2_2)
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
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.atk_fireball
  L4_2(L5_2, L6_2)
end

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.reset
L14_1 = L1_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.reset = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroHighlander_atk
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L0_1[L15_1]
  L15_1 = L15_1.atk_goal
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.preload_resources
  L14_1 = L10_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.preload_resources = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroHighlander_ult
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_buff
  L15_1 = 10001
  L13_1(L14_1, L15_1)
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.sp1_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.start
  L15_1 = L2_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.start = L13_1
  L13_1 = override_method
  L14_1 = L12_1.on_attack_frame
  L15_1 = L4_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.on_attack_frame = L13_1
  L13_1 = override_method
  L14_1 = L12_1.gs_by_damage_type
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.gs_by_damage_type = L13_1
  L13_1 = override_method
  L14_1 = L12_1.calc_aoe_multiplier
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_aoe_multiplier = L13_1
  L13_1 = hero
  L13_1 = L13_1.skills
  L13_1 = L13_1.HeroHighlander_pasv
  if L13_1 then
    L14_1 = override_method
    L15_1 = L12_1.power
    L16_1 = L3_1
    L14_1 = L14_1(L15_1, L16_1)
    L12_1.power = L14_1
    L14_1 = override_method
    L15_1 = L13_1.calc_events_multiplier
    L16_1 = L9_1
    L14_1 = L14_1(L15_1, L16_1)
    L13_1.calc_events_multiplier = L14_1
    L14_1 = override_method
    L15_1 = L13_1.calc_gs
    L16_1 = L8_1
    L14_1 = L14_1(L15_1, L16_1)
    L13_1.calc_gs = L14_1
  end
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroHighlander_atk3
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
  L17_1 = L17_1.sp3_clone
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
end
