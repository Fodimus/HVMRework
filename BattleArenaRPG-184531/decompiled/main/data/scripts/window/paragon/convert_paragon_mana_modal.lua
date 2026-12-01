local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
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
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "paragon.update_wnd.hero"

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/paragon/convert_mana_wnd.layout"
  L2_2 = A0_2
  L1_2 = A0_2.update_item_amount
  L1_2(L2_2)
  A0_2.sell_count = 1
end

L11_1._init = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.item_amount
  if L1_2 == 0 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.resource_cell
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L4_1.reward_type
  L4_2 = L4_2._tostring
  L5_2 = L4_1.reward_type
  L5_2 = L5_2.paragon_mana2
  L4_2 = L4_2[L5_2]
  L3_2.resource_name = L4_2
  L3_2.amount = 1
  L1_2(L2_2, L3_2)
  L1_2 = L6_1.resource_cell
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_container2"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L4_1.reward_type
  L4_2 = L4_2._tostring
  L5_2 = L4_1.reward_type
  L5_2 = L5_2.paragon_mana
  L4_2 = L4_2[L5_2]
  L3_2.resource_name = L4_2
  L4_2 = L5_1.paragon_settings
  L4_2 = L4_2.mana_convert_ratio
  L3_2.amount = L4_2
  L1_2(L2_2, L3_2)
end

L11_1.fill_item = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2.paragon_mana
  L1_2.caption = L2_2
end

L11_1.fill_captions = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.paragon_settings
  L1_2 = L1_2.mana_convert_ratio
  A0_2.one_price = L1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "available"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = "x"
  L4_2 = A0_2.item_amount
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
  L2_2 = L9_1.get_reward_icon
  L3_2 = L4_1.reward_type
  L3_2 = L3_2.paragon_mana
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "sell"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = images
  L4_2 = L4_2.icons
  L4_2 = L4_2.currency
  L4_2 = L4_2[L2_2]
  L3_2.image = L4_2
end

L11_1.fill_price = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.update_sell_bnt
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = A0_2.item_amount
  if L2_2 < 100 then
    L1_2 = " / "
  else
    L1_2 = "/"
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "count"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.sell_count
  L4_2 = L1_2
  L5_2 = A0_2.item_amount
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.caption = L3_2
end

L11_1.update_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "sell"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "icon"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "sell_lb"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["mana_convert_wnd.convert_to"]
  L5_2 = " "
  L6_2 = L7_1.int_to_string
  L7_2 = A0_2.one_price
  L8_2 = A0_2.sell_count
  L7_2 = L7_2 * L8_2
  L6_2 = L6_2(L7_2)
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
  L4_2 = L1_2.size
  L4_2 = L4_2.width
  L5_2 = L3_2.textSize
  L5_2 = L5_2.width
  L6_2 = L2_2.size
  L6_2 = L6_2.width
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L4_2 - L5_2
  L8_2 = L8_2 - L6_2
  L8_2 = L8_2 - 2
  L8_2 = L8_2 / 2
  L7_2 = L7_2(L8_2)
  if L7_2 < 0 then
    L7_2 = 0
  end
  L8_2 = L7_2
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L8_2
  L11_2 = L3_2.position
  L11_2 = L11_2.top
  L9_2 = L9_2(L10_2, L11_2)
  L3_2.position = L9_2
  L9_2 = L8_2 + L5_2
  L8_2 = L9_2 + 2
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L8_2
  L11_2 = L2_2.position
  L11_2 = L11_2.top
  L9_2 = L9_2(L10_2, L11_2)
  L2_2.position = L9_2
end

L11_1.update_sell_bnt = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L8_1.convert_paragon_mana
  L3_2 = {}
  L4_2 = A0_2.sell_count
  L3_2.amount = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._prev_modal
  if L5_2 then
    L6_2 = L5_2.name
    if L6_2 == "paragon.update_wnd.hero" then
      L6_2 = L3_2.get_locker
      if L6_2 then
        L7_2 = L3_2
        L6_2 = L3_2.get_locker
        L8_2 = "paragon_mana"
        L6_2 = L6_2(L7_2, L8_2)
      end
      L7_2 = L6_2 or L7_2
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.get_diff
        L7_2 = L7_2(L8_2)
      end
      if L7_2 then
        L8_2 = L4_2.absolutePosition
        L8_2 = L8_2.left
        L9_2 = L4_2.absolutePosition
        L9_2 = L9_2.top
        L10_2 = L10_1.create_fireworks
        L11_2 = {}
        L12_2 = {}
        L13_2 = L8_2
        L14_2 = L9_2
        L12_2[1] = L13_2
        L12_2[2] = L14_2
        L11_2.start_pos = L12_2
        L12_2 = images
        L12_2 = L12_2.icons
        L12_2 = L12_2.currency
        L12_2 = L12_2.paragon_mana
        L11_2.icon = L12_2
        L11_2.modal = L5_2
        L12_2 = L5_2.paragon_mana_label
        L11_2.to_label = L12_2
        L11_2.locker = L6_2
        L11_2.count = L7_2
        L11_2.skip_sound = true
        
        function L12_2()
          local L0_3, L1_3
        end
        
        L11_2.on_end = L12_2
        L11_2.popup_colour = "#ffffff"
        L10_2(L11_2)
      end
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.close
  L8_2 = {}
  L8_2.sound = "purchase_item"
  L6_2(L7_2, L8_2)
end

L11_1.on_sell_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2.resources
  L2_2 = L2_2.paragon_mana2
  A0_2.item_amount = L2_2
end

L11_1.update_item_amount = L12_1
return L11_1
