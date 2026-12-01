local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.pvp_battle"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.item_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.resource_drop_label"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.actions"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.commands"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "he_complete_modal"

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/hero_event/complete_window.layout"
  A0_2.time = 1
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.notification_popup = L1_2
  L1_2 = L12_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "energy_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.energy_label = L1_2
  L1_2 = L13_1.configure_energy_label
  L2_2 = A0_2.energy_label
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_end_time
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
end

L15_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_end_time
  L1_2(L2_2)
end

L15_1.on_show_modal = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.get_action_info
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if L2_2 then
    L3_2 = L2_2.active
    if L3_2 then
      L3_2 = L2_2.end_at
      A0_2._end_action_time = L3_2
      L3_2 = L2_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.actions
      L3_2 = L3_2.hero_event
      L4_2 = L3_2
      L3_2 = L3_2.get_modifier
      L6_2 = L1_2
      L5_2 = L1_2.server_time
      L5_2, L6_2 = L5_2(L6_2)
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L4_2 = 1 < L3_2
      A0_2.is_mod = L4_2
  end
  else
    A0_2._end_action_time = 0
  end
end

L15_1.set_end_time = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.instance
  L2_2 = false
  L3_2 = L1_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_all_units_in_squad
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_dead
    if not L9_2 then
      L2_2 = true
      break
    end
  end
  return L2_2
end

