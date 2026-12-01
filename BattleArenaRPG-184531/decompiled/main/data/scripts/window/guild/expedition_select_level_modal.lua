local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.resource_label"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.busy_indicator"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.item_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.scene_manager"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.constants"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.context"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.message_box"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.rules_btn_modal"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L1_1
L17_1 = L17_1(L18_1)
L17_1.name = "guild_expedition_select_level_modal"

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.guild = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L14_1.instance
    L2_2 = L2_2.guild
    A0_2.guild = L2_2
    A0_2._need_check_leave = true
  end
  A0_2.layout = "ui/guild/expedition_select_level_window.layout"
  A0_2.activity_points = 0
  L2_2 = {}
  A0_2.cells = L2_2
  A0_2.time = 0
  A0_2.day_timer = 86400
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_my_guild
  L3_2 = A0_2.guild
  L3_2 = L3_2.id
  return L1_2(L2_2, L3_2)
end

L17_1.is_my_guild = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "activity_points"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.activity_points_label = L1_2
  L1_2 = L7_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.popup = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.scrollBegin
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2.popup
    L1_3 = L0_3
    L0_3 = L0_3.hide
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_resources
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_map
  L1_2(L2_2)
end

L17_1.on_show = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._need_check_leave
  if L1_2 then
    L1_2 = A0_2.guild
    L2_2 = L1_2
    L1_2 = L1_2.is_joined
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.close
      L1_2(L2_2)
      return
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_resources
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_map
  L1_2(L2_2)
end

L17_1.on_show_modal = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.main
  L2_2 = L1_2
  L1_2 = L1_2.get_resource_value
  L3_2 = "activity_points"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.activity_points = L1_2
  L1_2 = A0_2.activity_points_label
  L2_2 = L1_2
  L1_2 = L1_2.set_value
  L3_2 = A0_2.activity_points
  L1_2(L2_2, L3_2)
  L1_2 = ipairs
  L2_2 = A0_2.cells
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.state
    if L6_2 ~= "disabled" then
      L7_2 = L5_2
      L6_2 = L5_2.fill
      L6_2(L7_2)
    end
  end
end

L17_1.update_resources = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.cells
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.fill
    L6_2(L7_2)
  end
end

