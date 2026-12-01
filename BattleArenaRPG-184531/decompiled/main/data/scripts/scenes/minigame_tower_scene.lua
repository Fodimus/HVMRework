local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.minigame_tower.minigame_tower_battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.minigame_tower.chest_opening_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "ui.scene_with_transition"
L10_1, L11_1, L12_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1, L12_1)
L9_1.name = "MinigameTowerScene"
L10_1 = "minigame_tower"

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L1_2.name = "ui/minigame_towers/scene.layout"
  L1_2.fullscreen = true
  L2_2 = {}
  L3_2 = {}
  L3_2.container = "_Main"
  L3_2.layout = "ui/common/scene_back_close.layout"
  L2_2[1] = L3_2
  L1_2.subitems = L2_2
  A0_2.layout = L1_2
  L1_2 = {}
  L2_2 = "minigame_tower"
  L1_2[1] = L2_2
  A0_2.stat_mechanics = L1_2
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.minigame_towers
  L2_2 = A0_2._tower_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L9_1.tower_model = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.minigame_towers
  L3_2 = L1_2
  L2_2 = L1_2.get_battle_data
  L4_2 = A0_2._tower_id
  L5_2 = A0_2._stage
  return L2_2(L3_2, L4_2, L5_2)
end

L9_1.get_battle_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.battle = L1_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.update_battle_data
  L1_2(L2_2)
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.present
  L3_2 = A0_2.root_container
  L1_2(L2_2, L3_2)
end

L9_1.create_battle = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2._attack_started
  return L1_2
end

L9_1.attack_started = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._attack_started
  if L2_2 then
    return
  end
  A0_2._attack_started = true
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L10_1
  L4_2 = "start_attack"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.enable_attack_btns
  L4_2 = false
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L0_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2.battle
    L0_3 = L0_3.data
    if L0_3 then
      L0_3 = A0_2.battle
      L0_3 = L0_3.data
      L0_3 = L0_3.hero_attack_step
    end
    L1_3 = L0_3 == 1
    L2_3 = A0_2.battle
    L2_3 = L2_3.data
    if L2_3 then
      L2_3 = A0_2.battle
      L2_3 = L2_3.data
      L2_3 = L2_3.rooms_count
    end
    L2_3 = L0_3 == L2_3
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.tower_model
    L3_3 = L3_3(L4_3)
    L4_3 = L3_3
    L3_3 = L3_3.is_successful_attack
    L5_3 = A1_2
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = {}
    L5_3 = "mini_tower"
    L6_3 = A0_2._tower_id
    L4_3.k1 = L6_3
    L6_3 = A0_2._stage
    L6_3 = L6_3 + 1
    L4_3.k2 = L6_3
    L4_3[1] = L5_3
    if L1_3 then
      L5_3 = application
      L5_3 = L5_3.stat
      L6_3 = L5_3
      L5_3 = L5_3.send_event
      L7_3 = "battle_start"
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    if L2_3 and L3_3 then
      L5_3 = application
      L5_3 = L5_3.stat
      L6_3 = L5_3
      L5_3 = L5_3.send_event
      L7_3 = "battle_win"
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    if not L3_3 then
      L4_3.k3 = L0_3
      L5_3 = A1_2
      L4_3.type = L5_3
      L5_3 = application
      L5_3 = L5_3.stat
      L6_3 = L5_3
      L5_3 = L5_3.send_event
      L7_3 = "battle_loss"
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    L5_3 = A0_2.battle
    L6_3 = L5_3
    L5_3 = L5_3.attack_room
    L7_3 = A1_2
    L8_3 = L3_3
    L5_3(L6_3, L7_3, L8_3)
  end
  
  L2_2(L3_2, L4_2)
end

