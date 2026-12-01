local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.busy_indicator"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.guild_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.player_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.units_controller"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.battle.battle"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L15_1 = L15_1()
L15_1.name = "clanwar_set_defenders_popup"
L15_1.show_sound = "tap_gui"
L16_1 = L2_1.close_sound
L15_1.close_sound = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.root = A1_2
  A0_2.outside = A2_2
  L4_2 = Sandbox
  L4_2 = L4_2.ThreadsMgr
  L4_2 = L4_2()
  A0_2.thread = L4_2
  L4_2 = A0_2.thread
  L4_2.DropEmpty = false
  L4_2 = L1_1.bindEvents
  L5_2 = A0_2.root
  L6_2 = A0_2.__index
  L7_2 = A0_2
  L8_2 = nil
  L9_2 = false
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = L1_1.bindWindowButtons
  L5_2 = A0_2.root
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L4_2.visible = false
  L4_2 = A0_2.outside
  L4_2.visible = false
  A0_2.closed = true
  A0_2._division_id = A3_2
  L4_2 = L0_1.create_signal
  L4_2 = L4_2()
  A0_2._closed_signal = L4_2
  A0_2.hero_layout = "ui/hero_cell/nano.layout"
  A0_2.pet_layout = "ui/pets/nano.layout"
  A0_2.titan_layout = "ui/titans/unit_35.layout"
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.busy_widgets
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.hide
    L6_2(L7_2)
  end
  L1_2 = {}
  A0_2.busy_widgets = L1_2
end

L15_1.init_busy_widgets = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.closed
  if not L2_2 then
    L2_2 = A0_2.zone_id
    if L2_2 == A1_2 then
      goto lbl_38
    end
  end
  L2_2 = A0_2.scene
  L2_2 = L2_2.map
  L3_2 = L2_2
  L2_2 = L2_2.move_to_zone
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scene
  L2_2 = L2_2.map
  L3_2 = L2_2
  L2_2 = L2_2.set_selected
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.zone_id = A1_2
  L2_2 = {}
  A0_2.widgets = L2_2
  L2_2 = {}
  A0_2.defenders = L2_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar_map_divisions
  L3_2 = A0_2._division_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_zone
  L5_2 = A0_2.zone_id
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._zone = L3_2
  L3_2 = A0_2._zone
  L3_2 = L3_2.def
  L3_2 = L3_2.is_titan
  A0_2._is_titan = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.show
  L3_2(L4_2)
  ::lbl_38::
end

L15_1.show_zone = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = assert
  L2_2 = A0_2.zone_id
  L1_2(L2_2)
  A0_2.closed = false
  L1_2 = A0_2._closed_signal
  L2_2 = L1_2
  L1_2 = L1_2.Reset
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.setVisibleSmooth
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.outside
  L1_2.visible = true
  L1_2 = ui_event_sound
  L2_2 = A0_2.show_sound
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "wnd_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "building.clanwar_point_"
  L4_2 = A0_2.zone_id
  L5_2 = ".name"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_defender_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_btn
  L1_2(L2_2)
end

L15_1.show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_btn
  L1_2(L2_2)
end

L15_1.on_show_modal = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.closed
  if L2_2 then
    return
  end
  L2_2 = A0_2.popup
  if L2_2 then
    L2_2 = A0_2.popup
    L3_2 = L2_2
    L2_2 = L2_2.close
    L2_2(L3_2)
  end
  L2_2 = A0_2._busy
  if L2_2 then
    L2_2 = A0_2._busy
    L3_2 = L2_2
    L2_2 = L2_2.hide
    L2_2(L3_2)
  end
  L2_2 = A0_2.scene
  L2_2 = L2_2.map
  L3_2 = L2_2
  L2_2 = L2_2.reset_selected
  L2_2(L3_2)
  L2_2 = ui_event_sound
  L3_2 = A0_2.close_sound
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.setVisibleSmooth
  L4_2 = false
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.outside
  L2_2.visible = false
  A0_2.closed = true
  L2_2 = A0_2._closed_signal
  L3_2 = L2_2
  L2_2 = L2_2.Emmit
  L2_2(L3_2)
end

