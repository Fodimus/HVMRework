local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1
L0_1 = 2.33333
L1_1 = 0.0333333
L2_1 = {}
L2_1.robot = "robot"
L2_1.girl = "girl"
L3_1 = {}
L3_1.HeroMech = "HeroMech_Girl"
L3_1.HeroMech_rare_1 = "HeroMech_Girl_rare_1"
L3_1.HeroMech_epic_1 = "HeroMech_Girl_epic_1"
L3_1.HeroMech_epic_2 = "HeroMech_Girl_epic_2"
L3_1.HeroMech_epic_3 = "HeroMech_Girl_epic_3"
L3_1.HeroMech_epic_4 = "HeroMech_Girl_epic_4"
L3_1.HeroMech_epic_5 = "HeroMech_Girl_epic_5"
L4_1 = {}
L4_1.robot_die = "robot_die"
L4_1.effect_atk5_appear = "effect_atk5_appear"
L4_1.damage_atk5 = "damage_atk5"
L4_1.girl_appear = "girl_appear"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroMech_atk
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroMech_atk2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroMech_atk3
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroMech_atk4
  L6_2 = A1_2.proto
  L6_2 = L6_2.active_skin
  L7_2 = L6_2 and L6_2 == 333 or L6_2 == 3331 or L6_2 == 3332
  L8_2 = L6_2 or L8_2
  L8_2 = L6_2 and L6_2 == 3333
  L9_2 = L6_2 or L9_2
  L9_2 = L6_2 and L6_2 == 3334
  if L7_2 and L5_2 then
    L10_2 = L5_2.def
    L11_2 = common
    L11_2 = L11_2.wraptable
    L12_2 = L10_2
    L13_2 = {}
    L14_2 = Defs
    L14_2 = L14_2.effects
    L14_2 = L14_2.by_name
    L14_2 = L14_2.HeroMech_epic1_sp5_explosion
    L13_2.impact_effect = L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L5_2.def = L11_2
  elseif L8_2 or L9_2 then
    if L2_2 then
      L10_2 = L2_2.def
      L11_2 = common
      L11_2 = L11_2.wraptable
      L12_2 = L10_2
      L13_2 = {}
      L14_2 = Defs
      L14_2 = L14_2.effects
      L14_2 = L14_2.by_name
      L14_2 = L14_2.HeroPirate_epic1_Attack_explosion
      L13_2.impact_effect = L14_2
      L11_2 = L11_2(L12_2, L13_2)
      L2_2.def = L11_2
    end
    if L3_2 then
      L10_2 = L3_2.def
      L11_2 = common
      L11_2 = L11_2.wraptable
      L12_2 = L10_2
      L13_2 = {}
      L14_2 = Defs
      L14_2 = L14_2.effects
      L14_2 = L14_2.by_name
      L14_2 = L14_2.HeroPirate_epic1_Attack_explosion
      L13_2.impact_effect = L14_2
      L11_2 = L11_2(L12_2, L13_2)
      L3_2.def = L11_2
    end
    if L4_2 then
      L10_2 = L4_2.def
      L11_2 = common
      L11_2 = L11_2.wraptable
      L12_2 = L10_2
      L13_2 = {}
      L14_2 = Defs
      L14_2 = L14_2.effects
      L14_2 = L14_2.by_name
      L14_2 = L14_2.HeroPirate_epic1_Sp3_explosion
      L13_2.impact_effect = L14_2
      L11_2 = L11_2(L12_2, L13_2)
      L4_2.def = L11_2
    end
    if L5_2 then
      L10_2 = L5_2.def
      L11_2 = common
      L11_2 = L11_2.wraptable
      L12_2 = L10_2
      L13_2 = {}
      if L8_2 then
        L14_2 = Defs
        L14_2 = L14_2.effects
        L14_2 = L14_2.by_name
        L14_2 = L14_2.HeroMech_epic4_sp5_explosion
        if L14_2 then
          goto lbl_118
        end
      end
      L14_2 = Defs
      L14_2 = L14_2.effects
      L14_2 = L14_2.by_name
      L14_2 = L14_2.HeroMech_epic5_sp5_explosion
      ::lbl_118::
      L13_2.impact_effect = L14_2
      L11_2 = L11_2(L12_2, L13_2)
      L5_2.def = L11_2
    end
  end
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.remove_all_buffs
  L1_2(L2_2)
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L1_2 = L1_2.effects
    if L1_2 then
      L1_2 = A0_2.delegate
      L1_2 = L1_2.effects
      L2_2 = L1_2
      L1_2 = L1_2.destroy_all
      L1_2(L2_2)
    end
  end
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "birth"
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.walk_velocity = L1_2
  L1_2 = 415
  L2_2 = Defs
  L2_2 = L2_2.buffs
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L4_2 = A0_2
  L3_2 = A0_2.add_buff
  L5_2 = L2_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_action
  L5_2 = "Death"
  L6_2 = false
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.change_state
  L5_2 = Constants
  L5_2 = L5_2.unit_state
  L5_2 = L5_2.birth
  L3_2(L4_2, L5_2)
  A0_2.death_timer = 0
  L3_2 = L4_1.robot_die
  A0_2.state_changing_skelet = L3_2
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.def
  L1_2 = L1_2.skelet
  L1_2 = L3_1[L1_2]
  L2_2 = common
  L2_2 = L2_2.wraptable
  L3_2 = A0_2.def
  L4_2 = {}
  L4_2.skelet = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.def = L2_2
  L2_2 = A0_2.hp_crit_coef
  L3_2 = A0_2.attribs
  L3_2 = L3_2.HP
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2.hp
  if L2_2 > L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.set_hp
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.self_camp
  if L3_2 == 1 then
    L3_2 = {}
    L4_2 = A0_2.appear_position
    L4_2 = 0 + L4_2
    L5_2 = A0_2.position
    L5_2 = L5_2[2]
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    if L3_2 then
      goto lbl_38
    end
  end
  L3_2 = {}
  L4_2 = A0_2.appear_position
  L4_2 = 800 - L4_2
  L5_2 = A0_2.position
  L5_2 = L5_2[2]
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  ::lbl_38::
  A0_2.position = L3_2
  L3_2 = A0_2.self_camp
  A0_2.direction = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.change_unit_skeleton
  L5_2 = 1
  L6_2 = L1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L2_1.girl
  A0_2.state_hero_skelet = L3_2
  L3_2 = A0_2.delegate
  if L3_2 then
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.start_animation
    L5_2 = "Appear"
    L6_2 = false
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_animation
    L5_2 = "Idle"
    L6_2 = true
    L3_2(L4_2, L5_2, L6_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.change_state
  L5_2 = Constants
  L5_2 = L5_2.unit_state
  L5_2 = L5_2.idle
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.skills
  L3_2 = L3_2.HeroMech_atk
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2.def
  L6_2 = {}
  L7_2 = L3_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2.max_range = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.def = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.remove_buff_by_id
  L6_2 = 415
  L4_2(L5_2, L6_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.changed_skelet
  if not L4_2 then
    L3_2.changed_skelet = true
    L4_2 = L6_1
    L5_2 = L3_2
    L4_2(L5_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.hp
  L4_2 = A1_2.attribs
  L4_2 = L4_2.HP
  L3_2 = L3_2 / L4_2
  L4_2 = A1_2.hp_crit_coef
  if L3_2 <= L4_2 then
    L4_2 = A1_2.need_changed_skelet
    if not L4_2 then
      A1_2.need_changed_skelet = true
      L4_2 = A1_2.current_skill
      if L4_2 then
        L4_2 = A1_2.current_skill
        L5_2 = override_method
        L6_2 = A1_2.current_skill
        L6_2 = L6_2.finish
        L7_2 = L8_1
        L5_2 = L5_2(L6_2, L7_2)
        L4_2.finish = L5_2
        L4_2 = 415
        L5_2 = Defs
        L5_2 = L5_2.buffs
        L5_2 = L5_2.by_id
        L5_2 = L5_2[L4_2]
        L7_2 = A1_2
        L6_2 = A1_2.add_buff
        L8_2 = L5_2
        L9_2 = A1_2
        L6_2(L7_2, L8_2, L9_2)
      else
        A1_2.changed_skelet = true
        L4_2 = L6_1
        L5_2 = A1_2
        L4_2(L5_2)
      end
    end
  end
  L4_2 = A1_2.state_changing_skelet
  L5_2 = L4_1.robot_die
  if L4_2 == L5_2 then
    L4_2 = A1_2.death_timer
    L5_2 = L0_1
    if L4_2 < L5_2 then
      L4_2 = A1_2.death_timer
      L4_2 = L4_2 + A2_2
      A1_2.death_timer = L4_2
  end
  else
    L4_2 = A1_2.state_changing_skelet
    L5_2 = L4_1.robot_die
    if L4_2 == L5_2 then
      L4_2 = A1_2.death_timer
      if L4_2 then
        L4_2 = A1_2.need_cast_atk5
        if L4_2 then
          L4_2 = L4_1.effect_atk5_appear
          A1_2.state_changing_skelet = L4_2
          L4_2 = Defs
          L4_2 = L4_2.effects
          L4_2 = L4_2.by_name
          L4_2 = L4_2.HeroMech_green_fx
          L5_2 = A1_2.skills
          L5_2 = L5_2.HeroMech_atk4
          L6_2 = A1_2.proto
          L6_2 = L6_2.active_skin
          L7_2 = L6_2 and L6_2 == 333 or L6_2 == 3331 or L6_2 == 3332
          L8_2 = L6_2 or L8_2
          L8_2 = L6_2 and L6_2 == 3333
          L9_2 = L6_2 or L9_2
          L9_2 = L6_2 and L6_2 == 3334
          if L7_2 and L5_2 then
            L10_2 = Defs
            L10_2 = L10_2.effects
            L10_2 = L10_2.by_name
            L4_2 = L10_2.HeroMech_epic1_sp5_fx
          elseif L8_2 and L5_2 then
            L10_2 = Defs
            L10_2 = L10_2.effects
            L10_2 = L10_2.by_name
            L4_2 = L10_2.HeroMech_epic4_sp5_fx
          elseif L9_2 and L5_2 then
            L10_2 = Defs
            L10_2 = L10_2.effects
            L10_2 = L10_2.by_name
            L4_2 = L10_2.HeroMech_epic5_sp5_fx
          end
          L10_2 = {}
          L10_2.def = L4_2
          L11_2 = common
          L11_2 = L11_2.copy
          L12_2 = A1_2.position
          L11_2 = L11_2(L12_2)
          L10_2.origin = L11_2
          L11_2 = A1_2.battle
          L11_2 = L11_2.delegate
          if L11_2 then
            L11_2 = A1_2.battle
            L11_2 = L11_2.delegate
            L12_2 = L11_2
            L11_2 = L11_2.add_effect
            L13_2 = L10_2
            L11_2(L12_2, L13_2)
          end
          A1_2.damage_atk5 = 0
      end
    end
    else
      L4_2 = A1_2.state_changing_skelet
      L5_2 = L4_1.effect_atk5_appear
      if L4_2 == L5_2 then
        L4_2 = A1_2.damage_atk5
        L5_2 = L1_1
        if L4_2 < L5_2 then
          L4_2 = A1_2.damage_atk5
          L4_2 = L4_2 + A2_2
          A1_2.damage_atk5 = L4_2
      end
      else
        L4_2 = A1_2.state_changing_skelet
        L5_2 = L4_1.effect_atk5_appear
        if L4_2 == L5_2 then
          L4_2 = L4_1.damage_atk5
          A1_2.state_changing_skelet = L4_2
          L4_2 = A1_2.skills
          L4_2 = L4_2.HeroMech_atk4
          L6_2 = L4_2
          L5_2 = L4_2.do_attack
          L5_2(L6_2)
        else
          L4_2 = A1_2.state_changing_skelet
          L5_2 = L4_1.damage_atk5
          if L4_2 == L5_2 then
            L4_2 = L4_1.girl_appear
            A1_2.state_changing_skelet = L4_2
            A1_2.death_timer = nil
            A1_2.damage_atk5 = nil
            L4_2 = L7_1
            L5_2 = A1_2
            L4_2(L5_2)
          else
            L4_2 = A1_2.state_changing_skelet
            L5_2 = L4_1.robot_die
            if L4_2 == L5_2 then
              L4_2 = A1_2.death_timer
              if L4_2 then
                L4_2 = A1_2.need_cast_atk5
                if not L4_2 then
                  L4_2 = L4_1.girl_appear
                  A1_2.state_changing_skelet = L4_2
                  A1_2.death_timer = nil
                  L4_2 = L7_1
                  L5_2 = A1_2
                  L4_2(L5_2)
                end
              end
            end
          end
        end
      end
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.def
  L3_2 = A1_2.attack_counter
  if L3_2 == 0 then
    L4_2 = hero
    L4_2 = L4_2.state_hero_skelet
    L5_2 = L2_1.robot
    if L4_2 == L5_2 then
      L4_2 = A1_2.def
      L5_2 = common
      L5_2 = L5_2.wraptable
      L6_2 = L2_2
      L7_2 = {}
      L8_2 = Constants
      L8_2 = L8_2.skill_track_type
      L8_2 = L8_2.basic
      L7_2.track_type = L8_2
      L7_2.tile_art = ""
      L7_2.tile_gravity = 0
      L7_2.tile_height = 0
      L7_2.tile_speed_xy = 0
      L7_2.tile_speed_z = 0
      L7_2.aoe_origin = "self"
      L7_2.aoe_form = "halfcircle"
      L8_2 = A1_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[2]
      L7_2.aoe_radius = L8_2
      L5_2 = L5_2(L6_2, L7_2)
      A1_2.def = L5_2
      L6_2 = A1_2
      L5_2 = A1_2.set_aoe_shape_function
      L5_2(L6_2)
      L5_2 = A0_2
      L6_2 = A1_2
      L5_2(L6_2)
      A1_2.def = L2_2
      L6_2 = A1_2
      L5_2 = A1_2.set_aoe_shape_function
      L5_2(L6_2)
  end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L4_2(L5_2)
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.skill
  L3_2 = L3_2.target
  if not L3_2 then
    return
  end
  L4_2 = L2_2.height
  L5_2 = L2_2.z_speed
  L6_2 = A1_2.def
  L6_2 = L6_2.tile_gravity
  L7_2 = 0.5 * L6_2
  L8_2 = L5_2
  L9_2 = L4_2
  L10_2 = L8_2 ^ 2
  L11_2 = 4 * L7_2
  L11_2 = L11_2 * L9_2
  L10_2 = L10_2 - L11_2
  L11_2 = -L8_2
  L12_2 = L10_2 ^ 0.5
  L11_2 = L11_2 - L12_2
  L12_2 = 2 * L7_2
  L11_2 = L11_2 / L12_2
  L12_2 = L3_2.position
  L13_2 = Engine
  L13_2 = L13_2.vec_sub
  L14_2 = L12_2
  L15_2 = A1_2.unit
  L15_2 = L15_2.position
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = Engine
  L14_2 = L14_2.vec_mult
  L15_2 = L13_2
  L16_2 = 1 / L11_2
  L14_2 = L14_2(L15_2, L16_2)
  L2_2.velocity = L14_2
  L14_2 = A1_2.target
  L14_2 = L14_2.battle
  L15_2 = L14_2
  L14_2 = L14_2.add_projectile
  L16_2 = L2_2
  L14_2(L15_2, L16_2)
  L14_2 = nil
  return L14_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = hero
  L5_2 = L5_2.state_hero_skelet
  L6_2 = L2_1.girl
  if L5_2 == L6_2 then
    L5_2 = A1_2.target
    if A2_2 == L5_2 then
      L5_2 = Defs
      L5_2 = L5_2.effects
      L5_2 = L5_2.by_name
      L5_2 = L5_2.HeroMech_Grenade_Explosion
      L6_2 = A1_2.unit
      L6_2 = L6_2.proto
      L6_2 = L6_2.active_skin
      L7_2 = L6_2 or L7_2
      L7_2 = L6_2 and L6_2 == 3333
      L8_2 = L6_2 or L8_2
      L8_2 = L6_2 and L6_2 == 3334
      if L7_2 then
        L9_2 = Defs
        L9_2 = L9_2.effects
        L9_2 = L9_2.by_name
        L5_2 = L9_2.HeroMech_epic4_Grenade_Explosion
      elseif L8_2 then
        L9_2 = Defs
        L9_2 = L9_2.effects
        L9_2 = L9_2.by_name
        L5_2 = L9_2.HeroMech_epic5_Grenade_Explosion
      end
      L10_2 = A2_2
      L9_2 = A2_2.add_effect
      L11_2 = {}
      L11_2.def = L5_2
      L9_2(L10_2, L11_2)
    end
  end
  if L3_2 and L4_2 then
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L7_2 = A2_2
    L6_2 = A2_2.take_damage
    L8_2 = {}
    L8_2.amount = L5_2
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

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  A1_2.max_count = 1
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 1
  L2_2 = A0_2[1]
  L2_2 = L2_2.position
  L2_2 = L2_2[1]
  L3_2 = 1
  L4_2 = #A0_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L8_2 = L7_2.position
    L8_2 = L8_2[1]
    if L2_2 > L8_2 then
      L8_2 = L7_2.position
      L2_2 = L8_2[1]
      L1_2 = L6_2
    end
  end
  return L1_2
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2
  L3_2 = A1_2.select_force_target
  L3_2 = L3_2(L4_2)
  if L3_2 then
    A1_2.target = L3_2
    L4_2 = A1_2.target
    return L4_2
  end
  A1_2.target = nil
  L4_2 = A1_2.affected_list
  if not L4_2 then
    L4_2 = {}
    A1_2.affected_list = L4_2
    L4_2 = {}
    L5_2 = A1_2.unit
    L5_2 = L5_2.buff_effects
    L5_2 = L5_2.enchanted
    L6_2 = A1_2.unit
    L6_2 = L6_2.battle
    L7_2 = L6_2
    L6_2 = L6_2.foreach_alive_unit
    L9_2 = A1_2
    L8_2 = A1_2.affected_camp
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    for L9_2 in L6_2, L7_2, L8_2 do
      L10_2 = L9_2.buff_effects
      L10_2 = L10_2.untargetable
      if L10_2 then
      else
        if L5_2 then
          L10_2 = A1_2.unit
          if L9_2 == L10_2 then
        end
        else
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L4_2
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        end
      end
    end
    L6_2 = #L4_2
    if L6_2 == 0 then
      L6_2 = nil
      return L6_2
    end
    L6_2 = #L4_2
    if L6_2 < 3 then
      L6_2 = #L4_2
      if L6_2 then
        goto lbl_55
      end
    end
    L6_2 = 3
    ::lbl_55::
    L7_2 = 1
    L8_2 = L6_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L14_1
      L12_2 = L4_2
      L11_2 = L11_2(L12_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A1_2.affected_list
      L14_2 = L4_2[L11_2]
      L12_2(L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.remove
      L13_2 = L4_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.rand
  L6_2 = L4_2
  L5_2 = L4_2.random
  L7_2 = 1
  L8_2 = A1_2.affected_list
  L8_2 = #L8_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A1_2.affected_list
  L6_2 = L6_2[L5_2]
  A1_2.target = L6_2
  L6_2 = A1_2.target
  return L6_2
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 and L4_2 then
    L5_2 = A1_2.count_cast
    L6_2 = A1_2.max_count
    if L5_2 < L6_2 then
      L5_2 = A1_2.count_cast
      L5_2 = L5_2 + 1
      A1_2.count_cast = L5_2
      L5_2 = A1_2.def
      L5_2 = L5_2.script_args
      L5_2 = L5_2[1]
      L6_2 = 417
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L6_2]
      L8_2 = common
      L8_2 = L8_2.wraptable
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L6_2]
      L10_2 = {}
      L10_2.PHYSICAL_ARMOR = L5_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = Buff
      L9_2 = L9_2.create
      L10_2 = L8_2
      L11_2 = A1_2.unit
      L12_2 = A1_2.unit
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = A1_2.unit
      L11_2 = L10_2
      L10_2 = L10_2.add_buff
      L12_2 = L9_2
      L13_2 = A1_2.unit
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  A1_2.max_count = L3_2
  A1_2.affected_list = nil
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  if L2_2 == L3_2 then
    return
  end
  L2_2 = A1_2.hp
  L3_2 = A1_2.attribs
  L3_2 = L3_2.HP
  L2_2 = L2_2 / L3_2
  L3_2 = A1_2.hp_crit_coef
  if L2_2 <= L3_2 then
    L3_2 = A1_2.need_changed_skelet
    if not L3_2 then
      return
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A1_2
  L4_2 = A1_2.check_alive_ally
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A1_2.config
    L5_2 = L5_2.is_summoned
    if L5_2 then
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
      return
    end
  end
  L6_2 = A1_2
  L5_2 = A1_2.must_unit_die
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L5_2 = A1_2.state_hero_skelet
  L6_2 = L2_1.robot
  if L5_2 == L6_2 then
    return
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.hp
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.HP
  L3_2 = L3_2 / L4_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.hp_crit_coef
  if L3_2 <= L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.need_changed_skelet
    if not L4_2 then
      L4_2 = false
      L5_2 = " prepare to change skelet"
      return L4_2, L5_2
    end
  end
  L4_2 = A1_2.unit
  L4_2 = L4_2.hp_crit_coef
  if L3_2 <= L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.need_changed_skelet
    if L4_2 then
      L4_2 = A1_2.unit
      L4_2 = L4_2.state_changing_skelet
      L5_2 = L4_1.girl_appear
      if L4_2 ~= L5_2 then
        L4_2 = false
        L5_2 = "changing skelet"
        return L4_2, L5_2
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L4_2(L5_2, L6_2)
end

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.state_hero_skelet
  L4_2 = L2_1.robot
  if L3_2 == L4_2 then
    L3_2 = A1_2.damage_atk5
    if L3_2 then
      L3_2 = L4_1.girl_appear
      A1_2.state_changing_skelet = L3_2
      A1_2.death_timer = nil
      A1_2.damage_atk5 = nil
      L3_2 = L7_1
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L22_1 = hero
L23_1 = L22_1
L22_1 = L22_1.register_additional_skelet
L24_1 = hero
L24_1 = L24_1.def
L24_1 = L24_1.skelet
L24_1 = L3_1[L24_1]
L25_1 = {}
L26_1 = "Appear"
L27_1 = "Idle"
L28_1 = "Move"
L29_1 = "Death"
L30_1 = "Damaged"
L31_1 = "Cheer"
L32_1 = "atk"
L33_1 = "atk2"
L34_1 = "atk3"
L35_1 = "ult"
L25_1[1] = L26_1
L25_1[2] = L27_1
L25_1[3] = L28_1
L25_1[4] = L29_1
L25_1[5] = L30_1
L25_1[6] = L31_1
L25_1[7] = L32_1
L25_1[8] = L33_1
L25_1[9] = L34_1
L25_1[10] = L35_1
L22_1(L23_1, L24_1, L25_1)
L22_1 = hero
L23_1 = override_method
L24_1 = hero
L24_1 = L24_1.update
L25_1 = L9_1
L23_1 = L23_1(L24_1, L25_1)
L22_1.update = L23_1
L22_1 = hero
L23_1 = L2_1.robot
L22_1.state_hero_skelet = L23_1
L22_1 = hero
L23_1 = override_method
L24_1 = hero
L24_1 = L24_1.hurt
L25_1 = L18_1
L23_1 = L23_1(L24_1, L25_1)
L22_1.hurt = L23_1
L22_1 = hero
L23_1 = override_method
L24_1 = hero
L24_1 = L24_1.do_die
L25_1 = L19_1
L23_1 = L23_1(L24_1, L25_1)
L22_1.do_die = L23_1
L22_1 = hero
L23_1 = override_method
L24_1 = hero
L24_1 = L24_1.reset
L25_1 = L5_1
L23_1 = L23_1(L24_1, L25_1)
L22_1.reset = L23_1
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroMech_ult
L23_1 = override_method
L24_1 = L22_1.can_cast_with_target
L25_1 = L20_1
L23_1 = L23_1(L24_1, L25_1)
L22_1.can_cast_with_target = L23_1
L23_1 = hero
L24_1 = L22_1.def
L24_1 = L24_1.script_args
L24_1 = L24_1[1]
L24_1 = L24_1 / 100
L23_1.hp_crit_coef = L24_1
L23_1 = hero
L24_1 = L22_1.def
L24_1 = L24_1.script_args
L24_1 = L24_1[2]
L23_1.appear_position = L24_1
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroMech_atk
if L23_1 then
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_effect
  L26_1 = Defs
  L26_1 = L26_1.effects
  L26_1 = L26_1.by_name
  L26_1 = L26_1.HeroPirate_epic1_Attack_explosion
  L24_1(L25_1, L26_1)
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroMech_atk2
if L24_1 then
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L27_1 = L27_1.HeroMech_Grenade_Explosion
  L25_1(L26_1, L27_1)
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L27_1 = L27_1.HeroMech_epic4_Grenade_Explosion
  L25_1(L26_1, L27_1)
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L27_1 = L27_1.HeroMech_epic5_Grenade_Explosion
  L25_1(L26_1, L27_1)
  L25_1 = override_method
  L26_1 = L24_1.on_attack_frame
  L27_1 = L10_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.on_attack_frame = L25_1
  L25_1 = override_method
  L26_1 = L24_1.create_projectile
  L27_1 = L11_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.create_projectile = L25_1
  L25_1 = override_method
  L26_1 = L24_1.take_effect_on
  L27_1 = L12_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.take_effect_on = L25_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroMech_atk3
if L25_1 then
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_effect
  L28_1 = Defs
  L28_1 = L28_1.effects
  L28_1 = L28_1.by_name
  L28_1 = L28_1.HeroPirate_epic1_Sp3_explosion
  L26_1(L27_1, L28_1)
  L26_1 = override_method
  L27_1 = L25_1.select_target
  L28_1 = L15_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.select_target = L26_1
  L26_1 = override_method
  L27_1 = L25_1.take_effect_on
  L28_1 = L16_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_on = L26_1
  L26_1 = override_method
  L27_1 = L25_1.start
  L28_1 = L13_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.start = L26_1
  L26_1 = override_method
  L27_1 = L25_1.finish
  L28_1 = L17_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.finish = L26_1
  L26_1 = L25_1.def
  L26_1 = L26_1.script_args
  L26_1 = L26_1[2]
  L25_1.max_count = L26_1
  L25_1.count_cast = 0
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroMech_atk4
if L26_1 then
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L29_1 = L29_1.HeroMech_green_fx
  L27_1(L28_1, L29_1)
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L29_1 = L29_1.HeroMech_epic1_sp5_fx
  L27_1(L28_1, L29_1)
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L29_1 = L29_1.HeroMech_epic1_sp5_explosion
  L27_1(L28_1, L29_1)
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L29_1 = L29_1.HeroMech_epic4_sp5_fx
  L27_1(L28_1, L29_1)
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L29_1 = L29_1.HeroMech_epic4_sp5_explosion
  L27_1(L28_1, L29_1)
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L29_1 = L29_1.HeroMech_epic5_sp5_fx
  L27_1(L28_1, L29_1)
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L29_1 = L29_1.HeroMech_epic5_sp5_explosion
  L27_1(L28_1, L29_1)
  L27_1 = hero
  L28_1 = override_method
  L29_1 = hero
  L29_1 = L29_1.on_end_battle
  L30_1 = L21_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.on_end_battle = L28_1
  L27_1 = hero
  L27_1.need_cast_atk5 = true
end
