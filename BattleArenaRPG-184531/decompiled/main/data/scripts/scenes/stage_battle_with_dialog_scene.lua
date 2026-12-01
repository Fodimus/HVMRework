local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.stage_battle_with_dialog"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.stage_battle_with_dialog"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.dialog_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "scenes.stage_battle_scene"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.edge_show"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L6_1
L8_1 = L8_1(L9_1)
L8_1.name = "StageBattleDialogScene"
L8_1.allow_pause_battle = true
L9_1 = 1
L10_1 = {}

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "stage_battle"
end

L8_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.dialog
  A0_2.dialog_data = L2_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.present = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.create
  L3_2 = A0_2.stage_id
  L4_2 = L4_1.instance
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.init_left_camp
  L5_2 = A0_2.heroes_data
  L3_2(L4_2, L5_2)
  L3_2 = L2_1
  L4_2 = L2_2
  L5_2 = nil
  L6_2 = A0_2.dialog_data
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.battle = L3_2
end

L8_1.create_battle = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.npc_battle_dialog
  if L2_2 then
    L2_2 = A0_2.pause_window
    if not L2_2 then
      L2_2 = A0_2.npc_battle_dialog
      L3_2 = L2_2
      L2_2 = L2_2.update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L8_1.update = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.lock_allow_cancel = true
  L1_2 = A0_2.npc_battle_dialog
  if not L1_2 then
    L1_2 = require
    L2_2 = "battle.battle_dialog"
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "_Main"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L1_2
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/battle/dialog_battle_popup.layout"
    L7_2 = ""
    L8_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = A0_2
    L6_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    A0_2.npc_battle_dialog = L3_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.pause_battle
  L1_2(L2_2)
  L1_2 = A0_2.dialog_data
  L2_2 = A0_2.battle
  L2_2 = L2_2.model
  L4_2 = A0_2
  L3_2 = A0_2.parse_dialog_data
  L5_2 = {}
  L5_2.def = L1_2
  L5_2.battle = L2_2
  L6_2 = L9_1
  L5_2.time = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.drop_down_heroes
  L4_2(L5_2)
  L4_2 = A0_2.npc_battle_dialog
  L5_2 = L4_2
  L4_2 = L4_2.show
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.npc_battle_dialog
  L5_2 = L4_2
  L4_2 = L4_2.wait_close
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.drop_up_heroes
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.resume_battle
  L4_2(L5_2)
  A0_2.lock_allow_cancel = nil
end

