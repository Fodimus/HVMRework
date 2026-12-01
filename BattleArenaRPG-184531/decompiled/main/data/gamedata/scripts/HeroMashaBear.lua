local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.foreach_alive_unit
    L7_2 = A1_2.unit
    L7_2 = L7_2.self_camp
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L9_2 = 396
      L10_2 = Defs
      L10_2 = L10_2.buffs
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L9_2]
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L10_2
      L13_2 = A2_2
      L14_2 = A1_2.unit
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = L8_2
      L12_2 = L8_2.add_buff
      L14_2 = L11_2
      L15_2 = A1_2.unit
      L12_2(L13_2, L14_2, L15_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = nil
  L3_2 = nil
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroMashaBear_atk2
  if L4_2 then
    L5_2 = A1_2.current_skill
    if L5_2 == L4_2 then
      L2_2 = A1_2.walk_velocity
      L5_2 = A1_2.velocity
      L6_2 = L2_2[1]
      L7_2 = A1_2.knock_up_v
      L7_2 = L7_2[1]
      L6_2 = L6_2 + L7_2
      L5_2[1] = L6_2
      L5_2 = A1_2.velocity
      L6_2 = L2_2[2]
      L7_2 = A1_2.knock_up_v
      L7_2 = L7_2[2]
      L6_2 = L6_2 + L7_2
      L5_2[2] = L6_2
      L3_2 = true
  end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L5_2, L6_2 = L5_2(L6_2)
    L3_2 = L6_2
    L2_2 = L5_2
  end
  L5_2 = L2_2
  L6_2 = L3_2
  return L5_2, L6_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A3_2
    L6_2 = A3_2.get_init_dir
    L6_2 = L6_2(L7_2)
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L9_2 = A1_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[3]
    L10_2 = {}
    L11_2 = L8_2 * L6_2
    L12_2 = L9_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L12_2 = A1_2
    L11_2 = A1_2.check_level
    L13_2 = A2_2
    L14_2 = L7_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L12_2 = A2_2
      L11_2 = A2_2.is_stable
      L11_2 = L11_2(L12_2)
      if not L11_2 then
        L12_2 = A2_2
        L11_2 = A2_2.hurt
        L11_2(L12_2)
        L12_2 = A2_2
        L11_2 = A2_2.knock_up
        L13_2 = 0.4
        L14_2 = L10_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
    L11_2 = A3_2.skillatk2_affected_units
    L11_2[A2_2] = true
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  L4_2 = false
  return L4_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.unit
  L3_2.waiting_abroad = true
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = 200
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_init_dir
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.get_battle_centre_pos
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L4_2.skillatk2_affected_units = L7_2
  L7_2 = {}
  L8_2 = L6_2[1]
  L9_2 = 480 * L5_2
  L8_2 = L8_2 - L9_2
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.position = L7_2
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.start_position = L7_2
  L7_2 = {}
  L8_2 = L3_2 * L5_2
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.walk_velocity = L7_2
  L4_2.relic_ban = true
  L7_2 = 398
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L7_2]
  L9_2 = Buff
  L9_2 = L9_2.create
  L10_2 = L8_2
  L11_2 = L4_2
  L12_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L4_2
  L10_2 = L4_2.add_buff
  L12_2 = L9_2
  L13_2 = L4_2
  L10_2(L11_2, L12_2, L13_2)
  A1_2.skillcast = true
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L3_2.waiting_abroad = nil
  A1_2.skillcast = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.start_position
  L3_2.position = L4_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.def
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = L2_2
  L5_2 = {}
  L5_2.aoe_form = "halfcircle"
  L5_2.aoe_radius = 800
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.def = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  A1_2.def = L2_2
  return L3_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.skillcast
  if L5_2 then
    L5_2 = L4_2.direction
    L6_2 = L4_2.position
    L7_2 = {}
    L8_2 = L6_2[1]
    L9_2 = A1_2.def
    L9_2 = L9_2.x_shift
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L6_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = L4_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A1_2
    L10_2 = A1_2.affected_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L4_2.skillatk2_affected_units
      L13_2 = L12_2[L11_2]
      if not L13_2 then
        L13_2 = Engine
        L13_2 = L13_2.vec_sub
        L14_2 = L11_2.position
        L15_2 = L7_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = A1_2.test_point_in_shape
        L15_2 = L13_2
        L14_2 = L14_2(L15_2)
        if L14_2 then
          L12_2[L11_2] = true
          L15_2 = A1_2
          L14_2 = A1_2.take_effect_on
          L16_2 = L11_2
          L17_2 = L4_2
          L14_2(L15_2, L16_2, L17_2)
        end
      end
    end
  else
    L5_2 = A1_2.unit
    L6_2 = L5_2
    L5_2 = L5_2.is_out_of_stage
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L5_2 = A1_2.skillcast2_stop
      if not L5_2 then
        L5_2 = ipairs
        L6_2 = A1_2.unit
        L6_2 = L6_2.buff_list
        L5_2, L6_2, L7_2 = L5_2(L6_2)
        for L8_2, L9_2 in L5_2, L6_2, L7_2 do
          L10_2 = L9_2.def
          L10_2 = L10_2.id
          if L10_2 == 398 then
            L10_2 = A1_2.unit
            L11_2 = L10_2
            L10_2 = L10_2.remove_buff_by_id
            L12_2 = 398
            L10_2(L11_2, L12_2)
            A1_2.skillcast2_stop = true
            L10_2 = A1_2.unit
            L10_2.relic_ban = nil
            break
          end
        end
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.buff_effects
  L2_2 = L2_2.enchanted
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.alive_camps
  L5_2 = A1_2
  L4_2 = A1_2.affected_camp
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = 1
  L6_2 = 4
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2[L8_2]
    if L9_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    else
      L10_2 = A1_2.unit
      L10_2 = L10_2.battle
      L10_2 = L10_2.rand
      L12_2 = L10_2
      L11_2 = L10_2.random
      L13_2 = 1
      L14_2 = #L3_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L3_2[L11_2]
      L12_2(L13_2, L14_2)
    end
  end
  L5_2 = pairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.buff_effects
    L10_2 = L10_2.untargetable
    if L10_2 then
    else
      if L2_2 then
        L10_2 = A1_2.unit
        if L9_2 == L10_2 then
      end
      else
        A1_2.target = L9_2
        L10_2 = A0_2
        L11_2 = A1_2
        L10_2 = L10_2(L11_2)
        L12_2 = L10_2
        L11_2 = L10_2.enable_track
        L13_2 = A1_2.target
        L11_2(L12_2, L13_2)
        L11_2 = A1_2.unit
        L11_2 = L11_2.battle
        L12_2 = L11_2
        L11_2 = L11_2.add_projectile
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.skills
  L5_2 = L5_2.HeroMashaBear_atk5
  if L3_2 and L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_on
    L8_2 = A2_2
    L9_2 = A1_2.caster
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = L3_2
  L7_2 = L4_2
  return L6_2, L7_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroMashaBear_atk2
  L4_2 = A1_2.current_skill
  if L4_2 ~= L3_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = A1_2.current_skill
    if L4_2 then
      L4_2 = A1_2.current_skill
      L4_2.skillcast = nil
      L4_2 = A1_2.current_skill
      L4_2.casting = false
      A1_2.current_skill = nil
    end
    L5_2 = A1_2
    L4_2 = A1_2.remove_all_buffs
    L4_2(L5_2)
    L5_2 = A1_2
    L4_2 = A1_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      if A2_2 then
        A1_2.action_name = "Cheer"
        L4_2 = A1_2.delegate
        if L4_2 then
          L4_2 = A1_2.delegate
          L5_2 = L4_2
          L4_2 = L4_2.cheer
          L6_2 = math
          L6_2 = L6_2.min
          L7_2 = 1
          L8_2 = A1_2.action_duration
          L9_2 = A1_2.action_elapsed
          L8_2 = L8_2 - L9_2
          L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2)
          L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
        end
      else
        A1_2.collide = false
        L4_2 = A1_2.delegate
        if L4_2 then
          L4_2 = A1_2.delegate
          L5_2 = L4_2
          L4_2 = L4_2.start_animation
          L6_2 = "GirlAppear"
          L7_2 = false
          L4_2(L5_2, L6_2, L7_2)
          L4_2 = A1_2.delegate
          L5_2 = L4_2
          L4_2 = L4_2.add_animation
          L6_2 = "Idle"
          L7_2 = true
          L4_2(L5_2, L6_2, L7_2)
        end
        L5_2 = A1_2
        L4_2 = A1_2.change_state
        L6_2 = Constants
        L6_2 = L6_2.unit_state
        L6_2 = L6_2.idle
        L4_2(L5_2, L6_2)
      end
    else
      A1_2.collide = false
    end
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    A1_2.velocity = L4_2
  end