L9_1.start_attack = L11_1
L11_1 = 30

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  A0_2._btns_container = L1_2
  L1_2 = A0_2.root_container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._btns_container
  L1_2(L2_2, L3_2)
  L1_2 = {}
  A0_2.attack_btns = L1_2
  L1_2 = pairs
  L2_2 = A0_2.battle
  L2_2 = L2_2.tower
  L2_2 = L2_2.rooms
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = A0_2.battle
    L5_2 = L5_2.tower
    L6_2 = L5_2
    L5_2 = L5_2.get_element_img
    L7_2 = "attack_button"
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.SetSize
    L8_2 = L11_1
    L9_2 = L11_1
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = Sandbox
    L6_2 = L6_2.Container
    L6_2 = L6_2()
    L8_2 = L6_2
    L7_2 = L6_2.AddObject
    L9_2 = L0_1.new
    L10_2 = {}
    L11_2 = Sandbox
    L11_2 = L11_2.Sprite
    L11_2 = L11_2()
    L10_2.Image = L5_2
    L10_2[1] = L11_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L7_2 = A0_2._btns_container
    L8_2 = L7_2
    L7_2 = L7_2.AddObject
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.attack_btns
    L7_2[L4_2] = L6_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.align_attack_btns
  L1_2(L2_2)
end

L9_1.create_attack_btns = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.tower
  L3_2 = L2_2
  L2_2 = L2_2.room_rect
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L9_1.get_room_rect = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.attack_btns
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.Translate
  L4_2 = MyGUI
  L4_2 = L4_2.IntRect
  L5_2 = L3_2.x
  L6_2 = L3_2.y
  L7_2 = L3_2.x
  L8_2 = L11_1
  L7_2 = L7_2 + L8_2
  L8_2 = L3_2.y
  L9_2 = L11_1
  L8_2 = L8_2 + L9_2
  return L4_2(L5_2, L6_2, L7_2, L8_2)
end

L9_1.get_room_btn_rect = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2._locked
  if L3_2 then
    L3_2 = A0_2._allowed_room
    if not L3_2 then
      return
    end
  end
  L3_2 = A0_2._attack_started
  if L3_2 then
    return
  end
  L3_2 = pairs
  L4_2 = A0_2.attack_btns
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_room_rect
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2._allowed_room
    if L8_2 then
      L8_2 = A0_2._allowed_room
      if L8_2 ~= L6_2 then
        goto lbl_47
      end
    end
    L9_2 = L7_2
    L8_2 = L7_2.inside
    L10_2 = {}
    L11_2 = A1_2
    L12_2 = A2_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.get_room_btn_rect
      L10_2 = L6_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L8_2
      L8_2 = L8_2.inside
      L10_2 = {}
      L11_2 = A1_2
      L12_2 = A2_2
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        goto lbl_47
      end
    end
    L9_2 = A0_2
    L8_2 = A0_2.start_attack
    L10_2 = L6_2
    L8_2(L9_2, L10_2)
    ::lbl_47::
  end
end

L9_1.check_touch_room = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._locked = A1_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "back"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.inheritsPick = A1_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "close"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.inheritsPick = A1_2
end

L9_1.lock = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = 2
  L2_2 = A0_2.battle
  L2_2 = L2_2.tower
  L2_2 = L2_2.rooms
  L2_2 = L2_2[L1_2]
  if L2_2 then
    return L1_2
  end
end

L9_1.tutorial_room = L12_1

function L12_1(A0_2, A1_2)
  A0_2._allowed_room = A1_2
end

L9_1.reset_allowed_room = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._reset_offset_pr
  if L1_2 then
    L1_2 = A0_2._reset_offset_pr
    L2_2 = L1_2
    L1_2 = L1_2.Stop
    L1_2(L2_2)
    L1_2 = A0_2._reset_offset_pr
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._reset_offset_pr = nil
  end
end

