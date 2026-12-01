local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.entity"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "battle.cut.unit_model"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L8_1 = L1_1.freeze
L7_1.fade = L8_1
L8_1 = L1_1.unfreeze
L7_1.unfade = L8_1
L8_1 = L0_1.class
L8_1 = L8_1()
L9_1 = L6_1.get_manual_skill_select_type
L8_1.get_manual_skill_select_type = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A3_2.config
  L5_2 = L6_1
  L6_2 = {}
  L7_2 = A2_2.id
  L6_2.id = L7_2
  L7_2 = L4_2.stars
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.stars = L7_2
  L7_2 = L4_2.rank
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.rank = L7_2
  L7_2 = L4_2.level
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.level = L7_2
  L7_2 = L4_2.skills
  L6_2.skills = L7_2
  L7_2 = {}
  L8_2 = A3_2.size_mod
  L7_2.size_mod = L8_2
  L8_2 = L4_2.hp_mod
  L7_2.hp_mod = L8_2
  L8_2 = A3_2.is_monster
  L7_2.is_monster = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.model = L5_2
  L5_2 = A0_2.model
  L6_2 = A3_2.is_monster
  L6_2 = not L6_2
  L5_2.will_cast_manual_skill = L6_2
  L5_2 = A0_2.model
  L7_2 = A1_2
  L6_2 = A1_2.convert_to_battle_coord
  L8_2 = A3_2.position
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L5_2 = A0_2.model
  L6_2 = L5_2
  L5_2 = L5_2.set_camp
  L7_2 = A3_2.is_monster
  if L7_2 then
    L7_2 = L4_1.camp
    L7_2 = L7_2.right
    if L7_2 then
      goto lbl_52
    end
  end
  L7_2 = L4_1.camp
  L7_2 = L7_2.left
  ::lbl_52::
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.model
  L6_2 = L5_2
  L5_2 = L5_2.add_unit
  L7_2 = A0_2.model
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.model
  L6_2 = A1_2.model
  L5_2.battle = L6_2
  L5_2 = L2_1._init
  L6_2 = A0_2
  L7_2 = A0_2.model
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.model
  L5_2.delegate = A0_2
  L5_2 = A0_2.model
  L5_2 = L5_2.unit_id
  A0_2.id = L5_2
  A0_2.def = A2_2
  A0_2._anim_speed = 1
  L6_2 = A0_2
  L5_2 = A0_2.initialize
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.hide_hp_bar
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.do_idle
  L5_2(L6_2)
end

L7_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.bars
  L2_2 = L1_2
  L1_2 = L1_2.create_hp_dividers
  L3_2 = A0_2.model
  L3_2 = L3_2.attribs
  L3_2 = L3_2.HP
  L4_2 = A0_2.model
  L4_2 = L4_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L1_2(L2_2, L3_2, L4_2)
end

L7_1.configure_bars = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.convert_to_battle_coord
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A1_2 = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.Vector2f
  L4_2 = A1_2[1]
  L5_2 = A1_2[2]
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._target_position = L3_2
  A0_2._target_move = 0
  L3_2 = A0_2.position
  A0_2._begin_position = L3_2
  L3_2 = A0_2._target_position
  L4_2 = A0_2._begin_position
  L3_2 = L3_2 - L4_2
  L4_2 = L3_2
  L3_2 = L3_2.length
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 / A2_2
  A0_2._move_time = L3_2
  L3_2 = A0_2._move_time
  if 0 < L3_2 then
    L3_2 = A0_2._target_position
    L3_2 = L3_2.x
    L4_2 = A0_2._begin_position
    L4_2 = L4_2.x
    if L3_2 > L4_2 then
      L3_2 = A0_2.model
      L3_2.direction = 1
    else
      L3_2 = A0_2._target_position
      L3_2 = L3_2.x
      L4_2 = A0_2._begin_position
      L4_2 = L4_2.x
      if L3_2 < L4_2 then
        L3_2 = A0_2.model
        L3_2.direction = -1
      end
    end
    L3_2 = A0_2.state
    if L3_2 ~= "move" then
      L4_2 = A0_2
      L3_2 = A0_2.start_animation
      L5_2 = "Move"
      L6_2 = true
      L3_2(L4_2, L5_2, L6_2)
      A0_2.state = "move"
    end
  else
    A0_2._target_position = nil
  end
end

L7_1.walk_to = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.start_animation
  L3_2 = "Idle"
  L4_2 = true
  L1_2(L2_2, L3_2, L4_2)
  A0_2.state = "idle"
end

L7_1.do_idle = L9_1

