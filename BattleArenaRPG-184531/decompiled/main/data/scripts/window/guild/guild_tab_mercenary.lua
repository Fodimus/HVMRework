local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.donated_hero"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.scene_manager"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.load_ui"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.time"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.hero_cell"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.vip.vip_shop_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.rules_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.mercenary_camp_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.mercenary_hero_send_modal"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "ui.tab_page_base"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "ui.anim.money_get"
L20_1 = L20_1(L21_1)
L21_1 = L0_1.class
L22_1 = L19_1
L21_1 = L21_1(L22_1)

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L21_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/guild/guild_tab_mercenary.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.heroes_count = 0
  L2_2 = A1_2.thread
  A0_2.thread = L2_2
  A0_2.time = 0
  A0_2.tab_name = "camp"
  L3_2 = A0_2
  L2_2 = A0_2.load_data
  L2_2(L3_2)
end

L21_1._init = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.have_slot
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.have_complete
    L1_2 = L1_2(L2_2)
  end
  return L1_2
end

L21_1.get_need_notification = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1.vip_levels
  L3_2 = L3_2.by_level_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.max_mercenary_heroes
    L7_2 = L1_2[L7_2]
    if not L7_2 then
      L7_2 = L6_2.max_mercenary_heroes
      L8_2 = L6_2.level
      L1_2[L7_2] = L8_2
    end
  end
  return L1_2
end

L21_1.min_vip_levels = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._showed = true
  L2_2 = A0_2
  L1_2 = A0_2.update_heroes
  L1_2(L2_2)
end

L21_1.on_show = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._showed = false
end

L21_1.on_hide = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_counters
  L1_2(L2_2)
  A0_2.time = 0
end

L21_1.on_select = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.cells
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.update
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.update
      L6_2(L7_2)
    end
  end
end

L21_1.update_counters = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  if 1 <= L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_counters
    L3_2(L4_2)
    L2_2 = L2_2 - 1
  end
  A0_2.time = L2_2
end

