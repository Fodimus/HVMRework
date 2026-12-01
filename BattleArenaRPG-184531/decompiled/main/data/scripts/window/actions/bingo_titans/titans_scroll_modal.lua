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
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.titan_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.unit_utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.message_box"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.notification_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.item_cell"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "titans_scroll_modal"

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/bingo_titans/titans_scroll.layout"
  A0_2.action_name = "titans_scroll"
  L1_2 = {}
  A0_2.titans_rewards = L1_2
  A0_2.chosen_reward = nil
  L1_2 = {}
  A0_2.titans_list = L1_2
  A0_2._animate_scroll_thread = nil
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "units_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.units_list_scroll = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_scroll_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_titan_buttons
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.select_default_titan
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "titan_stand"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/bingo_titans/titan_stand.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
end

L15_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "gems_lb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "vip_points_tb"
  L2_2 = L2_2(L3_2, L4_2)
  if L1_2 then
    L1_2.visible = false
  end
  if L2_2 then
    L2_2.visible = false
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_reward_view
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.realigned_labels
  L3_2(L4_2)
end

L15_1.setup_window = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.titans_list = L1_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = pairs
  L4_2 = L5_1._titans_with_stone
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2[1]
    L9_2 = L10_1.is_unit_active
    L10_2 = L8_2
    L11_2 = L1_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = L10_1.is_premium
      L10_2 = L8_2.id
      L9_2 = L9_2(L10_2)
      if not L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L2_2
        L11_2 = {}
        L12_2 = L8_2.soul_stone_id
        L11_2.id = L12_2
        L12_2 = L8_2.id
        L11_2.titan_id = L12_2
        L12_2 = L11_1.reward_type
        L12_2 = L12_2.item
        L11_2.type = L12_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = {}
    L8_2.data = L7_2
    
    function L9_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
      L3_3 = A1_3
      L2_3 = A1_3.createWidget
      L4_3 = "Widget"
      L5_3 = "nx_titan_cell_with_level_49"
      L6_3 = MyGUI
      L6_3 = L6_3.IntCoord
      L7_3 = 0
      L8_3 = 0
      L9_3 = 50
      L10_3 = 50
      L6_3 = L6_3(L7_3, L8_3, L9_3, L10_3)
      L7_3 = MyGUI
      L7_3 = L7_3.Align
      L8_3 = "Top Left"
      L7_3 = L7_3(L8_3)
      L8_3 = ""
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      A0_3.btn = L2_3
      L2_3 = L5_1
      L3_3 = L2_3
      L2_3 = L2_3.get_titan_with_stone
      L4_3 = A0_3.data
      L4_3 = L4_3.id
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = L5_1.titans_settings
      L3_3 = L3_3.start_titans_level
      L4_3 = L2_3.initial_stars
      L5_3 = L2_1.instance
      L5_3 = L5_3.model
      L5_3 = L5_3.titans
      L6_3 = L2_3.id
      L5_3 = L5_3[L6_3]
      L6_3 = L5_3.get_max_level
      L7_3 = L4_3
      L8_3 = L3_3
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L5_3.get_max_rank
      L8_3 = L2_3.id
      L9_3 = L6_3
      L7_3 = L7_3(L8_3, L9_3)
      L8_3 = L7_1.fill_layout
      L9_3 = A0_3.btn
      L10_3 = {}
      L11_3 = L2_3.id
      L10_3.id = L11_3
      L10_3.level = L6_3
      L10_3.rank = L7_3
      L10_3.stars = L4_3
      L8_3(L9_3, L10_3)
      L8_3 = A0_3.btn
      L9_3 = L8_3
      L8_3 = L8_3.findSkinWidget
      L10_3 = "level_icon"
      L8_3 = L8_3(L9_3, L10_3)
      L8_3.visible = false
      L8_3 = A0_3.btn
      L9_3 = L8_3
      L8_3 = L8_3.findSkinWidget
      L10_3 = "hero_stars"
      L8_3 = L8_3(L9_3, L10_3)
      L8_3.visible = false
      L8_3 = L3_1.setup_button_click
      L9_3 = A0_3.btn
      
      function L10_3()
        local L0_4, L1_4, L2_4
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.on_select_titan
        L2_4 = A0_3
        L0_4(L1_4, L2_4)
      end
      
      L8_3(L9_3, L10_3)
    end
    
    L8_2.create_select_btn = L9_2
    
    function L9_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3
      L2_3 = A0_3.btn
      if L2_3 then
        L2_3 = A0_3.btn
        L2_3 = L2_3.width
        L2_3 = 65 - L2_3
        L2_3 = L2_3 / 2
        L3_3 = A0_3.btn
        L4_3 = MyGUI
        L4_3 = L4_3.IntPoint
        L5_3 = L2_3
        L6_3 = A1_3.y
        L4_3 = L4_3(L5_3, L6_3)
        L3_3.position = L4_3
        L3_3 = A1_3.y
        L3_3 = L3_3 + 51
        A1_3.y = L3_3
      end
    end
    
    L8_2.update_select_btn = L9_2
    
    function L9_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_3.btn
      if L1_3 then
        L1_3 = 60
        L2_3 = A0_3.btn
        L2_3 = L2_3.position
        L3_3 = A0_3.btn
        L4_3 = MyGUI
        L4_3 = L4_3.IntSize
        L5_3 = L1_3
        L6_3 = L1_3
        L4_3 = L4_3(L5_3, L6_3)
        L3_3.size = L4_3
        L3_3 = A0_3.btn
        L4_3 = MyGUI
        L4_3 = L4_3.IntPoint
        L5_3 = L2_3.left
        L6_3 = L2_3.top
        L6_3 = L6_3 - 5
        L4_3 = L4_3(L5_3, L6_3)
        L3_3.position = L4_3
      end
    end
    
    L8_2.activate = L9_2
    
    function L9_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_3.btn
      if L1_3 then
        L1_3 = 50
        L2_3 = A0_3.btn
        L2_3 = L2_3.position
        L3_3 = A0_3.btn
        L4_3 = MyGUI
        L4_3 = L4_3.IntSize
        L5_3 = L1_3
        L6_3 = L1_3
        L4_3 = L4_3(L5_3, L6_3)
        L3_3.size = L4_3
        L3_3 = A0_3.btn
        L4_3 = MyGUI
        L4_3 = L4_3.IntPoint
        L5_3 = L2_3.left
        L6_3 = L2_3.top
        L6_3 = L6_3 + 5
        L4_3 = L4_3(L5_3, L6_3)
        L3_3.position = L4_3
      end
    end
    
    L8_2.deactivate = L9_2
    L10_2 = A0_2
    L9_2 = A0_2.add_titan_item
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L15_1.fill_scroll_data = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.create_select_btn
  L4_2 = A0_2.units_list_scroll
  L2_2(L3_2, L4_2)
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.titans_list
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L15_1.add_titan_item = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.units_list_scroll
  L2_2 = 0
  L3_2 = 10
  L4_2 = {}
  L4_2.x = L2_2
  L4_2.y = L3_2
  L5_2 = ipairs
  L6_2 = A0_2.titans_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.update_select_btn
    L12_2 = L4_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = {}
  L6_2 = L1_2.canvasSize
  L6_2 = L6_2.width
  L7_2 = L4_2.y
  L7_2 = L7_2 + 10
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L1_2.canvasSize = L5_2
  L1_2.manualScroll = true