L17_1.update_state = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.activity_points_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L17_1.on_close = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2.root
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.show_popup = L18_1
L18_1 = 150

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L1_2 = {}
  A0_2.cells = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.viewSize
  L3_2 = L2_2.height
  L3_2 = L3_2 - 8
  L4_2 = 0
  L5_2 = L10_1.expedition_stage_lines
  L5_2 = L5_2.by_id_sorted
  L5_2 = #L5_2
  L6_2 = math
  L6_2 = L6_2.ceil
  L7_2 = L5_2 + 1
  L7_2 = L3_2 / L7_2
  L6_2 = L6_2(L7_2)
  L7_2 = L10_1.expedition_levels
  L7_2 = L7_2.by_id_sorted
  L7_2 = #L7_2
  L9_2 = L1_2
  L8_2 = L1_2.destroyAllChilds
  L8_2(L9_2)
  L8_2 = ipairs
  L9_2 = L10_1.expedition_levels
  L9_2 = L9_2.by_id_sorted
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = L1_2
    L13_2 = L1_2.createWidget
    L15_2 = "Widget"
    L16_2 = "nx_common_panel_light"
    L17_2 = MyGUI
    L17_2 = L17_2.IntCoord
    L18_2 = L4_2 + 30
    L19_2 = 0
    L20_2 = L18_1
    L20_2 = L20_2 - 60
    L21_2 = L3_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L18_2 = MyGUI
    L18_2 = L18_2.Align
    L18_2 = L18_2()
    L19_2 = ""
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Colour
    L15_2 = "#000000"
    L14_2 = L14_2(L15_2)
    L13_2.colour = L14_2
    L13_2.alpha = 0.2
    L14_2 = L18_1
    L4_2 = L4_2 + L14_2
  end
  L2_2.width = L4_2
  L8_2 = {}
  L9_2 = true
  L10_2 = ipairs
  L11_2 = L10_1.expedition_stage_lines
  L11_2 = L11_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    if L9_2 then
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L8_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
      L9_2 = false
    else
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L8_2
      L17_2 = 1
      L18_2 = L14_2
      L15_2(L16_2, L17_2, L18_2)
      L9_2 = true
    end
  end
  L4_2 = 0
  L10_2 = ipairs
  L11_2 = L10_1.expedition_levels
  L11_2 = L11_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = ipairs
    L16_2 = L8_2
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L19_2.start_level
      L21_2 = L14_2.id
      if L20_2 <= L21_2 then
        L20_2 = L6_2 * L18_2
        L22_2 = L1_2
        L21_2 = L1_2.createWidget
        L23_2 = "TextBox"
        L24_2 = "nx_label_h3_ol"
        L25_2 = MyGUI
        L25_2 = L25_2.IntCoord
        L26_2 = L4_2
        L27_2 = L20_2 - 34
        L28_2 = L18_1
        L29_2 = 14
        L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
        L26_2 = MyGUI
        L26_2 = L26_2.Align
        L26_2 = L26_2()
        L27_2 = ""
        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
        L22_2 = L0_1.format
        L23_2 = {}
        L24_2 = TRSTR
        L24_2 = L24_2["spaceport.difficulty_format"]
        L25_2 = L14_2.id
        L23_2.difficulty = L25_2
        L23_2[1] = L24_2
        L22_2 = L22_2(L23_2)
        L21_2.caption = L22_2
        break
      end
    end
    L15_2 = L18_1
    L4_2 = L4_2 + L15_2
  end
  L10_2 = ipairs
  L11_2 = L8_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L6_2 * L13_2
    L16_2 = {}
    L17_2 = L14_2.start_level
    L17_2 = L17_2 + 1
    L18_2 = L14_2.end_level
    L19_2 = 1
    for L20_2 = L17_2, L18_2, L19_2 do
      L21_2 = L18_1
      L21_2 = L21_2 * L20_2
      L22_2 = L18_1
      L22_2 = L22_2 * 1.5
      L21_2 = L21_2 - L22_2
      L23_2 = L1_2
      L22_2 = L1_2.createWidget
      L24_2 = "Widget"
      L25_2 = "nx_common_panel_light"
      L26_2 = MyGUI
      L26_2 = L26_2.IntCoord
      L27_2 = L21_2
      L28_2 = L15_2 - 5
      L29_2 = L18_1
      L30_2 = 10
      L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2)
      L27_2 = MyGUI
      L27_2 = L27_2.Align
      L27_2 = L27_2()
      L28_2 = ""
      L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
      L23_2 = MyGUI
      L23_2 = L23_2.Colour
      L24_2 = "#00ff00"
      L23_2 = L23_2(L24_2)
      L22_2.colour = L23_2
      L16_2[L20_2] = L22_2
    end
    L17_2 = L14_2.start_level
    L18_2 = L14_2.end_level
    L19_2 = 1
    for L20_2 = L17_2, L18_2, L19_2 do
      L21_2 = L18_1
      L21_2 = L21_2 * L20_2
      L22_2 = L18_1
      L21_2 = L21_2 - L22_2
      L23_2 = A0_2
      L22_2 = A0_2.create_cell
      L24_2 = L1_2
      L25_2 = L14_2
      L26_2 = L10_1.expedition_levels
      L26_2 = L26_2.by_id
      L26_2 = L26_2[L20_2]
      L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
      L23_2 = L22_2.root
      L24_2 = MyGUI
      L24_2 = L24_2.IntPoint
      L25_2 = L18_1
      L26_2 = L22_2.root
      L26_2 = L26_2.width
      L25_2 = L25_2 - L26_2
      L25_2 = L25_2 / 2
      L25_2 = L21_2 + L25_2
      L26_2 = L22_2.root
      L26_2 = L26_2.height
      L26_2 = L26_2 / 2
      L26_2 = L15_2 - L26_2
      L26_2 = L26_2 - 3.5
      L24_2 = L24_2(L25_2, L26_2)
      L23_2.position = L24_2
      L23_2 = L16_2[L20_2]
      L22_2.connect_line = L23_2
      L24_2 = L22_2
      L23_2 = L22_2.fill
      L23_2(L24_2)
      L23_2 = table
      L23_2 = L23_2.insert
      L24_2 = A0_2.cells
      L25_2 = L22_2
      L23_2(L24_2, L25_2)
    end
  end
  L1_2.canvasSize = L2_2