L9_1.stop_reset_offset_pr = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._locked
  if not L2_2 then
    L2_2 = A0_2._attack_started
    if not L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L3_2 = A0_2
  L2_2 = A0_2.stop_reset_offset_pr
  L2_2(L3_2)
  L2_2 = A0_2._move_pos
  A0_2._move_pos = A1_2
  if not L2_2 then
    return
  end
  L3_2 = L2_2.y
  L4_2 = A1_2.y
  L3_2 = L3_2 - L4_2
  if L3_2 == 0 then
    return
  end
  L4_2 = A0_2.battle
  L4_2 = L4_2.tower
  L5_2 = L4_2
  L4_2 = L4_2.get_position
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root_container
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 0
  L8_2 = math
  L8_2 = L8_2.min
  L9_2 = L4_2.y
  L9_2 = -L9_2
  L10_2 = L5_2.TranslateY
  L10_2 = L10_2 - L3_2
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = {}
  L8_2 = L5_2.TranslateX
  L9_2 = L6_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2.Translate = L7_2
end

L9_1.on_mouse_move = L12_1

function L12_1(A0_2, A1_2)
  A0_2._move_pos = nil
end

L9_1.on_mouse_down = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._locked
  if not L1_2 then
    L1_2 = A0_2._attack_started
    if not L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L1_2 = A0_2.root_container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.TranslateX
  if L2_2 == 0 then
    L2_2 = L1_2.TranslateY
    if L2_2 == 0 then
      return
    end
  end
  L2_2 = L1_1.build_sequency
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerElastic
  L7_2 = L0_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.ControllerTranslate
  L10_2 = L1_2
  L9_2 = L9_2(L10_2)
  L10_2 = L1_2.Translate
  L8_2.Begin = L10_2
  L10_2 = {}
  L11_2 = 0
  L12_2 = 0
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2.End = L10_2
  L8_2[1] = L9_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2.Phases = 0
  L5_2.Hard = 6
  L5_2[1] = L6_2
  L4_2.time = 0.9
  
  function L6_2()
    local L0_3, L1_3
    A0_2._reset_offset_pr = nil
  end
  
  L4_2.on_end = L6_2
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  A0_2._reset_offset_pr = L2_2
end

L9_1.reset_root_container_offset = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.reset_root_container_offset
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_stable
  L2_2(L3_2)
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.TranslateY
  if L3_2 ~= 0 then
    return
  end
  L3_2 = A0_2.can_open_chest
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.open_chest
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.check_touch_room
  L5_2 = A1_2.x
  L6_2 = A1_2.y
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.on_mouse_up = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.npc_battle_dialog
  if not L2_2 then
    L2_2 = require
    L3_2 = "battle.battle_dialog"
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "_Main"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_2
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/battle/dialog_battle_popup.layout"
    L8_2 = ""
    L9_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L6_2 = A0_2
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    A0_2.npc_battle_dialog = L4_2
  end
  L2_2 = {}
  L3_2 = {}
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.heroes
  L4_2 = L4_2[1]
  L5_2 = L4_2
  L4_2 = L4_2.dump
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.active_skin
  if L5_2 then
    L5_2 = L8_1.skins
    L5_2 = L5_2.by_id
    L6_2 = L4_2.active_skin
    L5_2 = L5_2[L6_2]
    if L5_2 then
      goto lbl_44
    end
  end
  L5_2 = nil
  ::lbl_44::
  if L5_2 then
    L6_2 = L5_2.icon
    if L6_2 then
      goto lbl_50
    end
  end
  L6_2 = "HeroThunder"
  ::lbl_50::
  L3_2.hero_unit_name = L6_2
  L3_2.text = A1_2
  L6_2 = TRSTR
  L6_2 = L6_2["hero.1.name"]
  L3_2.name = L6_2
  L3_2.is_hero = true
  L2_2[1] = L3_2
  L6_2 = A0_2.npc_battle_dialog
  L7_2 = L6_2
  L6_2 = L6_2.show
  L8_2 = L2_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.npc_battle_dialog
  L7_2 = L6_2
  L6_2 = L6_2.wait_close
  L6_2(L7_2)
  A0_2.npc_battle_dialog = nil
end