L15_1.close = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L6_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.show_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "choose_defenders"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.can_edit
  L4_2 = nil
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.stateSelected = L2_2
end

L15_1.update_btn = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  L2_2 = L3_1.instance
  L3_2 = L7_1.clanwar_map_configs
  L3_2 = L3_2.by_id
  L4_2 = A0_2.zone_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.defense
  A0_2.max_defend = L4_2
  L4_2 = A0_2._zone
  L6_2 = L4_2
  L5_2 = L4_2.get_defenders
  L8_2 = L2_2
  L7_2 = L2_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L7_2(L8_2)
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.uid
    L13_2 = L2_2.clanwar
    L14_2 = L13_2
    L13_2 = L13_2.get_player_info
    L15_2 = L12_2
    L13_2 = L13_2(L14_2, L15_2)
    if L13_2 then
      L14_2 = {}
      L14_2.uid = L12_2
      L15_2 = L13_2.level
      L14_2.level = L15_2
      L15_2 = L13_2.vip_level
      L14_2.vip_level = L15_2
      L15_2 = L13_2.name
      L14_2.name = L15_2
      L15_2 = L13_2.avatar
      if not L15_2 then
        L15_2 = L13_2.icon
      end
      L14_2.avatar = L15_2
      L15_2 = L13_2.role
      L14_2.role = L15_2
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L1_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  A0_2.defenders = L1_2
end

