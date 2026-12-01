local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.vip.vip_shop_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.item_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.unit_utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.animation"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.titan_cell"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "start_titans_modal"

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/titans/start_titans_window.layout"
  A0_2.action_name = "start_titans"
  L1_2 = {}
  A0_2.current_rewards = L1_2
  L1_2 = {}
  A0_2.choosen = L1_2
  L1_2 = {}
  A0_2.titans_rewards = L1_2
  A0_2._time = 0
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L2_2 = A0_2.action_name
  L1_2 = L1_2[L2_2]
  return L1_2
end

L16_1.get_model = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  A0_2.action_model = L2_2
  L2_2 = A0_2.action_model
  L3_2 = L2_2
  L2_2 = L2_2.get_data
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.action
  L3_2 = L3_2.active
  if not L3_2 or not L2_2 then
    return
  end
  L3_2 = L2_2.common
  if not L3_2 then
    L3_2 = 0
  end
  A0_2._common = L3_2
  L3_2 = L2_2.legend
  if not L3_2 then
    L3_2 = 0
  end
  A0_2._legend = L3_2
  L3_2 = L2_2.donate_id
  A0_2._donate_id = L3_2
  L3_2 = L7_1.donate
  L3_2 = L3_2.by_id
  L4_2 = A0_2._donate_id
  L3_2 = L3_2[L4_2]
  A0_2._donate = L3_2
  L3_2 = A0_2._common
  L4_2 = A0_2._legend
  L3_2 = L3_2 + L4_2
  A0_2.slots_count = L3_2
  L3_2 = true
  return L3_2
end