L15_1.check_alive = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L3_2 = L1_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.current_map_is_finished
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L5_2 = L2_2
    L4_2 = L2_2.get_next_map_level
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.setup_continue_mod
      L5_2(L6_2)
    else
      L6_2 = A0_2
      L5_2 = A0_2.setup_finish_mod
      L5_2(L6_2)
    end
    L6_2 = A0_2
    L5_2 = A0_2.setup_results
    L5_2(L6_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.check_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.close
      L4_2(L5_2)
      return
    else
      L5_2 = A0_2
      L4_2 = A0_2.setup_loose_mod
      L4_2(L5_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.setup_results
    L4_2(L5_2)
  end
end

L15_1.setup_ui = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_team
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "label_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "restart"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "continue"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.visible = false
  L3_2.visible = true
  L4_2 = TRSTR
  L4_2 = L4_2["hero_event.complete_map.text"]
  L1_2.caption = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 80
  L6_2 = L3_2.top
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  A0_2.accepted = "continue"
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "energy_label"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
end

L15_1.setup_continue_mod = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_event
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "restart"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_reset_cost
  L7_2 = L2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_energy
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  if L5_2 > L7_2 then
    L8_2 = L9_1.colors
    L8_2 = L8_2.insufficient
    if L8_2 then
      goto lbl_26
    end
  end
  L8_2 = ""
  ::lbl_26::
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["paragon.restart_format"]
  L12_2 = L8_2
  L13_2 = L5_2
  L14_2 = "#ffffff"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2.cost = L12_2
  L12_2 = TRSTR
  L12_2 = L12_2.icon_energy
  L10_2.currency = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L4_2.caption = L9_2
end

L15_1.update_restart_button = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_team
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "label_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "restart"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "continue"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.visible = true
  L3_2.visible = false
  L4_2 = TRSTR
  L4_2 = L4_2["hero_event.complete_all_map.text"]
  L1_2.caption = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 80
  L6_2 = L2_2.top
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.position = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "wnd_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["hero_event.complete_all_map.title"]
  L4_2.caption = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.update_restart_button
  L5_2(L6_2)
end

L15_1.setup_finish_mod = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "label_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.setProperty
  L4_2 = "TextAlign"
  L5_2 = "HCenter Top"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "loose_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.hero_event_enemy_map
  L6_2 = L4_2
  L5_2 = L4_2.get_current_level
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.get_info_data
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["hero_event.raid_results.text"]
  L12_2 = L5_2
  L13_2 = "/"
  L14_2 = L6_2
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2.level_data = L12_2
  L12_2 = L7_2
  L13_2 = "/"
  L14_2 = L8_2
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2.points_data = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L2_2.caption = L9_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "restart"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "continue"
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.visible = true
  L10_2.visible = false
  L11_2 = TRSTR
  L11_2 = L11_2["hero_event.loose_map.text"]
  L1_2.caption = L11_2
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = 80
  L13_2 = L9_2.top
  L11_2 = L11_2(L12_2, L13_2)
  L9_2.position = L11_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "wnd_caption"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = TRSTR
  L12_2 = L12_2["hero_event.loose_map.title"]
  L11_2.caption = L12_2
  L13_2 = L11_2
  L12_2 = L11_2.setProperty
  L14_2 = "TextColour"
  L15_2 = "#ff2400"
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = L11_2
  L12_2 = L11_2.setProperty
  L14_2 = "TextOutlineColour"
  L15_2 = "#670f06"
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_restart_button
  L12_2(L13_2)
end

L15_1.setup_loose_mod = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "results_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.hero_event_enemy_map
  L3_2 = L3_2.state
  L3_2 = L3_2.boss_coins
  L4_2 = L2_2.model
  L4_2 = L4_2.hero_event_enemy_map
  L4_2 = L4_2.state
  L4_2 = L4_2.scores
  L5_2 = L2_2.model
  L5_2 = L5_2.hero_event_enemy_map
  L5_2 = L5_2.state
  L5_2 = L5_2.coins
  L5_2 = L5_2 - L3_2
  if L3_2 <= 0 and L4_2 <= 0 and L5_2 <= 0 then
    L1_2.visible = false
    L6_2 = A0_2.root
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = A0_2.root
    L8_2 = L8_2.width
    L9_2 = A0_2.root
    L9_2 = L9_2.height
    L9_2 = L9_2 - 48
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.size = L7_2
    L7_2 = A0_2
    L6_2 = A0_2.center_root
    L6_2(L7_2)
    return
  end
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "result_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = A0_2.is_mod
  if L8_2 then
    L8_2 = L9_1.colors
    L8_2 = L8_2.attrib_base
    if L8_2 then
      goto lbl_51
    end
  end
  L8_2 = ""
  ::lbl_51::
  if 0 < L4_2 then
    L10_2 = L6_2
    L9_2 = L6_2.createWidget
    L11_2 = "ItemWidget"
    L12_2 = "nx_item_29x27_text"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = 0
    L15_2 = 0
    L16_2 = 29
    L17_2 = 27
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = L10_1.resource_cell
    L11_2 = L9_2
    L12_2 = {}
    L12_2.resource_name = "he_scores"
    L13_2 = L3_1.int_to_string
    L14_2 = L4_2
    L13_2 = L13_2(L14_2)
    if not L13_2 then
      L13_2 = 1
    end
    L12_2.amount = L13_2
    L10_2(L11_2, L12_2)
    L9_2.inheritsPick = false
    L11_2 = L9_2
    L10_2 = L9_2.eventMouseButtonPressed
    
    function L12_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.notification_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3.he_scores
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L10_2(L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L7_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  if 0 < L5_2 then
    L10_2 = L6_2
    L9_2 = L6_2.createWidget
    L11_2 = "ItemWidget"
    L12_2 = "nx_item_29x27_text"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = 0
    L15_2 = 0
    L16_2 = 29
    L17_2 = 27
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = L10_1.resource_cell
    L11_2 = L9_2
    L12_2 = {}
    L12_2.resource_name = "he_coins"
    L12_2.amount = nil
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.findSkinWidget
    L12_2 = "x_value"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L8_2
    L12_2 = "x"
    L13_2 = L3_1.int_to_string
    L14_2 = L5_2
    L13_2 = L13_2(L14_2)
    L11_2 = L11_2 .. L12_2 .. L13_2
    L10_2.caption = L11_2
    L9_2.inheritsPick = false
    L12_2 = L9_2
    L11_2 = L9_2.eventMouseButtonPressed
    
    function L13_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.notification_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3.he_coins
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L11_2(L12_2, L13_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L7_2
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
  end
  if 0 < L3_2 then
    L10_2 = L6_2
    L9_2 = L6_2.createWidget
    L11_2 = "ItemWidget"
    L12_2 = "nx_item_29x27_text"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = 0
    L15_2 = 0
    L16_2 = 29
    L17_2 = 27
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = L10_1.resource_cell
    L11_2 = L9_2
    L12_2 = {}
    L12_2.resource_name = "he_coins"
    L12_2.amount = nil
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.findSkinWidget
    L12_2 = "x_value"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L8_2
    L12_2 = "x"
    L13_2 = L3_1.int_to_string
    L14_2 = L3_2
    L13_2 = L13_2(L14_2)
    L11_2 = L11_2 .. L12_2 .. L13_2
    L10_2.caption = L11_2
    L9_2.inheritsPick = false
    L12_2 = L9_2
    L11_2 = L9_2.eventMouseButtonPressed
    
    function L13_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_2.notification_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3.he_coins
      L5_3 = "\n"
      L6_3 = TRSTR
      L6_3 = L6_3["hero_event.raid_results.bonus_text"]
      L4_3 = L4_3 .. L5_3 .. L6_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L11_2(L12_2, L13_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L7_2
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
  end
  L9_2 = L4_1.center_widgets_in_container_h
  L10_2 = L6_2
  L11_2 = L7_2
  L12_2 = 6
  L13_2 = nil
  L9_2(L10_2, L11_2, L12_2, L13_2)
end

L15_1.setup_results = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  L1_2.object = L2_2
  L3_2 = L2_1.instance
  L4_2 = L3_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_user_used_squad
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.sort_hero_list
  L6_2 = L4_2
  L5_2(L6_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L7_1.units
    L13_2 = L13_2.by_id
    L14_2 = L12_2.id
    L13_2 = L13_2[L14_2]
    L14_2 = L13_2.unit_type
    L15_2 = L8_1.unit_type
    L15_2 = L15_2.pet
    if L14_2 == L15_2 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L6_2
      L16_2 = L12_2
      L14_2(L15_2, L16_2)
    else
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L5_2
      L16_2 = L12_2
      L14_2(L15_2, L16_2)
      L7_2 = L7_2 + 1
    end
  end
  if 0 < L7_2 then
    L8_2 = {}
    L9_2 = 40
    L10_2 = L7_2 % 2
    if L10_2 == 0 then
      L10_2 = L7_2 * 0.5
      L11_2 = 1
      L12_2 = L10_2
      L13_2 = 1
      for L14_2 = L11_2, L12_2, L13_2 do
        if L14_2 == 1 then
          L15_2 = L9_2 * 0.5
          L8_2[1] = L15_2
          L15_2 = -L9_2
          L15_2 = L15_2 * 0.5
          L8_2[2] = L15_2
        else
          L15_2 = L8_2[1]
          L16_2 = L15_2 + L9_2
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L8_2
          L19_2 = 1
          L20_2 = L16_2
          L17_2(L18_2, L19_2, L20_2)
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L8_2
          L19_2 = -L16_2
          L17_2(L18_2, L19_2)
        end
      end
    else
      L8_2[1] = 0
      L10_2 = L7_2 - 1
      L10_2 = L10_2 * 0.5
      L11_2 = 1
      L12_2 = L10_2
      L13_2 = 1
      for L14_2 = L11_2, L12_2, L13_2 do
        L15_2 = L8_2[1]
        L16_2 = L15_2 + L9_2
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L8_2
        L19_2 = 1
        L20_2 = L16_2
        L17_2(L18_2, L19_2, L20_2)
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L8_2
        L19_2 = -L16_2
        L17_2(L18_2, L19_2)
      end
    end
    L10_2 = ipairs
    L11_2 = L6_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L7_1.units
      L15_2 = L15_2.by_id
      L16_2 = L14_2.id
      L15_2 = L15_2[L16_2]
      L16_2 = L15_2.skelet
      L17_2 = L9_1.get_skelet_fly_tr
      L18_2 = L16_2
      L17_2 = L17_2(L18_2)
      L18_2 = L4_1.create_delayed_container
      L19_2 = {}
      L20_2 = {}
      L21_2 = 0
      L22_2 = 0
      L20_2[1] = L21_2
      L20_2[2] = L22_2
      L19_2.pos = L20_2
      L18_2 = L18_2(L19_2)
      L20_2 = L18_2
      L19_2 = L18_2.GetTransformModificator
      L19_2 = L19_2(L20_2)
      L20_2 = Sandbox
      L20_2 = L20_2.Vector2f
      L21_2 = L1_2.width
      L21_2 = L21_2 * 0.5
      L22_2 = L8_2[1]
      L21_2 = L21_2 + L22_2
      L21_2 = L21_2 - 20
      L22_2 = L17_2 + 50
      L20_2 = L20_2(L21_2, L22_2)
      L19_2.Translate = L20_2
      L20_2 = L5_1.load_skeleton_animation
      L21_2 = {}
      L22_2 = L7_1
      L23_2 = L22_2
      L22_2 = L22_2.get_animations_info
      L24_2 = L16_2
      L22_2 = L22_2(L23_2, L24_2)
      L22_2 = L22_2.scale
      L22_2 = L22_2 * 0.8
      L21_2.scale = L22_2
      L21_2.skelet = L16_2
      L21_2.shared = true
      L20_2 = L20_2(L21_2)
      L22_2 = L18_2
      L21_2 = L18_2.AddObject
      L23_2 = L20_2.container
      L21_2(L22_2, L23_2)
      L21_2 = L20_2.controller
      L22_2 = L21_2
      L21_2 = L21_2.StartAnimation
      L23_2 = "Idle"
      L24_2 = 0
      L21_2(L22_2, L23_2, L24_2)
      L22_2 = L2_2
      L21_2 = L2_2.AddObject
      L23_2 = L18_2
      L21_2(L22_2, L23_2)
      L21_2 = A0_2.thread
      L22_2 = L21_2
      L21_2 = L21_2.AddThread
      L23_2 = L20_2.controller
      L21_2(L22_2, L23_2)
    end
    L10_2 = ipairs
    L11_2 = L5_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L7_1.units
      L15_2 = L15_2.by_id
      L16_2 = L14_2.id
      L15_2 = L15_2[L16_2]
      L16_2 = L7_1
      L17_2 = L16_2
      L16_2 = L16_2.find_default_skin
      L18_2 = L14_2.id
      L16_2 = L16_2(L17_2, L18_2)
      if L16_2 then
        L17_2 = L16_2.skelet
        if L17_2 then
          goto lbl_181
        end
      end
      L17_2 = L15_2.skelet
      ::lbl_181::
      L18_2 = L14_2.active_skin
      if L18_2 then
        L18_2 = L14_2.active_skin
        if L18_2 ~= 0 then
          L18_2 = L7_1.skins
          L18_2 = L18_2.by_id
          L19_2 = L14_2.active_skin
          L18_2 = L18_2[L19_2]
          if L18_2 then
            L19_2 = L18_2.skelet
            L17_2 = L19_2 or L17_2
            if not L19_2 then
            end
          end
        end
      end
      L18_2 = L9_1.get_skelet_fly_tr
      L19_2 = L17_2
      L18_2 = L18_2(L19_2)
      L19_2 = L4_1.create_delayed_container
      L20_2 = {}
      L21_2 = {}
      L22_2 = 0
      L23_2 = 0
      L21_2[1] = L22_2
      L21_2[2] = L23_2
      L20_2.pos = L21_2
      L19_2 = L19_2(L20_2)
      L21_2 = L19_2
      L20_2 = L19_2.GetTransformModificator
      L20_2 = L20_2(L21_2)
      L21_2 = L8_2[L13_2]
      if not L21_2 then
        L21_2 = 0
      end
      L22_2 = Sandbox
      L22_2 = L22_2.Vector2f
      L23_2 = L1_2.width
      L23_2 = L23_2 * 0.5
      L23_2 = L23_2 + L21_2
      L24_2 = L1_2.height
      L24_2 = L24_2 + L18_2
      L24_2 = L24_2 - 10
      L22_2 = L22_2(L23_2, L24_2)
      L20_2.Translate = L22_2
      L22_2 = L5_1.load_skeleton_animation
      L23_2 = {}
      L24_2 = L7_1
      L25_2 = L24_2
      L24_2 = L24_2.get_animations_info
      L26_2 = L17_2
      L24_2 = L24_2(L25_2, L26_2)
      L24_2 = L24_2.scale
      L24_2 = L24_2 * 0.8
      L23_2.scale = L24_2
      L23_2.skelet = L17_2
      L23_2.shared = true
      L22_2 = L22_2(L23_2)
      L24_2 = L19_2
      L23_2 = L19_2.AddObject
      L25_2 = L22_2.container
      L23_2(L24_2, L25_2)
      L23_2 = L22_2.controller
      L24_2 = L23_2
      L23_2 = L23_2.StartAnimation
      L25_2 = "Cheer"
      L26_2 = 0
      L23_2(L24_2, L25_2, L26_2)
      L24_2 = L2_2
      L23_2 = L2_2.AddObject
      L25_2 = L19_2
      L23_2(L24_2, L25_2)
      L23_2 = A0_2.thread
      L24_2 = L23_2
      L23_2 = L23_2.AddThread
      L25_2 = L22_2.controller
      L23_2(L24_2, L25_2)
    end
  end
end

L15_1.fill_team = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 <= L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L2_2 = L2_1.instance
    L3_2 = A0_2._end_action_time
    if L3_2 then
      L3_2 = A0_2._end_action_time
      L5_2 = L2_2
      L4_2 = L2_2.server_time
      L4_2 = L4_2(L5_2)
      if L3_2 <= L4_2 then
        A0_2.accepted = nil
        L4_2 = A0_2
        L3_2 = A0_2.close
        L3_2(L4_2)
      end
    end
  end
end

L15_1.update = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_event
  L6_2 = L4_2
  L5_2 = L4_2.get_reset_cost
  L7_2 = L3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = L2_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_energy
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  if L5_2 > L7_2 then
    L8_2 = L13_1.add_energy
    L9_2 = {}
    
    function L10_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_restart_button
      L0_3(L1_3)
    end
    
    L9_2.wait_callback = L10_2
    L8_2(L9_2)
    return
  end
  L9_2 = A0_2
  L8_2 = A0_2.do_restart
  L8_2(L9_2)
end

L15_1.on_restart_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L4_2 = L2_2
  L3_2 = L2_2.get_current_level
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.find_last_win_point
  L4_2 = L4_2(L5_2)
  if 0 < L4_2 then
    L5_2 = L2_2[L4_2]
    L6_2 = L5_2
    L5_2 = L5_2.dump
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_18
    end
  end
  L5_2 = {}
  L6_2 = {}
  L5_2.def = L6_2
  ::lbl_18::
  L6_2 = 0
  L7_2 = L1_2.hero_event
  L8_2 = L7_2
  L7_2 = L7_2.get_all_units_in_squad
  L7_2 = L7_2(L8_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.is_dead
    if not L13_2 then
      L13_2 = L12_2.unit_type
      L14_2 = L8_1.unit_type
      L14_2 = L14_2.pet
      if L13_2 ~= L14_2 then
        L6_2 = L6_2 + 1
      end
    end
  end
  L9_2 = L1_2
  L8_2 = L1_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L14_1.reset_cooldown
  L10_2 = {}
  L10_2.type = "restart"
  L10_2.category = "he"
  L9_2 = L9_2(L10_2)
  L11_2 = L1_2
  L10_2 = L1_2.execute
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L10_2 = application
    L10_2 = L10_2.stat
    L11_2 = L10_2
    L10_2 = L10_2.spent
    L12_2 = {}
    L13_2 = L8_1.reward_type
    L13_2 = L13_2._tostring
    L14_2 = L9_2.currency
    L13_2 = L13_2[L14_2]
    L12_2.currency = L13_2
    L13_2 = L9_2.spent_currency
    L12_2.amount = L13_2
    L13_2 = {}
    L14_2 = "hero_event"
    L13_2.k1 = "restart_hero_event"
    L13_2[1] = L14_2
    L12_2.mechanics = L13_2
    L13_2 = L1_2.model
    L13_2 = L13_2.user
    L14_2 = L13_2
    L13_2 = L13_2.get_energy
    L15_2 = L8_2
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.value = L13_2
    L10_2(L11_2, L12_2)
    L10_2 = L1_2.hero_event
    L11_2 = L10_2
    L10_2 = L10_2.get_league_info
    L10_2, L11_2 = L10_2(L11_2)
    L12_2 = application
    L12_2 = L12_2.stat
    L13_2 = L12_2
    L12_2 = L12_2.send_event
    L14_2 = "restart_hero_event"
    L15_2 = {}
    L16_2 = "hero_event"
    L15_2.k1 = L3_2
    L17_2 = L5_2.def
    L17_2 = L17_2.line
    L15_2.k3 = L17_2
    L15_2.k4 = L10_2
    L15_2.k5 = L11_2
    L15_2.count = L6_2
    L15_2[1] = L16_2
    L12_2(L13_2, L14_2, L15_2)
    A0_2.accepted = "restart"
    L13_2 = A0_2
    L12_2 = A0_2.close
    L12_2(L13_2)
  end
end

L15_1.do_restart = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.accepted = "continue"
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L15_1.on_continue_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.energy_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2.notification_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L16_1
return L15_1