end

L15_1.setup_titan_buttons = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.titans_list
  L1_2 = #L1_2
  if L1_2 == 0 then
    return
  end
  L1_2 = math
  L1_2 = L1_2.ceil
  L2_2 = A0_2.titans_list
  L2_2 = #L2_2
  L2_2 = L2_2 / 2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.titans_list
  L2_2 = L2_2[L1_2]
  L3_2 = ipairs
  L4_2 = A0_2.titans_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L5_1
    L9_2 = L8_2
    L8_2 = L8_2.get_titan_with_stone
    L10_2 = L7_2.data
    L10_2 = L10_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L2_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.titans
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L11_2 = L9_2
    L10_2 = L9_2.is_unlocked
    L10_2 = L10_2(L11_2)
    if not L10_2 then
      L2_2 = L7_2
      break
    end
  end
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.on_select_titan
    L5_2 = L2_2
    L6_2 = true
    L3_2(L4_2, L5_2, L6_2)
  end
end

L15_1.select_default_titan = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.current_titan_item
  if L3_2 then
    L3_2 = A0_2.current_titan_item
    L4_2 = L3_2
    L3_2 = L3_2.deactivate
    L3_2(L4_2)
  end
  A0_2.current_titan_item = A1_2
  L3_2 = A0_2.current_titan_item
  if L3_2 then
    L3_2 = A0_2.current_titan_item
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.scroll_to_center_titan
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = {}
    L4_2 = A1_2.data
    L4_2 = L4_2.id
    L3_2.reward_id = L4_2
    L4_2 = A1_2.data
    L4_2 = L4_2.amount
    L3_2.reward_amount = L4_2
    L4_2 = A1_2.data
    L4_2 = L4_2.type
    L3_2.reward_type = L4_2
    A0_2.chosen_reward = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.update_reward_view
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.fill_titans_rewards
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.update_get_btn
    L3_2(L4_2)
  end
