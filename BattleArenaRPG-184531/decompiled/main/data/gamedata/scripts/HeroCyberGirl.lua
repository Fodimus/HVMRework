local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 35
L3_1 = {}
L4_1 = {}
L4_1.atk_impact = "HeroCyberGirl_atk_goal"
L4_1.sp2_impact = "HeroCyberGirl_sp2_goal"
L4_1.sp2_bullet = "animation_HeroCyberGirl_sp2_bullet"
L3_1.HeroCyberGirl = L4_1
L4_1 = {}
L4_1.atk_impact = "HeroCyberGirl_epic_1_atk_goal"
L4_1.sp2_impact = "HeroCyberGirl_epic_1_sp2_goal"
L4_1.sp2_bullet = "animation_HeroCyberGirl_epic_1_sp2_bullet"
L3_1.HeroCyberGirl_epic_1 = L4_1
L4_1 = {}
L4_1.atk_impact = "HeroCyberGirl_epic_2_atk_goal"
L4_1.sp2_impact = "HeroCyberGirl_epic_2_sp2_goal"
L4_1.sp2_bullet = "animation_HeroCyberGirl_epic_2_sp2_bullet"
L3_1.HeroCyberGirl_epic_2 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroCyberGirl_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroCyberGirl_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.atk_impact
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.atk_impact
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.sp2_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.sp2_impact
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.sp2_impact
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroCyberGirl_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroCyberGirl_pasv2
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_on
    L9_2 = A2_2
    L10_2 = A1_2.unit
    L7_2(L8_2, L9_2, L10_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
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
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.orig_position = L7_2
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
end

function L9_1(A0_2, A1_2, A2_2)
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

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = 65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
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
  else
    L8_2 = L4_2
    L7_2 = L4_2.get_affected_camp
    L10_2 = A1_2
    L9_2 = A1_2.affected_camp
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L9_2(L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L8_2 = {}
    L9_2 = {}
    L10_2 = ipairs
    L11_2 = L7_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = Engine
      L15_2 = L15_2.calc_distance_sq
      L16_2 = L14_2.position
      L17_2 = L4_2.position
      L15_2 = L15_2(L16_2, L17_2)
      L15_2 = L15_2 ^ 0.5
      L16_2 = A1_2.def
      L16_2 = L16_2.aoe_radius
      if L15_2 < L16_2 then
        L17_2 = A1_2
        L16_2 = A1_2.take_effect_on
        L18_2 = L14_2
        L19_2 = L4_2
        L16_2(L17_2, L18_2, L19_2)
        L17_2 = L14_2
        L16_2 = L14_2.is_stable
        L16_2 = L16_2(L17_2)
        if not L16_2 then
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L8_2
          L18_2 = L14_2
          L16_2(L17_2, L18_2)
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L9_2
          L18_2 = common
          L18_2 = L18_2.copy
          L19_2 = L14_2.position
          L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L18_2(L19_2)
          L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
        end
      end
    end
    L10_2 = #L8_2
    if 1 < L10_2 then
      L11_2 = math
      L11_2 = L11_2.min
      L12_2 = A1_2.def
      L12_2 = L12_2.script_args
      L12_2 = L12_2[1]
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L8_2[1]
      L12_2 = L12_2.position
      L13_2 = 1
      L14_2 = L11_2 - 1
      L15_2 = 1
      for L16_2 = L13_2, L14_2, L15_2 do
        L17_2 = L8_2[L16_2]
        L18_2 = L16_2 + 1
        L18_2 = L8_2[L18_2]
        L19_2 = Defs
        L19_2 = L19_2.buffs
        L19_2 = L19_2.by_id
        L20_2 = L2_1
        L19_2 = L19_2[L20_2]
        L20_2 = L1_1.create
        L21_2 = L19_2
        L22_2 = L17_2
        L23_2 = L4_2
        L20_2 = L20_2(L21_2, L22_2, L23_2)
        L22_2 = L17_2
        L21_2 = L17_2.add_buff
        L23_2 = L20_2
        L24_2 = L4_2
        L21_2(L22_2, L23_2, L24_2)
        L21_2 = L18_2.position
        L17_2.position = L21_2
      end
      L13_2 = L8_2[L11_2]
      L13_2.position = L12_2
    end
  end
end

function L11_1(A0_2, A1_2)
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

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_jumps
  L5_2 = 4
  L3_2(L4_2, L5_2)
  return L2_2
end

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L15_1(A0_2, A1_2, A2_2)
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

function L16_1(A0_2, A1_2, A2_2, A3_2)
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
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.orig_position = L7_2
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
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
      L10_2 = 65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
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

function L19_1(A0_2, A1_2, A2_2)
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
  L6_2 = L3_1[L3_2]
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L20_1 = hero
L21_1 = override_method
L22_1 = hero
L22_1 = L22_1.reset
L23_1 = L4_1
L21_1 = L21_1(L22_1, L23_1)
L20_1.reset = L21_1
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroCyberGirl_ult
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_buff
  L23_1 = L0_1
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.start
  L23_1 = L8_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.start = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_events_multiplier
  L23_1 = L7_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_events_multiplier = L21_1
  L21_1 = override_method
  L22_1 = L20_1.finish
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.finish = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.select_target
  L23_1 = L9_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.select_target = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroCyberGirl_atk
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L25_1 = hero
  L25_1 = L25_1.def
  L25_1 = L25_1.skelet
  L25_1 = L3_1[L25_1]
  L25_1 = L25_1.atk_impact
  L24_1 = L24_1[L25_1]
  L22_1(L23_1, L24_1)
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroCyberGirl_atk2
if L22_1 then
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_effect
  L25_1 = Defs
  L25_1 = L25_1.effects
  L25_1 = L25_1.by_name
  L26_1 = hero
  L26_1 = L26_1.def
  L26_1 = L26_1.skelet
  L26_1 = L3_1[L26_1]
  L26_1 = L26_1.sp2_impact
  L25_1 = L25_1[L26_1]
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L22_1.preload_resources
  L25_1 = L19_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.preload_resources = L23_1
  L23_1 = override_method
  L24_1 = L22_1.create_projectile
  L25_1 = L12_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.create_projectile = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_track_multiplier
  L25_1 = L13_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_track_multiplier = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroCyberGirl_atk3
if L23_1 then
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_buff
  L26_1 = L0_1
  L24_1(L25_1, L26_1)
  L24_1 = override_method
  L25_1 = L23_1.start
  L26_1 = L16_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.start = L24_1
  L24_1 = override_method
  L25_1 = L23_1.take_effect_at
  L26_1 = L17_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_at = L24_1
  L24_1 = override_method
  L25_1 = L23_1.calc_events_multiplier
  L26_1 = L14_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.calc_events_multiplier = L24_1
  L24_1 = override_method
  L25_1 = L23_1.finish
  L26_1 = L18_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.finish = L24_1
  L24_1 = override_method
  L25_1 = L23_1.select_target
  L26_1 = L15_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.select_target = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroCyberGirl_pasv2
if L24_1 then
  L25_1 = override_method
  L26_1 = L20_1.take_effect_on
  L27_1 = L6_1
  L25_1 = L25_1(L26_1, L27_1)
  L20_1.take_effect_on = L25_1
  L25_1 = override_method
  L26_1 = L20_1.power
  L27_1 = L5_1
  L25_1 = L25_1(L26_1, L27_1)
  L20_1.power = L25_1
end