L21_1.update = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L3_2.idx = A1_2
  L3_2.data = A2_2
  L3_2.window = A0_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/guild/sended_hero_cell.layout"
  L7_2 = ""
  L8_2 = A0_2.container
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2.layout = L4_2
  L4_2 = L13_1.fill_layout
  L5_2 = L3_2.layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = L14_1.get_legend_hero_color
  L4_2 = L4_2()
  L5_2 = L14_1.get_hero_name
  L6_2 = A2_2.id
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.is_premium
  L7_2 = A2_2.id
  L6_2 = L6_2(L7_2)
  L7_2 = L4_2 or L7_2
  if not L6_2 or not L4_2 then
    L7_2 = ""
  end
  L8_2 = L10_1.set_shrinked_name
  L9_2 = L3_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "hero_name"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L5_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L1_3 = L2_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.server_time
    L1_3 = L1_3(L2_3)
    L2_3 = L2_1.instance
    L2_3 = L2_3.model
    L2_3 = L2_3.donated_heroes
    L3_3 = A0_3.data
    L3_3 = L3_3.id
    L2_3 = L2_3[L3_3]
    L4_3 = L2_3
    L3_3 = L2_3.get_protect_time
    L5_3 = L1_3
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = L2_3
    L4_3 = L2_3.get_max_protect_time
    L4_3 = L4_3(L5_3)
    L6_3 = L2_3
    L5_3 = L2_3.get_protect_gold
    L7_3 = L1_3
    L5_3 = L5_3(L6_3, L7_3)
    L7_3 = L2_3
    L6_3 = L2_3.get_received_gold
    L6_3 = L6_3(L7_3)
    L5_3 = L5_3 + L6_3
    L6_3 = L4_3 - L3_3
    L7_3 = A0_3.layout
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "progress"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.progressRange = L4_3
    L7_3.progressPosition = L6_3
    if 0 < L6_3 then
      L8_3 = A0_3.layout
      L9_3 = L8_3
      L8_3 = L8_3.findWidget
      L10_3 = "lost_time"
      L8_3 = L8_3(L9_3, L10_3)
      L9_3 = L11_1.timediff_to_hms_string
      L10_3 = L6_3
      L9_3 = L9_3(L10_3)
      L8_3.caption = L9_3
    else
      L8_3 = A0_3.layout
      L9_3 = L8_3
      L8_3 = L8_3.findWidget
      L10_3 = "lost_time"
      L8_3 = L8_3(L9_3, L10_3)
      L9_3 = TRSTR
      L9_3 = L9_3["mercenary.time_is_over"]
      L8_3.caption = L9_3
    end
    L8_3 = A0_3.layout
    L9_3 = L8_3
    L8_3 = L8_3.findWidget
    L10_3 = "income"
    L8_3 = L8_3(L9_3, L10_3)
    L9_3 = L0_1.format
    L10_3 = {}
    L11_3 = TRSTR
    L11_3 = L11_3["mercenary.income_format"]
    L12_3 = L12_1.int_to_string
    L13_3 = L5_3
    L12_3 = L12_3(L13_3)
    L10_3.income = L12_3
    L12_3 = TRSTR
    L12_3 = L12_3.icon_gold
    L10_3.resource = L12_3
    L10_3[1] = L11_3
    L9_3 = L9_3(L10_3)
    L8_3.caption = L9_3
    L9_3 = L2_3
    L8_3 = L2_3.is_active
    L10_3 = L1_3
    L8_3 = L8_3(L9_3, L10_3)
    L9_3 = type
    L10_3 = A0_3.active
    L9_3 = L9_3(L10_3)
    if L9_3 ~= "nil" then
      L9_3 = A0_3.active
      if L9_3 == L8_3 then
        goto lbl_119
      end
    end
    if L8_3 then
      L9_3 = A0_3.layout
      L10_3 = L9_3
      L9_3 = L9_3.findWidget
      L11_3 = "retrieve"
      L9_3 = L9_3(L10_3, L11_3)
      L10_3 = L9_3
      L9_3 = L9_3.changeWidgetSkin
      L11_3 = "nx_common_red_button"
      L9_3(L10_3, L11_3)
      L9_3 = A0_3.layout
      L10_3 = L9_3
      L9_3 = L9_3.findWidget
      L11_3 = "retrieve"
      L9_3 = L9_3(L10_3, L11_3)
      L10_3 = TRSTR
      L10_3 = L10_3["mercenary.retrieve"]
      L9_3.caption = L10_3
      L9_3 = A0_3.layout
      L10_3 = L9_3
      L9_3 = L9_3.findWidget
      L11_3 = "notification"
      L9_3 = L9_3(L10_3, L11_3)
      L9_3.visible = false
    else
      L9_3 = A0_3.layout
      L10_3 = L9_3
      L9_3 = L9_3.findWidget
      L11_3 = "retrieve"
      L9_3 = L9_3(L10_3, L11_3)
      L10_3 = L9_3
      L9_3 = L9_3.changeWidgetSkin
      L11_3 = "nx_common_gold_button"
      L9_3(L10_3, L11_3)
      L9_3 = A0_3.layout
      L10_3 = L9_3
      L9_3 = L9_3.findWidget
      L11_3 = "retrieve"
      L9_3 = L9_3(L10_3, L11_3)
      L10_3 = TRSTR
      L10_3 = L10_3["mercenary.get"]
      L9_3.caption = L10_3
      L9_3 = A0_3.layout
      L10_3 = L9_3
      L9_3 = L9_3.findWidget
      L11_3 = "notification"
      L9_3 = L9_3(L10_3, L11_3)
      L9_3.visible = true
      L9_3 = A0_3.window
      L9_3.has_complete = true
    end
    A0_3.active = L8_3
    ::lbl_119::
  end
  
  L3_2.update = L8_2
  L9_2 = L3_2
  L8_2 = L3_2.update
  L8_2(L9_2)
  L8_2 = L3_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "retrieve"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_2
  L8_2 = L8_2.eventMouseButtonClick
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.retrieve_hero_clicked
    L2_3 = L3_2
    L0_3(L1_3, L2_3)
  end
  
  L8_2(L9_2, L10_2)
  return L3_2
end