function L9_1(A0_2)
  local L1_2
  while true do
    L1_2 = A0_2.state
    if L1_2 == "idle" then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L7_1.wait_is_idle = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.model
  L1_2 = L1_2.mp
  L2_2 = A0_2.model
  L2_2 = L2_2.attribs
  L2_2 = L2_2.MP
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.activate_ult_button
    L1_2(L2_2)
  else
    A0_2._can_cast_manual_button_active = false
  end
end

L7_1.update_mp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.is_battle_mode
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L7_1.baseclass
    L2_2 = L2_2.update
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_mp
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.model
  L3_2 = L2_2.speeder
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = 1
  L5_2 = 1
  L6_2 = L2_2.buff_effects
  L6_2 = L6_2.frozen
  if L6_2 then
    L3_2 = 0
  else
    L6_2 = L2_2.frozen_model
    if L6_2 then
      L3_2 = 0
      L5_2 = 0
    else
      L6_2 = A0_2.battle
      L6_2 = L6_2.is_move_forward
      if L6_2 then
        L4_2 = 1
      end
    end
  end
  L6_2 = A0_2.skeleton
  L7_2 = L6_2
  L6_2 = L6_2.set_speed
  L8_2 = L3_2 * L4_2
  L6_2(L7_2, L8_2)
  L6_2 = L2_1.update
  L7_2 = A0_2
  L8_2 = A1_2 * L3_2
  L8_2 = L8_2 * L4_2
  L9_2 = A1_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.effects
  L7_2 = L6_2
  L6_2 = L6_2.update
  L8_2 = A1_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.process_fade
  L6_2(L7_2)
  L6_2 = A0_2.object_container
  L7_2 = A0_2.fade_u_obj
  L7_2 = L7_2.Value
  L7_2 = 0 < L7_2
  L6_2.Enabled = L7_2
  L6_2 = A0_2.skeleton
  L6_2 = L6_2.container
  if L6_2 then
    L6_2 = L1_1.update_shader_enable
    L7_2 = A0_2
    L6_2(L7_2)
  end
  L6_2 = A0_2.is_dead
  if L6_2 then
    L3_2 = 1
    L7_2 = A0_2
    L6_2 = A0_2.update_v_position
    L8_2 = A1_2
    L9_2 = L3_2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A0_2
    L6_2 = A0_2.update_position
    L6_2(L7_2)
    L6_2 = A0_2.bars
    L7_2 = L6_2
    L6_2 = L6_2.update_hp
    L8_2 = 0
    L9_2 = A1_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A0_2.bars
    L7_2 = L6_2
    L6_2 = L6_2.dead
    L6_2(L7_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.update_hp
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._target_position
  if L6_2 then
    L6_2 = A0_2._target_move
    L7_2 = A0_2._move_time
    L6_2 = L6_2 / L7_2
    L7_2 = A0_2._begin_position
    L8_2 = 1 - L6_2
    L7_2 = L7_2 * L8_2
    L8_2 = A0_2._target_position
    L8_2 = L8_2 * L6_2
    L7_2 = L7_2 + L8_2
    A0_2.position = L7_2
    L7_2 = A0_2._target_move
    L7_2 = L7_2 + A1_2
    A0_2._target_move = L7_2
    L7_2 = A0_2._target_move
    L8_2 = A0_2._move_time
    if L7_2 > L8_2 then
      A0_2._target_position = nil
      L8_2 = A0_2
      L7_2 = A0_2.do_idle
      L7_2(L8_2)
    end
  end
  L6_2 = A0_2.model
  L7_2 = L6_2
  L6_2 = L6_2.get_runtime_scale
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = A0_2.scale_x_updater
  L8_2.value = L6_2
  L8_2 = A0_2.scale_y_updater
  L8_2.value = L7_2
  L9_2 = A0_2
  L8_2 = A0_2.update_v_position
  L10_2 = A1_2
  L11_2 = L3_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A0_2.scale_x_updater
  L8_2 = L8_2.value
  L9_2 = A0_2.scale_x_updater
  L9_2 = L9_2.current
  L8_2 = L8_2 * L9_2
  if L8_2 < 0 then
    L8_2 = A0_2.scale_x_updater
    L9_2 = L8_2
    L8_2 = L8_2.force
    L8_2(L9_2)
  end
  L8_2 = A0_2.scale_x_updater
  L9_2 = L8_2
  L8_2 = L8_2.update
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.scale_y_updater
  L9_2 = L8_2
  L8_2 = L8_2.update
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.root
  L9_2 = A0_2.position
  L9_2 = L9_2.y
  L10_2 = A0_2.scale_y_updater
  L10_2 = L10_2.current
  L10_2 = L10_2 - 1
  L10_2 = L10_2 * 10
  L9_2 = L9_2 + L10_2
  L8_2.Order = L9_2
  L9_2 = A0_2
  L8_2 = A0_2.update_position
  L8_2(L9_2)
end

L7_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.model
  L2_2 = {}
  L3_2 = A0_2.position
  L3_2 = L3_2.x
  L4_2 = A0_2.position
  L4_2 = L4_2.y
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.position = L2_2
  L1_2 = A0_2.model
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.velocity = L2_2
  L1_2 = A0_2.model
  L1_2 = L1_2.battle
  L1_2 = L1_2.tick
  A0_2.tick = L1_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.do_idle
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.show_hp_bar
  L1_2(L2_2)
end

L7_1.activate_battle_mode = L9_1

function L9_1(A0_2)
  local L1_2
end

L7_1.deactivate_battle_mode = L9_1

function L9_1(A0_2)
  local L1_2
  A0_2._can_cast_manual_button_active = true
end

L7_1.activate_ult_button = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2._can_cast_manual_button_active = false
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.cast_scenario_skill
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.attack = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.model
  L1_2.enable_ai = true
end

L7_1.enable_ai = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.model
  L1_2.enable_ai = nil
end

L7_1.disable_ai = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2._can_cast_manual_button_active
  return L1_2
end

L7_1.check_can_cast_manual_button_activate = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  A0_2.need_hp_bar = false
  L1_2 = A0_2.bars
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L7_1.hide_hp_bar = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.show_hp_bar
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.need_hp_bar = true
  L1_2 = A0_2.bars
  L2_2 = L1_2
  L1_2 = L1_2.force_show
  L1_2(L2_2)
end

L7_1.show_hp_bar = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.set_hp
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.set_hp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.set_hp
  L4_2 = A0_2.model
  L4_2 = L4_2.attribs
  L4_2 = L4_2.HP
  L4_2 = A1_2 * L4_2
  L4_2 = L4_2 / 100
  L2_2(L3_2, L4_2)
end

L7_1.set_hp_percent = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.set_mp
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.set_mp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.set_mp
  L4_2 = A0_2.model
  L4_2 = L4_2.attribs
  L4_2 = L4_2.MP
  L4_2 = A1_2 * L4_2
  L4_2 = L4_2 / 100
  L2_2(L3_2, L4_2)
end

L7_1.set_mp_percent = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.do_die
  return L1_2(L2_2)
end

L7_1.do_die = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.interrupt_long_skill
  return L1_2(L2_2)
end

L7_1.interrupt_long_skill = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = string
  L1_2 = L1_2.match
  L2_2 = A0_2.str
  L3_2 = ".+-(.+)"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = string
  L2_2 = L2_2.match
  L3_2 = A0_2.str
  L4_2 = ".++(.+)"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2 or L3_2
  L3_2 = L2_2 or L3_2
  if not L1_2 and not L2_2 then
    L3_2 = false
  end
  return L3_2
end

L7_1.need_popup = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L7_1.need_popup
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.pause
    L3_2 = A0_2._prev_popup_time
    if L3_2 then
      L3_2 = A0_2._prev_popup_time
      L4_2 = A0_2.model
      L4_2 = L4_2.battle
      L4_2 = L4_2.tick
      if L3_2 == L4_2 then
        goto lbl_18
      end
    end
    A0_2._popup_pause = 0
    goto lbl_21
    ::lbl_18::
    L3_2 = A0_2._popup_pause
    L3_2 = L3_2 + 0.2
    A0_2._popup_pause = L3_2
    ::lbl_21::
    if not L2_2 then
      L2_2 = A0_2._popup_pause
    end
    L3_2 = A0_2.model
    L3_2 = L3_2.battle
    L3_2 = L3_2.tick
    A0_2._prev_popup_time = L3_2
    L3_2 = A0_2.battle
    L3_2 = L3_2.popups
    L4_2 = L3_2
    L3_2 = L3_2.add_popup
    L5_2 = A1_2.str
    L6_2 = L5_1
    L7_2 = L6_2
    L6_2 = L6_2.transform_world
    L8_2 = A0_2.model
    L8_2 = L8_2.position
    L9_2 = 120
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = 100
    L8_2 = A1_2.color
    L9_2 = L2_2
    L10_2 = A1_2.on_end
    L11_2 = A1_2.big_size
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L7_1.add_popup = L9_1
return L7_1
