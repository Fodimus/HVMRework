local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.message_box"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.titans.chest_opening_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.titans.chest_info_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.anim.chest"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "titans_chests"
L14_1.chest_info_modal = L12_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/titans/chests_window.layout"
  A0_2._time = 1
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_chests
  L1_2(L2_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L5_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.model
  L6_2 = L4_2
  L5_2 = L4_2.free_available
  L7_2 = L3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  A1_2.free_available = L5_2
  A1_2.cooldown = L6_2
end

L14_1.update_chest_info = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.league = L3_2
  L3_2 = L3_1.pvp_arena_leagues
  L3_2 = L3_2.by_id
  L4_2 = A0_2.league
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = L3_2.chest_level
    if L4_2 then
      goto lbl_21
    end
  end
  L4_2 = 1
  ::lbl_21::
  A0_2.chest_level = L4_2
  L4_2 = A0_2.chest_level
  if L4_2 < 1 then
    A0_2.chest_level = 1
  end
  L4_2 = {}
  A0_2.chests = L4_2
  L4_2 = 1
  L5_2 = ipairs
  L6_2 = L3_1.titans_dock_chests
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.disabled
    if not L10_2 then
      L10_2 = {}
      L10_2.id = L8_2
      L10_2.idx = L4_2
      L10_2.def = L9_2
      L11_2 = L9_2.chest_type_name
      L10_2.type = L11_2
      L11_2 = L1_2.model
      L11_2 = L11_2.titans_dock_chests
      L11_2 = L11_2[L8_2]
      L10_2.model = L11_2
      L11_2 = L1_2.model
      L11_2 = L11_2.titans_dock_chests
      L11_2 = L11_2[L8_2]
      L12_2 = L11_2
      L11_2 = L11_2.get_price
      L13_2 = L2_2
      L14_2 = A0_2.chest_level
      L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
      L10_2.multi = L12_2
      L10_2.price = L11_2
      L10_2.window = A0_2
      
      function L11_2(A0_3)
        local L1_3, L2_3, L3_3
        L1_3 = A0_3.window
        L2_3 = L1_3
        L1_3 = L1_3.update_chest_info
        L3_3 = A0_3
        L1_3(L2_3, L3_3)
      end
      
      L10_2.update_info = L11_2
      L12_2 = L10_2
      L11_2 = L10_2.update_info
      L11_2(L12_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.chests
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L4_2 = L4_2 + 1
    end
  end
end

L14_1.fill_data = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = "ui/titans/chest_cell.layout"
  return L1_2
end

L14_1.get_cell_layout = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = ipairs
  L2_2 = A0_2.chests
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "chest_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.chest_w = L6_2
    L6_2 = L5_2.chest_w
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "container"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = MyGUI
    L7_2 = L7_2.LayoutManager
    L7_2 = L7_2.getInstancePtr
    L7_2 = L7_2()
    L8_2 = L7_2
    L7_2 = L7_2.loadLayout
    L10_2 = A0_2
    L9_2 = A0_2.get_cell_layout
    L9_2 = L9_2(L10_2)
    L10_2 = ""
    L11_2 = L6_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L7_2 = L5_2.chest_w
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "scene"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L13_1
    L8_2 = L8_2()
    L5_2.object = L8_2
    L8_2 = L5_2.object
    L9_2 = L8_2
    L8_2 = L8_2.load
    L10_2 = {}
    L11_2 = L5_2.type
    L10_2.type = L11_2
    L10_2.widget = L7_2
    L10_2.scale = 0.6
    L11_2 = {}
    L12_2 = L7_2.width
    L12_2 = L12_2 / 2
    L13_2 = L7_2.height
    L13_2 = L13_2 / 2
    L13_2 = L13_2 - 17
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L10_2.pos = L11_2
    L8_2(L9_2, L10_2)
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "chest_name_"
    L11_2 = L4_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = TRSTR
    L10_2 = "chest."
    L11_2 = L5_2.type
    L12_2 = ".name"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2 = L9_2[L10_2]
    L8_2.caption = L9_2
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "chest_b_"
    L12_2 = L4_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.eventMouseButtonClick
    
    function L12_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_chest_click
      L2_3 = L5_2
      L0_3(L1_3, L2_3)
    end
    
    L10_2(L11_2, L12_2)
    L10_2 = L5_2.chest_w
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "buy_coins"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L10_2
    L11_2 = L10_2.eventMouseButtonClick
    
    function L13_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_chest_buy_coins_click
      L2_3 = L5_2
      L0_3(L1_3, L2_3)
    end
    
    L11_2(L12_2, L13_2)
    L11_2 = L5_2.chest_w
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "buy_curr"
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L11_2
    L12_2 = L11_2.eventMouseButtonClick
    
    function L14_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_chest_buy1_click
      L2_3 = L5_2
      L0_3(L1_3, L2_3)
    end
    
    L12_2(L13_2, L14_2)
    L12_2 = L5_2.chest_w
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "open_free"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L12_2
    L12_2 = L12_2.eventMouseButtonClick
    
    function L14_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_chest_open_free_click
      L2_3 = L5_2
      L0_3(L1_3, L2_3)
    end
    
    L12_2(L13_2, L14_2)
    L12_2 = L5_2.chest_w
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "open_advanced"
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L12_2
    L13_2 = L12_2.eventMouseButtonClick
    
    function L15_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_open_advanced_click
      L2_3 = L5_2
      L0_3(L1_3, L2_3)
    end
    
    L13_2(L14_2, L15_2)
    L14_2 = A0_2
    L13_2 = A0_2.update_chest_visual
    L15_2 = L5_2
    L13_2(L14_2, L15_2)
  end
end

L14_1.fill_chests = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.chest_info_modal
  L3_2 = A1_2.def
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.accepted
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.get_chest
      L2_3 = A1_2
      L3_3 = L2_2.currency
      L0_3(L1_3, L2_3, L3_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L14_1.on_chest_click = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = nil
  L4_2 = pairs
  L5_2 = A1_2.price
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L7_2 ~= "coins" then
      L9_2 = A1_2.model
      L9_2 = L9_2.get_currency
      L10_2 = L7_2
      L9_2 = L9_2(L10_2)
      L3_2 = L9_2
      break
    end
  end
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_chest
    L6_2 = A1_2
    L7_2 = L3_2
    L8_2 = A2_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L14_1.on_chest_buy1_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_chest
  L4_2 = A1_2
  L5_2 = L4_1.currency
  L5_2 = L5_2.none
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_open_advanced_click = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_chest
  L5_2 = A1_2
  L6_2 = L4_1.currency
  L6_2 = L6_2.titans_coins
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L14_1.on_chest_buy_coins_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.free_available
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.open_chest
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L14_1.on_chest_open_free_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = A1_2.chest_w
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "free_caption"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "free_count"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "buy_coins"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "buy_coins_multi"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "buy_curr"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L2_2
  L8_2 = L2_2.findWidget
  L10_2 = "buy_curr_multi"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L2_2
  L9_2 = L2_2.findWidget
  L11_2 = "buy_caption"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L2_2
  L10_2 = L2_2.findWidget
  L12_2 = "open_free"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L2_2
  L11_2 = L2_2.findWidget
  L13_2 = "open_advanced"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L2_2
  L12_2 = L2_2.findWidget
  L14_2 = "buy_descr"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L2_2
  L13_2 = L2_2.findWidget
  L15_2 = "advanced_panel"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = L2_2
  L14_2 = L2_2.findWidget
  L16_2 = "buy_x1"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L2_2
  L15_2 = L2_2.findWidget
  L17_2 = "buy_x10"
  L15_2 = L15_2(L16_2, L17_2)
  L12_2.visible = false
  L11_2.visible = false
  L11_2.stateSelected = true
  L13_2.visible = false
  L6_2.visible = false
  L8_2.visible = false
  L14_2.visible = false
  L15_2.visible = false
  L17_2 = L2_2
  L16_2 = L2_2.findWidget
  L18_2 = "level"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L9_1.format_chest_level
  L18_2 = A0_2.chest_level
  L17_2 = L17_2(L18_2)
  L16_2.caption = L17_2
  L16_2 = A1_2.free_available
  L2_2.selected = L16_2
  L16_2 = A1_2.free_available
  if L16_2 then
    L16_2 = TRSTR
    L16_2 = L16_2["chests.free"]
    L3_2.caption = L16_2
    L4_2.caption = 1
    L9_2.visible = false
    L5_2.visible = false
    L7_2.visible = false
    L16_2 = A1_2.object
    L17_2 = L16_2
    L16_2 = L16_2.play
    L18_2 = "chest_ready"
    L19_2 = true
    L16_2(L17_2, L18_2, L19_2)
    L10_2.visible = true
  else
    L16_2 = A1_2.cooldown
    if L16_2 then
      L5_2.visible = true
      L7_2.visible = true
      L9_2.visible = true
      L3_2.visible = true
      L4_2.visible = true
      L16_2 = TRSTR
      L16_2 = L16_2["chests.free_after"]
      L3_2.caption = L16_2
      L16_2 = L7_1.timediff_tostring
      L17_2 = A1_2.cooldown
      L16_2 = L16_2(L17_2)
      L4_2.caption = L16_2
      L16_2 = pairs
      L17_2 = A1_2.price
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        L21_2 = A1_2.multi
        L21_2 = L21_2[L19_2]
        if L19_2 == "coins" then
          L22_2 = L6_1.configure_purchase_button
          L23_2 = L5_2
          L24_2 = L20_2
          L25_2 = L4_1.currency
          L25_2 = L25_2.titans_coins
          L22_2(L23_2, L24_2, L25_2)
        else
          L22_2 = A1_2.model
          L22_2 = L22_2.get_currency
          L23_2 = L19_2
          L22_2 = L22_2(L23_2)
          L23_2 = L6_1.configure_purchase_button
          L24_2 = L7_2
          L25_2 = L20_2
          L26_2 = L22_2
          L23_2(L24_2, L25_2, L26_2)
        end
      end
    else
      L3_2.visible = false
      L4_2.visible = false
      L5_2.visible = false
      L7_2.visible = false
      L9_2.visible = false
      L12_2.visible = true
      L16_2 = A1_2.model
      L17_2 = L16_2
      L16_2 = L16_2.get_chest_stat
      L18_2 = "advanced"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = A1_2.price
      L17_2 = L17_2.advanced
      L17_2 = L16_2 < L17_2
      L13_2.visible = L17_2
      L17_2 = L13_2.visible
      L17_2 = not L17_2
      L11_2.visible = L17_2
      L17_2 = L13_2.visible
      if L17_2 then
        L18_2 = L2_2
        L17_2 = L2_2.findWidget
        L19_2 = "progress"
        L17_2 = L17_2(L18_2, L19_2)
        L19_2 = L17_2
        L18_2 = L17_2.findWidget
        L20_2 = "progress_label"
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = L16_2
        L20_2 = "/"
        L21_2 = A1_2.price
        L21_2 = L21_2.advanced
        L19_2 = L19_2 .. L20_2 .. L21_2
        L18_2.caption = L19_2
        L18_2 = A1_2.price
        L18_2 = L18_2.advanced
        L17_2.progressRange = L18_2
        L17_2.progressPosition = L16_2
      end
    end
    L16_2 = A1_2.object
    L17_2 = L16_2
    L16_2 = L16_2.play
    L18_2 = "static"
    L19_2 = true
    L16_2(L17_2, L18_2, L19_2)
    L10_2.visible = false
  end
end

L14_1.update_chest_visual = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.cooldown
  if L2_2 then
    L2_2 = L5_1.instance
    L4_2 = L2_2
    L3_2 = L2_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = A1_2.model
    L5_2 = L4_2
    L4_2 = L4_2.free_available
    L6_2 = L3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L6_2 = A1_2.cooldown
    if L6_2 ~= L5_2 then
      L7_2 = A0_2
      L6_2 = A0_2.update_chest_info
      L8_2 = A1_2
      L6_2(L7_2, L8_2)
      if L4_2 then
        L7_2 = A0_2
        L6_2 = A0_2.update_chest_visual
        L8_2 = A1_2
        L6_2(L7_2, L8_2)
      else
        L6_2 = A1_2.chest_w
        L7_2 = L6_2
        L6_2 = L6_2.findWidget
        L8_2 = "free_count"
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = L7_1.timediff_tostring
        L8_2 = A1_2.cooldown
        L7_2 = L7_2(L8_2)
        L6_2.caption = L7_2
      end
    end
  end
end

L14_1.update_chest = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    L2_2 = A0_2._time
    L2_2 = L2_2 + 1
    A0_2._time = L2_2
    L2_2 = ipairs
    L3_2 = A0_2.chests
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = A0_2
      L7_2 = A0_2.update_chest
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
end

L14_1.update = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.chests
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.update_chest_info
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.update_chest_visual
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L14_1.update_content = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A2_2.currency
  if not L4_2 then
    return
  end
  L4_2 = A2_2.rewards
  L5_2 = A2_2.chest_amount
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = {}
  L7_2 = A1_2.object
  L8_2 = L7_2
  L7_2 = L7_2.get_absolute_position
  L7_2 = L7_2(L8_2)
  L6_2.chest_pos = L7_2
  L7_2 = A1_2.object
  L8_2 = L7_2
  L7_2 = L7_2.get_scale
  L7_2 = L7_2(L8_2)
  L6_2.scale = L7_2
  L7_2 = A2_2.chest
  L7_2 = L7_2.level
  L6_2.league = L7_2
  L7_2 = A2_2.spent_currency
  L6_2.price = L7_2
  L7_2 = A1_2.id
  L6_2.id = L7_2
  L7_2 = A2_2.currency
  L6_2.currency = L7_2
  L7_2 = A2_2.chest
  L7_2 = L7_2.type
  L6_2.type = L7_2
  L7_2 = A1_2.object
  L8_2 = L7_2
  L7_2 = L7_2.hide
  L7_2(L8_2)
  L7_2 = L11_1
  L8_2 = L6_2
  L9_2 = L4_2
  L10_2 = A3_2
  L11_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L9_2 = L7_2
  L8_2 = L7_2.show
  L8_2(L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.wait_close
  L8_2(L9_2)
  L8_2 = A1_2.object
  L9_2 = L8_2
  L8_2 = L8_2.show
  L8_2(L9_2)
end

L14_1.animate_open = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.free_available
  if not L4_2 then
    L4_2 = L5_1.instance
    L6_2 = L4_2
    L5_2 = L4_2.server_time
    L5_2 = L5_2(L6_2)
    L6_2 = L4_1.currency
    L6_2 = L6_2._tostring
    L6_2 = L6_2[A2_2]
    L7_2 = nil
    L8_2 = nil
    L9_2 = L4_1.currency
    L9_2 = L9_2.none
    L9_2 = A2_2 == L9_2
    if L9_2 then
      L10_2 = A1_2.model
      L11_2 = L10_2
      L10_2 = L10_2.get_chest_stat
      L12_2 = "advanced"
      L10_2 = L10_2(L11_2, L12_2)
      L7_2 = L10_2
      L10_2 = A1_2.price
      L8_2 = L10_2.advanced
    else
      L10_2 = L4_2.model
      L10_2 = L10_2.user
      L11_2 = L10_2
      L10_2 = L10_2.get_resource
      L12_2 = A2_2
      L10_2 = L10_2(L11_2, L12_2)
      L7_2 = L10_2
      L10_2 = A1_2.model
      L11_2 = L10_2
      L10_2 = L10_2.get_price_by_currency
      L12_2 = L5_2
      L13_2 = A0_2.chest_level
      L14_2 = A2_2
      L15_2 = A3_2
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      L8_2 = L10_2
    end
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = L4_2.model
      L0_3 = L0_3.user
      L1_3 = L0_3
      L0_3 = L0_3.get_resource
      L2_3 = A2_2
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L8_2
      if L0_3 >= L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.open_chest
        L3_3 = A1_2
        L4_3 = A2_2
        L5_3 = A3_2
        L1_3(L2_3, L3_3, L4_3, L5_3)
      end
    end
    
    if L9_2 and L7_2 < L8_2 then
      L11_2 = L10_1.show
      L12_2 = {}
      L13_2 = TRSTR
      L13_2 = L13_2.need_more_titans_advanced_open
      L12_2.text = L13_2
      L11_2(L12_2)
      return
    elseif L7_2 < L8_2 then
      L11_2 = "need_more_"
      L12_2 = L6_2
      L11_2 = L11_2 .. L12_2
      L11_2 = L8_1[L11_2]
      L12_2 = {}
      L12_2.cost = L8_2
      L12_2.wait_callback = L10_2
      L11_2(L12_2)
      return
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.open_chest
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L14_1.get_chest = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L2_1.titans_open_dock_chest
  L5_2 = {}
  L6_2 = A1_2.id
  L5_2.chest_id = L6_2
  L5_2.currency = A2_2
  L5_2.multi = A3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.execute_drop
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L11_1.send_stat
    L8_2 = L4_2
    L9_2 = "titans_dock_chest"
    L7_2(L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.start_thread
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.animate_open
      L2_3 = A1_2
      L3_3 = L4_2
      L4_3 = L6_2
      L0_3(L1_3, L2_3, L3_3, L4_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_content
      L0_3(L1_3)
    end
    
    L7_2(L8_2, L9_2)
  else
    L8_2 = A0_2
    L7_2 = A0_2.update_content
    L7_2(L8_2)
  end
end

L14_1.open_chest = L15_1
return L14_1