L21_1.create_busy_cell = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/guild/send_hero_cell.layout"
  L6_2 = ""
  L7_2 = A0_2.container
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2.layout = L3_2
  L3_2 = L2_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "send"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.send_hero
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L21_1.create_empty_cell = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/guild/send_vip_cell.layout"
  L6_2 = ""
  L7_2 = A0_2.container
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2.layout = L3_2
  L3_2 = L2_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vip_frame"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["mercenary.upgrade_vip_status"]
  L5_2 = " "
  L6_2 = L10_1.format_vip
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
  L3_2 = L2_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "upgrade_vip"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = L15_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L21_1.create_vip_cell = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_list"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  A0_2.container = L1_2
  L2_2 = {}
  A0_2.cells = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.min_vip_levels
  L2_2 = L2_2(L3_2)
  L3_2 = 4
  L4_2 = 1
  L5_2 = A0_2.max_heroes_vip_send
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.player_heroes
    L8_2 = L8_2[L7_2]
    L9_2 = nil
    if L8_2 then
      L11_2 = A0_2
      L10_2 = A0_2.create_busy_cell
      L12_2 = L7_2
      L13_2 = L8_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L9_2 = L10_2
    else
      L10_2 = A0_2.max_heroes_can_send
      if L7_2 <= L10_2 then
        L11_2 = A0_2
        L10_2 = A0_2.create_empty_cell
        L12_2 = L7_2
        L10_2 = L10_2(L11_2, L12_2)
        L9_2 = L10_2
      else
        L11_2 = A0_2
        L10_2 = A0_2.create_vip_cell
        L12_2 = L2_2[L7_2]
        L10_2 = L10_2(L11_2, L12_2)
        L9_2 = L10_2
      end
    end
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.cells
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.layout
    L11_2 = {}
    L12_2 = L9_2.layout
    L12_2 = L12_2.left
    L13_2 = L3_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L10_2.position = L11_2
    L10_2 = L9_2.layout
    L10_2 = L10_2.height
    L10_2 = L3_2 + L10_2
    L3_2 = L10_2 + 4
  end
  L3_2 = L3_2 + 4
  L4_2 = {}
  L5_2 = L1_2.viewSize
  L5_2 = L5_2.width
  L6_2 = L3_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L1_2.canvasSize = L4_2
end

L21_1.setup_window = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "send_count"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.heroes_count
  L3_2 = "/"
  L4_2 = A0_2.max_heroes_can_send
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
end

L21_1.fill_panel = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.heroes_count
  L2_2 = A0_2.max_heroes_can_send
  L1_2 = L1_2 < L2_2
  return L1_2
end

L21_1.have_slot = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._showed
  if not L1_2 then
    L1_2 = false
    L2_2 = ipairs
    L3_2 = A0_2.player_heroes
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L2_1.instance
      L8_2 = L7_2
      L7_2 = L7_2.server_time
      L7_2 = L7_2(L8_2)
      L8_2 = L2_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.donated_heroes
      L9_2 = L6_2.id
      L8_2 = L8_2[L9_2]
      L10_2 = L8_2
      L9_2 = L8_2.is_active
      L11_2 = L7_2
      L9_2 = L9_2(L10_2, L11_2)
      if not L9_2 then
        L1_2 = true
        break
      end
    end
    A0_2.has_complete = L1_2
  end
  L1_2 = A0_2.has_complete
  return L1_2
end

L21_1.have_complete = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.max_mercenary_heroes
  A0_2.max_heroes_can_send = L2_2
  L2_2 = L1_1.vip_levels
  L2_2 = L2_2.by_level_sorted
  L3_2 = #L2_2
  L3_2 = L2_2[L3_2]
  L3_2 = L3_2.max_mercenary_heroes
  A0_2.max_heroes_vip_send = L3_2
  L3_2 = L21_1.get_mercenary_list
  L3_2, L4_2, L5_2 = L3_2()
  A0_2.has_complete = L5_2
  A0_2.heroes_count = L4_2
  A0_2.player_heroes = L3_2
end