L15_1.fill_defender_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L1_2 = A0_2.defenders
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.init_busy_widgets
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = L3_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.action_update
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scroll_area"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "top_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "defenders_list"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "empty_message"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
  L7_2 = L4_2.top
  L8_2 = L4_2.height
  L7_2 = L7_2 + L8_2
  L8_2 = 4
  L7_2 = L7_2 + L8_2
  L9_2 = L2_2.state
  L10_2 = L4_1.clanwar_state
  L10_2 = L10_2.prepare
  if L9_2 ~= L10_2 then
    L4_2.visible = false
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = 0
    L11_2 = 4
    L9_2 = L9_2(L10_2, L11_2)
    L5_2.position = L9_2
    L7_2 = 4
  else
    L4_2.visible = true
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = 0
    L11_2 = 68
    L9_2 = L9_2(L10_2, L11_2)
    L5_2.position = L9_2
    L7_2 = 68
  end
  L10_2 = L5_2
  L9_2 = L5_2.destroyAllChilds
  L9_2(L10_2)
  L9_2 = A0_2.defenders
  L9_2 = L9_2[1]
  if not L9_2 then
    L9_2 = L2_2.state
    L10_2 = L4_1.clanwar_state
    L10_2 = L10_2.prepare
    L9_2 = L9_2 ~= L10_2
    L6_2.visible = L9_2
    L5_2.visible = false
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = L3_2.canvasSize
    L10_2 = L10_2.width
    L11_2 = L6_2.height
    L11_2 = L7_2 + L11_2
    L9_2 = L9_2(L10_2, L11_2)
    L3_2.canvasSize = L9_2
    return
  else
    L5_2.visible = true
    L9_2 = 0
    L10_2 = {}
    L11_2 = ipairs
    L12_2 = A0_2.defenders
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = L1_2
      L16_2 = L1_2.get_my_guild_player_teams_from_cache
      L18_2 = L15_2.uid
      L19_2 = A0_2._zone
      L16_2, L17_2 = L16_2(L17_2, L18_2, L19_2)
      L18_2 = MyGUI
      L18_2 = L18_2.LayoutManager
      L18_2 = L18_2.getInstancePtr
      L18_2 = L18_2()
      L19_2 = L18_2
      L18_2 = L18_2.loadLayout
      L20_2 = "ui/guild/clanwar/prepear_defender_list_slot.layout"
      L21_2 = ""
      L22_2 = L5_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L18_2 = L18_2[1]
      L19_2 = MyGUI
      L19_2 = L19_2.IntPoint
      L20_2 = 0
      L21_2 = L9_2
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.position = L19_2
      L19_2 = L11_1.fill_player_cell
      L21_2 = L18_2
      L20_2 = L18_2.findWidget
      L22_2 = "user_icon"
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = L15_2
      L19_2(L20_2, L21_2)
      L19_2 = L9_1.set_shrinked_name
      L21_2 = L18_2
      L20_2 = L18_2.findWidget
      L22_2 = "user_name"
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = L15_2.name
      L19_2(L20_2, L21_2)
      L20_2 = L18_2
      L19_2 = L18_2.findWidget
      L21_2 = "user_role"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = L10_1.get_hq_member_role
      L21_2 = L15_2.role
      L20_2 = L20_2(L21_2)
      L19_2.caption = L20_2
      L20_2 = L18_2
      L19_2 = L18_2.findWidget
      L21_2 = "delete_defender"
      L19_2 = L19_2(L20_2, L21_2)
      L21_2 = A0_2
      L20_2 = A0_2.can_edit
      L20_2 = L20_2(L21_2)
      L19_2.stateSelected = L20_2
      L20_2 = L18_2
      L19_2 = L18_2.findWidget
      L21_2 = "delete_defender"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = L2_2.state
      L21_2 = L4_1.clanwar_state
      L21_2 = L21_2.prepare
      L20_2 = L20_2 == L21_2
      L19_2.visible = L20_2
      L19_2 = L9_1.setup_button_click
      L21_2 = L18_2
      L20_2 = L18_2.findWidget
      L22_2 = "delete_defender"
      L20_2 = L20_2(L21_2, L22_2)
      
      function L21_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.try_delete_defender_click
        L3_3 = A0_3
        L4_3 = L15_2.uid
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L19_2(L20_2, L21_2)
      L20_2 = L18_2
      L19_2 = L18_2.findWidget
      L21_2 = "team_container"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = L19_2.top
      L21_2 = A0_2.widgets
      L22_2 = L15_2.uid
      L23_2 = {}
      L21_2[L22_2] = L23_2
      L21_2 = A0_2.busy_widgets
      L22_2 = L15_2.uid
      L23_2 = L8_1
      L25_2 = L18_2
      L24_2 = L18_2.findWidget
      L26_2 = "busy"
      L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2 = L24_2(L25_2, L26_2)
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
      L21_2[L22_2] = L23_2
      L21_2 = 1
      L22_2 = L17_2
      L23_2 = 1
      for L24_2 = L21_2, L22_2, L23_2 do
        L25_2 = MyGUI
        L25_2 = L25_2.LayoutManager
        L25_2 = L25_2.getInstancePtr
        L25_2 = L25_2()
        L26_2 = L25_2
        L25_2 = L25_2.loadLayout
        L27_2 = "ui/guild/clanwar/prepear_defender_slot.layout"
        L28_2 = ""
        L29_2 = L19_2
        L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
        L25_2 = L25_2[1]
        L26_2 = L25_2.height
        L27_2 = MyGUI
        L27_2 = L27_2.IntPoint
        L28_2 = 0
        L29_2 = L24_2 - 1
        L29_2 = L29_2 * L26_2
        L27_2 = L27_2(L28_2, L29_2)
        L25_2.position = L27_2
        L20_2 = L20_2 + L26_2
        L28_2 = A0_2
        L27_2 = A0_2.fill_defender_team
        L29_2 = L25_2
        L30_2 = L16_2[L24_2]
        L31_2 = L24_2
        L27_2(L28_2, L29_2, L30_2, L31_2)
        L27_2 = table
        L27_2 = L27_2.insert
        L28_2 = A0_2.widgets
        L29_2 = L15_2.uid
        L28_2 = L28_2[L29_2]
        L29_2 = L25_2
        L27_2(L28_2, L29_2)
      end
      L20_2 = L20_2 + 6
      L21_2 = MyGUI
      L21_2 = L21_2.IntSize
      L22_2 = L18_2.width
      L23_2 = L20_2
      L21_2 = L21_2(L22_2, L23_2)
      L18_2.size = L21_2
      L21_2 = MyGUI
      L21_2 = L21_2.IntSize
      L22_2 = L19_2.width
      L23_2 = L19_2.top
      L23_2 = L20_2 - L23_2
      L21_2 = L21_2(L22_2, L23_2)
      L19_2.size = L21_2
      L21_2 = A0_2.busy_widgets
      L22_2 = L15_2.uid
      L21_2 = L21_2[L22_2]
      L21_2 = L21_2._widget
      L22_2 = MyGUI
      L22_2 = L22_2.IntPoint
      L23_2 = L21_2.left
      L24_2 = L19_2.height
      L25_2 = L21_2.height
      L24_2 = L24_2 - L25_2
      L24_2 = L24_2 / 2
      L22_2 = L22_2(L23_2, L24_2)
      L21_2.position = L22_2
      L22_2 = L7_2 + L20_2
      L7_2 = L22_2 + L8_2
      L9_2 = L9_2 + L20_2
      L22_2 = L16_2[1]
      if not L22_2 then
        L22_2 = L15_2.uid
        L10_2[L22_2] = true
        L22_2 = A0_2.busy_widgets
        L23_2 = L15_2.uid
        L22_2 = L22_2[L23_2]
        L23_2 = L22_2
        L22_2 = L22_2.show
        L22_2(L23_2)
      end
    end
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = L5_2.width
    L13_2 = L9_2
    L11_2 = L11_2(L12_2, L13_2)
    L5_2.size = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = L3_2.canvasSize
    L12_2 = L12_2.width
    L13_2 = L7_2
    L11_2 = L11_2(L12_2, L13_2)
    L3_2.canvasSize = L11_2
    L12_2 = A0_2
    L11_2 = A0_2.load_data
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