end

L15_1.on_select_titan = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  if A1_2 then
    L3_2 = A1_2.btn
    if L3_2 then
      L3_2 = A0_2.units_list_scroll
      if L3_2 then
        goto lbl_10
      end
    end
  end
  do return end
  ::lbl_10::
  L3_2 = A0_2.units_list_scroll
  L4_2 = L3_2.size
  L4_2 = L4_2.height
  L5_2 = L3_2.canvasSize
  L5_2 = L5_2.height
  L6_2 = A1_2.btn
  L6_2 = L6_2.position
  L6_2 = L6_2.top
  L7_2 = A1_2.btn
  L7_2 = L7_2.size
  L7_2 = L7_2.height
  L8_2 = L4_2 - L7_2
  L8_2 = L8_2 / 2
  L8_2 = L6_2 - L8_2
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = 0
  L11_2 = L5_2 - L4_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = 0
  L12_2 = math
  L12_2 = L12_2.min
  L13_2 = L8_2
  L14_2 = L9_2
  L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  A0_2.target_scroll = L10_2
  if A2_2 then
    L10_2 = A0_2.target_scroll
    L3_2.scroll = L10_2
    return
  end
  L10_2 = A0_2.target_scroll
  L11_2 = L3_2.scroll
  L10_2 = L10_2 - L11_2
  L11_2 = 1
  if L10_2 < 0 then
    L11_2 = -1
    L10_2 = -1 * L10_2
  end
  L12_2 = A0_2._animate_scroll_thread
  if not L12_2 then
    L12_2 = Sandbox
    L12_2 = L12_2.LuaThread
    
    function L13_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2.units_list_scroll
      L0_3.manualScroll = false
      while true do
        L0_3 = L10_2
        if not (2 < L0_3) then
          break
        end
        L0_3 = coroutine
        L0_3 = L0_3.yield
        L0_3 = L0_3()
        L1_3 = L3_2.scroll
        L2_3 = L10_2
        L2_3 = L2_3 * L0_3
        L3_3 = L11_2
        L2_3 = L2_3 * L3_3
        L2_3 = L2_3 * 8
        L1_3 = L1_3 + L2_3
        L3_2.scroll = L1_3
        L1_3 = A0_2.target_scroll
        L2_3 = L3_2.scroll
        L1_3 = L1_3 - L2_3
        L2_3 = L11_2
        L1_3 = L1_3 * L2_3
        L10_2 = L1_3
      end
      L0_3 = A0_2.target_scroll
      L3_2.scroll = L0_3
      L0_3 = A0_2.units_list_scroll
      L0_3.manualScroll = true
      A0_2._animate_scroll_thread = nil
    end
    
    L12_2 = L12_2(L13_2)
    A0_2._animate_scroll_thread = L12_2
  end
end