L21_1.load_data = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.load_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_panel
  L1_2(L2_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.update_notifications
    L1_2(L2_2)
  end
end

L21_1.update_heroes = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.donate_hero
  L4_2 = {}
  L4_2.hero_id = A1_2
  L4_2.position = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_heroes
  L4_2(L5_2)
end

L21_1.send_hero_impl = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.have_slot
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L8_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["mercenary.alert.havent_slots"]
    L3_2.text = L4_2
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L18_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.get_hero
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.send_hero_impl
      L4_3 = L1_3.id
      L5_3 = A1_2
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L21_1.send_hero = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.layout
  L2_2 = L2_2.position
  L3_2 = A1_2.data
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.donated_heroes
  L6_2 = L3_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2
  L5_2 = L5_2.can_leave_camp
  L7_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = L4_1.withdraw_donated_hero
    L8_2 = {}
    L9_2 = L3_2.id
    L8_2.hero_id = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = L2_1.instance
    L9_2 = L8_2
    L8_2 = L8_2.execute_drop
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      return
    end
    L9_2 = application
    L9_2 = L9_2.stat
    L10_2 = L9_2
    L9_2 = L9_2.receive
    L11_2 = {}
    L12_2 = L3_1.currency
    L12_2 = L12_2._tostring
    L13_2 = L7_2.currency
    L12_2 = L12_2[L13_2]
    L11_2.currency = L12_2
    L12_2 = L7_2.receive_currency
    L11_2.amount = L12_2
    L11_2.get = "reset"
    L12_2 = {}
    L13_2 = "get_rental"
    L14_2 = L3_2.id
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.mechanics = L12_2
    L12_2 = L2_1.instance
    L12_2 = L12_2.model
    L12_2 = L12_2.user
    L12_2 = L12_2.resources
    L13_2 = L3_1.currency
    L13_2 = L13_2._tostring
    L14_2 = L7_2.currency
    L13_2 = L13_2[L14_2]
    L12_2 = L12_2[L13_2]
    L11_2.value = L12_2
    L9_2(L10_2, L11_2)
    L9_2 = A1_2.layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "income"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = {}
    L11_2 = L9_2.absolutePosition
    L12_2 = L11_2.left
    L13_2 = L9_2.width
    L13_2 = L13_2 * 0.5
    L12_2 = L12_2 + L13_2
    L10_2[1] = L12_2
    L12_2 = L11_2.top
    L13_2 = L9_2.height
    L13_2 = L13_2 * 0.5
    L12_2 = L12_2 + L13_2
    L10_2[2] = L12_2
    L12_2 = L7_1.current_scene
    L13_2 = L12_2
    L12_2 = L12_2.drop_resource
    L14_2 = {}
    L14_2.start_pos = L10_2
    L15_2 = L7_2.receive_currency
    L14_2.count = L15_2
    L16_2 = L8_2
    L15_2 = L8_2.get_locker
    L17_2 = "gold"
    L15_2 = L15_2(L16_2, L17_2)
    L14_2.locker = L15_2
    L12_2(L13_2, L14_2)
    L13_2 = A0_2
    L12_2 = A0_2.update_heroes
    L12_2(L13_2)
    L12_2 = A1_2.active
    if not L12_2 then
    end
  else
    L7_2 = L8_1.show
    L8_2 = {}
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["mercenary.alert.hero_busy"]
    L12_2 = L11_1.timediff_tostring
    L13_2 = L6_2
    L14_2 = true
    L12_2 = L12_2(L13_2, L14_2)
    L10_2.time = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.text = L9_2
    L7_2(L8_2)
  end
end

L21_1.retrieve_hero_clicked = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1
  L2_2 = TRSTR
  L2_2 = L2_2["info.mercenary_header"]
  L3_2 = TRSTR
  L3_2 = L3_2["info.mercenary_2.0"]
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L21_1.on_rules_MouseButtonClick = L22_1

function L22_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L17_1
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L21_1.on_all_heroes_MouseButtonClick = L22_1

function L22_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = {}
  L1_2 = 0
  L2_2 = false
  L3_2 = {}
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = pairs
  L6_2 = L2_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.donated_heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_valid
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L1_2 = L1_2 + 1
      L11_2 = L9_2
      L10_2 = L9_2.dump
      L10_2 = L10_2(L11_2)
      L12_2 = L9_2
      L11_2 = L9_2.is_active
      L13_2 = L4_2
      L11_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L2_2 = true
      end
      L11_2 = L10_2.position
      if L11_2 then
        L11_2 = L10_2.position
        if L11_2 ~= 0 then
          goto lbl_38
        end
      end
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      ::lbl_38::
      L11_2 = L10_2.position
      L0_2[L11_2] = L10_2
    end
  end
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L0_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L0_2
  L6_2 = L1_2
  L7_2 = L2_2
  return L5_2, L6_2, L7_2
end

L21_1.get_mercenary_list = L22_1
return L21_1
