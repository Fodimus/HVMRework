local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.entity"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "isometric_battle.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "isometric_battle.tutorial.hp_bar"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "isometric_battle.tutorial.hover_class"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L2_1
L8_1 = L8_1(L9_1)
L9_1 = L3_1.do_highligt
L8_1.do_highligt = L9_1
L9_1 = L3_1.do_update_position
L8_1.do_update_position = L9_1
L9_1 = L7_1.set_hover
L8_1.set_hover = L9_1
L9_1 = L7_1.start_selection
L8_1.start_selection = L9_1
L9_1 = L7_1.build_outline
L8_1.build_outline = L9_1
L9_1 = L7_1.clear_hover
L8_1.clear_hover = L9_1
L9_1 = L7_1.on_up
L8_1.on_up = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = L7_1
  L2_2 = L1_2
  L1_2 = L1_2.init
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.model
  L2_2 = L2_2.config
  L2_2 = L2_2.is_battle
  if not L2_2 then
    L2_2 = {}
    L3_2 = A0_2.model
    L3_2 = L3_2.sp
    L2_2.hp = L3_2
    L3_2 = A0_2.model
    L4_2 = L3_2
    L3_2 = L3_2.is_player
    L3_2 = L3_2(L4_2)
    L2_2.is_player = L3_2
    L3_2 = L4_1
    L4_2 = L2_2
    L5_2 = A0_2
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.bars = L3_2
  end
end

L8_1.initialize_bars = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.bars
  if L1_2 then
    L1_2 = A0_2.model
    L1_2 = L1_2.activator
    if L1_2 then
      L1_2 = A0_2.bars
      L2_2 = L1_2
      L1_2 = L1_2.show_battle_popup
      L1_2(L2_2)
    end
  end
end

L8_1.configure_bars = L9_1
L9_1 = L2_1.update_shader_enable
L8_1.update_shader_enable = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.bars
  if L2_2 then
    L2_2 = A0_2.bars
    L3_2 = L2_2
    L2_2 = L2_2.do_update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = L7_1
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L8_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.update_position
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.update_position = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.update_hp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.put_to_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.skeleton
  L3_2 = L2_2
  L2_2 = L2_2.update_color
  L4_2 = 0.01
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scale_x_updater
  L3_2 = L2_2
  L2_2 = L2_2.force
  L2_2(L3_2)
  L2_2 = A0_2.scale_y_updater
  L3_2 = L2_2
  L2_2 = L2_2.force
  L2_2(L3_2)
  L2_2 = A0_2.scale_x_updater
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scale_y_updater
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.bars
  if L2_2 then
    L2_2 = A0_2.bars
    L3_2 = L2_2
    L2_2 = L2_2.put_to_scene
    L4_2 = A1_2.ui_scene
    L5_2 = A1_2.ui_scale
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2.model
  L2_2 = L2_2.config
  L2_2 = L2_2.is_monster
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2._interest_type
    if not L2_2 then
      L2_2 = A0_2.battle
      L3_2 = L2_2
      L2_2 = L2_2.add_enemy_catch_effect
      L4_2 = A0_2
      L2_2(L3_2, L4_2)
    end
  end
end

L8_1.put_to_battle = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.bars
  if not L3_2 then
    return
  end
  L3_2 = tonumber
  L4_2 = A0_2.bars
  L4_2 = L4_2._lable
  L4_2 = L4_2.Text
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.sp
  if L4_2 == L3_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.start_with_delay
  L6_2 = A2_2
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = {}
    L1_3 = A1_2.sp
    L2_3 = L3_2
    L1_3 = L1_3 - L2_3
    L0_3.diff = L1_3
    L0_3.time = 0
    L0_3.length = 0.5
    L1_3 = L3_2
    L0_3.start_value = L1_3
    L1_3 = A1_2.with_plus
    L0_3.with_plus = L1_3
    A0_2._hp_animation = L0_3
  end
  
  L4_2(L5_2, L6_2, L7_2)
end

L8_1.update_hp_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.show_hp_bar
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.model
  L2_2 = A0_2.model
  L2_2 = L2_2.hide_hp_level
  L2_2 = L2_2 - 1
  L1_2.hide_hp_level = L2_2