L15_1.setup_window = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    return
  end
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = {}
  end
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "units_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.destroyAllChilds
  L6_2(L7_2)
  L6_2 = L14_1.sort_hero_list
  L7_2 = L4_2
  L6_2(L7_2)
  L6_2 = L12_1.setup_units_panel
  L7_2 = {}
  L7_2.container = L5_2
  L7_2.units = L4_2
  L8_2 = A0_2.hero_layout
  L7_2.hero_layout = L8_2
  L8_2 = A0_2.pet_layout
  L7_2.pet_layout = L8_2
  L8_2 = A0_2.titan_layout
  L7_2.titan_layout = L8_2
  L8_2 = {}
  L8_2.mirror = true
  L7_2.flags = L8_2
  
  function L8_2(...)
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_hero
    L2_3 = ...
    L0_3(L1_3, L2_3)
  end
  
  L7_2.setup_item = L8_2
  L7_2.multy = 5
  L6_2(L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "caption"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["clanwar.heroes_slot"]
  L8_2.idx = A3_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
end

L15_1.fill_defender_team = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L12_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L13_1.get_unit_name
    L3_3 = A1_3.id
    L2_3 = L2_3(L3_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.show_popup
    L5_3 = A0_3
    L6_3 = L2_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L15_1.setup_hero = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.can_edit
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = require
    L3_2 = "window.guild.clanwar.prepear.choose_zone_defenders_modal"
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._division_id
    L4_2 = A0_2.zone_id
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  end
end

L15_1.on_choose_defenders_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.can_edit
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_btn
    L3_2(L4_2)
    return
  end
  L3_2 = L3_1.instance
  L4_2 = {}
  L5_2 = A2_2
  L4_2[1] = L5_2
  L5_2 = L5_1.clanwar_delete_defender
  L6_2 = {}
  L7_2 = A0_2._division_id
  L6_2.division = L7_2
  L7_2 = A0_2.zone_id
  L6_2.zone_id = L7_2
  L6_2.users = L4_2
  L7_2 = L3_2.clanwar
  L8_2 = L7_2
  L7_2 = L7_2.my_role
  L7_2 = L7_2(L8_2)
  L6_2.guild_role = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.execute
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L3_2
    L6_2 = L3_2.force_commit
    L8_2 = false
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.fill_defender_data
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.setup_window
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.update_btn
    L6_2(L7_2)
  end
end

L15_1.try_delete_defender_click = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.have_access_to_edit
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    if A1_2 then
      L3_2 = A0_2
      L2_2 = A0_2.show_popup
      L4_2 = A1_2
      L5_2 = TRSTR
      L5_2 = L5_2["clanwar.wnd.defender.role_alert"]
      L2_2(L3_2, L4_2, L5_2)
    end
    L2_2 = false
    return L2_2
  end
  L2_2 = L3_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.action_update
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.state
  L3_2 = not L3_2
  if L3_2 then
    if A1_2 then
      L5_2 = A0_2
      L4_2 = A0_2.show_popup
      L6_2 = A1_2
      L7_2 = TRSTR
      L7_2 = L7_2["clanwar.wnd.defender.phase_alert"]
      L4_2(L5_2, L6_2, L7_2)
    end
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_1.instance
  L4_2 = L4_2.guild
  L4_2 = L4_2.model
  L4_2 = L4_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.clanwar_approved
  L6_2 = L3_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  if L4_2 then
    if A1_2 then
      if L5_2 then
        L7_2 = A0_2
        L6_2 = A0_2.show_popup
        L8_2 = A1_2
        L9_2 = TRSTR
        L9_2 = L9_2["clanwar.alert.wait_approved"]
        L6_2(L7_2, L8_2, L9_2)
      else
        L7_2 = A0_2
        L6_2 = A0_2.show_popup
        L8_2 = A1_2
        L9_2 = TRSTR
        L9_2 = L9_2["clanwar.wnd.approved_alert"]
        L6_2(L7_2, L8_2, L9_2)
      end
    end
    L6_2 = false
    return L6_2
  end
  L6_2 = true
  return L6_2
end

L15_1.can_edit = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_defender_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_btn
  L2_2(L3_2)
end

L15_1.process_events = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._closed_signal
  L2_2 = L1_2
  L1_2 = L1_2.Wait
  L1_2(L2_2)
end

L15_1.wait_close = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.zone_id
  L2_2 = L2_2 - 1
  if L2_2 < 1 then
    L3_2 = L7_1.clanwar_map_configs
    L3_2 = L3_2.by_id_sorted
    L3_2 = #L3_2
    L2_2 = L3_2 - 1
  end
  L4_2 = A0_2
  L3_2 = A0_2.show_zone
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L15_1.on_prev_button_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.zone_id
  L2_2 = L2_2 + 1
  L3_2 = L7_1.clanwar_map_configs
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  if L2_2 >= L3_2 then
    L2_2 = 1
  end
  L4_2 = A0_2
  L3_2 = A0_2.show_zone
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L15_1.on_nex_button_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3
    L0_3 = A0_2.zone_id
    L1_3 = L3_1.instance
    L2_3 = L1_3.clanwar
    L3_3 = pairs
    L4_3 = A1_2
    L3_3, L4_3, L5_3 = L3_3(L4_3)
    for L6_3, L7_3 in L3_3, L4_3, L5_3 do
      L9_3 = L2_3
      L8_3 = L2_3.get_player_teams
      L10_3 = L6_3
      L11_3 = A0_2._is_titan
      L8_3 = L8_3(L9_3, L10_3, L11_3)
      L9_3 = A0_2.zone_id
      if L0_3 ~= L9_3 then
        return
      end
      L9_3 = A0_2.widgets
      L9_3 = L9_3[L6_3]
      if L9_3 then
        L10_3 = A0_2.busy_widgets
        L10_3 = L10_3[L6_3]
        if L10_3 then
          L10_3 = 1
          L11_3 = ipairs
          L12_3 = L8_3
          L11_3, L12_3, L13_3 = L11_3(L12_3)
          for L14_3, L15_3 in L11_3, L12_3, L13_3 do
            L16_3 = L15_3[1]
            if L16_3 then
              L16_3 = A0_2.busy_widgets
              L16_3 = L16_3[L6_3]
              L17_3 = L16_3
              L16_3 = L16_3.hide
              L16_3(L17_3)
              L16_3 = A0_2
              L17_3 = L16_3
              L16_3 = L16_3.fill_defender_team
              L18_3 = L9_3[L10_3]
              L19_3 = L15_3
              L20_3 = L10_3
              L16_3(L17_3, L18_3, L19_3, L20_3)
              L10_3 = L10_3 + 1
            end
          end
        end
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.load_data = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L3_2 = type
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "function" then
    L3_2 = Sandbox
    L3_2 = L3_2.LuaThread
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L2_2 = A1_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.Update
  L5_2 = 0
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L15_1.start_thread = L16_1
return L15_1