end

L17_1.fill_map = L19_1
L19_1 = L0_1.class
L19_1 = L19_1()

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2.window = A1_2
  A0_2.line_def = A2_2
  A0_2.level_def = A3_2
  L4_2 = A0_2.line_def
  L4_2 = L4_2.items_list
  L5_2 = A3_2.id
  L4_2 = L4_2[L5_2]
  A0_2.item_id = L4_2
end

L19_1._init = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/guild/expedition_select_level_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2.root = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "cell_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonPressed
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_pressed
    L1_3(L2_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "cell_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonClick
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_click
    L1_3(L2_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "btn"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonClick
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_btn
    L1_3(L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L19_1.load = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_cell_info
  L3_2 = A0_2.line_def
  L3_2 = L3_2.id
  L4_2 = A0_2.level_def
  L4_2 = L4_2.id
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = L1_2.state
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "btn"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findSkinWidget
  L7_2 = "lbl"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.fill_layout
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "item"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.item_id
  L9_2 = L3_2 == "disabled"
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L2_2 or L6_2
  if L2_2 then
    L6_2 = A0_2.window
    L7_2 = L6_2
    L6_2 = L6_2.user_can_cancel
    L6_2 = L3_2 == "active" and L6_2
  end
  if L6_2 then
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "close"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "check"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "close"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.eventMouseButtonPressed
    
    function L9_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = L14_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.check_server_update
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L1_3 = A0_2.window
        L1_3 = L1_3.popup
        L2_3 = L1_3
        L1_3 = L1_3.show_on_widget
        L3_3 = A0_3
        L4_3 = TRSTR
        L4_3 = L4_3["server_is_update.raid_popup"]
        L1_3(L2_3, L3_3, L4_3)
        return
      end
      L1_3 = A0_2.window
      L2_3 = L1_3
      L1_3 = L1_3.on_cancel_click
      L1_3(L2_3)
    end
    
    L7_2(L8_2, L9_2)
  else
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "close"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "check"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
  end
  if L3_2 == "disabled" then
    L5_2.visible = true
    L4_2.visible = false
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "cell_bg"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.findSkinWidget
    L9_2 = "bg"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = shaders
    L8_2 = L8_2.grayscaled_pattern
    L9_2 = L8_2
    L8_2 = L8_2.Clone
    L8_2 = L8_2(L9_2)
    L7_2.shader = L8_2
  else
    if L2_2 then
      L4_2.visible = true
      if L3_2 ~= "active" then
        L7_2 = L14_1.instance
        L8_2 = L7_2
        L7_2 = L7_2.check_server_update
        L7_2 = L7_2(L8_2)
      end
      L7_2 = not L7_2 or L7_2
      L4_2.stateSelected = L7_2
      L5_2.visible = false
    else
      L5_2.visible = true
      L4_2.visible = false
    end
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "cell_bg"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.findSkinWidget
    L9_2 = "bg"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = shaders
    L8_2 = L8_2.pattern
    L9_2 = L8_2
    L8_2 = L8_2.Clone
    L8_2 = L8_2(L9_2)
    L7_2.shader = L8_2
    L7_2 = L1_2.completed
    if L7_2 then
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "check"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L0_1.new
      L9_2 = {}
      L10_2 = Sandbox
      L10_2 = L10_2.Sprite
      L10_2 = L10_2()
      L11_2 = images
      L11_2 = L11_2.icons
      L11_2 = L11_2.check_icon_small
      L9_2.Image = L11_2
      L9_2[1] = L10_2
      L8_2 = L8_2(L9_2)
      L7_2.object = L8_2
    else
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "check"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.object = nil
    end
  end
  if L3_2 == "available" then
    L7_2 = L14_1.instance
    L8_2 = L7_2
    L7_2 = L7_2.server_time
    L7_2 = L7_2(L8_2)
    L8_2 = A0_2.window
    L8_2 = L8_2.guild
    L8_2 = L8_2.model
    L8_2 = L8_2.expedition
    L10_2 = L8_2
    L9_2 = L8_2.get_start_cost
    L11_2 = A0_2.level_def
    L11_2 = L11_2.id
    L12_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = A0_2.window
    L10_2 = L10_2.activity_points
    if L9_2 > L10_2 then
      L10_2 = L13_1.colors
      L10_2 = L10_2.insufficient
      if L10_2 then
        goto lbl_164
      end
    end
    L10_2 = ""
    ::lbl_164::
    L12_2 = L4_2
    L11_2 = L4_2.changeWidgetSkin
    L13_2 = A0_2.window
    L13_2 = L13_2.guild
    L13_2 = L13_2.model
    L13_2 = L13_2.expedition
    L14_2 = L13_2
    L13_2 = L13_2.is_active
    L13_2 = L13_2(L14_2)
    if not L13_2 then
      L13_2 = "nx_common_gray_green_button"
      if L13_2 then
        goto lbl_177
      end
    end
    L13_2 = "nx_common_gray_button"
    ::lbl_177::
    L11_2(L12_2, L13_2)
    L11_2 = L10_2
    L12_2 = L0_1.format
    L13_2 = {}
    L14_2 = TRSTR
    L14_2 = L14_2.guild_activity_cost_format
    L15_2 = L5_1.int_to_string
    L16_2 = L9_2
    L15_2 = L15_2(L16_2)
    L13_2.cost = L15_2
    L13_2[1] = L14_2
    L12_2 = L12_2(L13_2)
    L11_2 = L11_2 .. L12_2
    L4_2.caption = L11_2
    L11_2 = TRSTR
    L11_2 = L11_2["guild_expedition.stage_state.available"]
    L5_2.caption = L11_2
  elseif L3_2 == "active" then
    L7_2 = TRSTR
    L7_2 = L7_2["guild_expedition.name"]
    L4_2.caption = L7_2
  end
  L7_2 = A0_2.connect_line
  if L7_2 then
    L7_2 = A0_2.connect_line
    if L3_2 == "disabled" then
      L8_2 = "#333333"
      if L8_2 then
        goto lbl_210
      end
    end
    L8_2 = "#33ff33"
    ::lbl_210::
    L7_2.colour = L8_2
  end
  A0_2.state = L3_2
end

L19_1.fill = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.state
  if L1_2 == "disabled" then
    L1_2 = A0_2.window
    L2_2 = L1_2
    L1_2 = L1_2.show_popup
    L3_2 = A0_2
    L4_2 = TRSTR
    L4_2 = L4_2["guild_expedition.not_available_popup"]
    L1_2(L2_2, L3_2, L4_2)
  end
end

L19_1.on_pressed = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L14_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.check_server_update
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.state
    if L1_2 ~= "active" then
      L1_2 = A0_2.window
      L2_2 = L1_2
      L1_2 = L1_2.show_popup
      L3_2 = A0_2
      L4_2 = TRSTR
      L4_2 = L4_2["server_is_update.raid_popup"]
      L1_2(L2_2, L3_2, L4_2)
      return
    end
  end
  L1_2 = A0_2.state
  if L1_2 == "available" then
    L1_2 = L14_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.window
    L2_2 = L2_2.guild
    L2_2 = L2_2.model
    L2_2 = L2_2.expedition
    L4_2 = L2_2
    L3_2 = L2_2.get_start_cost
    L5_2 = A0_2.level_def
    L5_2 = L5_2.id
    L6_2 = L1_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = A0_2.window
    L4_2 = L4_2.activity_points
    if L3_2 > L4_2 then
      L4_2 = A0_2.window
      L5_2 = L4_2
      L4_2 = L4_2.show_popup
      L6_2 = A0_2
      L7_2 = TRSTR
      L7_2 = L7_2["guild_expedition.not_enough_points"]
      L4_2(L5_2, L6_2, L7_2)
      return
    end
    L4_2 = A0_2.window
    L5_2 = L4_2
    L4_2 = L4_2.on_start_click
    L6_2 = A0_2
    L4_2(L5_2, L6_2)
  else
    L1_2 = A0_2.state
    if L1_2 == "active" then
      L1_2 = A0_2.window
      L2_2 = L1_2
      L1_2 = L1_2.on_active_click
      L3_2 = A0_2
      L1_2(L2_2, L3_2)
    end
  end
end

L19_1.on_btn = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_btn
  L1_2(L2_2)
end

L19_1.on_click = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L19_1
  L5_2 = A0_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.load
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  return L4_2
end

L17_1.create_cell = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.expedition
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_my_guild
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  return L3_2, L4_2, L5_2, L6_2
end

L17_1.get_cell_info = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.get_my_role
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.expedition
  L3_2 = L2_2
  L2_2 = L2_2.is_completed
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L12_1.guild_member_role
    L2_2 = L2_2.commander
    L2_2 = L1_2 == L2_2
  end
  return L2_2
end

L17_1.user_can_cancel = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.expedition
  L2_2 = L1_2
  L1_2 = L1_2.can_cancel
  L3_2 = L14_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if L1_2 then
    L1_2 = L15_1.show
    L2_2 = {}
    L3_2 = TRSTR
    L3_2 = L3_2["expedition.cancel_confirm_message"]
    L2_2.text = L3_2
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["expedition.cancel.ok"]
    L3_2.text = L4_2
    
    function L4_2(...)
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_cancel_click2
      L0_3(L1_3)
    end
    
    L3_2.on = L4_2
    L3_2.red = true
    L2_2.ok = L3_2
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2.NO
    L3_2.text = L4_2
    L3_2.red = false
    L2_2.cancel = L3_2
    L1_2(L2_2)
  else
    L1_2 = L15_1.show
    L2_2 = {}
    L3_2 = TRSTR
    L3_2 = L3_2["expedition.cancel_busy_message"]
    L2_2.text = L3_2
    L1_2(L2_2)
  end
end

L17_1.on_cancel_click = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.expedition
  L2_2 = L1_2
  L1_2 = L1_2.can_cancel
  L3_2 = L14_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if L1_2 then
    L1_2 = L11_1.cancel_guild_expedition
    L2_2 = {}
    L3_2 = L14_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.get_user_name
    L3_2 = L3_2(L4_2)
    L2_2.sender_name = L3_2
    L1_2 = L1_2(L2_2)
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = L6_1.show
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["guild_expedition.canceling"]
      L1_3.text = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L14_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.exec_sync_command
      L3_3 = L1_2
      L4_3 = true
      L1_3, L2_3 = L1_3(L2_3, L3_3, L4_3)
      L4_3 = L0_3
      L3_3 = L0_3.close
      L3_3(L4_3)
      if L1_3 then
        L3_3 = application
        L3_3 = L3_3.stat
        L4_3 = L3_3
        L3_3 = L3_3.send_event
        L5_3 = "expedition_cancel"
        L6_3 = {}
        L7_3 = tostring
        L8_3 = A0_2.guild
        L8_3 = L8_3.model
        L8_3 = L8_3.expedition
        L8_3 = L8_3.info
        L8_3 = L8_3.last_level
        L7_3 = L7_3(L8_3)
        L6_3.k1 = L7_3
        L7_3 = tostring
        L8_3 = A0_2.guild
        L8_3 = L8_3.model
        L8_3 = L8_3.expedition
        L8_3 = L8_3.info
        L8_3 = L8_3.last_line
        L7_3 = L7_3(L8_3)
        L6_3.k2 = L7_3
        L7_3 = L14_1.instance
        L8_3 = L7_3
        L7_3 = L7_3.get_guild_name
        L7_3 = L7_3(L8_3)
        L6_3.type = L7_3
        L3_3(L4_3, L5_3, L6_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.update_state
        L3_3(L4_3)
      else
        L3_3 = L15_1.show
        L4_3 = {}
        L5_3 = TRSTR
        L5_3 = L5_3.ERROR
        L4_3.title = L5_3
        L5_3 = L14_1.instance
        L6_3 = L5_3
        L5_3 = L5_3.format_error_message
        L7_3 = L2_3
        L8_3 = "guild_expedition.failed_cancel"
        L5_3 = L5_3(L6_3, L7_3, L8_3)
        L4_3.text = L5_3
        L3_3(L4_3)
      end
    end
    
    L2_2(L3_2, L4_2)
  else
    L1_2 = L15_1.show
    L2_2 = {}
    L3_2 = TRSTR
    L3_2 = L3_2["expedition.cancel_busy_message"]
    L2_2.text = L3_2
    L1_2(L2_2)
  end
end

L17_1.on_cancel_click2 = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L11_1.start_guild_expedition
  L3_2 = {}
  L4_2 = A1_2.line_def
  L4_2 = L4_2.id
  L3_2.line_id = L4_2
  L4_2 = A1_2.level_def
  L4_2 = L4_2.id
  L3_2.level_id = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L6_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild_expedition.starting"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L14_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.exec_sync_command
    L3_3 = L2_2
    L4_3 = true
    L1_3, L2_3 = L1_3(L2_3, L3_3, L4_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.update_resources
    L3_3(L4_3)
    L4_3 = L0_3
    L3_3 = L0_3.close
    L3_3(L4_3)
    if L1_3 then
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.update_state
      L3_3(L4_3)
      L3_3 = application
      L3_3 = L3_3.stat
      L4_3 = L3_3
      L3_3 = L3_3.send_event
      L5_3 = "expedition_start"
      L6_3 = {}
      L7_3 = tostring
      L8_3 = L2_2.args
      L8_3 = L8_3.level_id
      L7_3 = L7_3(L8_3)
      L6_3.k1 = L7_3
      L7_3 = tostring
      L8_3 = L2_2.args
      L8_3 = L8_3.line_id
      L7_3 = L7_3(L8_3)
      L6_3.k2 = L7_3
      L7_3 = L14_1.instance
      L8_3 = L7_3
      L7_3 = L7_3.get_guild_name
      L7_3 = L7_3(L8_3)
      L6_3.type = L7_3
      L3_3(L4_3, L5_3, L6_3)
      L3_3 = L8_1
      L4_3 = L3_3
      L3_3 = L3_3.present
      L5_3 = "GuildExpeditionScene"
      L6_3 = {}
      L7_3 = A0_2.guild
      L6_3.guild = L7_3
      L3_3(L4_3, L5_3, L6_3)
    else
      L3_3 = L15_1.show
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3.ERROR
      L4_3.title = L5_3
      L5_3 = L14_1.instance
      L6_3 = L5_3
      L5_3 = L5_3.format_error_message
      L7_3 = L2_3
      L8_3 = "guild_expedition.raid_failed_start"
      L5_3 = L5_3(L6_3, L7_3, L8_3)
      L4_3.text = L5_3
      L3_3(L4_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L17_1.start_raid = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L14_1.instance
  L2_2 = L2_2.guild
  L2_2 = L2_2.info
  L2_2 = L2_2.role
  L3_2 = L12_1.guild_member_role
  L3_2 = L3_2.commander
  if L2_2 ~= L3_2 then
    L2_2 = L14_1.instance
    L2_2 = L2_2.guild
    L2_2 = L2_2.info
    L2_2 = L2_2.role
    L3_2 = L12_1.guild_member_role
    L3_2 = L3_2.coleader
    if L2_2 ~= L3_2 then
      L2_2 = L15_1.show
      L3_2 = {}
      L4_2 = TRSTR
      L4_2 = L4_2["guild_expedition.raid_start_can_only_leaders"]
      L3_2.text = L4_2
      L2_2(L3_2)
      return
    end
  end
  L2_2 = L14_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.check_area_unlock
  L4_2 = "guild_expedition"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L5_2 = L15_1.show
    L6_2 = {}
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["guild_expedition.raid_not_available.level"]
    L8_2.level = L4_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.text = L7_2
    L5_2(L6_2)
    return
  end
  L5_2 = L14_1.instance
  L6_2 = A0_2.guild
  L6_2 = L6_2.model
  L6_2 = L6_2.expedition
  L8_2 = L6_2
  L7_2 = L6_2.is_active
  L10_2 = L5_2
  L9_2 = L5_2.server_time
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  if L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.is_completed
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = L15_1.show
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["guild_expedition.already_started.text"]
      L8_2.text = L9_2
      L9_2 = TRSTR
      L9_2 = L9_2["guild_expedition.already_started.caption"]
      L8_2.caption = L9_2
      L7_2(L8_2)
      return
    end
  end
  L7_2 = L14_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = L15_1.show
  L9_2 = {}
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["guild_expedition.start_confirm.text"]
  L14_2 = L6_2
  L13_2 = L6_2.get_start_cost
  L15_2 = A1_2.level_def
  L15_2 = L15_2.id
  L16_2 = L7_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L11_2.points = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.text = L10_2
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["guild_expedition.start_confirm.ok"]
  L10_2.text = L11_2
  
  function L11_2(...)
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.start_raid
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L10_2.on = L11_2
  L9_2.ok = L10_2
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2.CANCEL
  L10_2.text = L11_2
  L10_2.red = true
  L9_2.cancel = L10_2
  L8_2(L9_2)
end

L17_1.on_start_click = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L14_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.check_area_unlock
  L4_2 = "guild_expedition"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L5_2 = L15_1.show
    L6_2 = {}
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["guild_expedition.raid_not_available.level"]
    L8_2.level = L4_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.text = L7_2
    L5_2(L6_2)
    return
  end
  L5_2 = L13_1.check_can_play_expedition
  L6_2 = A0_2.guild
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L5_2 = L8_1
  L6_2 = L5_2
  L5_2 = L5_2.present
  L7_2 = "GuildExpeditionScene"
  L8_2 = {}
  L9_2 = A0_2.guild
  L8_2.guild = L9_2
  L5_2(L6_2, L7_2, L8_2)
end

L17_1.on_active_click = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = TRSTR
  L2_2 = L2_2["guild_expedition.rules"]
  L1_2.title = L2_2
  L2_2 = TRSTR
  L2_2 = L2_2["info.expedition_start"]
  L1_2.text = L2_2
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["info.expedition_start"]
  L4_2 = TRSTR
  L4_2 = L4_2["info.expedition_passing"]
  L5_2 = TRSTR
  L5_2 = L5_2["info.expedition_rewards"]
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L1_2.rules_info_text = L2_2
  L2_2 = L16_1
  L3_2 = "ui/rules/guild_expedition_window.layout"
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L17_1.on_rules_MouseButtonClick = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.need_gui_update
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_map
    L2_2(L3_2)
    A0_2.need_gui_update = nil
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 <= 0 then
    A0_2.time = 1
    L3_2 = A0_2
    L2_2 = A0_2.update_reset_panel
    L2_2(L3_2)
  end
end

L17_1.update = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L14_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_reset_time
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2 - L1_2
  if L2_2 <= 0 then
    L2_2 = 0
  end
  L3_2 = A0_2.day_timer
  if L2_2 > L3_2 then
    A0_2.need_gui_update = true
  end
  A0_2.day_timer = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reset_timer_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["expedition.reset_timer"]
  L8_2 = "#5cc6ff"
  L9_2 = L9_1.timediff_tostring
  L10_2 = L2_2
  L9_2 = L9_2(L10_2)
  L10_2 = "#ffffff"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2.timer = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
end

L17_1.update_reset_panel = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.expedition_settings
  L2_2 = L2_2.reset_time
  L3_2 = L9_1.day_start_time
  L4_2 = A1_2 + L2_2
  L4_2 = L4_2 + 86400
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 - L2_2
  return L4_2
end

L17_1.get_reset_time = L20_1
return L17_1