L15_1.scroll_to_center_titan = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.chosen_reward
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "full"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_animation"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L1_2
  L2_2.visible = L5_2
  L5_2 = L2_2.visible
  L5_2 = not L5_2
  L3_2.visible = L5_2
  if L4_2 then
    L4_2.visible = false
  end
  if L1_2 then
    L6_2 = A0_2
    L5_2 = A0_2.fill_reward_details
    L7_2 = L3_2
    L8_2 = L1_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L15_1.update_reward_view = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "unit_animation"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "titan_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1
  L6_2 = L5_2
  L5_2 = L5_2.get_titan_with_stone
  L7_2 = A2_2.reward_id
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_1.titans_settings
  L6_2 = L6_2.start_titans_level
  L7_2 = L5_2.initial_stars
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "drop_item"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L14_1.fill_layout
    L10_2 = L8_2
    L11_2 = {}
    L12_2 = A2_2.reward_id
    L11_2.id = L12_2
    L12_2 = A2_2.reward_type
    L11_2.type = L12_2
    L12_2 = A2_2.reward_amount
    L11_2.amount = L12_2
    L12_2 = false
    L9_2(L10_2, L11_2, L12_2)
    L8_2.visible = false
  end
  L9_2 = L2_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.titans
  L10_2 = L5_2.id
  L9_2 = L9_2[L10_2]
  L10_2 = L9_2.get_max_level
  L11_2 = L7_2
  L12_2 = L6_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L9_2.get_max_rank
  L12_2 = L5_2.id
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L9_2
  L12_2 = L9_2.is_unlocked
  L12_2 = L12_2(L13_2)
  if L12_2 then
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "already_own"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = true
  else
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "already_own"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = false
  end
  L12_2 = L7_1.fill_layout
  L13_2 = L4_2
  L14_2 = {}
  L15_2 = L5_2.id
  L14_2.id = L15_2
  L14_2.level = L10_2
  L14_2.rank = L11_2
  L14_2.stars = L7_2
  L12_2(L13_2, L14_2)
  L12_2 = L3_2.object
  if not L12_2 then
    L12_2 = L3_1.create_delayed_container
    L13_2 = {}
    L14_2 = {}
    L15_2 = 0
    L16_2 = 0
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.pos = L14_2
    L12_2 = L12_2(L13_2)
    L3_2.object = L12_2
  end
  L12_2 = L3_2.object
  L14_2 = L12_2
  L13_2 = L12_2.Clear
  L13_2(L14_2)
  L13_2 = L5_2.skelet
  L14_2 = L5_1
  L15_2 = L14_2
  L14_2 = L14_2.get_animations_info
  L16_2 = L13_2
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L8_1.load_skeleton_animation
  L16_2 = {}
  L16_2.skelet = L13_2
  L16_2.shared = true
  L17_2 = L14_2.scale
  L17_2 = L17_2 * 0.75
  L16_2.scale = L17_2
  L15_2 = L15_2(L16_2)
  L16_2 = L9_1.get_skelet_fly_tr
  L17_2 = L13_2
  L16_2 = L16_2(L17_2)
  L18_2 = L12_2
  L17_2 = L12_2.GetTransformModificator
  L17_2 = L17_2(L18_2)
  L18_2 = L3_2.width
  L19_2 = L3_2.height
  L20_2 = Sandbox
  L20_2 = L20_2.Vector2f
  L21_2 = L18_2 * 0.5
  L22_2 = L19_2 * 0.9
  L23_2 = L16_2 * L19_2
  L22_2 = L22_2 + L23_2
  L20_2 = L20_2(L21_2, L22_2)
  L17_2.Translate = L20_2
  L20_2 = A0_2.thread
  L21_2 = L20_2
  L20_2 = L20_2.AddThread
  L22_2 = L15_2.controller
  L20_2(L21_2, L22_2)
  L20_2 = L15_2.controller
  L21_2 = L20_2
  L20_2 = L20_2.StartAnimation
  L22_2 = "Idle"
  L23_2 = 0
  L20_2(L21_2, L22_2, L23_2)
  L21_2 = L12_2
  L20_2 = L12_2.AddObject
  L22_2 = L15_2.container
  L20_2(L21_2, L22_2)
  L20_2 = A0_2.root
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "unit_name"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L9_1.get_titan_name
  L22_2 = L5_2.id
  L21_2 = L21_2(L22_2)
  L20_2.caption = L21_2
end

L15_1.fill_reward_details = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.chosen_reward
  if not L1_2 then
    L1_2 = {}
    A0_2.titans_rewards = L1_2
    return
  end
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.bingo_titans
  L2_2 = L1_2
  L1_2 = L1_2.calculate_titan_rewards
  L3_2 = L2_1.instance
  L4_2 = A0_2.chosen_reward
  L4_2 = L4_2.reward_id
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.titans_rewards = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.realigned_labels
  L3_2(L4_2)
end

L15_1.fill_titans_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "buy_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L3_2 = A0_2.reward_def
  if not L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.is_trophy_reward_available
  L5_2 = A0_2.reward_def
  L5_2 = L5_2.id
  L6_2 = L2_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2, L7_2 = L6_2(L7_2)
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L1_2.stateSelected = true
  else
    L1_2.stateSelected = false
  end
end