end

L8_1.show_hp_bar = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.model
  L2_2 = A0_2.model
  L2_2 = L2_2.hide_hp_level
  L2_2 = L2_2 + 1
  L1_2.hide_hp_level = L2_2
end

L8_1.hide_hp_bar = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.play_portal_anim = L9_1
L9_1 = {}
L10_1 = {}
L10_1.x = 0
L10_1.y = -20
L9_1[516] = L10_1
L10_1 = {}
L10_1.x = 0
L10_1.y = -30
L9_1[100005] = L10_1
L10_1 = {}
L10_1.x = 0
L10_1.y = -20
L9_1[2] = L10_1
L10_1 = {}
L10_1.x = 0
L10_1.y = 15
L9_1[582] = L10_1
L10_1 = {}
L10_1.x = 0
L10_1.y = 15
L9_1[135] = L10_1
L10_1 = {}
L10_1.x = 0
L10_1.y = 20
L9_1[8] = L10_1
L10_1 = {}
L10_1.x = 0
L10_1.y = 10
L9_1[614] = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_slot_pos
  L3_2 = "effects_top"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_unit_scale
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.model
  L3_2 = L3_2.def
  L3_2 = L3_2.id
  L3_2 = L9_1[L3_2]
  if L3_2 then
    L4_2 = L1_2.x
    L5_2 = L3_2.x
    L4_2 = L4_2 + L5_2
    L1_2.x = L4_2
    L4_2 = L1_2.y
    L5_2 = L3_2.y
    L4_2 = L4_2 + L5_2
    L1_2.y = L4_2
  end
  L4_2 = L1_2.x
  L4_2 = L4_2 * L2_2
  L1_2.x = L4_2
  return L1_2
end

L8_1.get_speech_pos = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.LocalToGlobal
  L6_2 = A0_2
  L5_2 = A0_2.get_speech_pos
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.show
  L6_2 = L3_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L8_1.show_tutor_popup = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.position
  L3_2 = L3_2.x
  L4_2 = A0_2.position
  L4_2 = L4_2.y
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L6_2 = L6_2 * 1.5
  L7_2 = 900
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 0
  L7_2 = L5_2 / A1_2
  L9_2 = A0_2
  L8_2 = A0_2.set_pos
  L10_2 = {}
  L11_2 = L3_2
  L12_2 = L4_2 - L5_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2(L9_2, L10_2)
  L8_2 = L0_1.pause
  L9_2 = A2_2
  L8_2(L9_2)
  while true do
    L8_2 = A0_2.position
    L8_2 = L8_2.y
    if not (L4_2 > L8_2) then
      break
    end
    L8_2 = coroutine
    L8_2 = L8_2.yield
    L8_2 = L8_2()
    L9_2 = L7_2 + L6_2
    L9_2 = L9_2 * L8_2
    L11_2 = A0_2
    L10_2 = A0_2.set_pos
    L12_2 = {}
    L13_2 = A0_2.position
    L13_2 = L13_2.x
    L14_2 = A0_2.position
    L14_2 = L14_2.y
    L14_2 = L14_2 + L9_2
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L10_2(L11_2, L12_2)
    L6_2 = L6_2 + 20
  end
  L9_2 = A0_2
  L8_2 = A0_2.set_pos
  L10_2 = {}
  L11_2 = L3_2
  L12_2 = L4_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.play_effect
  L10_2 = {}
  L11_2 = L5_1.effects
  L11_2 = L11_2.by_name
  L11_2 = L11_2.crack_effect
  L10_2.def = L11_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.play_effect
  L10_2 = {}
  L11_2 = L5_1.effects
  L11_2 = L11_2.by_name
  L11_2 = L11_2.stun
  L10_2.def = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  return L8_2
end

L8_1.play_start_fly_anim = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.effects
  L2_2 = L2_2._stacks
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.destroy
    L6_2(L7_2)
  end
end

L8_1.remove_all_effects = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.skeleton
  if L1_2 then
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.controller
    if L1_2 then
      L1_2 = A0_2.skeleton
      L1_2 = L1_2.controller
      
      function L2_2(A0_3)
        local L1_3
      end
      
      L1_2.OnEvent = L2_2
    end
  end
