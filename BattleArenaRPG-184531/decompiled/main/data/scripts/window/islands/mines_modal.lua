local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.modal_base"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L6_1
L10_1 = L10_1(L11_1)
L10_1.name = "island_mine_production"
L11_1 = L0_1.class
L11_1 = L11_1()
L11_1.widgetType = 1
L11_1.size = 80

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.get_level_def
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_def
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.id
  A0_2.place_id = L6_2
  A0_2.def = L4_2
  L7_2 = A1_2
  L6_2 = A1_2.get_currency
  L6_2 = L6_2(L7_2)
  A0_2.currency = L6_2
  L6_2 = L5_2.type
  A0_2.type = L6_2
  A0_2.window = A3_2
  L6_2 = TRSTR
  L7_2 = "icon_"
  L8_2 = L4_1.currency
  L8_2 = L8_2._tostring
  L9_2 = A0_2.currency
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  A0_2.icon_name = L6_2
  A0_2.idx = A2_2
  L7_2 = A0_2
  L6_2 = A0_2.update
  L6_2(L7_2)
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = A0_2.place_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L11_1.get_model = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/islands/mine_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  return L3_2
end

L11_1.createWidget = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "mine_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "mine_"
  L5_2 = A0_2.type
  L6_2 = ".nxa"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L5_2 = L8_1.load_skeleton_animation
  L6_2 = {}
  L7_2 = "/images/scenes/islands/map/"
  L8_2 = L4_2
  L7_2 = L7_2 .. L8_2
  L6_2.skelet = L7_2
  L6_2.scale = 0.33
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.window
  L6_2 = L6_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = L5_2.controller
  L6_2(L7_2, L8_2)
  A0_2.skeleton = L5_2
  L6_2 = A0_2.skeleton
  L6_2 = L6_2.controller
  L7_2 = L6_2
  L6_2 = L6_2.StartAnimation
  L8_2 = "Idle"
  L9_2 = 0
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = {}
  L7_2 = 34
  L8_2 = 18
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = L5_2.transform
  L7_2.Translate = L6_2
  L3_2.object = L2_2
  L8_2 = L2_2
  L7_2 = L2_2.AddObject
  L9_2 = L5_2.container
  L7_2(L8_2, L9_2)
end

L11_1.setup_icon = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.islands
  L4_2 = A0_2.place_id
  L3_2 = L3_2[L4_2]
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L5_2 = L2_2
    L4_2 = L2_2.server_time
    L4_2 = L4_2(L5_2)
  end
  L5_2 = L3_2.started_at
  A0_2.start_at = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.get_rate
  L5_2 = L5_2(L6_2)
  A0_2.rate = L5_2
  L5_2 = math
  L5_2 = L5_2.ceil
  L6_2 = A0_2.rate
  L6_2 = L6_2 * 100
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 / 100
  A0_2.rate = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.get_key_rate
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.islands_settings
  L6_2 = L6_2.mining_keys_rate_div
  L5_2 = L5_2 / L6_2
  A0_2.keys_rate = L5_2
  L5_2 = math
  L5_2 = L5_2.ceil
  L6_2 = A0_2.keys_rate
  L6_2 = L6_2 * 100
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 / 100
  A0_2.keys_rate = L5_2
end