end

L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroMashaBear_ult
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L0_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroMashaBear_atk2
if L14_1 then
  L15_1 = hero
  L16_1 = L15_1
  L15_1 = L15_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L17_1 = L17_1.Shield_universal
  L15_1(L16_1, L17_1)
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.disable_any_manual_casting
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.disable_any_manual_casting = L16_1
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.update_velocity
  L18_1 = L1_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.update_velocity = L16_1
  L15_1 = override_method
  L16_1 = L14_1.start
  L17_1 = L4_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.start = L15_1
  L15_1 = override_method
  L16_1 = L14_1.update
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.update = L15_1
  L15_1 = override_method
  L16_1 = L14_1.finish
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.finish = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L2_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
  L15_1 = override_method
  L16_1 = L14_1.calc_aoe_multiplier
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_aoe_multiplier = L15_1
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.on_end_battle
  L18_1 = L12_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.on_end_battle = L16_1
  L15_1 = hero
  L15_1 = L15_1.is_main_hero
  if L15_1 then
    L15_1 = override_method
    L16_1 = L14_1.can_cast_with_target
    L17_1 = L3_1
    L15_1 = L15_1(L16_1, L17_1)
    L14_1.can_cast_with_target = L15_1
  end
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroMashaBear_atk3
if L15_1 then
  L16_1 = override_method
  L17_1 = L14_1.create_projectile
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.create_projectile = L16_1
  L16_1 = override_method
  L17_1 = L15_1.calc_events_multiplier
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.calc_events_multiplier = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
end
