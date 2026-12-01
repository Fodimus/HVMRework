local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.position_timer
  if L3_2 then
    L3_2 = A1_2.position_timer
    L3_2 = L3_2 - A2_2
    A1_2.position_timer = L3_2
    L3_2 = A1_2.position_timer
    if L3_2 < 0 then
      L3_2 = A1_2.unit
      L3_2 = L3_2.battle
      L3_2 = L3_2.stage_rect
      L3_2 = L3_2.maxX
      L3_2 = L3_2 * 0.5
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.get_init_dir
      L4_2 = L4_2(L5_2)
      L5_2 = A1_2.unit
      L5_2 = L5_2.position
      L6_2 = 480 * L4_2
      L6_2 = L3_2 - L6_2
      L5_2[1] = L6_2
      A1_2.position_timer = nil
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2.do_not_show_stun = nil
  L4_2 = L2_2
  L3_2 = L2_2.remove_hide_hp
  L3_2(L4_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroChampion_atk2
  if L2_2 then
    L3_2 = A1_2.battle
    L3_2 = L3_2.alive_camps
    L4_2 = A1_2.self_camp
    L3_2 = L3_2[L4_2]
    L4_2 = #L3_2
    L4_2 = 1 < L4_2
    if L4_2 then
      L5_2 = A1_2.intro_movie
      if not L5_2 then
        A1_2.relic_ban = true
        L5_2 = 149
        L6_2 = Defs
        L6_2 = L6_2.buffs
        L6_2 = L6_2.by_id
        L6_2 = L6_2[L5_2]
        L7_2 = Buff
        L7_2 = L7_2.create
        L8_2 = L6_2
        L9_2 = A1_2
        L10_2 = A1_2
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        L8_2 = A1_2.battle
        L8_2 = L8_2.wave_id
        if L8_2 then
          L8_2 = A1_2.battle
          L8_2 = L8_2.wave_id
          if 1 < L8_2 then
            if L7_2 then
              L7_2.position_timer = 0.4
              L8_2 = override_method
              L9_2 = L7_2.update
              L10_2 = L0_1
              L8_2 = L8_2(L9_2, L10_2)
              L7_2.update = L8_2
              L8_2 = override_method
              L9_2 = L7_2.on_removed
              L10_2 = L1_1
              L8_2 = L8_2(L9_2, L10_2)
              L7_2.on_removed = L8_2
              L9_2 = A1_2
              L8_2 = A1_2.add_hide_hp
              L8_2(L9_2)
            end
        end
        else
          L8_2 = A1_2.battle
          L8_2 = L8_2.stage_rect
          L8_2 = L8_2.maxX
          L8_2 = L8_2 * 0.5
          L10_2 = A1_2
          L9_2 = A1_2.get_init_dir
          L9_2 = L9_2(L10_2)
          L10_2 = A1_2.position
          L11_2 = 480 * L9_2
          L11_2 = L8_2 - L11_2
          L10_2[1] = L11_2
        end
        L9_2 = A1_2
        L8_2 = A1_2.add_buff
        L10_2 = L7_2
        L11_2 = A1_2
        L8_2(L9_2, L10_2, L11_2)
        A1_2.do_not_show_stun = true
        L2_2.cd_remaining = 1
        L9_2 = A1_2
        L8_2 = A1_2.do_idle
        L8_2(L9_2)
        L8_2 = A1_2.delegate
        if L8_2 then
          L8_2 = A1_2.delegate
          L8_2 = L8_2.skeleton
          L8_2 = L8_2.controller
          L9_2 = L8_2
          L8_2 = L8_2.StartAnimation
          L10_2 = "Teleport"
          L11_2 = 0
          L8_2(L9_2, L10_2, L11_2)
          L8_2 = A1_2.delegate
          L8_2 = L8_2.skeleton
          L8_2 = L8_2.controller
          L9_2 = L8_2
          L8_2 = L8_2.AddAnimation
          L10_2 = "Idle"
          L11_2 = 0
          L8_2(L9_2, L10_2, L11_2)
        end
        A1_2.waiting_abroad = true
    end
    else
      L2_2.cd_remaining = 999
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A2_2.position
  L3_2 = L3_2[1]
  L5_2 = A1_2
  L4_2 = A1_2.get_init_dir
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.stage_rect
  L5_2 = L5_2.maxX
  L6_2 = L5_2 * 0.5
  L7_2 = L3_2 or L7_2
  if not (0 < L4_2) or not L3_2 then
    L7_2 = L5_2 - L3_2
  end
  L7_2 = L7_2 * 0.05
  L8_2 = math
  L8_2 = L8_2.abs
  L9_2 = L4_2 * L7_2
  L9_2 = L6_2 + L9_2
  L9_2 = L3_2 - L9_2
  L8_2 = L8_2(L9_2)
  L10_2 = A2_2
  L9_2 = A2_2.knock_up
  L11_2 = math
  L11_2 = L11_2.max
  L12_2 = 0.3
  L13_2 = L8_2 / L6_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = {}
  L13_2 = L8_2 * L4_2
  L14_2 = 0
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A1_2.skillatk2_affected_units
  L9_2[A2_2] = true
  L9_2 = 6
  L10_2 = Defs
  L10_2 = L10_2.buffs
  L10_2 = L10_2.by_id
  L10_2 = L10_2[L9_2]
  L12_2 = A2_2
  L11_2 = A2_2.add_buff
  L13_2 = L10_2
  L14_2 = A1_2
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = A0_2
  L11_2 = A0_2.take_effect_on
  L13_2 = A2_2
  L14_2 = A1_2
  L11_2(L12_2, L13_2, L14_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.stage_rect
  L3_2 = L3_2.maxX
  L3_2 = L3_2 * 0.5
  L4_2 = L2_2.position
  L6_2 = L2_2
  L5_2 = L2_2.get_init_dir
  L5_2 = L5_2(L6_2)
  L5_2 = 80 * L5_2
  L5_2 = L3_2 - L5_2
  L4_2[1] = L5_2
  L5_2 = L2_2
  L4_2 = L2_2.remove_buff_by_id
  L6_2 = 148
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2.walk_velocity = L4_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.skillatk2
  if L4_2 then
    L5_2 = L3_2.direction
    L6_2 = L3_2.position
    L7_2 = {}
    L8_2 = L6_2[1]
    L9_2 = L4_2.def
    L9_2 = L9_2.x_shift
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L6_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = L3_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = L4_2
    L10_2 = L4_2.affected_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L3_2.skillatk2_affected_units
      L13_2 = L12_2[L11_2]
      if not L13_2 then
        L13_2 = Engine
        L13_2 = L13_2.vec_sub
        L14_2 = L11_2.position
        L15_2 = L7_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = L4_2.test_point_in_shape
        L15_2 = L13_2
        L14_2 = L14_2(L15_2)
        if L14_2 then
          L12_2[L11_2] = true
          L14_2 = L4_1
          L15_2 = L4_2
          L16_2 = L3_2
          L17_2 = L11_2
          L14_2(L15_2, L16_2, L17_2)
        end
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = 300
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.unit
  L4_2.skillatk2 = A1_2
  L5_2 = {}
  L4_2.skillatk2_affected_units = L5_2
  L5_2 = A1_2.current_phase
  L5_2 = L5_2.event_list
  L6_2 = nil
  L7_2 = 1
  L8_2 = #L5_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L5_2[L10_2]
    L11_2 = L11_2.type
    if L11_2 == "attack" then
      L6_2 = L5_2[L10_2]
      break
    end
  end
  L7_2 = L6_2.time
  L9_2 = L4_2
  L8_2 = L4_2.get_init_dir
  L8_2 = L8_2(L9_2)
  L10_2 = L4_2
  L9_2 = L4_2.get_battle_centre_pos
  L9_2 = L9_2(L10_2)
  L10_2 = L9_2[1]
  L11_2 = {}
  L12_2 = L7_2 * L3_2
  L12_2 = 80 + L12_2
  L12_2 = L12_2 * L8_2
  L12_2 = L10_2 - L12_2
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L4_2.position = L11_2
  L11_2 = {}
  L12_2 = L3_2 * L8_2
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L4_2.walk_velocity = L11_2
  L11_2 = 148
  L12_2 = Defs
  L12_2 = L12_2.buffs
  L12_2 = L12_2.by_id
  L12_2 = L12_2[L11_2]
  L13_2 = Buff
  L13_2 = L13_2.create
  L14_2 = L12_2
  L15_2 = L4_2
  L16_2 = L4_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  if L13_2 then
    L14_2 = override_method
    L15_2 = L13_2.update
    L16_2 = L6_1
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.update = L14_2
  end
  L15_2 = L4_2
  L14_2 = L4_2.add_buff
  L16_2 = L13_2
  L17_2 = L4_2
  L14_2(L15_2, L16_2, L17_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L3_2.waiting_abroad = nil
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.remove_buff_by_id
  L6_2 = 148
  L4_2(L5_2, L6_2)
  L3_2.relic_ban = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A1_2.target
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.set_position_near_target
    L6_2 = A1_2.target
    L7_2 = 70
    L8_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.target
    if L5_2 then
      L5_2 = L4_2.battle
      L5_2 = L5_2.stage_rect
      L5_2 = L5_2.maxX
      L5_2 = L5_2 * 0.5
      L6_2 = A1_2.target
      L6_2 = L6_2.not_back
      if L6_2 then
        L7_2 = L4_2
        L6_2 = L4_2.set_position_near_target
        L8_2 = A1_2.target
        L9_2 = 80
        L10_2 = 2
        L6_2(L7_2, L8_2, L9_2, L10_2)
      else
        L7_2 = L4_2
        L6_2 = L4_2.set_position_near_target
        L8_2 = A1_2.target
        L9_2 = 80
        L10_2 = -2
        L6_2(L7_2, L8_2, L9_2, L10_2)
      end
      A1_2.start_dir = nil
    end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.def
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = L2_2
  L5_2 = {}
  L5_2.aoe_form = "halfcircle"
  L5_2.aoe_radius = 400
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.def = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  A1_2.def = L2_2
  return L3_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.current_skill
  if L2_2 then
    L2_2 = A1_2.current_skill
    L3_2 = A1_2.manual_skill
    if L2_2 == L3_2 then
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.reset
L16_1 = L2_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.disable_any_manual_casting
L16_1 = L3_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.disable_any_manual_casting = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroChampion_atk2
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.on_attack_frame
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.onAttackFrame = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
  L14_1 = override_method
  L15_1 = L13_1.calc_aoe_multiplier
  L16_1 = L11_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.calc_aoe_multiplier = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroChampion_ult
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L10_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
  L15_1 = hero
  L15_1 = L15_1.skip_camera_controll
  if L15_1 then
    L15_1 = hero
    L16_1 = override_method
    L17_1 = hero
    L17_1 = L17_1.skip_camera_controll
    L18_1 = L12_1
    L16_1 = L16_1(L17_1, L18_1)
    L15_1.skip_camera_controll = L16_1
  end
end