L15_1.update_get_btn = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.stateSelected
  if not L2_2 then
    L2_2 = L0_1.format
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["actions.need_more_resource_format"]
    L5_2 = A0_2.reward_def
    L5_2 = L5_2.progress_target
    L3_2.cost = L5_2
    L3_2.resource = "#{icon_bingo_progress}"
    L3_2[1] = L4_2
    L2_2 = L2_2(L3_2)
    L4_2 = A0_2
    L3_2 = A0_2.show_popup
    L5_2 = A1_2
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  else
    L2_2 = L12_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["bingo_titans.confirm_titans_choice"]
    L3_2.text = L4_2
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2.YES
    L4_2.text = L5_2
    
    function L5_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.start_thread
      
      function L2_3()
        local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4
        A0_2._lock_close = true
        L0_4 = L6_1.show
        L1_4 = {}
        L2_4 = TRSTR
        L2_4 = L2_4["guild.applying_command"]
        L1_4.text = L2_4
        L0_4 = L0_4(L1_4)
        L1_4 = L4_1.get_picked_titan
        L2_4 = {}
        L3_4 = A0_2.chosen_reward
        L3_4 = L3_4.reward_id
        L2_4.stone_id = L3_4
        L3_4 = A0_2.reward_def
        L3_4 = L3_4.id
        L2_4.reward_id = L3_4
        L1_4 = L1_4(L2_4)
        L2_4 = L2_1.instance
        L3_4 = L2_4
        L2_4 = L2_4.execute_drop
        L4_4 = L1_4
        L2_4 = L2_4(L3_4, L4_4)
        L4_4 = L0_4
        L3_4 = L0_4.close
        L3_4(L4_4)
        L3_4 = A0_2
        L4_4 = L3_4
        L3_4 = L3_4.drop_rewards
        L5_4 = L2_4
        L6_4 = nil
        L7_4 = L1_4
        L3_4(L4_4, L5_4, L6_4, L7_4)
        A0_2._need_close = true
        A0_2._lock_close = false
        L3_4 = L5_1
        L4_4 = L3_4
        L3_4 = L3_4.get_titan_with_stone
        L5_4 = A0_2.chosen_reward
        L5_4 = L5_4.reward_id
        L3_4 = L3_4(L4_4, L5_4)
        L3_4 = L3_4.id
        A0_2.titan_id = L3_4
        L15_1.accepted = true
        L4_4 = A0_2
        L5_4 = L4_4
        L4_4 = L4_4.close
        L4_4(L5_4)
      end
      
      L0_3(L1_3, L2_3)
    end
    
    L4_2.on = L5_2
    L3_2.ok = L4_2
    L4_2 = {}
    L4_2.red = true
    L3_2.cancel = L4_2
    L2_2(L3_2)
  end
end

L15_1.on_buy_bnt_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L13_1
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

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "full"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "drop_item"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = true
  L5_2 = L3_1.drop_rewards
  L6_2 = L4_2
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  if A3_2 then
    L5_2 = A3_2.titans_rewards
    if L5_2 then
      L5_2 = require
      L6_2 = "window.actions.start_titans.rewards_modal"
      L5_2 = L5_2(L6_2)
      L5_2 = L5_2()
      L7_2 = L5_2
      L6_2 = L5_2.show
      L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.drop_rewards
      L8_2 = A1_2
      L9_2 = nil
      L10_2 = A3_2
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
  end
end

L15_1.drop_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_close_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._animate_scroll_thread
  if L2_2 then
    L2_2 = A0_2._animate_scroll_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L15_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "content"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "list_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "info"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.textSize
  L4_2 = L4_2.width
  L5_2 = L3_2.width
  L4_2 = L4_2 + L5_2
  L5_2 = L1_2.width
  L5_2 = L5_2 - L4_2
  L5_2 = L5_2 / 2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L2_2.textSize
  L7_2 = L7_2.width
  L8_2 = L2_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L2_2.size = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2 + 10
  L8_2 = L2_2.top
  L6_2 = L6_2(L7_2, L8_2)
  L2_2.position = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L2_2.left
  L8_2 = L2_2.width
  L7_2 = L7_2 + L8_2
  L7_2 = L7_2 + 5
  L8_2 = L3_2.top
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.position = L6_2
end

L15_1.realigned_labels = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_items_wnd
  L1_2(L2_2)
end

L15_1.on_info_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_items_wnd
  L1_2(L2_2)
end

L15_1.on_items_text_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.actions.bingo_titans.items_list"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.titans_rewards
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L15_1.show_items_wnd = L16_1
return L15_1
