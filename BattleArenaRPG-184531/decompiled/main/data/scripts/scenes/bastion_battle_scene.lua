local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.bastion_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.player_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "scenes.base_battle_scene"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.edge_show"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.resource_label"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.scene_manager"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.animation"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "platform.social"
L13_1 = L13_1(L14_1)
L14_1 = 1
L15_1 = L0_1.class
L16_1 = L5_1
L15_1 = L15_1(L16_1)
L15_1.name = "BastionBattleScene"
L16_1 = require
L17_1 = "scenes.pvp_arena_battle_scene"
L16_1 = L16_1(L17_1)
L16_1 = L16_1.on_unit_dead
L15_1.on_unit_dead = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "bastion_battle"
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_1
  L3_2 = assert
  L4_2 = L1_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.battle = L2_2
  L2_2 = A0_2.battle
  L3_2 = A0_2.restore_from_represent
  L2_2.restore_from_represent = L3_2
end

L15_1.create_battle = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.represent_data
  if L2_2 then
    A0_2.restore_from_represent = true
  end
  L2_2 = A0_2.represent_data
  if not L2_2 then
    L2_2 = A1_2
  end
  A0_2.represent_data = L2_2
  L3_2 = L2_2.opponent
  L3_2 = L3_2.uid
  A0_2.opponent_uid = L3_2
  L3_2 = {}
  L4_2 = "bastion"
  L3_2[1] = L4_2
  A0_2.stat_mechanics = L3_2
  L3_2 = L2_2.battle
  A0_2.battle_model = L3_2
  L3_2 = L2_2.battle_at
  A0_2.battle_at = L3_2
  L3_2 = L6_1.instance
  L4_2 = L15_1.baseclass
  L4_2 = L4_2.present
  L5_2 = A0_2
  L4_2(L5_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "_Main"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/battle/tournament_screen.layout"
  L8_2 = ""
  L9_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  A0_2.battle_gui = L5_2
  L5_2 = A0_2.battle_gui
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L4_2.width
  L8_2 = L4_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size = L6_2
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/bastion/battle_result.layout"
  L8_2 = ""
  L9_2 = nil
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  A0_2.battle_result_widget = L5_2
  L5_2 = A0_2.battle_result_widget
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L4_2.width
  L8_2 = L4_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size = L6_2
  L5_2 = MyGUI
  L5_2 = L5_2.LayerManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.attachToLayerNode
  L7_2 = "TutorialPopups"
  L8_2 = A0_2.battle_result_widget
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.battle_result_widget
  L5_2.visible = false
  L5_2 = A0_2.battle_result_widget
  L6_2 = {}
  L7_2 = A0_2.battle_result_widget
  L7_2 = L7_2.left
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.rect
  L8_2 = L8_2.x
  L7_2 = L7_2 + L8_2
  L8_2 = A0_2.battle_result_widget
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L5_2 = A0_2.battle_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "time"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.time_label = L5_2
  L5_2 = A0_2.battle_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "pause"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2.visible = false
  end
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "player_auras"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L6_2.position
  L8_2 = L8_2.left
  L8_2 = L8_2 + 45
  L9_2 = L6_2.position
  L9_2 = L9_2.top
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.position = L7_2
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "opponent_auras"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.position
  L9_2 = L9_2.left
  L9_2 = L9_2 - 45
  L10_2 = L7_2.position
  L10_2 = L10_2.top
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L8_2 = L9_1
  L9_2 = A0_2.gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "opponent_souls"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L8_2 = L8_2(L9_2, L10_2)
  A0_2.opponent_souls_label = L8_2
  L8_2 = L9_1
  L9_2 = A0_2.gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "player_souls"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L8_2 = L8_2(L9_2, L10_2)
  A0_2.player_souls_label = L8_2
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "heroes"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2.top
  A0_2.heroes_w_top = L8_2
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "heroes_bg"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2.top
  A0_2.heroes_bg_w_top = L8_2
  L9_2 = A0_2
  L8_2 = A0_2.show_heroes_gui
  L8_2(L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.get_me
  L8_2 = L8_2(L9_2)
  L9_2 = log
  L9_2 = L9_2.info
  L10_2 = "hero_info"
  L11_2 = L0_1.tostringf
  L12_2 = L8_2
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L11_2(L12_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L9_2 = L2_2.opponent
  L10_2 = log
  L10_2 = L10_2.info
  L11_2 = "opponent_info"
  L12_2 = L0_1.tostringf
  L13_2 = L9_2
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L12_2(L13_2)
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L10_2 = MyGUI
  L10_2 = L10_2.LayoutManager
  L10_2 = L10_2.getInstancePtr
  L10_2 = L10_2()
  L11_2 = L10_2
  L10_2 = L10_2.loadLayout
  L12_2 = "ui/player_cell/player_cell.layout"
  L13_2 = ""
  L14_2 = A0_2.battle_gui
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "hero"
  L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2, L16_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L10_2 = L10_2[1]
  L11_2 = L4_1.fill_info
  L12_2 = L8_2
  L13_2 = L10_2
  L14_2 = false
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = MyGUI
  L11_2 = L11_2.LayoutManager
  L11_2 = L11_2.getInstancePtr
  L11_2 = L11_2()
  L12_2 = L11_2
  L11_2 = L11_2.loadLayout
  L13_2 = "ui/player_cell/opponent_player_cell.layout"
  L14_2 = ""
  L15_2 = A0_2.battle_gui
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "opponent"
  L15_2, L16_2, L17_2 = L15_2(L16_2, L17_2)
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L10_2 = L11_2[1]
  L11_2 = L4_1.fill_info
  L12_2 = L9_2
  L13_2 = L10_2
  L14_2 = false
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = L0_1.copy
  L12_2 = L8_2
  L11_2 = L11_2(L12_2)
  A0_2.player_info = L11_2
  L11_2 = L0_1.copy
  L12_2 = L9_2
  L11_2 = L11_2(L12_2)
  A0_2.opponent_info = L11_2
  L11_2 = L3_2.model
  L11_2 = L11_2.bastion
  L12_2 = A0_2.battle
  L12_2 = L12_2.model
  L12_2 = L12_2.battle_num
  L11_2 = L11_2[L12_2]
  A0_2.bastion_battle = L11_2
  L11_2 = L3_2.model
  L11_2 = L11_2.bastion
  L12_2 = L11_2
  L11_2 = L11_2.get_league
  L13_2 = A0_2.battle_at
  L11_2 = L11_2(L12_2, L13_2)
  A0_2.bastion_league = L11_2
  L11_2 = L3_2.bastion
  L12_2 = L11_2
  L11_2 = L11_2.compare_place
  L13_2 = L9_2.place
  L11_2 = L11_2(L12_2, L13_2)
  A0_2.is_hi = L11_2
end

L15_1.present = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.setup_modificator_btns
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "speedup"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "speedup_block"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.is_speedup_4x_unlocked
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L1_2.caption = "x4"
      L3_2 = A0_2.gui
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "speedup"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.textColour = "#FFD450"
    end
  end
end

L15_1.setup_modificator_btns = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.bastion
  L4_2 = L2_2
  L3_2 = L2_2.has_pass
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  return L3_2(L4_2, L5_2, L6_2)
end

L15_1.is_speedup_4x_unlocked = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_speedup
  L1_2 = L1_2(L2_2)
  if L1_2 == 1 then
    L3_2 = A0_2
    L2_2 = A0_2.is_speedup_4x_unlocked
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = 4
      if L2_2 then
        goto lbl_13
        L1_2 = L2_2 or L1_2
      end
    end
    L1_2 = 2
    ::lbl_13::
    L3_2 = A0_2
    L2_2 = A0_2.process_speedup
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.process_speedup
    L4_2 = 1
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.save_profile_speedup
  L2_2(L3_2)
end

L15_1.on_speedup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.load_profile_settings
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.profile_field
  if not L1_2 then
    return
  end
  L1_2 = L6_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = A0_2.profile_field
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.speedup
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.is_speedup_available
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.is_speedup_4x_unlocked
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = A0_2.battle
        L4_2 = L3_2
        L3_2 = L3_2.set_speedup
        L5_2 = 4
        L3_2(L4_2, L5_2)
        L3_2 = A0_2.gui
        L4_2 = L3_2
        L3_2 = L3_2.findWidget
        L5_2 = "speedup"
        L3_2 = L3_2(L4_2, L5_2)
        L3_2.caption = "x4"
        L3_2 = A0_2.gui
        L4_2 = L3_2
        L3_2 = L3_2.findWidget
        L5_2 = "speedup"
        L3_2 = L3_2(L4_2, L5_2)
        L3_2.textColour = "#FFD450"
      end
    end
  end
end

L15_1.load_profile_settings = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = L1_2.left
  L5_2 = A0_2.heroes_w_top
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.position = L3_2
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = L2_2.left
  L5_2 = A0_2.heroes_bg_w_top
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L3_2 = L7_1.show_drop_up
  L4_2 = L1_2
  L5_2 = L14_1
  L3_2(L4_2, L5_2)
  L3_2 = L7_1.show_drop_up
  L4_2 = L2_2
  L5_2 = L14_1
  L3_2(L4_2, L5_2)
end

L15_1.show_heroes_gui = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L7_1.hide_down
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L14_1
  L1_2(L2_2, L3_2)
  L1_2 = L7_1.hide_down
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L14_1
  L1_2(L2_2, L3_2)
end

L15_1.hide_heroes_gui = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L15_1.is_autoplay_visible = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L15_1.is_speedup_visible = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L8_1.bastion_settings
  L2_2 = L2_2.battle_time
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L3_2 = L3_2.time
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.bastion_battle
  L3_2 = L3_2.calc_scores
  L4_2 = A0_2.is_hi
  L5_2 = L2_2
  L6_2 = A0_2.bastion_league
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rating"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["bastion.battle.scores"]
  L6_2.scores = L3_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
end

L15_1.update = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.autoplay
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.emmit_cast_manual_skill
    L4_2 = A0_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.get_target_position
    L4_2, L5_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2)
  end
end

L15_1.on_hero_click = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L6_1.instance
  L3_2 = A1_2.rewards
  if L3_2 then
    L3_2 = {}
    L4_2 = A0_2.stat_mechanics
    L4_2 = L4_2[1]
    L3_2.mechanics = L4_2
    L4_2 = L2_2.bastion
    L5_2 = L4_2
    L4_2 = L4_2.get_active_id
    L4_2 = L4_2(L5_2)
    L3_2.k2 = L4_2
    L4_2 = L2_2.bastion
    L5_2 = L4_2
    L4_2 = L4_2.get_current_season_id
    L6_2 = A0_2.battle_at
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.k3 = L4_2
    L4_2 = L2_1.stat_rewards
    L5_2 = A1_2.rewards
    L6_2 = L3_2
    L7_2 = {}
    L7_2.mechanics = "bastion"
    L4_2(L5_2, L6_2, L7_2)
  end
end

L15_1.stat_rewards = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.battle_result
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = "bastion_battle_loss"
  L4_2 = nil
  L5_2 = L2_2.result_code
  L6_2 = L10_1.battle_result_code
  L6_2 = L6_2.win
  if L5_2 == L6_2 then
    L3_2 = "bastion_battle_win"
    L4_2 = L2_2.win_count
  else
    L5_2 = L2_2.win_count
    L6_2 = L2_2.loose_count
    if L5_2 == L6_2 then
      L3_2 = "bastion_battle_draw"
    end
  end
  L5_2 = L6_1.instance
  L6_2 = L5_2.bastion
  L7_2 = L6_2
  L6_2 = L6_2.get_current_season_id
  L8_2 = A0_2.battle_at
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.stat
  L8_2 = L7_2
  L7_2 = L7_2.send_event
  L9_2 = L3_2
  L10_2 = {}
  L11_2 = A0_2.stat_mechanics
  L11_2 = L11_2[1]
  L10_2.mechanics = L11_2
  L11_2 = A0_2.opponent_info
  L11_2 = L11_2.scores
  L10_2.k2 = L11_2
  L11_2 = A0_2.opponent_info
  L11_2 = L11_2.level
  L10_2.k3 = L11_2
  L11_2 = L5_2.model
  L11_2 = L11_2.bastion
  L12_2 = L11_2
  L11_2 = L11_2.get_scores
  L11_2 = L11_2(L12_2)
  L10_2.value = L11_2
  L11_2 = L2_2.bastion_id
  L10_2.type = L11_2
  L10_2.sub_type = L4_2
  L10_2.item = L6_2
  L11_2 = A0_2.opponent_uid
  L10_2.uid2 = L11_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L2_2.scores
  if L7_2 then
    L7_2 = L2_2.scores
    if 0 < L7_2 then
      L7_2 = {}
      L8_2 = A0_2.stat_mechanics
      L8_2 = L8_2[1]
      L7_2.mechanics = L8_2
      L8_2 = L2_2.bastion_id
      L7_2.k2 = L8_2
      L7_2.k3 = L6_2
      L8_2 = L5_2.bastion
      L9_2 = L8_2
      L8_2 = L8_2.get_user
      L8_2 = L8_2(L9_2)
      L9_2 = application
      L9_2 = L9_2.stat
      L10_2 = L9_2
      L9_2 = L9_2.receive
      L11_2 = {}
      L11_2.currency = "bastion_points"
      L12_2 = L2_2.scores
      L11_2.amount = L12_2
      L11_2.mechanics = L7_2
      L12_2 = L8_2.scores
      L11_2.value = L12_2
      L9_2(L10_2, L11_2)
    end
  end
end

L15_1.stat_result = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.log
  L3_2 = L2_2.heroes
  L3_2 = #L3_2
  L4_2 = ipairs
  L5_2 = L2_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_dead
    if L9_2 then
      L3_2 = L3_2 - 1
    end
  end
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = A0_2.battle
  L6_2 = L6_2.model
  L7_2 = L6_2
  L6_2 = L6_2.get_result_status_for_stats
  L8_2 = true
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = A0_2.stat_mechanics
  L8_2 = L8_2[1]
  L7_2.mechanics = L8_2
  L8_2 = A1_2.order_id
  L7_2.k2 = L8_2
  L8_2 = L6_1.instance
  L8_2 = L8_2.bastion
  L9_2 = L8_2
  L8_2 = L8_2.get_active_id
  L8_2 = L8_2(L9_2)
  L7_2.type = L8_2
  L8_2 = L6_1.instance
  L8_2 = L8_2.bastion
  L9_2 = L8_2
  L8_2 = L8_2.get_current_season_id
  L8_2 = L8_2(L9_2)
  L7_2.item = L8_2
  L7_2.count = L3_2
  L8_2 = L2_2.result
  L9_2 = L10_1.battle_result_code
  L9_2 = L9_2.win
  if L8_2 == L9_2 then
    L8_2 = A0_2.battle
    L8_2 = L8_2.model
    L9_2 = L8_2
    L8_2 = L8_2.get_stars
    L8_2 = L8_2(L9_2)
    if L8_2 then
      goto lbl_51
    end
  end
  L8_2 = nil
  ::lbl_51::
  L7_2.sub_type = L8_2
  L8_2 = A0_2.opponent_uid
  L7_2.uid2 = L8_2
  L4_2(L5_2, L6_2, L7_2)
end

L15_1.stat_one_result = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.battle_gui
  L1_2.enabled = false
  L1_2 = L6_1.instance
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L1_2.bastion
    L1_3 = L0_3
    L0_3 = L0_3.process_battle_end
    L2_3 = {}
    L3_3 = A0_2.opponent_uid
    L2_3.opponent_uid = L3_3
    L3_3 = A0_2.battle
    L3_3 = L3_3.model
    L2_3.battle = L3_3
    L3_3 = A0_2.bastion_battle
    L2_3.bastion_battle = L3_3
    L3_3 = A0_2.bastion_league
    L2_3.bastion_league = L3_3
    L3_3 = A0_2.is_hi
    L2_3.is_hi = L3_3
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.player_info
    L0_3.player_data = L1_3
    L1_3 = A0_2.opponent_info
    L0_3.opponent_data = L1_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.stat_one_result
    L3_3 = L0_3
    L1_3(L2_3, L3_3)
    L1_3 = L1_2.bastion
    L2_3 = L1_3
    L1_3 = L1_3.set_next_battle
    L3_3 = L0_3.log
    L1_3(L2_3, L3_3)
    L1_3 = L1_2.bastion
    L2_3 = L1_3
    L1_3 = L1_3.is_last_battle
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L1_3 = L13_1.send_gameplay_event
      if L1_3 then
        L1_3 = L13_1.send_gameplay_event
        L2_3 = "stop"
        L1_3(L2_3)
      end
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_battle_result
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
      L1_3 = L0_1.pause
      L2_3 = 2
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.hide_battle_result
      L1_3(L2_3)
      L1_3 = L1_2.bastion
      L2_3 = L1_3
      L1_3 = L1_3.create_end_command
      L3_3 = A0_2.bastion_league
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = L1_2
      L3_3 = L2_3
      L2_3 = L2_3.execute_drop
      L4_3 = L1_3
      L2_3 = L2_3(L3_3, L4_3)
      if not L2_3 then
        L3_3 = L3_1.show
        L4_3 = {}
        L5_3 = TRSTR
        L5_3 = L5_3.ERROR
        L4_3.title = L5_3
        L5_3 = L6_1.instance
        L5_3 = L5_3.guild
        L5_3 = L5_3.format_error_message
        L6_3 = state
        L7_3 = "guild_expedition.failed_finish"
        L5_3 = L5_3(L6_3, L7_3)
        L4_3.text = L5_3
        L3_3(L4_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.pop_delayed
        L3_3(L4_3)
        return
      else
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.stat_rewards
        L5_3 = L1_3
        L3_3(L4_3, L5_3)
      end
      L3_3 = L1_2
      L4_3 = L3_3
      L3_3 = L3_3.force_commit
      L5_3 = false
      L3_3(L4_3, L5_3)
      L3_3 = L1_2.bastion
      L4_3 = L3_3
      L3_3 = L3_3.process_end_command
      L5_3 = L1_3
      L3_3(L4_3, L5_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.stat_result
      L5_3 = L1_3
      L3_3(L4_3, L5_3)
      L3_3 = require
      L4_3 = "window.bastion.battle_all_end_modal"
      L3_3 = L3_3(L4_3)
      L4_3 = L3_3
      L5_3 = {}
      L6_3 = L1_3.args
      L6_3 = L6_3.log
      L5_3.logs = L6_3
      L6_3 = L1_3.args
      L6_3 = L6_3.result_code
      L5_3.result_code = L6_3
      L5_3.drop = L2_3
      L6_3 = L0_3.player_data
      L5_3.player_data = L6_3
      L6_3 = L0_3.opponent_data
      L5_3.opponent_data = L6_3
      L6_3 = L1_3.battle_result
      L6_3 = L6_3.win_count
      L5_3.souls = L6_3
      L6_3 = L1_3.battle_result
      L6_3 = L6_3.loose_count
      L5_3.opp_souls = L6_3
      L6_3 = L1_3.battle_scores
      L5_3.battle_scores = L6_3
      L4_3 = L4_3(L5_3)
      L6_3 = L4_3
      L5_3 = L4_3.show
      L5_3(L6_3)
      L6_3 = L4_3
      L5_3 = L4_3.wait_close
      L5_3(L6_3)
      L6_3 = L4_3
      L5_3 = L4_3.get_drop_resources
      L5_3 = L5_3(L6_3)
      L6_3 = next
      L7_3 = L5_3
      L6_3 = L6_3(L7_3)
      if not L6_3 then
        L5_3 = nil
      end
      L6_3 = L11_1
      L7_3 = L6_3
      L6_3 = L6_3.pop_current
      L8_3 = {}
      L8_3.drop_resources = L5_3
      L6_3(L7_3, L8_3)
    else
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.hide_heroes_gui
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_battle_result
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
      L1_3 = L0_1.pause
      L2_3 = 2
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.hide_battle_result
      L1_3(L2_3)
      L1_3 = A0_2.battle
      L2_3 = L1_3
      L1_3 = L1_3.clear_units
      L1_3(L2_3)
      L1_3 = L0_1.pause
      L2_3 = 1
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.start_new_battle
      L1_3(L2_3)
      L1_3 = A0_2.gui
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "speedup"
      L1_3 = L1_3(L2_3, L3_3)
      L1_3 = L1_3.caption
      if L1_3 == "x4" then
        L1_3 = "#FFD450"
        if L1_3 then
          goto lbl_179
        end
      end
      L1_3 = A0_2.gui
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "speedup"
      L1_3 = L1_3(L2_3, L3_3)
      L1_3 = L1_3.caption
      if L1_3 == "x2" then
        L1_3 = "#00FFFF"
        if L1_3 then
          goto lbl_179
        end
      end
      L1_3 = "#FFFFFF"
      ::lbl_179::
      L2_3 = A0_2.gui
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "speedup"
      L2_3 = L2_3(L3_3, L4_3)
      L2_3.textColour = L1_3
    end
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.on_complete = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  A0_2.restore_from_represent = nil
  L1_2 = L6_1.instance
  L2_2 = L1_2.bastion
  L3_2 = L2_2
  L2_2 = L2_2.create_battle
  L4_2 = A0_2.bastion_battle
  L4_2 = L4_2.phase
  L5_2 = A0_2.opponent_uid
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = {}
  L3_2.battle = L2_2
  L4_2 = L2_2.start_time
  L3_2.battle_at = L4_2
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.on_next_battle_start
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_auras
  L4_2(L5_2)
  L4_2 = A0_2.opponent_souls_label
  L5_2 = L4_2
  L4_2 = L4_2.set_value
  L6_2 = 0
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.player_souls_label
  L5_2 = L4_2
  L4_2 = L4_2.set_value
  L6_2 = 0
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_heroes_buttons
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.show_heroes_gui
  L4_2(L5_2)
  L4_2 = A0_2.gui
  L4_2.enabled = true
  L4_2 = A0_2.battle_gui
  L4_2.enabled = true
  L4_2 = A0_2.represent_data
  L4_2.battle = L2_2
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = "battle_start"
  L7_2 = {}
  L7_2.mechanics = "bastion"
  L8_2 = L2_2.order_id
  L7_2.k2 = L8_2
  L8_2 = L1_2.bastion
  L9_2 = L8_2
  L8_2 = L8_2.get_active_id
  L8_2 = L8_2(L9_2)
  L7_2.type = L8_2
  L8_2 = L1_2.bastion
  L9_2 = L8_2
  L8_2 = L8_2.get_current_season_id
  L11_2 = L1_2
  L10_2 = L1_2.server_time
  L10_2, L11_2 = L10_2(L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2.item = L8_2
  L8_2 = L2_2.start_heroes
  L8_2 = #L8_2
  L7_2.count = L8_2
  L8_2 = A0_2.opponent_uid
  L7_2.uid2 = L8_2
  L4_2(L5_2, L6_2, L7_2)
end

L15_1.start_new_battle = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.restore_from_represent
  if L1_2 then
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "heroes"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "heroes_bg"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    return
  end
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.heroes_buttons
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2.heroes_buttons
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.destroy
      L6_2(L7_2)
      L6_2 = MyGUI
      L6_2 = L6_2.Gui
      L6_2 = L6_2.getInstancePtr
      L6_2 = L6_2()
      L7_2 = L6_2
      L6_2 = L6_2.destroyWidget
      L8_2 = L5_2._layout
      L6_2(L7_2, L8_2)
    end
    L1_2 = {}
    A0_2.heroes_buttons = L1_2
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.setup_heroes_buttons
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.setup_heroes_buttons = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L11_1
  L3_2 = L2_2
  L2_2 = L2_2.show_fade
  L2_2(L3_2)
  L2_2 = A0_2.battle_result_widget
  L2_2.visible = true
  L2_2 = A0_2.battle_result_widget
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.result_code
  L4_2 = L10_1.battle_result_code
  L4_2 = L4_2.win
  if L3_2 == L4_2 then
    L3_2 = "VICTORY"
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = "FAILED"
  ::lbl_19::
  L4_2 = A1_2.souls
  L5_2 = ":"
  L6_2 = A1_2.opp_souls
  L7_2 = "\n"
  L8_2 = TRSTR
  L8_2 = L8_2[L3_2]
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
  L2_2.caption = L4_2
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "speedup"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.textColour = "#FFFFFF"
  L4_2 = L12_1.build_sequency
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerAlpha
  L9_2 = A0_2.battle_result_widget
  L9_2 = L9_2.Color
  L8_2 = L8_2(L9_2)
  L7_2.Begin = 0
  L7_2.End = 1
  L7_2[1] = L8_2
  L6_2.time = 0.5
  L6_2[1] = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.Start
  L5_2(L6_2)
  L5_2 = A0_2.root_thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L15_1.show_battle_result = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1
  L2_2 = L1_2
  L1_2 = L1_2.hide_fade
  L1_2(L2_2)
  L1_2 = L12_1.build_sequency
  L2_2 = {}
  L3_2 = {}
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ControllerAlpha
  L6_2 = A0_2.battle_result_widget
  L6_2 = L6_2.Color
  L5_2 = L5_2(L6_2)
  L4_2.Begin = 1
  L4_2.End = 0
  L4_2[1] = L5_2
  L3_2.time = 0.5
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = A0_2.battle_result_widget
    L0_3.visible = false
  end
  
  L3_2.on_end = L5_2
  L3_2[1] = L4_2
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.Start
  L2_2(L3_2)
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L15_1.hide_battle_result = L16_1
return L15_1
