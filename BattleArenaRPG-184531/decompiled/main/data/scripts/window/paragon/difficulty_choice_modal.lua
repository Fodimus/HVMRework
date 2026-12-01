local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.modifiers"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "difficulty_panel"

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/paragon/choose_difficulty.layout"
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_difficulty_panels
  L1_2(L2_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A3_2 then
    L5_2 = A0_2.button_item
    if not L5_2 then
      L5_2 = L7_1
      L6_2 = MyGUI
      L6_2 = L6_2.LayoutManager
      L6_2 = L6_2.getInstancePtr
      L6_2 = L6_2()
      L7_2 = L6_2
      L6_2 = L6_2.loadLayout
      L8_2 = "ui/common/baloon_title_with_button.layout"
      L9_2 = ""
      L10_2 = A0_2.root
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = L6_2[1]
      L5_2 = L5_2(L6_2)
      A0_2.button_item = L5_2
    end
    if A4_2 then
      L5_2 = A0_2.button_item
      L5_2 = L5_2.widget
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "descr_bot"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.caption = A4_2
    end
    L5_2 = A0_2.button_item
    L5_2 = L5_2.widget
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "button"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["alert.mechanics_unlock.show"]
    L5_2.caption = L6_2
    L7_2 = L5_2
    L6_2 = L5_2.eventMouseButtonClick
    
    function L8_2()
      local L0_3, L1_3
      L0_3 = A0_2.button_item
      L1_3 = L0_3
      L0_3 = L0_3.hide
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_offers_shop_MouseButtonClick
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    
    L6_2(L7_2, L8_2)
    L6_2 = A0_2.button_item
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = A1_2
    L9_2 = A2_2
    L6_2(L7_2, L8_2, L9_2)
  else
    L5_2 = A0_2.item_popup
    if not L5_2 then
      L5_2 = L7_1
      L6_2 = MyGUI
      L6_2 = L6_2.LayoutManager
      L6_2 = L6_2.getInstancePtr
      L6_2 = L6_2()
      L7_2 = L6_2
      L6_2 = L6_2.loadLayout
      L8_2 = "ui/common/baloon_title.layout"
      L9_2 = ""
      L10_2 = A0_2.root
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = L6_2[1]
      L5_2 = L5_2(L6_2)
      A0_2.item_popup = L5_2
    end
    L5_2 = A0_2.item_popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L9_1.show_popup = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.offers_shop.offers_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = "cards_pack"
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
end

L9_1.on_offers_shop_MouseButtonClick = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.paragon
  L5_2 = L3_2
  L4_2 = L3_2.get_reward_by_type
  L6_2 = L2_1.paragon_opponent_type
  L6_2 = L6_2.common
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_reward_by_type
  L7_2 = L2_1.paragon_opponent_type
  L7_2 = L7_2.rare
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2[1]
  L6_2 = L6_2.amount
  L7_2 = L5_2[1]
  L7_2 = L7_2.amount
  L8_2 = L5_2[2]
  L8_2 = L8_2.amount
  L9_2 = L4_1.paragon_road
  L9_2 = L9_2.by_n
  L9_2 = L9_2[A2_2]
  L9_2 = L9_2.amount
  L10_2 = L4_1.paragon_settings
  L10_2 = L10_2.map_reward_amount
  L11_2 = L3_1.instance
  L12_2 = L6_1.has_modifier
  L13_2 = L11_2
  L14_2 = "paragon_mana_drop"
  L15_2 = L11_2.exec_time
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  if L12_2 then
    L13_2 = L6_1.apply
    L14_2 = L11_2
    L15_2 = "paragon_mana_drop"
    L16_2 = L6_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L6_2 = L13_2
    L13_2 = L6_1.apply
    L14_2 = L11_2
    L15_2 = "paragon_mana_drop"
    L16_2 = L7_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L7_2 = L13_2
    L13_2 = L6_1.apply
    L14_2 = L11_2
    L15_2 = "paragon_mana_drop"
    L16_2 = L8_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L8_2 = L13_2
    L13_2 = L6_1.apply
    L14_2 = L11_2
    L15_2 = "paragon_mana_drop"
    L16_2 = L9_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L9_2 = L13_2
    L13_2 = L6_1.apply
    L14_2 = L11_2
    L15_2 = "paragon_mana_drop"
    L16_2 = L10_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L10_2 = L13_2
  end
  L13_2 = {}
  L14_2 = table
  L14_2 = L14_2.insert
  L15_2 = L13_2
  L16_2 = {}
  L17_2 = L2_1.reward_type
  L17_2 = L17_2.paragon_mana
  L16_2.type = L17_2
  L17_2 = L7_2 * 3
  L16_2.amount = L17_2
  L14_2(L15_2, L16_2)
  L14_2 = table
  L14_2 = L14_2.insert
  L15_2 = L13_2
  L16_2 = {}
  L17_2 = L2_1.reward_type
  L17_2 = L17_2.paragon_mana2
  L16_2.type = L17_2
  L17_2 = L8_2 * 3
  L16_2.amount = L17_2
  L14_2(L15_2, L16_2)
  L14_2 = {}
  L15_2 = {}
  L16_2 = L2_1.reward_type
  L16_2 = L16_2.paragon_mana
  L15_2.type = L16_2
  L16_2 = L6_2 * 5
  L16_2 = L10_2 + L16_2
  L15_2.amount = L16_2
  L14_2[1] = L15_2
  L15_2 = {}
  L16_2 = {}
  L17_2 = L2_1.reward_type
  L17_2 = L17_2.paragon_mana2
  L16_2.type = L17_2
  L16_2.amount = L9_2
  L15_2[1] = L16_2
  L17_2 = A1_2
  L16_2 = A1_2.findWidget
  L18_2 = "rewards_container"
  L16_2 = L16_2(L17_2, L18_2)
  L18_2 = L16_2
  L17_2 = L16_2.destroyAllChilds
  L17_2(L18_2)
  L17_2 = L5_1.fill_mixed
  L18_2 = L16_2
  L19_2 = L13_2
  L20_2 = {}
  L20_2.x = 0
  L20_2.y = 0
  L20_2.scale = 1.5
  L20_2.step = 51
  L20_2.dnt_destroy = true
  L17_2(L18_2, L19_2, L20_2)
  L17_2 = 0
  L18_2 = 1
  L19_2 = 1
  for L20_2 = L17_2, L18_2, L19_2 do
    L22_2 = L16_2
    L21_2 = L16_2.getChildAt
    L23_2 = L20_2
    L21_2 = L21_2(L22_2, L23_2)
    L22_2 = nil
    L23_2 = nil
    L24_2 = L20_2 + 1
    L24_2 = L13_2[L24_2]
    L24_2 = L24_2.type
    L25_2 = L2_1.reward_type
    L25_2 = L25_2.paragon_mana
    if L24_2 == L25_2 then
      L24_2 = TRSTR
      L22_2 = L24_2.paragon_mana
    else
      L24_2 = TRSTR
      L22_2 = L24_2.paragon_mana2
    end
    if not L12_2 then
      L25_2 = L21_2
      L24_2 = L21_2.createWidget
      L26_2 = "ImageWidget"
      L27_2 = "ng_common_image_skin"
      L28_2 = MyGUI
      L28_2 = L28_2.IntCoord
      L29_2 = 35
      L30_2 = 0
      L31_2 = 8
      L32_2 = 10
      L28_2 = L28_2(L29_2, L30_2, L31_2, L32_2)
      L29_2 = MyGUI
      L29_2 = L29_2.Align
      L30_2 = "Top"
      L31_2 = "Left"
      L29_2 = L29_2(L30_2, L31_2)
      L30_2 = "lock"
      L31_2 = tostring
      L32_2 = A2_2
      L31_2 = L31_2(L32_2)
      L32_2 = tostring
      L33_2 = L20_2
      L32_2 = L32_2(L33_2)
      L30_2 = L30_2 .. L31_2 .. L32_2
      L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
      L25_2 = application
      L25_2 = L25_2.resources
      L26_2 = L25_2
      L25_2 = L25_2.GetImage
      L27_2 = "images/scenes/paragon/map/lock.nxi"
      L25_2 = L25_2(L26_2, L27_2)
      L24_2.image = L25_2
      L25_2 = TRSTR
      L23_2 = L25_2["paragon.cannot_attack.opponent_type_rare"]
    else
      L25_2 = L21_2
      L24_2 = L21_2.findSkinWidget
      L26_2 = "x_value"
      L24_2 = L24_2(L25_2, L26_2)
      L25_2 = "#00ff00"
      L26_2 = "x"
      L27_2 = L20_2 + 1
      L27_2 = L13_2[L27_2]
      L27_2 = L27_2.amount
      L25_2 = L25_2 .. L26_2 .. L27_2
      L24_2.caption = L25_2
    end
    L25_2 = L21_2
    L24_2 = L21_2.eventMouseButtonPressed
    
    function L26_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = L21_2
      L3_3 = L22_2
      L4_3 = L12_2
      L4_3 = not L4_3
      L5_3 = L23_2
      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
    end
    
    L24_2(L25_2, L26_2)
  end
  L18_2 = A1_2
  L17_2 = A1_2.findWidget
  L19_2 = "big_reward_container"
  L17_2 = L17_2(L18_2, L19_2)
  L19_2 = A0_2
  L18_2 = A0_2.fill_single_rewards
  L20_2 = L17_2
  L21_2 = L14_2
  L22_2 = L12_2
  L18_2(L19_2, L20_2, L21_2, L22_2)
  L19_2 = A1_2
  L18_2 = A1_2.findWidget
  L20_2 = "road_reward_container"
  L18_2 = L18_2(L19_2, L20_2)
  L20_2 = A0_2
  L19_2 = A0_2.fill_single_rewards
  L21_2 = L18_2
  L22_2 = L15_2
  L23_2 = L12_2
  L19_2(L20_2, L21_2, L22_2, L23_2)
end

L9_1.create_rewards = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = L5_1.fill_mixed
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = {}
  L7_2.scale = 1.5
  L7_2.dnt_destroy = true
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.getChildAt
  L6_2 = 0
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = nil
  L6_2 = A2_2[1]
  L6_2 = L6_2.type
  L7_2 = L2_1.reward_type
  L7_2 = L7_2.paragon_mana
  if L6_2 == L7_2 then
    L6_2 = TRSTR
    L5_2 = L6_2.paragon_mana
  else
    L6_2 = TRSTR
    L5_2 = L6_2.paragon_mana2
  end
  L7_2 = L4_2
  L6_2 = L4_2.eventMouseButtonPressed
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_popup
    L2_3 = L4_2
    L3_3 = L5_2
    L4_3 = false
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  
  L6_2(L7_2, L8_2)
  if A3_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findSkinWidget
    L8_2 = "x_value"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = "#00ff00"
    L8_2 = "x"
    L9_2 = A2_2[1]
    L9_2 = L9_2.amount
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2.caption = L7_2
  end
end

L9_1.fill_single_rewards = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = 1
  L2_2 = 3
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "difficulty_panel_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = MyGUI
      L6_2 = L6_2.LayoutManager
      L6_2 = L6_2.getInstancePtr
      L6_2 = L6_2()
      L7_2 = L6_2
      L6_2 = L6_2.loadLayout
      L8_2 = "ui/paragon/difficulty_cell.layout"
      L9_2 = ""
      L10_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = L6_2[1]
      L8_2 = A0_2
      L7_2 = A0_2.create_rewards
      L9_2 = L6_2
      L10_2 = L4_2
      L7_2(L8_2, L9_2, L10_2)
      L8_2 = L6_2
      L7_2 = L6_2.findWidget
      L9_2 = "pick_btn"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = TRSTR
      L8_2 = L8_2["spaceport.choose"]
      L7_2.caption = L8_2
      L8_2 = L8_1.setup_button_click
      L9_2 = L7_2
      
      function L10_2()
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_pick_diff_btn_click
        L2_3 = L4_2
        L0_3(L1_3, L2_3)
      end
      
      L8_2(L9_2, L10_2)
      L7_2.stateSelected = true
      L9_2 = L6_2
      L8_2 = L6_2.findWidget
      L10_2 = "diff_name"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = TRSTR
      L10_2 = "battle.hardness."
      L11_2 = L4_2
      L10_2 = L10_2 .. L11_2
      L9_2 = L9_2[L10_2]
      L8_2.caption = L9_2
    end
  end
end

L9_1.create_difficulty_panels = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.diff = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L9_1.on_pick_diff_btn_click = L10_1
return L9_1
