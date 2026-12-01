local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = 20
L1_1 = 0.74
L2_1 = 0.6
L3_1 = 0.35
L4_1 = 150
L5_1 = require
L6_1 = "model.battle.area"
L5_1 = L5_1(L6_1)
L6_1 = 500
L7_1 = 0.007
L8_1 = 400

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.action_loop = false
  A0_2.action_name = A1_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = 0
  L4_2 = A0_2.action_elapsed
  L5_2 = A0_2.action_duration
  L4_2 = L4_2 - L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.action_elapsed = L2_2
  A0_2.action_duration = 0
  L2_2 = A0_2.delegate
  if L2_2 and A1_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.do_action
    L4_2 = A1_2
    L5_2 = false
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = {}
    L3_2 = A1_2.unit
    L3_2 = L3_2.position
    L3_2 = L3_2[1]
    L4_2 = A1_2.unit
    L4_2 = L4_2.position
    L4_2 = L4_2[2]
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L3_2 = {}
    L4_2 = Defs
    L4_2 = L4_2.effects
    L4_2 = L4_2.by_name
    L4_2 = L4_2.ForestPriestess_crab_disappear
    L3_2.def = L4_2
    L3_2.origin = L2_2
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L2_2 = A1_2.unit
  L2_2 = L2_2.def
  L2_2 = L2_2.skelet
  if L2_2 then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.change_unit_skeleton
    L5_2 = 1
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.reset_action
    L3_2(L4_2)
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.do_idle
    L3_2(L4_2)
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 1
    L5_2.time = 0.3
    L3_2(L4_2, L5_2)
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.disappear_start
  if not L3_2 then
    L3_2 = A1_2.timer
    L4_2 = L1_1
    if L3_2 <= L4_2 then
      A1_2.disappear_start = true
      L3_2 = L10_1
      L4_2 = A1_2.unit
      L5_2 = "Disappear"
      L6_2 = false
      L7_2 = true
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
  end
  L3_2 = A1_2.appear_finish
  if not L3_2 then
    L3_2 = A1_2.all_time
    if L3_2 then
      L3_2 = A1_2.timer
      L4_2 = A1_2.all_time
      L5_2 = L2_1
      L4_2 = L4_2 - L5_2
      if L3_2 <= L4_2 then
        A1_2.appear_finish = true
        L3_2 = A1_2.unit
        L4_2 = L3_2
        L3_2 = L3_2.do_idle
        L3_2(L4_2)
      end
    end
  end
  L3_2 = A1_2.timer
  if A2_2 >= L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.delegate
    if L3_2 then
      L3_2 = A1_2.unit
      L3_2 = L3_2.delegate
      L4_2 = L3_2
      L3_2 = L3_2.make_visible
      L5_2 = {}
      L5_2.alpha = 0
      L5_2.time = 0.1
      L3_2(L4_2, L5_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L13_1(A0_2, A1_2)
  return
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.current_skill
  if L1_2 then
    L1_2 = A0_2.current_skill
    L2_2 = L1_2
    L1_2 = L1_2.interrupt
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.set_action
  L3_2 = "Idle"
  L4_2 = false
  L5_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.idle
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.walk_velocity = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_velocity
  L1_2(L2_2)
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L14_1
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.change_unit_skeleton
  L4_2 = 1
  L5_2 = "MonsCrab"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = A1_2
  L4_2 = "Appear"
  L5_2 = false
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = common
  L2_2 = L2_2.wraptable
  L3_2 = assert
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.time = L5_2
  L4_2.not_need_mod = true
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = L2_2
  L5_2 = A1_2
  L6_2 = A0_2.unit
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L2_2.time
  L3_2.timer = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L11_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L13_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L12_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = L3_2.timer
  L3_2.all_time = L4_2
  L3_2.is_hex_buff = true
  L5_2 = A1_2
  L4_2 = A1_2.add_buff
  L6_2 = L3_2
  L7_2 = A1_2
  L4_2(L5_2, L6_2, L7_2)
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L8_1
  L3_2 = L7_1
  L2_2 = L2_2 / L3_2
  L3_2 = A1_2.start_x
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L5_2 = L6_1
  L6_2 = A1_2.direction
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.start_x
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 * L2_2
  L3_2 = L3_2 + L4_2
  L4_2 = {}
  L5_2 = L3_2
  L6_2 = A1_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.affect_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.buff_effects
    L9_2 = L9_2.untargetable
    if L9_2 then
    else
      L9_2 = Engine
      L9_2 = L9_2.calc_distance_linear
      L10_2 = L8_2.position
      L11_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = A1_2.radius
      if L9_2 < L10_2 then
        L10_2 = A1_2.wave_affected_units
        L10_2 = L10_2[L8_2]
        if not L10_2 then
          L10_2 = A1_2.wave_affected_units
          L10_2[L8_2] = true
          L11_2 = L8_2
          L10_2 = L8_2.add_effect
          L12_2 = {}
          L13_2 = Defs
          L13_2 = L13_2.effects
          L13_2 = L13_2.by_name
          L13_2 = L13_2.HeroSeaTriton_Atk_Explosion_Wave
          L12_2.def = L13_2
          L10_2(L11_2, L12_2)
          L10_2 = L8_2.battle
          L10_2 = L10_2.stage_rect
          L10_2 = L10_2.maxX
          L11_2 = L8_2.position
          L11_2 = L11_2[1]
          L10_2 = L10_2 - L11_2
          L10_2 = L10_2 - 150
          if L10_2 < 0 then
            L10_2 = L10_2 * -1
          end
          L12_2 = L8_2
          L11_2 = L8_2.knock_up
          L13_2 = L3_1
          L14_2 = {}
          L16_2 = L8_2
          L15_2 = L8_2.get_init_dir
          L15_2 = L15_2(L16_2)
          L15_2 = L15_2 * -1
          L15_2 = L15_2 * L10_2
          L16_2 = 0
          L14_2[1] = L15_2
          L14_2[2] = L16_2
          L11_2(L12_2, L13_2, L14_2)
          L12_2 = L8_2
          L11_2 = L8_2.is_invulnerable
          L11_2 = L11_2(L12_2)
          if L11_2 then
            L12_2 = L8_2
            L11_2 = L8_2.add_invulnerable_popup
            L11_2(L12_2)
          else
            L11_2 = L8_2.buff_effects
            L11_2 = L11_2.uncontrollable
            if L11_2 then
              L12_2 = L8_2
              L11_2 = L8_2.add_immune_popup
              L11_2(L12_2)
            else
              L12_2 = L8_2
              L11_2 = L8_2.is_force_target
              L13_2 = A1_2.unit
              L13_2 = L13_2.position
              L11_2 = L11_2(L12_2, L13_2)
              if L11_2 then
              else
                L11_2 = L15_1
                L12_2 = A1_2.source_relic
                L13_2 = L8_2
                L11_2(L12_2, L13_2)
              end
            end
          end
        end
      end
    end
  end
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_init_dir
  L3_2 = L3_2(L4_2)
  L4_2 = -15
  L6_2 = L2_2
  L5_2 = L2_2.get_init_dir
  L5_2 = L5_2(L6_2)
  if L5_2 == 1 then
    L5_2 = -100
    if L5_2 then
      goto lbl_13
    end
  end
  L5_2 = 900
  ::lbl_13::
  L6_2 = {}
  L7_2 = L6_1
  L7_2 = L7_2 * L3_2
  L7_2 = L5_2 + L7_2
  L8_2 = L4_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = L2_2.opp_camp
  L7_2.affected_camp = L8_2
  L7_2.effect = "HeroSeaTriton#animation_HeroSeaTriton_Wave"
  L7_2.interval = 0.1
  L7_2.time = 3
  L7_2.position = L6_2
  L7_2.effect_scale = 0.14
  L7_2.z = 5
  L9_2 = L2_2
  L8_2 = L2_2.get_init_dir
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2 == -1
  L7_2.reflection = L8_2
  L8_2 = {}
  L8_2.direction = L3_2
  L9_2 = {}
  L10_2 = L7_1
  L10_2 = L3_2 * L10_2
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.velocity = L9_2
  L9_2 = {}
  L10_2 = 800 * L3_2
  L10_2 = L5_2 + L10_2
  L11_2 = L4_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.end_position = L9_2
  L8_2.damage = nil
  L8_2.start_x = L5_2
  L8_2.radius = 50
  L8_2.source_relic = A0_2
  L9_2 = L5_1.create
  L10_2 = L2_2
  L11_2 = L7_2
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = {}
  L9_2.wave_affected_units = L10_2
  L10_2 = override_method
  L11_2 = L9_2.take_effect_at
  L12_2 = L16_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_at = L10_2
  L10_2 = L2_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.add_area
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroSeaTriton_Wave"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaTriton_Atk_Explosion_Wave
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "MonsCrab"
  L6_2 = {}
  L7_2 = "Appear"
  L8_2 = "Disappear"
  L9_2 = "Damaged"
  L10_2 = "Death"
  L11_2 = "Move"
  L12_2 = "Idle"
  L13_2 = "atk"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L6_2[7] = L13_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.ForestPriestess_crab_disappear
  L3_2(L4_2, L5_2)
end

L19_1 = relic
L20_1 = override_method
L21_1 = relic
L21_1 = L21_1.preload_resources
L22_1 = L18_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.preload_resources = L20_1
L19_1 = relic
L20_1 = override_method
L21_1 = relic
L21_1 = L21_1.update
L22_1 = L9_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.update = L20_1
L19_1 = relic
L20_1 = {}
L21_1 = {}
L21_1.time = 0.5
L21_1.name = "wait"
L22_1 = {}
L22_1.time = 0
L22_1.name = "apply"
L22_1.on_start = L17_1
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.stages = L20_1
