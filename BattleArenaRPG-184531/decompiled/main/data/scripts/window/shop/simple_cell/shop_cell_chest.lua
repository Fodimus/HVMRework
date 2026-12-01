local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.shop.simple_cell.shop_cell_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L3_1._layout = "icon_chest"

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.fill_layout
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.layout
  L3_2 = A0_2
  L2_2 = A0_2.check_item_locked
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._def
  L3_2 = L3_2.chest_type
  L4_2 = L3_2.drop_line
  if L4_2 == "legend" then
    L4_2 = L2_1.get_legend_hero_color
    L4_2 = L4_2()
    if L4_2 then
      goto lbl_18
    end
  end
  L4_2 = "#ffffff"
  ::lbl_18::
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.setProperty
  L8_2 = "TextColour"
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = TRSTR
  L7_2 = "chest."
  L8_2 = L3_2.drop_line
  L9_2 = ".name"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
  L5_2.caption = L6_2
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "button"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.enabled = L2_2
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "icon_chest_"
  L8_2 = L3_2.drop_line
  L7_2 = L7_2 .. L8_2
  L8_2 = images
  L8_2 = L8_2.icons
  L8_2 = L8_2[L7_2]
  L6_2.image = L8_2
  L6_2.inheritsPick = true
  if not L2_2 then
    L6_2.colour = "#969696"
    L6_2.enabled = false
  else
    L6_2.colour = "#ffffff"
    L6_2.enabled = true
  end
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "price"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = L2_2
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "problem_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = not L2_2
  L8_2.visible = L9_2
  if L2_2 then
    L9_2 = A0_2
    L8_2 = A0_2.fill_price
    L10_2 = L1_2
    L8_2(L9_2, L10_2)
  else
    L9_2 = A0_2
    L8_2 = A0_2.set_problem_lb
    L8_2(L9_2)
  end
end

L3_1.fill_layout = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.parent
  L4_2 = L3_2
  L3_2 = L3_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = A2_2.chest
    if L0_3 then
      L0_3 = A2_2.chest
      L1_3 = {}
      L2_3 = L2_1.combine_rewards
      L3_3 = {}
      L4_3 = A2_2.rewards
      L3_3[1] = L4_3
      L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L2_3(L3_3)
      L1_3[1] = L2_3
      L1_3[2] = L3_3
      L1_3[3] = L4_3
      L1_3[4] = L5_3
      L1_3[5] = L6_3
      L1_3[6] = L7_3
      L1_3[7] = L8_3
      L1_3[8] = L9_3
      L1_3[9] = L10_3
      L2_3 = A2_2.chest
      L2_3 = L2_3.count
      if not L2_3 then
        L2_3 = 1
      end
      L3_3 = A0_2.layout
      L5_3 = L3_3
      L4_3 = L3_3.findWidget
      L6_3 = "item_container"
      L4_3 = L4_3(L5_3, L6_3)
      if not L4_3 then
        L4_3 = A0_2.layout
      end
      L5_3 = {}
      L6_3 = L4_3.absolutePosition
      L6_3 = L6_3.left
      L7_3 = L4_3.width
      L7_3 = L7_3 / 2
      L6_3 = L6_3 + L7_3
      L7_3 = L4_3.absolutePosition
      L7_3 = L7_3.top
      L8_3 = L4_3.height
      L8_3 = L8_3 / 2
      L7_3 = L7_3 + L8_3
      L5_3[1] = L6_3
      L5_3[2] = L7_3
      L6_3 = require
      L7_3 = "window.campaign.chest_opening_modal"
      L6_3 = L6_3(L7_3)
      L7_3 = L6_3
      L8_3 = {}
      L9_3 = L0_3.type
      L8_3.type = L9_3
      L9_3 = L0_3.level
      L8_3.league = L9_3
      L8_3.chest_pos = L5_3
      L8_3.scale = 0.3
      L9_3 = 1 < L2_3 and L9_3
      L8_3.multiple_chests = L9_3
      L9_3 = L1_3
      L10_3 = A1_2
      L7_3 = L7_3(L8_3, L9_3, L10_3)
      L9_3 = L7_3
      L8_3 = L7_3.show
      L8_3(L9_3)
      L9_3 = L7_3
      L8_3 = L7_3.wait_close
      L8_3(L9_3)
    end
    L0_3 = A1_2
    L1_3 = L0_3
    L0_3 = L0_3.free
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
end

L3_1.drop_reward = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._item
  if not L1_2 then
    L1_2 = false
    L2_2 = nil
    return L1_2, L2_2
  end
  L1_2 = require
  L2_2 = "window.shop.simple_cell.shop_chest_info_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._def
  L2_2 = L2_2.chest_type
  L3_2 = false
  L4_2 = L1_2
  L5_2 = L2_2
  L6_2 = A0_2._item
  L7_2 = A0_2.parent
  L8_2 = L7_2
  L7_2 = L7_2.get_shop_model
  L7_2, L8_2 = L7_2(L8_2)
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  return L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
end

L3_1.create_purchase_window = L4_1
return L3_1