end

L8_1.mute_sound = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.is_dead
  if L1_2 then
    return
  end
  L1_2 = A0_2.battle
  L2_2 = L1_2.map_catch_zone_effects
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.unit_id
    if not L2_2 then
      L2_2 = 0
    end
    L3_2 = L1_2.map_catch_zone_effects
    L3_2 = L3_2[L2_2]
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.destroy
      L4_2(L5_2)
      L4_2 = L1_2.map_catch_zone_effects
      L4_2[L2_2] = nil
    end
  end
  L2_2 = A0_2.model
  L2_2.is_death_with_effect = true
  L2_2 = A0_2._container_select
  if L2_2 then
    L2_2 = A0_2._container_select
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.on_dead
  L3_2 = A0_2
  L2_2(L3_2)
end

L8_1.on_dead = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.model
  L2_2 = L2_2.config
  L2_2 = L2_2.size_mod
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = {}
  L4_2 = A0_2.position
  L4_2 = L4_2.x
  L5_2 = A0_2.position
  L5_2 = L5_2.y
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = L5_1.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.disappear_frog_snd
  L4_2.def = L5_2
  L5_2 = {}
  L6_2 = L2_2
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.scale = L5_2
  L4_2.origin = L3_2
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.add_effect
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.make_visible
  L7_2 = {}
  L7_2.alpha = 0
  L7_2.time = 0.1
  L7_2.thread = A1_2
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.destroy
    L2_3 = A0_2.battle
    L0_3(L1_3, L2_3)
  end
  
  L7_2.end_function = L8_2
  L5_2(L6_2, L7_2)
end

L8_1.disapear = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if A1_2 == "Move" then
    L3_2 = A0_2._run_animation
    if L3_2 then
      A1_2 = A0_2._run_animation
    end
  end
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.start_animation
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.start_animation = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if A1_2 == "Move" then
    L3_2 = A0_2._run_animation
    if L3_2 then
      A1_2 = A0_2._run_animation
    end
  end
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.add_animation
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.add_animation = L10_1
L10_1 = 1000
L11_1 = {}
L11_1.HeroArrow_rare_1 = "snd_throw_projectile_weapons_1"
L11_1.MonsTroll = "snd_throw_projectile_weapons_2"
L11_1.HeroShaman_rare_1 = "snd_orc_shaman_ability_1"
L11_1.HeroFire = "snd_throw_projectile_weapons_1"
L11_1.HeroOrcette = "snd_throw_projectile_weapons_1"
L11_1.MonsOrcFighter = "snd_blow_sword_3"
L11_1.MonsOrcBowman = "snd_throw_projectile_weapons_1"
L11_1.BossDragonGuard = "snd_plamya_dmg"
L11_1.funnel = "snd_karma_ability_3"
L11_1.rune_appear = "snd_biara_ability_3"

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.battle
  if L3_2 then
    L3_2 = A0_2.skeleton
    if L3_2 then
      L3_2 = A0_2.skeleton
      L3_2 = L3_2.controller
      if L3_2 then
        L3_2 = A0_2.battle
        L4_2 = L3_2
        L3_2 = L3_2.check_sound_distance
        L5_2 = A0_2
        L3_2 = L3_2(L4_2, L5_2)
        L4_2 = A0_2.model
        if L4_2 then
          L4_2 = A0_2.model
          L4_2 = L4_2._force_target
          if L4_2 then
            L4_2 = A0_2.model
            L4_2 = L4_2._force_target
            L4_2 = L4_2.delegate
            if L4_2 then
              L4_2 = A0_2.battle
              L5_2 = L4_2
              L4_2 = L4_2.check_sound_distance
              L6_2 = A0_2.model
              L6_2 = L6_2._force_target
              L6_2 = L6_2.delegate
              L4_2 = L4_2(L5_2, L6_2)
              if L4_2 then
                L5_2 = L3_2 + L4_2
                L3_2 = L5_2 * 0.5
              end
            end
          end
        end
        L4_2 = 0
        if L3_2 then
          L5_2 = L10_1
          if L3_2 <= L5_2 then
            L5_2 = L10_1
            L5_2 = L5_2 - L3_2
            L6_2 = L10_1
            L4_2 = L5_2 / L6_2
        end
        else
          L5_2 = A0_2.force_snd
          if L5_2 then
            L4_2 = 1
          end
        end
        if 0 < L4_2 then
          L5_2 = A2_2 or L5_2
          if not A2_2 then
            L5_2 = L11_1[A1_2]
          end
          if A1_2 == "BossDragonGuard" and L5_2 == "snd_plamya_dmg" then
            L4_2 = 2
          end
          if L5_2 then
            L6_2 = L6_1.get_effect_sound
            L7_2 = L5_2
            L6_2 = L6_2(L7_2)
            if L6_2 then
              L7_2 = 50 * L4_2
              L8_2 = A0_2.skeleton
              L10_2 = L6_2
              L9_2 = L6_2.PlayExControl
              L11_2 = 0
              L12_2 = L7_2 / 100
              L13_2 = 0
              L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
              L8_2._last_sound = L9_2
              L8_2 = A0_2.skeleton
              L8_2 = L8_2._last_sound
              if L8_2 then
                L8_2 = A0_2.skeleton
                L8_2 = L8_2._last_sound
                L8_2.Pitch = 1
              end
            end
          end
        end
      end
    end
  end