L8_1.show_dialog = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.delegate
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.LocalToGlobal
  L4_2 = A1_2.delegate
  L5_2 = L4_2
  L4_2 = L4_2.get_speech_pos
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = A0_2.npc_popup
  if not L3_2 then
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "_Main"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L5_1
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/battle/npc_popup.layout"
    L8_2 = ""
    L9_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L4_2 = L4_2(L5_2)
    A0_2.npc_popup = L4_2
  end
  L3_2 = A0_2.npc_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A1_2.delegate
    L0_3 = L0_3.root
    L1_3 = L0_3
    L0_3 = L0_3.LocalToGlobal
    L2_3 = A1_2.delegate
    L3_3 = L2_3
    L2_3 = L2_3.get_speech_pos
    L2_3, L3_3 = L2_3(L3_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L2_2 = L0_3
    L0_3 = L2_2
    return L0_3
  end
  
  A0_2.active_popup_align = L3_2
  L3_2 = A0_2.npc_popup
  A0_2.active_popup = L3_2
end

L8_1.on_start_npc_dialog = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.npc_popup
  if L1_2 then
    L1_2 = A0_2.npc_popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
    A0_2.active_popup_align = nil
    A0_2.active_popup = nil
  end
end

L8_1.on_end_npc_dialog = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.active_popup_align
  if L1_2 then
    L1_2 = A0_2.active_popup
    if L1_2 then
      L1_2 = A0_2.active_popup
      L2_2 = L1_2
      L1_2 = L1_2.realign
      L3_2 = A0_2.active_popup_align
      L3_2 = L3_2()
      L1_2(L2_2, L3_2)
    end
  end
end

L8_1.on_screen_resize = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.pause_battle
  L1_2(L2_2)
end

L8_1.pause_battle = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.resume_battle
  L1_2(L2_2)
end

L8_1.resume_battle = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2.def
  L4_2 = L4_2.dialog
  L4_2 = L4_2.by_num_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = {}
    L9_2 = L7_2.is_hero
    if L9_2 then
      L9_2 = A1_2.battle
      L9_2 = L9_2.alive_camps
      L10_2 = L3_1.camp
      L10_2 = L10_2.left
      L9_2 = L9_2[L10_2]
      if L9_2 then
        goto lbl_24
      end
    end
    L9_2 = A1_2.battle
    L9_2 = L9_2.alive_camps
    L10_2 = L3_1.camp
    L10_2 = L10_2.right
    L9_2 = L9_2[L10_2]
    ::lbl_24::
    L10_2 = L7_2.is_hero
    if L10_2 then
      L10_2 = A1_2.battle
      L10_2 = L10_2.alive_camps
      L11_2 = L3_1.camp
      L11_2 = L11_2.right
      L10_2 = L10_2[L11_2]
      if L10_2 then
        goto lbl_39
      end
    end
    L10_2 = A1_2.battle
    L10_2 = L10_2.alive_camps
    L11_2 = L3_1.camp
    L11_2 = L11_2.left
    L10_2 = L10_2[L11_2]
    ::lbl_39::
    L11_2 = nil
    L12_2 = nil
    L13_2 = pairs
    L14_2 = L9_2 or L14_2
    if not L9_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L17_2.def
      L18_2 = L18_2.id
      L19_2 = L7_2.unit_id
      if L18_2 == L19_2 then
        L11_2 = L17_2
        break
      end
    end
    L13_2 = pairs
    L14_2 = L10_2 or L14_2
    if not L10_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L17_2.def
      L18_2 = L18_2.id
      L19_2 = L7_2.opponent_id
      if L18_2 == L19_2 then
        L12_2 = L17_2
        break
      end
    end
    if not L11_2 then
      L11_2 = L9_2[1]
    end
    if not L12_2 then
      L12_2 = L10_2[1]
    end
    L13_2 = L7_2.is_hero
    L13_2 = L11_2 or L13_2
    if not L13_2 or not L11_2 then
      L13_2 = L12_2
    end
    L8_2.hero = L13_2
    L13_2 = L7_2.is_hero
    L13_2 = L11_2 or L13_2
    if L13_2 or not L11_2 then
      L13_2 = L12_2
    end
    L8_2.enemy = L13_2
    L13_2 = TRSTR
    L14_2 = "campaign_task_"
    L15_2 = A1_2.def
    L15_2 = L15_2.id
    L16_2 = ".dialog_"
    L17_2 = L7_2.num
    L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2
    L13_2 = L13_2[L14_2]
    L8_2.text = L13_2
    L13_2 = TRSTR
    L14_2 = "hero."
    L15_2 = L11_2.def
    L15_2 = L15_2.id
    L16_2 = ".name"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2 = L13_2[L14_2]
    L8_2.name = L13_2
    L13_2 = L7_2.is_hero
    L8_2.is_hero = L13_2
    L8_2.speker = L11_2
    L13_2 = #L2_2
    L13_2 = L13_2 + 1
    L2_2[L13_2] = L8_2
  end
  return L2_2
end

L8_1.parse_dialog_data = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_allow_cancel
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.allow_cancel_battle
  L2_2 = A0_2
  L3_2 = ...
  return L1_2(L2_2, L3_2)
end

L8_1.allow_cancel_battle = L11_1

function L11_1(A0_2)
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
  L3_2 = L1_2.top
  L10_1.heroes = L3_2
  L3_2 = L2_2.top
  L10_1.heroes_bg = L3_2
  L3_2 = L7_1.hide_down
  L4_2 = L1_2
  L5_2 = L9_1
  L3_2(L4_2, L5_2)
  L3_2 = L7_1.hide_down
  L4_2 = L2_2
  L5_2 = L9_1
  L3_2(L4_2, L5_2)
  L3_2 = L0_1.pause
  L4_2 = L9_1
  L3_2(L4_2)
end

L8_1.drop_down_heroes = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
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
  L3_2 = L10_1
  if L3_2 then
    L3_2 = L10_1.heroes
    if L3_2 then
      L3_2 = MyGUI
      L3_2 = L3_2.IntPoint
      L4_2 = L1_2.left
      L5_2 = L10_1.heroes
      L3_2 = L3_2(L4_2, L5_2)
      L1_2.position = L3_2
    end
  end
  L3_2 = L10_1
  if L3_2 then
    L3_2 = L10_1.heroes_bg
    if L3_2 then
      L3_2 = MyGUI
      L3_2 = L3_2.IntPoint
      L4_2 = L2_2.left
      L5_2 = L10_1.heroes_bg
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.position = L3_2
    end
  end
  L3_2 = {}
  L10_1 = L3_2
  L3_2 = L7_1.show_drop_up
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L9_1
  L3_2(L4_2, L5_2)
  L3_2 = L7_1.show_drop_up
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L9_1
  L3_2(L4_2, L5_2)
end

L8_1.drop_up_heroes = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.model
  L3_2 = L2_2
  L2_2 = L2_2.attack_is_blocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.check_can_cast_manual
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L8_1.check_can_cast_manual = L11_1
return L8_1