L9_1.show_dialog = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L2_3 = true
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_dialog
    L2_3 = TRSTR
    L2_3 = L2_3["minigame_tower.fail_attack_msg"]
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.battle
    L1_3 = L0_3
    L0_3 = L0_3.get_ready_to_attack
    
    function L2_3(A0_4)
      local L1_4, L2_4, L3_4
      if not A0_4 then
        L1_4 = A0_2._btns_container
        L2_4 = L1_4
        L1_4 = L1_4.RemoveFromScene
        L1_4(L2_4)
        L1_4 = A0_2
        L2_4 = L1_4
        L1_4 = L1_4.create_attack_btns
        L1_4(L2_4)
      end
      L1_4 = A0_2
      L2_4 = L1_4
      L1_4 = L1_4.enable_attack_btns
      L3_4 = true
      L1_4(L2_4, L3_4)
      L1_4 = A0_2
      L2_4 = L1_4
      L1_4 = L1_4.lock
      L3_4 = false
      L1_4(L2_4, L3_4)
    end
    
    L0_3(L1_3, L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L9_1.show_fail_minigame_tower = L12_1

function L12_1(A0_2)
  local L1_2
  A0_2.can_open_chest = true
end

L9_1.on_last_hero_win_animation_started = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.tower_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.room_completed
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = L7_1.attack_minigame_tower_room
  L3_2 = {}
  L4_2 = A0_2._tower_id
  L3_2.tower_id = L4_2
  L3_2.room_id = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.update_battle_data
  L3_2(L4_2)
end

L9_1.complete_room = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2._attack_started
  if not L3_2 then
    return
  end
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = L10_1
  L5_2 = "finish_attack"
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.on_stable
  L3_2(L4_2)
  A0_2._attack_started = false
  if not A2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_fail_minigame_tower
    L3_2(L4_2)
    return
  end
  L3_2 = A0_2.attack_btns
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2
  L3_2 = L3_2.RemoveFromScene
  L3_2(L4_2)
  L3_2 = A0_2.attack_btns
  L3_2[A1_2] = nil
  L3_2 = next
  L4_2 = A0_2.attack_btns
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.align_attack_btns
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.enable_attack_btns
    L5_2 = true
    L3_2(L4_2, L5_2)
  else
    L3_2 = application
    L3_2 = L3_2.thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    
    function L5_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.open_chest
      L0_3(L1_3)
    end
    
    L3_2(L4_2, L5_2)
  end
end

L9_1.on_finish_attack_room = L12_1

function L12_1(A0_2)
  local L1_2
end

L9_1.on_hero_lose = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = pairs
  L2_2 = A0_2.attack_btns
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.battle
    L6_2 = L6_2.tower
    L7_2 = L6_2
    L6_2 = L6_2.room_rect
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L5_2
    L7_2 = L5_2.GetTransformModificator
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L9_2 = L6_2.left
    L10_2 = L11_1
    L9_2 = L9_2 - L10_2
    L10_2 = L6_2.top
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L7_2.Translate = L8_2
  end
end

L9_1.align_attack_btns = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = pairs
  L4_2 = A0_2.attack_btns
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.GetTransformModificator
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L10_2 = L11_1
    L10_2 = L10_2 * 0.5
    L11_2 = L11_1
    L11_2 = L11_2 * 0.5
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.Origin = L9_2
    if A1_2 or A2_2 ~= L6_2 then
      L9_2 = L1_1.build_sequency
      L10_2 = {}
      L11_2 = {}
      L12_2 = {}
      L13_2 = Sandbox
      L13_2 = L13_2.ControllerAlpha
      L15_2 = L7_2
      L14_2 = L7_2.GetColorModificator
      L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L14_2(L15_2)
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      if A1_2 then
        L14_2 = 0
        if L14_2 then
          goto lbl_33
        end
      end
      L14_2 = 1
      ::lbl_33::
      L12_2.Begin = L14_2
      if A1_2 then
        L14_2 = 1
        if L14_2 then
          goto lbl_40
        end
      end
      L14_2 = 0
      ::lbl_40::
      L12_2.End = L14_2
      L12_2[1] = L13_2
      L11_2.time = 0.3
      L11_2[1] = L12_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L11_2 = L9_2
      L10_2 = L9_2.Start
      L10_2(L11_2)
      L10_2 = A0_2.root_thread
      L11_2 = L10_2
      L10_2 = L10_2.AddThread
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    else
      L9_2 = L8_2.Scale
      L10_2 = 1.2
      L11_2 = 1.4
      L12_2 = L1_1.build_sequency
      L13_2 = {}
      L14_2 = {}
      L15_2 = {}
      L16_2 = Sandbox
      L16_2 = L16_2.ControllerScale
      L17_2 = L8_2
      L16_2 = L16_2(L17_2)
      L15_2.Begin = L9_2
      L15_2.End = L10_2
      L15_2[1] = L16_2
      L14_2.time = 0.15
      L14_2[1] = L15_2
      L15_2 = {}
      L16_2 = {}
      L17_2 = Sandbox
      L17_2 = L17_2.ControllerScale
      L18_2 = L8_2
      L17_2 = L17_2(L18_2)
      L16_2.Begin = L10_2
      L16_2.End = L9_2
      L16_2[1] = L17_2
      L15_2.time = 0.15
      L15_2[1] = L16_2
      L16_2 = {}
      L17_2 = {}
      L18_2 = Sandbox
      L18_2 = L18_2.ControllerScale
      L19_2 = L8_2
      L18_2 = L18_2(L19_2)
      L17_2.Begin = L9_2
      L17_2.End = L11_2
      L17_2[1] = L18_2
      L16_2.time = 0.2
      L16_2[1] = L17_2
      L17_2 = {}
      L18_2 = {}
      L19_2 = Sandbox
      L19_2 = L19_2.ControllerAlpha
      L21_2 = L7_2
      L20_2 = L7_2.GetColorModificator
      L20_2, L21_2 = L20_2(L21_2)
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.Begin = 1
      L18_2.End = 0
      L18_2[1] = L19_2
      L17_2.time = 0.2
      
      function L19_2()
        local L0_3, L1_3
        L8_2.Scale = 1
      end
      
      L17_2.on_end = L19_2
      L17_2[1] = L18_2
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L13_2[3] = L16_2
      L13_2[4] = L17_2
      L12_2 = L12_2(L13_2)
      L14_2 = L12_2
      L13_2 = L12_2.Start
      L13_2(L14_2)
      L13_2 = A0_2.root_thread
      L14_2 = L13_2
      L13_2 = L13_2.AddThread
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
end

L9_1.enable_attack_btns = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._tower_id
  L2_2 = A0_2._stage
  return L1_2, L2_2
end

L9_1.get_tower_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = pairs
  L4_2 = A0_2.battle
  L4_2 = L4_2.data
  L4_2 = L4_2.rooms
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = 0
    L9_2 = ipairs
    L10_2 = L7_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.hp
      L8_2 = L8_2 + L14_2
    end
    if not L1_2 or L2_2 > L8_2 then
      L9_2 = L6_2
      L2_2 = L8_2
      L1_2 = L9_2
    end
  end
  if L1_2 then
    L3_2 = A0_2.attack_btns
    if L3_2 then
      L3_2 = A0_2.attack_btns
      L3_2 = L3_2[L1_2]
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.get_room_btn_rect
        L5_2 = L1_2
        return L3_2(L4_2, L5_2)
    end
  end
  else
    L3_2 = nil
    return L3_2
  end
end

L9_1.get_weak_room_rect = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.stable_time
  if L1_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.tutorial
    L2_2 = L1_2
    L1_2 = L1_2.is_active
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L1_2 = os
  L1_2 = L1_2.time
  L1_2 = L1_2()
  L2_2 = A0_2.stable_time
  L1_2 = L1_2 - L2_2
  L2_2 = L8_1.settings
  L2_2 = L2_2.minigame_tower_help_time
  if L1_2 > L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_weak_room_rect
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = L3_1.instance
      L2_2 = L2_2.advisor
      L3_2 = L2_2
      L2_2 = L2_2.show_advise
      L4_2 = L1_2
      L2_2(L3_2, L4_2)
    end
    A0_2.stable_time = nil
  end
end

L9_1.check_help_advisor = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = os
  L1_2 = L1_2.time
  L1_2 = L1_2()
  A0_2.stable_time = L1_2
end

L9_1.on_stable = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = ui_event_sound
  L3_2 = "snd_fairy_root"
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_stable
  L2_2(L3_2)
  L2_2 = A1_2.tower_id
  A0_2._tower_id = L2_2
  L2_2 = A1_2.stage
  A0_2._stage = L2_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L10_1
  L4_2 = "present tower "
  L5_2 = A0_2._tower_id
  L6_2 = ", with stage "
  L7_2 = A0_2._stage
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_battle
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_attack_btns
  L2_2(L3_2)
  L2_2 = next
  L3_2 = A0_2.battle
  L3_2 = L3_2.tower
  L3_2 = L3_2.rooms
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.prepare_start_tutorial
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.open_chest
    L2_2(L3_2)
  end
end

L9_1.present = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.tutorial_room
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.tower_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.stage_def
  L3_2 = A0_2._stage
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.tutorial
  L2_2 = L2_2.minigame_tower
  L3_2 = L1_2.id
  if L2_2 < L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.lock
    L4_2 = true
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.hide_attack_btns
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.show_tower_top
    L2_2(L3_2)
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "hint"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  end
end

L9_1.prepare_start_tutorial = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hint"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = L1_1.build_sequency
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerAlpha
  L7_2 = L1_2.Color
  L6_2 = L6_2(L7_2)
  L5_2.Begin = 0
  L5_2.End = 1
  L5_2[1] = L6_2
  L4_2.time = 0.2
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
end

L9_1.show_hint = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_help_advisor
  L2_2(L3_2)
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.update = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_resize
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.on_resize
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L9_1.on_resize = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene
  L1_2(L2_2)
end

L9_1.on_close_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene
  L1_2(L2_2)
end

L9_1.on_back_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  return A1_2
end

L9_1.transition_effect = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.chest_opened
  if L1_2 then
    return
  end
  A0_2.chest_opened = true
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L10_1
  L3_2 = "open_chest"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.battle
  L1_2 = L1_2.tower
  L2_2 = L1_2
  L1_2 = L1_2.chest_delegate
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L2_2.scale = 0.17
  L2_2.final_scale = 0.3
  L3_2 = L1_2.position
  L2_2.chest_pos = L3_2
  L2_2.type = "minigame_tower_chest"
  L3_2 = L1_2.hide
  L3_2()
  L3_2 = L7_1.minigame_tower_award
  L4_2 = {}
  L5_2 = A0_2._tower_id
  L4_2.tower_id = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L3_2.rewards
    if L5_2 then
      goto lbl_48
    end
  end
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.free
    L5_2(L6_2)
  end
  A0_2.chest_opened = false
  L5_2 = log
  L5_2 = L5_2.error
  L6_2 = L10_1
  L7_2 = "open_chest_failed"
  L5_2(L6_2, L7_2)
  do return end
  ::lbl_48::
  L5_2 = {}
  L6_2 = "mini_tower_chest"
  L7_2 = A0_2._tower_id
  L5_2.k1 = L7_2
  L7_2 = A0_2._stage
  L7_2 = L7_2 + 1
  L5_2.k2 = L7_2
  L5_2[1] = L6_2
  L6_2 = L2_1.stat_rewards
  L7_2 = L3_2.rewards
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L5_1
  L7_2 = L2_2
  L8_2 = {}
  L9_2 = L3_2.rewards
  L8_2[1] = L9_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = application
  L7_2 = L7_2.app
  L8_2 = L7_2
  L7_2 = L7_2.RenderScreen
  L7_2 = L7_2(L8_2)
  L8_2 = nil
  if L7_2 then
    L9_2 = Sandbox
    L9_2 = L9_2.ContainerShader
    L9_2 = L9_2()
    L8_2 = L9_2
    L9_2 = shaders
    L9_2 = L9_2.noalpha
    L8_2.Shader = L9_2
    L10_2 = L8_2
    L9_2 = L8_2.AddObject
    L11_2 = L0_1.new
    L12_2 = {}
    L13_2 = Sandbox
    L13_2 = L13_2.Sprite
    L13_2 = L13_2()
    L12_2.Image = L7_2
    L12_2[1] = L13_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L10_2 = A0_2
  L9_2 = A0_2.pop
  L9_2(L10_2)
  if L8_2 then
    L9_2 = L6_1.current_scene
    L9_2 = L9_2.root_container
    L10_2 = L9_2
    L9_2 = L9_2.AddObject
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L10_2 = L6_2
  L9_2 = L6_2.show
  L9_2(L10_2)
  L9_2 = application
  L9_2 = L9_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = L6_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.tower_model
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L0_3 = L0_3.get_common_data
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3.completed
    if L1_3 then
      L1_3 = L6_1.current_scene
      L2_3 = L1_3
      L1_3 = L1_3.change_active_tower
      L1_3(L2_3)
    end
    L1_3 = L8_2
    if L1_3 then
      L1_3 = L8_2
      L2_3 = L1_3
      L1_3 = L1_3.RemoveFromScene
      L1_3(L2_3)
    end
  end
  
  L9_2(L10_2, L11_2)
end

L9_1.open_chest = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.attack_btns
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.GetColorModificator
    L6_2 = L6_2(L7_2)
    L6_2.Alpha = 0
  end
end

L9_1.hide_attack_btns = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.tower
  L2_2 = L1_2
  L1_2 = L1_2.get_position
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = L2_2.TranslateX
  L5_2 = L2_2.TranslateY
  L6_2 = L1_2.y
  L5_2 = L5_2 - L6_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.Translate = L3_2
end

L9_1.show_tower_top = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.stop_reset_offset_pr
  L1_2(L2_2)
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.discard = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = 0.5
  if A1_2 then
    L3_2 = A0_2.battle
    L3_2 = L3_2.tower
    L4_2 = L3_2
    L3_2 = L3_2.boss_animation
    L3_2(L4_2)
  end
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = L0_1.pause
    L1_3 = L2_2
    L0_3(L1_3)
    L0_3 = ui_event_sound
    L1_3 = "snd_biara_ability_3"
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root_container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.build_sequency
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerSplit
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2()
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L7_2[5] = L12_2
  L7_2[6] = L13_2
  L7_2[7] = L14_2
  L7_2[8] = L15_2
  L8_2 = L2_2 + 0.5
  L6_2.time = L8_2
  L6_2[1] = L7_2
  L7_2 = {}
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.ControllerElastic
  L10_2 = L0_1.new
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.ControllerTranslate
  L13_2 = L3_2
  L12_2 = L12_2(L13_2)
  L13_2 = L3_2.Translate
  L11_2.Begin = L13_2
  L13_2 = {}
  L14_2 = 0
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L11_2.End = L13_2
  L11_2[1] = L12_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L8_2.Phases = 0
  L8_2.Hard = 6
  L8_2[1] = L9_2
  L7_2.time = 1.1
  L7_2[1] = L8_2
  L8_2 = {}
  L9_2 = {}
  L10_2 = Sandbox
  L10_2 = L10_2.ControllerSplit
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2()
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L9_2[5] = L14_2
  L9_2[6] = L15_2
  L8_2.time = 0.6
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.enable_attack_btns
    L2_3 = true
    L0_3(L1_3, L2_3)
  end
  
  L8_2.on_end = L10_2
  L8_2[1] = L9_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root_thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.Start
  L5_2(L6_2)
  return L4_2
end

L9_1.start_animation_view = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_back_allowed
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  return L1_2(L2_2)
end

L9_1.on_back_pressed = L12_1
return L9_1