end

L8_1.play_skill_cast_snd = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.low_power_timer
  if L2_2 then
    L2_2 = A0_2.low_power_timer
    L2_2 = L2_2 - A1_2
    A0_2.low_power_timer = L2_2
    L2_2 = A0_2.low_power_timer
    if 0 < L2_2 then
      return
    end
  end
  L2_2 = A0_2.bars
  if L2_2 then
    A0_2.low_power_timer = 0.5
    L2_2 = A0_2.low_power_color
    if L2_2 then
      A0_2.low_power_color = nil
    else
      A0_2.low_power_color = "#ff2400"
    end
    L2_2 = A0_2.bars
    L3_2 = L2_2
    L2_2 = L2_2.set_color
    L4_2 = A0_2.low_power_color
    L2_2(L3_2, L4_2)
  end
end

L8_1.do_low_power = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.low_power_timer
  if L1_2 then
    A0_2.low_power_timer = nil
    A0_2.low_power_color = nil
    L1_2 = A0_2.bars
    if L1_2 then
      L1_2 = A0_2.bars
      L2_2 = L1_2
      L1_2 = L1_2.set_color
      L3_2 = nil
      L1_2(L2_2, L3_2)
    end
  end
end

L8_1.stop_low_power = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.destroy
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L7_1
  L3_2 = L2_2
  L2_2 = L2_2.discard
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
end

L8_1.destroy = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.model
  L2_2 = L1_2.position
  L3_2 = L1_2.battle
  L3_2 = L3_2.tick
  A0_2.tick = L3_2
  L3_2 = A0_2.position
  L4_2 = L2_2[1]
  L3_2.x = L4_2
  L3_2 = A0_2.position
  L4_2 = L2_2[2]
  L3_2.y = L4_2
  L3_2 = A0_2.velocity
  L3_2.x = 0
  L3_2 = A0_2.velocity
  L3_2.y = 0
  L4_2 = A0_2
  L3_2 = A0_2.update_position
  L3_2(L4_2)
end

L8_1.do_stop_move = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.check_touch
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 and A2_2 then
    L4_2 = A0_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.on_battle_hover_click
    L6_2 = A0_2.model
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.model
    L4_2 = L4_2.quests
    if L4_2 then
      L4_2 = A0_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.on_quest_person_click
      L6_2 = A0_2.model
      L4_2(L5_2, L6_2)
    else
      L4_2 = A0_2.model
      L4_2 = L4_2._attach_quest
      if L4_2 then
        L4_2 = A0_2.battle
        L5_2 = L4_2
        L4_2 = L4_2.on_quest_target_click
        L6_2 = A0_2.model
        L4_2(L5_2, L6_2)
      end
    end
  end
  return L3_2
end

L8_1.check_touch = L12_1
return L8_1
