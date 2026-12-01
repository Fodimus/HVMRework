local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "scenes.clanwar_scene"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.guild.clanwar.battle.zone_prewiev_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "map.clanwar_map"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "ClanwarScenePreview"

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.name = "ui/clanwar/scene_gui.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "buttons"
  L5_2.layout = "ui/common/scene_chat_heroes.layout"
  L6_2 = {}
  L6_2.container = "_Main"
  L6_2.name = "select_popup_layout"
  L6_2.layout = "ui/guild/clanwar/preview_modal.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "scenes.scene_popup"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.extend
  L2_2 = A0_2
  L3_2 = L7_1
  L1_2(L2_2, L3_2)
end

L7_1.setup_scene_popup = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._is_hi
  if not L2_2 then
    L2_2 = A1_2.is_hi
  end
  A0_2._is_hi = L2_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "quests"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "drop_target_heroes"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "drop_target_items"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "drop_target_chat"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
end

L7_1.present = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1
  L2_2 = "_dark"
  return L1_2(L2_2)
end

L7_1.create_map = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "outside"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = assert
  L3_2 = A0_2.gui_subitems
  L3_2 = L3_2.select_popup_layout
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1
  L4_2 = L2_2
  L5_2 = L1_2
  L6_2 = A0_2.division_id
  L7_2 = A0_2.guild
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.select_popup_gui = L3_2
  L3_2 = A0_2.select_popup_gui
  L3_2.scene = A0_2
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2.select_popup_gui
  L5_2 = L5_2.thread
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.scene_state
  L3_2 = L3_2.zone_id
  if L3_2 then
    L3_2 = A0_2.map
    L4_2 = L3_2
    L3_2 = L3_2.set_zone_pos
    L5_2 = A0_2.scene_state
    L5_2 = L5_2.zone_id
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.show_zone_popup_modal
    L5_2 = A0_2.scene_state
    L5_2 = L5_2.zone_id
    L3_2(L4_2, L5_2)
  end
end

L7_1.create_select_popup = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.process_events = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_zone_popup_modal
  L4_2 = A1_2._def
  L4_2 = L4_2.id
  L2_2(L3_2, L4_2)
end

L7_1.on_building_clicked = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.select_popup_gui
    L1_3 = L0_3
    L0_3 = L0_3.show_zone
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.scene_state
    L0_3.zone_id = nil
  end
  
  L3_2(L4_2, L5_2)
end

L7_1.show_zone_popup_modal = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.action_update
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.state
  if L4_2 then
    L4_2 = L3_2.state
    L5_2 = L3_1.clanwar_state
    L5_2 = L5_2.battle
    if L4_2 == L5_2 then
      goto lbl_24
    end
  end
  L4_2 = TRSTR
  L4_2 = L4_2["clanwar.wnd.timer_complete"]
  L2_2.caption = L4_2
  do return end
  ::lbl_24::
  if L3_2 then
    L4_2 = L3_2.next_state
    if L4_2 then
      goto lbl_30
    end
  end
  L4_2 = 0
  ::lbl_30::
  L5_2 = L4_2 or L5_2
  if not L4_2 then
    L5_2 = 0
  end
  L6_2 = L2_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 - L6_2
  if L5_2 < 0 then
    L5_2 = 0
  end
  L6_2 = L4_1.timediff_tostring
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L2_2.caption = L6_2
end

L7_1.update_timer = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["clanwar.state_battle.choose_hint"]
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_timer_panel_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.setup_resources
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "divisions"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L7_1.setup_resources = L8_1

function L8_1(A0_2, A1_2)
end

L7_1.on_divisions_MouseButtonClick = L8_1

function L8_1(A0_2, A1_2)
end

L7_1.on_approve_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.on_chat_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.on_items_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.on_quests_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.on_heroes_MouseButtonClick = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["clanwar.attaks.info_hint_battle"]
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_attacks_panel_MouseButtonClick = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.guild_is_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L2_1.instance
  L3_2 = A0_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.clanwar_map_divisions
  L4_2 = A0_2.division_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_zone
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.is_unlock_defend
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = nil
    return L6_2
  end
  L7_2 = L4_2
  L6_2 = L4_2.get_defenders
  L9_2 = L2_2
  L8_2 = L2_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2 = 0
  L9_2 = ipairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.teams
    L14_2 = #L14_2
    L8_2 = L8_2 + L14_2
  end
  if L8_2 == 0 then
    L9_2 = TRSTR
    L9_2 = L9_2["clanwar.boss_name"]
    return L9_2
  end
  L9_2 = L8_2
  L10_2 = "/"
  L11_2 = L8_2
  L9_2 = L9_2 .. L10_2 .. L11_2
  return L9_2
end

L7_1.get_zone_info_text = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L7_1.show_final_boss = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_zone_popup_modal
  L4_2 = A1_2._def
  L4_2 = L4_2.id
  L2_2(L3_2, L4_2)
end

L7_1.on_final_boss_clicked = L8_1
return L7_1