L16_1.fill_action_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_action_data
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.load_from_profile
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_rewards
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_titans_rewards
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_buy_bnt
  L2_2(L3_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_bonus_gems
  L3_2 = A0_2._donate
  L3_2 = L3_2.gems
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["vip_shop.base_gems_format"]
  L5_2 = A0_2._donate
  L5_2 = L5_2.vip_points
  L3_2.points = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "gems_lb"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "+ "
  L5_2 = L12_1.int_to_string
  L6_2 = L1_2
  L5_2 = L5_2(L6_2)
  L6_2 = "#ffffff"
  L7_2 = TRSTR
  L7_2 = L7_2.icon_gems
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vip_points_tb"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "buy_bnt"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L5_1
  L5_2 = L4_2
  L4_2 = L4_2.get_localized_price
  L6_2 = A0_2._donate
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.caption = L4_2
end

L16_1.setup_window = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.widgets = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = 0
  L3_2 = 1
  L4_2 = A0_2.slots_count
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2._legend
    L7_2 = L6_2 <= L7_2
    L8_2 = MyGUI
    L8_2 = L8_2.LayoutManager
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.loadLayout
    L10_2 = "ui/actions/titans/start_titans_reward_cell.layout"
    L11_2 = ""
    L12_2 = L1_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = L8_2[1]
    L9_2 = {}
    L10_2 = L2_2
    L11_2 = 0
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L10_2 = {}
    L11_2 = L9_2[1]
    if not L11_2 then
      L11_2 = 0
    end
    L12_2 = L9_2[2]
    if not L12_2 then
      L12_2 = 0
    end
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L8_2.position = L10_2
    L11_2 = L8_2
    L10_2 = L8_2.eventMouseButtonClick
    
    function L12_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_reward_cell_click
      L2_3 = L6_2
      L0_3(L1_3, L2_3)
    end
    
    L10_2(L11_2, L12_2)
    L11_2 = L8_2
    L10_2 = L8_2.findWidget
    L12_2 = "change_bnt"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L10_2
    L10_2 = L10_2.eventMouseButtonClick
    
    function L12_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_reward_cell_click
      L2_3 = L6_2
      L0_3(L1_3, L2_3)
    end
    
    L10_2(L11_2, L12_2)
    L10_2 = A0_2.widgets
    L10_2[L6_2] = L8_2
    L11_2 = A0_2
    L10_2 = A0_2.update_reward
    L12_2 = L6_2
    L13_2 = L7_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L8_2.width
    L10_2 = L2_2 + L10_2
    L2_2 = L10_2 + 20
  end
end

L16_1.create_rewards = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "content"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "items_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "info"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.textSize
  L4_2 = L4_2.width
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L4_2
  L8_2 = 420
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.size = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L1_2.width
  L6_2 = L6_2 - L4_2
  L6_2 = L6_2 * 0.5
  L7_2 = L2_2.top
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.position = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L2_2.left
  L6_2 = L6_2 + L4_2
  L7_2 = L3_2.top
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.position = L5_2
end

L16_1.realigned_lables = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = A1_2
    L1_3 = A0_2._legend
    L0_3 = L0_3 <= L1_3
    L1_3 = require
    L2_3 = "window.actions.start_titans.list"
    L1_3 = L1_3(L2_3)
    L2_3 = L0_3
    L3_3 = A0_2.choosen
    L1_3 = L1_3(L2_3, L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = L1_3.accepted
    if L2_3 then
      L2_3 = A0_2.choosen
      L3_3 = A1_2
      L4_3 = L1_3.accepted
      L2_3[L3_3] = L4_3
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.save_in_profile
      L4_3 = A1_2
      L5_3 = L1_3.accepted
      L2_3(L3_3, L4_3, L5_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.update_reward
      L4_3 = A1_2
      L5_3 = A1_2
      L6_3 = A0_2._legend
      L5_3 = L5_3 <= L6_3
      L2_3(L3_3, L4_3, L5_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.fill_titans_rewards
      L2_3(L3_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.update_buy_bnt
      L2_3(L3_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L16_1.on_reward_cell_click = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.widgets
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    return
  end
  L4_2 = A0_2.choosen
  L4_2 = L4_2[A1_2]
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "empty"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "full"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L4_2
  L5_2.visible = L7_2
  L7_2 = L5_2.visible
  L7_2 = not L7_2
  L6_2.visible = L7_2
  if L4_2 then
    L8_2 = A0_2
    L7_2 = A0_2.fill_reward
    L9_2 = L6_2
    L10_2 = L4_2
    L11_2 = A1_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "item_animation"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = A2_2
  if A2_2 then
    L8_2 = L7_2.object
    if not L8_2 then
      L8_2 = L3_1.create_legend_animation
      L9_2 = L3_2
      L10_2 = A0_2.thread
      L11_2 = {}
      L11_2.scale = 0.5
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L16_1.update_reward = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L16_1.baseclass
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
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.action
    L3_2 = L3_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 - L2_2
    L5_2 = L4_2 <= 0
    A0_2._need_close = L5_2
  end
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2._lock_update
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L16_1.update = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "buy_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = 1
  L4_2 = A0_2.slots_count
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.choosen
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L2_2 = L2_2 + 1
    end
  end
  L3_2 = A0_2.slots_count
  if L2_2 == L3_2 then
    L1_2.stateSelected = true
    L4_2 = L1_2
    L3_2 = L1_2.setProperty
    L5_2 = "TextOutlineColour"
    L6_2 = "#8b4b00"
    L3_2(L4_2, L5_2, L6_2)
  else
    L1_2.stateSelected = false
    L4_2 = L1_2
    L3_2 = L1_2.setProperty
    L5_2 = "TextOutlineColour"
    L6_2 = "#000000"
    L3_2(L4_2, L5_2, L6_2)
  end
end

L16_1.update_buy_bnt = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._donate
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_buy_bnt
  L2_2(L3_2)
  L2_2 = A1_2.stateSelected
  if not L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.widgets
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = A0_2.choosen
      L7_2 = L7_2[L5_2]
      if not L7_2 then
        L7_2 = L2_1.instance
        L7_2 = L7_2.advisor
        L8_2 = L7_2
        L7_2 = L7_2.show_advise
        L9_2 = L6_2.absoluteRect
        L7_2(L8_2, L9_2)
        return
      end
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      A0_2._lock_close = true
      L0_3 = L8_1.show
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["guild.applying_command"]
      L1_3.text = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = {}
      L2_3 = ipairs
      L3_3 = A0_2.choosen
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = table
        L7_3 = L7_3.insert
        L8_3 = L1_3
        L9_3 = L6_3.reward_id
        L7_3(L8_3, L9_3)
      end
      L2_3 = {}
      L2_3.action = "start_titans"
      L2_3.pack_id = nil
      L3_3 = table
      L3_3 = L3_3.concat
      L4_3 = L1_3
      L5_3 = ";"
      L3_3 = L3_3(L4_3, L5_3)
      L2_3.data = L3_3
      L3_3 = L2_1.instance
      L4_3 = L3_3
      L3_3 = L3_3.exec_sync_command
      L5_3 = L4_1.action_set_pack
      L6_3 = L2_3
      L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L5_3(L6_3)
      L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
      L6_3 = L0_3
      L5_3 = L0_3.close
      L5_3(L6_3)
      if L3_3 and L4_3 then
        L5_3 = L6_1.purchas_item_select
        L6_3 = A0_2._donate
        L7_3 = A0_2
        L8_3 = A0_2.root
        L9_3 = L8_3
        L8_3 = L8_3.findWidget
        L10_3 = "container"
        L8_3 = L8_3(L9_3, L10_3)
        L9_3 = true
        L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
        if L5_3 then
          L5_3 = A0_2
          L6_3 = L5_3
          L5_3 = L5_3.clear_profile
          L5_3(L6_3)
          A0_2._need_close = true
        end
      end
      A0_2._lock_close = false
    end
    
    L2_2(L3_2, L4_2)
  end
end

L16_1.on_buy_bnt_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_action_data
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    A0_2._need_close = true
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_titans_rewards
  L2_2(L3_2)
end

L16_1.on_show_modal = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L6_2 = ipairs
  L7_2 = A0_2.widgets
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.findWidget
    L13_2 = "full"
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L11_2
    L12_2 = L11_2.findWidget
    L14_2 = "drop_item"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = true
    L12_2 = L3_1.drop_rewards
    L13_2 = L11_2
    L14_2 = A2_2
    L12_2(L13_2, L14_2)
  end
  L6_2 = A5_2.titans_rewards
  if L6_2 then
    L6_2 = require
    L7_2 = "window.actions.start_titans.rewards_modal"
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2()
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.drop_rewards
    L9_2 = A2_2
    L10_2 = A5_2.chest_drop
    L11_2 = A5_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  L7_2 = A2_2
  L6_2 = A2_2.free
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.clear_profile
  L6_2(L7_2)
end

L16_1.drop_rewards = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.get_user_profile_data
  L6_2 = "start_titans_choose"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L0_1.removeif
  L6_2 = L4_2
  
  function L7_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.idx
    L2_3 = A1_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = {}
  L7_2.idx = A1_2
  L8_2 = A2_2.reward_id
  L7_2.id = L8_2
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.set_user_profile_data
  L7_2 = "start_titans_choose"
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L16_1.save_in_profile = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = "start_titans_choose"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = {}
  L4_2 = true
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L11_2 = L7_1
    L12_2 = L11_2
    L11_2 = L11_2.get_titan_with_stone
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L10_1.is_unic
    L13_2 = L11_2.id
    L12_2 = L12_2(L13_2)
    if L12_2 then
      L4_2 = false
      break
    end
    L12_2 = L9_2.idx
    L13_2 = A0_2._legend
    L12_2 = L12_2 <= L13_2
    L13_2 = L3_2[L10_2]
    if not L13_2 then
      L13_2 = L10_1.is_legend
      L14_2 = L11_2.id
      L13_2 = L13_2(L14_2)
      if L12_2 == L13_2 then
        goto lbl_42
      end
    end
    L4_2 = false
    do break end
    ::lbl_42::
    L3_2[L10_2] = true
    L13_2 = L1_2.model
    L13_2 = L13_2.titans
    L14_2 = L11_2.id
    L13_2 = L13_2[L14_2]
    L15_2 = L13_2
    L14_2 = L13_2.get_stones_for_open
    L14_2 = L14_2(L15_2)
    L15_2 = {}
    L16_2 = L9_2.idx
    L15_2.idx = L16_2
    L16_2 = L9_2.id
    L15_2.reward_id = L16_2
    L15_2.reward_amount = L14_2
    L16_2 = L9_2.type
    L15_2.reward_type = L16_2
    L16_2 = A0_2.choosen
    L17_2 = L9_2.idx
    L16_2[L17_2] = L15_2
  end
  if not L4_2 then
    L5_2 = {}
    A0_2.choosen = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.clear_profile
    L5_2(L6_2)
  end
  L5_2 = A0_2.choosen
  L5_2 = L5_2[1]
  if not L5_2 then
    L5_2 = {}
    A0_2.choosen = L5_2
    L5_2 = ipairs
    L6_2 = L7_1.titans_settings
    L6_2 = L6_2.start_titans_preview
    if not L6_2 then
      L6_2 = {}
    end
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L7_1.units
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L9_2]
      L11_2 = L10_2.soul_stone_id
      L12_2 = L1_2.model
      L12_2 = L12_2.titans
      L13_2 = L10_2.id
      L12_2 = L12_2[L13_2]
      L14_2 = L12_2
      L13_2 = L12_2.get_stones_for_open
      L13_2 = L13_2(L14_2)
      L14_2 = {}
      L14_2.idx = L8_2
      L14_2.reward_id = L11_2
      L14_2.reward_amount = L13_2
      L15_2 = L11_1.reward_type
      L15_2 = L15_2.item
      L14_2.reward_type = L15_2
      L15_2 = A0_2.choosen
      L15_2[L8_2] = L14_2
      L16_2 = A0_2
      L15_2 = A0_2.save_in_profile
      L17_2 = L8_2
      L18_2 = L14_2
      L15_2(L16_2, L17_2, L18_2)
    end
  end
end

L16_1.load_from_profile = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "start_titans_choose"
  L4_2 = {}
  L1_2(L2_2, L3_2, L4_2)
end

L16_1.clear_profile = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "unit_animation"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "drop_item"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L9_1.fill_layout
  L7_2 = L5_2
  L8_2 = {}
  L9_2 = A2_2.reward_id
  L8_2.id = L9_2
  L9_2 = A2_2.reward_type
  L8_2.type = L9_2
  L9_2 = A2_2.reward_amount
  L8_2.amount = L9_2
  L9_2 = false
  L6_2(L7_2, L8_2, L9_2)
  if L5_2 then
    L6_2 = {}
    L7_2 = A1_2.size
    L7_2 = L7_2.width
    L8_2 = L5_2.size
    L8_2 = L8_2.width
    L7_2 = L7_2 - L8_2
    L7_2 = L7_2 * 0.5
    L8_2 = A1_2.size
    L8_2 = L8_2.height
    L9_2 = L5_2.size
    L9_2 = L9_2.height
    L8_2 = L8_2 - L9_2
    L8_2 = L8_2 * 0.5
    L8_2 = L8_2 - 2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L6_2[1]
    L9_2 = L6_2[2]
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.position = L7_2
  end
  L5_2.visible = false
  L6_2 = L2_1.instance
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "titan_cell"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_1
  L9_2 = L8_2
  L8_2 = L8_2.get_titan_with_stone
  L10_2 = A2_2.reward_id
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L6_2.model
  L9_2 = L9_2.titans
  L10_2 = L8_2.id
  L9_2 = L9_2[L10_2]
  L10_2 = L7_1.titans_settings
  L10_2 = L10_2.start_titans_level
  L11_2 = L8_2.initial_stars
  L12_2 = L9_2.get_max_level
  L13_2 = L11_2
  L14_2 = L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L9_2.get_max_rank
  L14_2 = L8_2.id
  L15_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L15_1.fill_layout
  L15_2 = L7_2
  L16_2 = {}
  L17_2 = L8_2.id
  L16_2.id = L17_2
  L16_2.level = L12_2
  L16_2.rank = L13_2
  L16_2.stars = L11_2
  L14_2(L15_2, L16_2)
  L14_2 = L4_2.object
  if not L14_2 then
    L14_2 = L3_1.create_delayed_container
    L15_2 = {}
    L16_2 = {}
    L17_2 = 0
    L18_2 = 0
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L15_2.pos = L16_2
    L14_2 = L14_2(L15_2)
    L4_2.object = L14_2
  end
  L14_2 = L4_2.object
  L16_2 = L14_2
  L15_2 = L14_2.Clear
  L15_2(L16_2)
  L15_2 = L7_1
  L16_2 = L15_2
  L15_2 = L15_2.get_titan_with_stone
  L17_2 = A2_2.reward_id
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L15_2.skelet
  L17_2 = L7_1
  L18_2 = L17_2
  L17_2 = L17_2.get_animations_info
  L19_2 = L16_2
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = L13_1.load_skeleton_animation
  L19_2 = {}
  L19_2.skelet = L16_2
  L19_2.shared = true
  L20_2 = L17_2.scale
  L20_2 = L20_2 * 0.75
  L19_2.scale = L20_2
  L18_2 = L18_2(L19_2)
  L19_2 = L14_1.get_skelet_fly_tr
  L20_2 = L16_2
  L19_2 = L19_2(L20_2)
  L21_2 = L14_2
  L20_2 = L14_2.GetTransformModificator
  L20_2 = L20_2(L21_2)
  L21_2 = L4_2.width
  L22_2 = L4_2.height
  L23_2 = Sandbox
  L23_2 = L23_2.Vector2f
  L24_2 = L21_2 * 0.5
  L25_2 = L22_2 * 0.9
  L26_2 = L19_2 * L22_2
  L25_2 = L25_2 + L26_2
  L23_2 = L23_2(L24_2, L25_2)
  L20_2.Translate = L23_2
  L23_2 = A0_2.thread
  L24_2 = L23_2
  L23_2 = L23_2.AddThread
  L25_2 = L18_2.controller
  L23_2(L24_2, L25_2)
  L23_2 = L18_2.controller
  L24_2 = L23_2
  L23_2 = L23_2.StartAnimation
  L25_2 = "Idle"
  L26_2 = 0
  L23_2(L24_2, L25_2, L26_2)
  L24_2 = L14_2
  L23_2 = L14_2.AddObject
  L25_2 = L18_2.container
  L23_2(L24_2, L25_2)
  L24_2 = A1_2
  L23_2 = A1_2.findWidget
  L25_2 = "unit_name"
  L23_2 = L23_2(L24_2, L25_2)
  L24_2 = L14_1.get_titan_name
  L25_2 = L15_2.id
  L24_2 = L24_2(L25_2)
  L23_2.caption = L24_2
end

L16_1.fill_reward = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = A0_2.slots_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.choosen
    L6_2 = L6_2[L5_2]
    if L6_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L6_2.reward_id
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = A0_2.action_model
  L3_2 = L2_2
  L2_2 = L2_2.fill_titans_rewards
  L4_2 = L2_1.instance
  L5_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.titans_rewards = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.realigned_lables
  L4_2(L5_2)
end

L16_1.fill_titans_rewards = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L16_1.on_close_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_items_wnd
  L1_2(L2_2)
end

L16_1.on_info_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_items_wnd
  L1_2(L2_2)
end

L16_1.on_items_text_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.actions.start_titans.items_list"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.titans_rewards
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L16_1.show_items_wnd = L17_1
return L16_1
