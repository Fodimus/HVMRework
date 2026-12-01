local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = 1400
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.atk_goal = "HeroDragonRider_atk_goal"
L4_1.atk_bullet = "animation_HeroDragonRider_atk_bullet"
L4_1.atk3_goal = "HeroDragonRider_sp3_goal"
L4_1.atk3_bullet = "animation_HeroDragonRider_sp3_bullet"
L3_1.HeroDragonRider = L4_1
L4_1 = {}
L4_1.atk_goal = "HeroDragonRider_atk_goal"
L4_1.atk_bullet = "animation_HeroDragonRider_atk_bullet"
L4_1.atk3_goal = "HeroDragonRider_sp3_goal"
L4_1.atk3_bullet = "animation_HeroDragonRider_sp3_bullet"
L3_1.HeroDragonRider_epic_1 = L4_1
L4_1 = {}
L4_1.atk_goal = "HeroDragonRider_atk_goal"
L4_1.atk_bullet = "animation_HeroDragonRider_atk_bullet"
L4_1.atk3_goal = "HeroDragonRider_sp3_goal"
L4_1.atk3_bullet = "animation_HeroDragonRider_sp3_bullet"
L3_1.HeroDragonRider_epic_2 = L4_1
L4_1 = {}
L4_1.atk_goal = "HeroDragonRider_atk_goal"
L4_1.atk_bullet = "animation_HeroDragonRider_atk_bullet"
L4_1.atk3_goal = "HeroDragonRider_sp3_goal"
L4_1.atk3_bullet = "animation_HeroDragonRider_sp3_bullet"
L3_1.HeroDragonRider_epic_3 = L4_1
L4_1 = {}
L4_1.atk_goal = "HeroDragonRider_e4_atk_goal"
L4_1.atk_bullet = "animation_HeroDragonRider_e4_atk_bullet"
L4_1.atk3_goal = "HeroDragonRider_sp3_goal"
L4_1.atk3_bullet = "animation_HeroDragonRider_sp3_bullet"
L3_1.HeroDragonRider_epic_4 = L4_1
L4_1 = {}
L4_1.atk_goal = "HeroDragonRider_epic_5_atk_goal"
L4_1.atk_bullet = "animation_HeroDragonRider_epic_5_atk_bullet"
L4_1.atk3_goal = "HeroDragonRider_epic_5_sp3_goal"
L4_1.atk3_bullet = "animation_HeroDragonRider_epic_5_sp3_bullet"
L3_1.HeroDragonRider_epic_5 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDragonRider_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDragonRider_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.atk_goal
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
    L8_2 = L8_2.atk3_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.atk3_goal
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.atk3_goal
    L7_2.point_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  return
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroDragonRider_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroDragonRider_pasv2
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

function L8_1(A0_2, A1_2, A2_2)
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
  L3_2._ult_casting = true
  L6_2 = {}
  L3_2.affected_units = L6_2
  L3_2.step = 0
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.step
  L6_2 = L0_1
  L5_2 = L5_2 - L6_2
  L4_2.step = L5_2
end

function L10_1(A0_2, A1_2)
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
  L2_2._ult_casting = nil
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.affected_units = L3_2
  L2_2 = A1_2.unit
  L2_2.step = 0
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDragonRider_ult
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

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L4_2 = L4_2._ult_casting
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

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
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

function L16_1(A0_2, A1_2, A2_2, A3_2)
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
    L7_2 = nil
    if L5_2 then
      L7_2 = L5_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
  end
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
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
  L6_2 = L3_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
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
  L6_2 = L6_2.atk3_bullet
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
L20_1 = L20_1.HeroDragonRider_atk
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L24_1 = hero
  L24_1 = L24_1.def
  L24_1 = L24_1.skelet
  L24_1 = L3_1[L24_1]
  L24_1 = L24_1.atk_goal
  L23_1 = L23_1[L24_1]
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.preload_resources
  L23_1 = L18_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.preload_resources = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroDragonRider_ult
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L8_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L9_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
  L22_1 = override_method
  L23_1 = L21_1.update
  L24_1 = L12_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.update = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L10_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
  L22_1 = override_method
  L23_1 = L21_1.select_target
  L24_1 = L5_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.select_target = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
  L22_1 = hero
  L23_1 = override_method
  L24_1 = hero
  L24_1 = L24_1.on_end_battle
  L25_1 = L11_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.on_end_battle = L23_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroDragonRider_atk2
if L22_1 then
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L1_1
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L22_1.start
  L25_1 = L15_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.start = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_events_multiplier
  L25_1 = L14_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_events_multiplier = L23_1
  L23_1 = override_method
  L24_1 = L22_1.finish
  L25_1 = L17_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.finish = L23_1
  L23_1 = override_method
  L24_1 = L22_1.take_effect_at
  L25_1 = L16_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_at = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroDragonRider_atk3
if L23_1 then
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_effect
  L26_1 = Defs
  L26_1 = L26_1.effects
  L26_1 = L26_1.by_name
  L27_1 = hero
  L27_1 = L27_1.def
  L27_1 = L27_1.skelet
  L27_1 = L3_1[L27_1]
  L27_1 = L27_1.atk3_goal
  L26_1 = L26_1[L27_1]
  L24_1(L25_1, L26_1)
  L24_1 = override_method
  L25_1 = L20_1.preload_resources
  L26_1 = L19_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.preload_resources = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroDragonRider_pasv2
if L24_1 then
  L25_1 = override_method
  L26_1 = L21_1.power
  L27_1 = L6_1
  L25_1 = L25_1(L26_1, L27_1)
  L21_1.power = L25_1
  L25_1 = override_method
  L26_1 = L21_1.take_effect_on
  L27_1 = L7_1
  L25_1 = L25_1(L26_1, L27_1)
  L21_1.take_effect_on = L25_1
end