L11_1.update = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "mine_level"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["islands.mine_upgrade.header"]
  L6_2 = TRSTR
  L7_2 = "islands.mine_"
  L8_2 = A0_2.type
  L9_2 = ".name"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
  L4_2.name = L6_2
  L6_2 = A0_2.def
  L6_2 = L6_2.level
  L4_2.level = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "cell_base_bnt"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.eventMouseButtonClick
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3.on_mine_selected
    L3_3 = A0_2
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "upgrade_button"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.eventMouseButtonClick
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3.on_mine_selected
    L3_3 = A0_2
    L1_3(L2_3, L3_3)
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3.on_mine_upgrade
    L3_3 = A0_2
    L1_3(L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_icon
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.update
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.start_at
  L6_2 = L3_1.islands_settings
  L6_2 = L6_2.mining_time
  L5_2 = L5_2 + L6_2
  if L4_2 < L5_2 then
    L6_2 = L1_1.timediff_tostring
    L7_2 = L5_2 - L4_2
    L6_2 = L6_2(L7_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["islands.mine_production.ressources"]
    L10_2 = "#0fe7ff"
    L11_2 = L9_1.float_to_string
    L12_2 = A0_2.rate
    L11_2 = L11_2(L12_2)
    L12_2 = "#ffffff"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L8_2.amount = L10_2
    L10_2 = A0_2.icon_name
    L8_2.res_icon = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["islands.mine_production.ressources"]
    L11_2 = "#0fe7ff"
    L12_2 = L9_1.float_to_string
    L13_2 = A0_2.keys_rate
    L12_2 = L12_2(L13_2)
    L13_2 = "#ffffff"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2.amount = L11_2
    L11_2 = TRSTR
    L11_2 = L11_2.icon_island_keys
    L9_2.res_icon = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["islands.mine_production.timer_active"]
    L10_2.time = L6_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L11_2 = A1_2
    L10_2 = A1_2.findWidget
    L12_2 = "mine_descr"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L7_2
    L12_2 = "\n"
    L13_2 = L8_2
    L14_2 = "\n"
    L15_2 = L9_2
    L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2
    L10_2.caption = L11_2
  else
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "mine_descr"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = "#ffea70"
    L8_2 = TRSTR
    L8_2 = L8_2["islands.mine_production.info_stop"]
    L9_2 = "\n"
    L10_2 = "#ffffff"
    L11_2 = TRSTR
    L11_2 = L11_2["islands.mine_production.timer_need_defender_mine"]
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
    L6_2.caption = L7_2
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "active_frame"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.window
  L8_2 = L7_2
  L7_2 = L7_2.is_active_mine
  L9_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.visible = L7_2
end

L11_1.updateWidget = L12_1
L12_1 = L0_1.class
L12_1 = L12_1()
L12_1.widgetType = 2
L12_1.size = 60

function L13_1(A0_2, A1_2)
  A0_2.level = A1_2
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "TextBox"
  L5_2 = "nx_label_h3"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 0
  L8_2 = 0
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L10_2 = A1_2.size
  L10_2 = L10_2.height
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2.parse
  L8_2 = "Center"
  L7_2 = L7_2(L8_2)
  L8_2 = "text"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["islands.mine_production.need_tower_lv"]
  L6_2 = A0_2.level
  L4_2.level = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  return L2_2
end

L12_1.createWidget = L13_1

function L13_1(A0_2)
  local L1_2
end

L12_1.updateWidget = L13_1
L13_1 = L0_1.class
L14_1 = require
L15_1 = "window.islands.mine_heroes_slot"
L14_1, L15_1, L16_1 = L14_1(L15_1)
L13_1 = L13_1(L14_1, L15_1, L16_1)
L13_1.layout = "ui/islands/mine_defenders_slot.layout"

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.on_setup_defenders_click
  L4_2 = A0_2.idx
  L2_2(L3_2, L4_2)
end

L13_1.on_setup_MouseButtonClick = L14_1
L14_1 = L0_1.class
L15_1 = require
L16_1 = "window.islands.mine_slots_list"
L15_1, L16_1 = L15_1(L16_1)
L14_1 = L14_1(L15_1, L16_1)
L14_1.slot_class = L13_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/islands/mines_window.layout"
  L2_2 = {}
  A0_2.item_mines = L2_2
  A0_2._active_mine = nil
  A0_2._activate_mine = A1_2
  A0_2.time = 1
end

L10_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L14_1
  L2_2 = A0_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "defenders"
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2, L5_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.slots_list = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_mines_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L1_2 = A0_2._activate_mine
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2.item_mines
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2.place_id
      L7_2 = A0_2._activate_mine
      if L6_2 == L7_2 then
        L7_2 = A0_2
        L6_2 = A0_2.on_mine_selected
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
        break
      end
    end
  end
  L1_2 = A0_2._active_mine
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.on_mine_selected
    L3_2 = A0_2.item_mines
    L3_2 = L3_2[1]
    L1_2(L2_2, L3_2)
  end
end

L10_1.on_show = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 < 0 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "mines_list"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L2_2 = L2_2.redrawAllItems
    L2_2(L3_2)
    A0_2.time = 1
  end
end

L10_1.update = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L3_1.islands_levels
  L1_2 = L1_2.by_level_sorted
  L1_2 = #L1_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.islands
  L4_2 = L2_2
  L3_2 = L2_2.get_level_def
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_mine_count
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = L3_2.mines_limit
  if L5_2 >= L6_2 then
    L6_2 = L3_2.level
    L6_2 = L6_2 + 1
    L7_2 = L1_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = L3_1.islands_levels
      L10_2 = L10_2.by_level
      L10_2 = L10_2[L9_2]
      L11_2 = L10_2.mines_limit
      L12_2 = L3_2.mines_limit
      if L11_2 > L12_2 then
        return L9_2
      end
    end
  end
end

L10_1.get_next_level = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._active_mine
  if L1_2 then
    L1_2 = A0_2._active_mine
    L1_2 = L1_2.place_id
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_mines_data
  L2_2(L3_2)
  L2_2 = next
  L3_2 = A0_2.item_mines
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = false
  if L1_2 then
    L3_2 = ipairs
    L4_2 = A0_2.item_mines
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.place_id
      if L8_2 == L1_2 then
        L9_2 = A0_2
        L8_2 = A0_2.on_mine_selected
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
        L2_2 = true
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.setup_window
  L3_2(L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "mines_list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.redrawAllItems
  L3_2(L4_2)
  if not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.on_mine_selected
    L5_2 = A0_2.item_mines
    L5_2 = L5_2[1]
    L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_defenders
  L3_2(L4_2)
end

L10_1.on_show_modal = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L10_1.on_close = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.item_mines = L1_2
  L1_2 = 1
  L3_2 = A0_2
  L2_2 = A0_2.get_next_level
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.islands
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L11_1
    L10_2 = L8_2
    L11_2 = L1_2
    L12_2 = A0_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.item_mines
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L1_2 = L1_2 + 1
  end
  if L2_2 then
    L4_2 = L12_1
    L5_2 = L2_2
    L6_2 = A0_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A0_2.item_mines
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L10_1.fill_mines_data = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._active_mine
  if L2_2 then
    L2_2 = A0_2._active_mine
    L2_2 = L2_2 == A1_2
  end
  return L2_2
end

L10_1.is_active_mine = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = A0_2.item_mines
  L1_2.items = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "mines_list"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.mines_container = L2_2
  L2_2 = A0_2.mines_container
  L2_2.delegate = L1_2
end

L10_1.setup_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._active_mine
  if not L1_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.islands
  L3_2 = L1_2.place_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_state
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.islands_mining_state
  L5_2 = L5_2.active
  if L4_2 ~= L5_2 then
    L5_2 = L4_1.islands_mining_state
    L5_2 = L5_2.finished
    if L4_2 ~= L5_2 then
      goto lbl_28
    end
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_conquered
  do return L5_2(L6_2) end
  ::lbl_28::
  L5_2 = 0
  return L5_2
end

L10_1.get_mine_conquered = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._active_mine
  if not L1_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.update
  L2_2(L3_2)
end

L10_1.update_active_mine = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._active_mine
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.update
    L2_2(L3_2)
    L2_2 = A0_2.slots_list
    L3_2 = L2_2
    L2_2 = L2_2.fill
    L5_2 = L1_2
    L4_2 = L1_2.get_model
    L4_2, L5_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = A0_2.slots_list
    L3_2 = L2_2
    L2_2 = L2_2.clear
    L2_2(L3_2)
  end
end

L10_1.update_defenders = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active_mine
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.scroll_to_mine
    L4_2 = A1_2.idx
    L2_2(L3_2, L4_2)
    return
  end
  A0_2._active_mine = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_defenders
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "mines_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.redrawAllItems
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.scroll_to_mine
  L4_2 = A1_2.idx
  L2_2(L3_2, L4_2)
end

L10_1.on_mine_selected = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if A1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "mines_list"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.getWidgetByIndex
    L5_2 = A1_2 - 1
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L5_2 = L2_2
      L4_2 = L2_2.scrollToWidget
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    else
      L4_2 = L11_1.size
      L5_2 = A0_2.item_mines
      L5_2 = #L5_2
      L6_2 = 1
      L7_2 = L5_2
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = L2_2.scroll
        L10_2 = L10_2 + L4_2
        L2_2.scroll = L10_2
        L11_2 = L2_2
        L10_2 = L2_2.getWidgetByIndex
        L12_2 = A1_2 - 1
        L10_2 = L10_2(L11_2, L12_2)
        if L10_2 then
          L12_2 = L2_2
          L11_2 = L2_2.scrollToWidget
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
          break
        end
      end
    end
  end
end

L10_1.scroll_to_mine = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = require
  L3_2 = "window.islands.mine_upgrade_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = {}
  L4_2.mine = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L3_2.upgrade
    if not L0_3 then
      L0_3 = L3_2.change
      if not L0_3 then
        goto lbl_27
      end
    end
    L0_3 = A1_2
    L1_3 = L0_3
    L0_3 = L0_3.update
    L0_3(L1_3)
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "mines_list"
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = L0_3
    L0_3 = L0_3.redrawAllItems
    L0_3(L1_3)
    L0_3 = next
    L1_3 = A0_2.item_mines
    L0_3 = L0_3(L1_3)
    if not L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    ::lbl_27::
  end
  
  L4_2(L5_2, L6_2)
end

L10_1.on_mine_upgrade = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "on_setup_defenders_click:"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = require
  L3_2 = "window.islands.islands_select_heroes_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = {}
  L5_2 = A0_2._active_mine
  L5_2 = L5_2.place_id
  L4_2.mine_id = L5_2
  L4_2.slot = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L3_2.accepted
    if L0_3 then
      L0_3 = L5_1.place_mine_defenders
      L1_3 = {}
      L2_3 = A0_2._active_mine
      L2_3 = L2_3.place_id
      L1_3.place_id = L2_3
      L2_3 = A1_2
      L1_3.slot = L2_3
      L2_3 = L3_2
      L3_3 = L2_3
      L2_3 = L2_3.get_islands_defenders
      L2_3 = L2_3(L3_3)
      L1_3.heroes = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L7_1
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3["islands.place_defenders.popup"]
      L2_3.text = L3_3
      L1_3 = L1_3(L2_3)
      L2_3 = L2_1.instance
      L3_3 = L2_3
      L2_3 = L2_3.exec_sync_command
      L4_3 = L0_3
      L2_3(L3_3, L4_3)
      L3_3 = L1_3
      L2_3 = L1_3.close
      L2_3(L3_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.update_defenders
      L2_3(L3_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.update_active_mine
      L2_3(L3_3)
      L2_3 = A0_2.root
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "mines_list"
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = L2_3
      L2_3 = L2_3.redrawAllItems
      L2_3(L3_3)
    end
  end
  
  L4_2(L5_2, L6_2)
end

L10_1.on_setup_defenders_click = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = false
  L4_2 = pairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.get_state
    L11_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L4_1.islands_mining_state
    L10_2 = L10_2.empty
    if L9_2 == L10_2 then
      L3_2 = true
      L10_2 = 1
      L11_2 = L4_1.islands_mine_slots
      L12_2 = 1
      for L13_2 = L10_2, L11_2, L12_2 do
        L15_2 = L8_2
        L14_2 = L8_2.get_defenders
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        L15_2 = next
        L16_2 = L14_2
        L15_2 = L15_2(L16_2)
        if L15_2 then
          L15_2 = L3_2
          L16_2 = true
          return L15_2, L16_2
        end
      end
    end
  end
  L4_2 = L3_2
  L5_2 = false
  return L4_2, L5_2
end

L10_1.has_empty_mine = L15_1
return L10_1
