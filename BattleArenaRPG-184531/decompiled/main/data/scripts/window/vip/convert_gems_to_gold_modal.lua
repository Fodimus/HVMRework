local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.inventory.sell_item_modal"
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
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.item_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_fill"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.money_get"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.scene_manager"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "convert_gems_modal"

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = L2_1._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/vip_shop/convert_gems_wnd.layout"
  L5_2 = A0_2
  L4_2 = A0_2.update_item_amount
  L4_2(L5_2)
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = L5_1.settings
  L5_2 = L5_2.step_gems_to_convert
  L6_2 = 1
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.step_gems = L4_2
  A0_2.sell_count = 1
  L4_2 = A3_2 or L4_2
  if not A3_2 then
    L4_2 = {}
  end
  L4_2 = L4_2.wait_callback
  L4_2 = not L4_2
  L4_2 = not L4_2
  A0_2._callback = L4_2
end

L14_1._init = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_bar_controller
  L1_2(L2_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "slider_count"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 100
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.item_amount
  L6_2 = A0_2.step_gems
  L5_2 = L5_2 / L6_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 + 1
  L5_2 = L2_2 + 1
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = L3_2
  L6_2 = 2
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.scrollRange = L4_2
  L4_2 = A0_2.sell_count
  L1_2.scrollPosition = L4_2
  L5_2 = L1_2
  L4_2 = L1_2.eventScrollChangePosition
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_2.select_count_helper
    L3_3 = L2_3
    L2_3 = L2_3.set_external_value
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2
  L5_2 = A0_2.select_count_helper
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = math
    L2_3 = L2_3.max
    L3_3 = L5_1.settings
    L3_3 = L3_3.step_gems_to_convert
    L4_3 = 1
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = math
    L3_3 = L3_3.min
    L4_3 = L2_2
    L5_3 = A1_3
    L6_3 = math
    L6_3 = L6_3.floor
    L7_3 = L4_2.item_amount
    L7_3 = L7_3 / L2_3
    L6_3, L7_3 = L6_3(L7_3)
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
    A1_3 = L3_3
    if A1_3 == 0 then
      A1_3 = 1
    end
    A0_3.value = A1_3
    L4_2.sell_count = A1_3
    L1_2.scrollPosition = A1_3
    L3_3 = L4_2
    L4_3 = L3_3
    L3_3 = L3_3.update_window
    L3_3(L4_3)
  end
  
  L5_2.set_external_value = L6_2
end

L14_1.scroll_bar_controller = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = A0_2.step_gems
  end
  L3_2 = L6_1.resource_cell
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_1.reward_type
  L6_2 = L6_2._tostring
  L7_2 = L4_1.reward_type
  L7_2 = L7_2.gems
  L6_2 = L6_2[L7_2]
  L5_2.resource_name = L6_2
  L5_2.amount = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L6_1.resource_cell
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_container2"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_1.reward_type
  L6_2 = L6_2._tostring
  L7_2 = L4_1.reward_type
  L7_2 = L7_2.money
  L6_2 = L6_2[L7_2]
  L5_2.resource_name = L6_2
  L6_2 = L5_1.settings
  L6_2 = L6_2.gems_to_coins_convert
  L6_2 = L6_2 * L2_2
  L5_2.amount = L6_2
  L3_2(L4_2, L5_2)
end

L14_1.fill_item = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["convert_gems_to_coins_wnd.name"]
  L1_2.caption = L2_2
end

L14_1.fill_captions = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.settings
  L1_2 = L1_2.gems_to_coins_convert
  A0_2.one_price = L1_2
  L2_2 = L7_1.int_to_string
  L3_2 = A0_2.item_amount
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "available"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "x"
  L5_2 = L2_2
  L6_2 = " "
  L7_2 = TRSTR
  L7_2 = L7_2.icon_gems
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L3_2.caption = L4_2
  L3_2 = L9_1.get_reward_icon
  L4_2 = L4_1.reward_type
  L4_2 = L4_2.money
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "sell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = images
  L5_2 = L5_2.icons
  L5_2 = L5_2.currency
  L5_2 = L5_2[L3_2]
  L4_2.image = L5_2
end

L14_1.fill_price = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.update_sell_bnt
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = 100
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.item_amount
  L6_2 = A0_2.step_gems
  L5_2 = L5_2 / L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 < 100 then
    L1_2 = " / "
  else
    L1_2 = "/"
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "count"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.sell_count
  L6_2 = L1_2
  L7_2 = L3_2
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2.caption = L5_2
end

L14_1.update_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "sell"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "sell_lb"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L4_2 = A0_2.sell_count
  L5_2 = A0_2.step_gems
  L4_2 = L4_2 * L5_2
  if L3_2 >= L4_2 then
    L3_2 = "#ffffff"
    if L3_2 then
      goto lbl_23
    end
  end
  L3_2 = L11_1.colors
  L3_2 = L3_2.insufficient
  ::lbl_23::
  L4_2 = A0_2.one_price
  L5_2 = A0_2.sell_count
  L4_2 = L4_2 * L5_2
  L5_2 = A0_2.step_gems
  L4_2 = L4_2 * L5_2
  L5_2 = TRSTR
  L5_2 = L5_2["mana_convert_wnd.convert_to"]
  L6_2 = " "
  L7_2 = L3_2
  L8_2 = L7_1.int_to_string
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L2_2.caption = L5_2
  L5_2 = L12_1.center_widgets_in_container_h
  L6_2 = L1_2
  L7_2 = {}
  L8_2 = L2_2
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "icon"
  L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_item
  L7_2 = A0_2.sell_count
  L8_2 = A0_2.step_gems
  L7_2 = L7_2 * L8_2
  L5_2(L6_2, L7_2)
end

L14_1.update_sell_bnt = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.sell_count
  L3_2 = A0_2.step_gems
  L2_2 = L2_2 * L3_2
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  if L2_2 <= L3_2 then
    L3_2 = L8_1.convert_gems_to_gold
    L4_2 = {}
    L4_2.amount = L2_2
    L3_2 = L3_2(L4_2)
    L4_2 = L3_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.execute_drop
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      return
    end
    L5_2 = L4_2.get_locker
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.get_locker
      L7_2 = "gold"
      L5_2 = L5_2(L6_2, L7_2)
    end
    if L5_2 then
      L6_2 = L13_1.current_scene
      if L6_2 then
        L6_2 = A0_2._callback
        if not L6_2 then
          L7_2 = L4_2
          L6_2 = L4_2.remove_locker
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
          L6_2 = A0_2.root
          L7_2 = L6_2
          L6_2 = L6_2.findWidget
          L8_2 = "icon"
          L6_2 = L6_2(L7_2, L8_2)
          L7_2 = L13_1.current_scene
          L8_2 = L7_2
          L7_2 = L7_2.drop_resource
          L9_2 = {}
          L9_2.locker = L5_2
          L10_2 = {}
          L11_2 = L6_2.absolutePosition
          L11_2 = L11_2.left
          L12_2 = L6_2.absolutePosition
          L12_2 = L12_2.top
          L10_2[1] = L11_2
          L10_2[2] = L12_2
          L9_2.start_pos = L10_2
          L11_2 = L5_2
          L10_2 = L5_2.get_diff
          L10_2 = L10_2(L11_2)
          L9_2.count = L10_2
          L7_2(L8_2, L9_2)
        end
      end
    end
    L7_2 = L4_2
    L6_2 = L4_2.free
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.close
    L8_2 = {}
    L8_2.sound = "purchase_item"
    L6_2(L7_2, L8_2)
  else
    L3_2 = require
    L4_2 = "ui.actions"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.need_more_gems
    L5_2 = {}
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["actions.need_more_resource_format"]
    L7_2.cost = L2_2
    L7_2.resource = "#{icon_gems}"
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.text = L6_2
    L4_2(L5_2)
  end
end

L14_1.on_sell_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2.resources
  L2_2 = L2_2.gems
  A0_2.item_amount = L2_2
end

L14_1.update_item_amount = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_item_amount
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_price
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_bar_controller
  L1_2(L2_2)
end

L14_1.on_show_modal = L15_1
return L14_1
