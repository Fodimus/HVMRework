local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.modal_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.season_battle.additional_features_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.rewards_list_item"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.season_battle.reward_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.unit_utils"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L4_1
L10_1 = L10_1(L11_1)
L10_1.name = "rewards_list_modal"
L11_1 = {}
L12_1 = "unic_hero"
L13_1 = "legend_hero"
L14_1 = "pet"
L15_1 = "special"
L16_1 = "perks"
L17_1 = "resources"
L18_1 = "items"
L11_1[1] = L12_1
L11_1[2] = L13_1
L11_1[3] = L14_1
L11_1[4] = L15_1
L11_1[5] = L16_1
L11_1[6] = L17_1
L11_1[7] = L18_1
L12_1 = {}

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/season_battle/rewards_list_modal.layout"
end

L10_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = A0_2.root
  L1_2 = L1_2(L2_2)
  A0_2.reward_popup = L1_2
  L1_2 = L6_1
  L2_2 = A0_2.root
  L1_2 = L1_2(L2_2)
  A0_2.fake_reward_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L10_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_season_def
  L1_2 = L1_2(L2_2)
  L2_2 = L12_1.collect
  L3_2 = L1_2.rewards
  L3_2 = L3_2.by_id_sorted
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  A0_2.items = L3_2
  L3_2 = ipairs
  L4_2 = L11_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.items
    L9_2 = {}
    L8_2[L7_2] = L9_2
    L8_2 = L2_2[L7_2]
    if L8_2 then
      L8_2 = ipairs
      L9_2 = L2_2[L7_2]
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A0_2.items
        L14_2 = L14_2[L7_2]
        L15_2 = L7_1
        L16_2 = A0_2
        L17_2 = L12_2
        L15_2, L16_2, L17_2 = L15_2(L16_2, L17_2)
        L13_2(L14_2, L15_2, L16_2, L17_2)
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_fake_data
  L3_2(L4_2)
end

L10_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_battle_pass_donate_def
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = L1_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.additional_features
    if not L8_2 then
      L8_2 = {}
    end
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = {}
      L12_2.name = L11_2
      L13_2 = L6_2.level
      L12_2.level_name = L13_2
      L12_2.is_fake = true
      L13_2 = L7_1
      L14_2 = A0_2
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = A0_2.items
      L15_2 = L15_2.special
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
end

L10_1.fill_fake_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.area = L1_2
  L1_2 = L0_1.class
  L2_2 = L5_1.scroll_list_with_popup_delegate
  L1_2 = L1_2(L2_2)
  L1_2.window = A0_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = L1_2.baseclass
    L3_3 = L3_3._init
    L4_3 = A0_3
    L5_3 = A2_3
    L3_3(L4_3, L5_3)
    A0_3.key = A1_3
  end
  
  L1_2._init = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.window
    L1_3 = L1_3.items
    L2_3 = A0_3.key
    L1_3 = L1_3[L2_3]
    L1_3 = #L1_3
    return L1_3
  end
  
  L1_2.getItemsCount = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.items
    L3_3 = A0_3.key
    L2_3 = L2_3[L3_3]
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L1_2.getItemData = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = L1_2.baseclass
    L3_3 = L3_3.onItemClick
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = A2_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = A0_3.window
    L3_3 = L3_3.items
    L4_3 = A0_3.key
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L3_3 = A0_3.window
      L3_3 = L3_3.items
      L4_3 = A0_3.key
      L3_3 = L3_3[L4_3]
      L4_3 = A2_3 + 1
      L3_3 = L3_3[L4_3]
    end
    if L3_3 then
      L4_3 = L3_3.info
      if L4_3 then
        L4_3 = L3_3.info
        L4_3 = L4_3.is_fake
        if L4_3 then
          L4_3 = A0_3.window
          L4_3 = L4_3.fake_reward_popup
          L5_3 = L4_3
          L4_3 = L4_3.show
          L6_3 = L3_3.widget
          L7_3 = L6_3
          L6_3 = L6_3.findWidget
          L8_3 = "reward_container"
          L6_3 = L6_3(L7_3, L8_3)
          L7_3 = L3_3.info
          L4_3(L5_3, L6_3, L7_3)
      end
    end
    elseif L3_3 then
      L4_3 = L3_3.info
      if L4_3 then
        L4_3 = A0_3.window
        L4_3 = L4_3.reward_popup
        L5_3 = L4_3
        L4_3 = L4_3.show
        L6_3 = L3_3.widget
        L7_3 = L6_3
        L6_3 = L6_3.findWidget
        L8_3 = "reward_container"
        L6_3 = L6_3(L7_3, L8_3)
        L7_3 = L3_3.info
        L4_3(L5_3, L6_3, L7_3)
      end
    end
  end
  
  L1_2.onItemClick = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A0_3.window
    L3_3 = L3_3.items
    L4_3 = A0_3.key
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L3_3 = A0_3.window
      L3_3 = L3_3.items
      L4_3 = A0_3.key
      L3_3 = L3_3[L4_3]
      L4_3 = A2_3 + 1
      L3_3 = L3_3[L4_3]
    end
    L5_3 = L3_3
    L4_3 = L3_3.createWidget
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A0_3.key
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
    if not L4_3 then
      L5_3 = nil
      return L5_3
    end
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "cell_area"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.onItemClick
      L2_4 = L3_3
      L3_4 = A2_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    return L4_3
  end
  
  L1_2.createWidget = L2_2
  
  function L2_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L5_3 = A2_3
    L4_3 = A2_3.updateWidget
    L6_3 = A1_3
    L4_3(L5_3, L6_3)
  end
  
  L1_2.updateWidget = L2_2
  L2_2 = {}
  A0_2.containers = L2_2
  L2_2 = ipairs
  L3_2 = L11_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L10_2 = "_container"
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "list"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_1.setup_scroll_list_as_static_container
    L10_2 = L8_2
    L9_2(L10_2)
    L9_2 = L1_2
    L10_2 = L6_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.delegate = L9_2
    L8_2.inheritsPick = true
    L9_2 = A0_2.containers
    L9_2[L6_2] = L7_2
  end
  L2_2 = A0_2.scrollPos
  if L2_2 then
    L2_2 = A0_2.area
    L3_2 = A0_2.scrollPos
    L2_2.scrollPos = L3_2
  else
    L2_2 = A0_2.area
    L3_2 = MyGUI
    L3_2 = L3_2.IntPoint
    L4_2 = 0
    L5_2 = 0
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.scrollPos = L3_2
  end
  L2_2 = A0_2.area
  L3_2 = L2_2
  L2_2 = L2_2.scrollComplete
  
  function L4_2(A0_3, A1_3)
    A0_2.scrollPos = A1_3
  end
  
  L2_2(L3_2, L4_2)
end

L10_1.setup_ui = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = 2
  L2_2 = 0
  L3_2 = 86
  L4_2 = ipairs
  L5_2 = L11_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.containers
    L9_2 = L9_2[L8_2]
    L10_2 = A0_2.items
    L10_2 = L10_2[L8_2]
    L10_2 = #L10_2
    if 0 < L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.findWidget
      L12_2 = "list"
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.visible = true
      L11_2 = math
      L11_2 = L11_2.floor
      L12_2 = A0_2.items
      L12_2 = L12_2[L8_2]
      L12_2 = #L12_2
      L12_2 = L12_2 + 4
      L12_2 = L12_2 / 5
      L11_2 = L11_2(L12_2)
      L11_2 = L11_2 * L3_2
      L11_2 = L11_2 + 8
      L12_2 = MyGUI
      L12_2 = L12_2.IntPoint
      L13_2 = L9_2.left
      L14_2 = L1_2
      L12_2 = L12_2(L13_2, L14_2)
      L9_2.position = L12_2
      L12_2 = MyGUI
      L12_2 = L12_2.IntSize
      L13_2 = A0_2.area
      L13_2 = L13_2.width
      L13_2 = L13_2 - 18
      L14_2 = L11_2 + 12
      L12_2 = L12_2(L13_2, L14_2)
      L9_2.size = L12_2
      L12_2 = MyGUI
      L12_2 = L12_2.IntPoint
      L13_2 = 4
      L14_2 = 16
      L12_2 = L12_2(L13_2, L14_2)
      L10_2.position = L12_2
      L12_2 = MyGUI
      L12_2 = L12_2.IntSize
      L13_2 = L9_2.width
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      L10_2.size = L12_2
      L12_2 = L10_2.size
      L10_2.canvasSize = L12_2
      L12_2 = L1_2 + L11_2
      L12_2 = L12_2 + 16
      L1_2 = L12_2 + L2_2
      L13_2 = L10_2
      L12_2 = L10_2.redrawAllItems
      L12_2(L13_2)
    else
      L9_2.visible = false
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "buy_btn"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "area"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "scrollBg"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.season_battle
  L8_2 = L7_2
  L7_2 = L7_2.get_next_pass_level
  L7_2 = L7_2(L8_2)
  L8_2 = L3_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.season_rewards
  L9_2 = L8_2
  L8_2 = L8_2.can_buy_pass
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  if not L7_2 or not L8_2 then
    L9_2 = 6
    L10_2 = A0_2.root
    L10_2 = L10_2.size
    L10_2 = L10_2.height
    L11_2 = L5_2.position
    L11_2 = L11_2.top
    L10_2 = L10_2 - L11_2
    L11_2 = L9_2 * 2
    L10_2 = L10_2 - L11_2
    L11_2 = {}
    L12_2 = L5_2.size
    L12_2 = L12_2.width
    L13_2 = L10_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L5_2.size = L11_2
    L11_2 = A0_2.root
    L11_2 = L11_2.size
    L11_2 = L11_2.height
    L12_2 = L6_2.position
    L12_2 = L12_2.top
    L11_2 = L11_2 - L12_2
    L11_2 = L11_2 - L9_2
    L12_2 = {}
    L13_2 = L6_2.size
    L13_2 = L13_2.width
    L14_2 = L11_2
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L6_2.size = L12_2
    L4_2.visible = false
  end
  if L8_2 then
    L4_2.visible = true
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "buy_btn_lbl"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = TRSTR
    L10_2 = L10_2["season_battle.open"]
    L9_2.caption = L10_2
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "buy_btn_icon"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = images
    L10_2 = L10_2.icons
    L10_2 = L10_2.season_battle
    L11_2 = L7_2
    L12_2 = "_pass"
    L11_2 = L11_2 .. L12_2
    L10_2 = L10_2[L11_2]
    L9_2.image = L10_2
    L9_2 = 6
    L10_2 = A0_2.root
    L10_2 = L10_2.size
    L10_2 = L10_2.height
    L11_2 = A0_2.root
    L11_2 = L11_2.size
    L11_2 = L11_2.height
    L12_2 = L4_2.position
    L12_2 = L12_2.top
    L11_2 = L11_2 - L12_2
    L12_2 = L9_2 * 2
    L11_2 = L11_2 + L12_2
    L10_2 = L10_2 - L11_2
    L11_2 = L5_2.position
    L11_2 = L11_2.top
    L10_2 = L10_2 - L11_2
    L11_2 = {}
    L12_2 = L5_2.size
    L12_2 = L12_2.width
    L13_2 = L10_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L5_2.size = L11_2
    L11_2 = A0_2.root
    L11_2 = L11_2.size
    L11_2 = L11_2.height
    L12_2 = A0_2.root
    L12_2 = L12_2.size
    L12_2 = L12_2.height
    L13_2 = L4_2.position
    L13_2 = L13_2.top
    L12_2 = L12_2 - L13_2
    L12_2 = L12_2 + L9_2
    L11_2 = L11_2 - L12_2
    L12_2 = L6_2.position
    L12_2 = L12_2.top
    L11_2 = L11_2 - L12_2
    L12_2 = {}
    L13_2 = L6_2.size
    L13_2 = L13_2.width
    L14_2 = L11_2
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L6_2.size = L12_2
  end
  L9_2 = A0_2.area
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = A0_2.area
  L11_2 = L11_2.canvasSize
  L11_2 = L11_2.width
  L12_2 = math
  L12_2 = L12_2.max
  L13_2 = 20
  L14_2 = L1_2 - L2_2
  L14_2 = L14_2 + 2
  L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L9_2.canvasSize = L10_2
end

L10_1.update_content = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_buy_btn_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L12_1.classify
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L1_2[L7_2]
      if not L8_2 then
        L8_2 = {}
        L1_2[L7_2] = L8_2
      end
      L8_2 = "merge_"
      L9_2 = L2_1.extra_reward_type
      L9_2 = L9_2._tostring
      L10_2 = L6_2.reward_type
      L9_2 = L9_2[L10_2]
      L8_2 = L8_2 .. L9_2
      L9_2 = L12_1[L8_2]
      if L9_2 then
        L9_2 = L12_1[L8_2]
        L10_2 = L1_2[L7_2]
        L11_2 = L6_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = "merge_"
        L10_2 = L7_2
        L9_2 = L9_2 .. L10_2
        L9_2 = L12_1[L9_2]
        if L9_2 then
          L9_2 = "merge_"
          L10_2 = L7_2
          L9_2 = L9_2 .. L10_2
          L9_2 = L12_1[L9_2]
          L10_2 = L1_2[L7_2]
          L11_2 = L6_2
          L9_2(L10_2, L11_2)
        else
          L9_2 = L12_1.merge
          L10_2 = L1_2[L7_2]
          L11_2 = L6_2
          L12_2 = {}
          L13_2 = L12_1.calc_priority
          L14_2 = L6_2
          L13_2 = L13_2(L14_2)
          L12_2.priority = L13_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
  end
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.sort
    L8_2 = L6_2
    
    function L9_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.priority
      if L2_3 then
        L2_3 = A0_3.priority
        L3_3 = A1_3.priority
        L2_3 = L2_3 < L3_3
        return L2_3
      end
      L2_3 = A0_3.reward_id
      L3_3 = A1_3.reward_id
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L7_2(L8_2, L9_2)
  end
  return L1_2
end

L12_1.collect = L13_1
L13_1 = nil

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L13_1
  if not L1_2 then
    L1_2 = {}
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.item
    L1_2[L2_2] = "items"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.avatar
    L1_2[L2_2] = "special"
    L2_2 = L2_1.extra_reward_type
    L2_2 = L2_2.perk
    L1_2[L2_2] = "perks"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.energy
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.relic_coins
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.elixir
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.extra_reward_type
    L2_2 = L2_2.pair_chest
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.relic
    L1_2[L2_2] = "special"
    L2_2 = L2_1.extra_reward_type
    L2_2 = L2_2.battle_pass_unlock
    L1_2[L2_2] = "perks"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.sign_chaos
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.sign_order
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.sign_nature
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.sign_darkness
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.sign_soul
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.skin
    L1_2[L2_2] = "special"
    L2_2 = L2_1.extra_reward_type
    L2_2 = L2_2.skin_chest
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.extra_reward_type
    L2_2 = L2_2.pet_coins
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.extra_reward_type
    L2_2 = L2_2.pet_fragments
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.extra_reward_type
    L2_2 = L2_2.rune_rnd
    L1_2[L2_2] = "resources"
    L2_2 = L2_1.extra_reward_type
    L2_2 = L2_2.relic_socket_coins
    L1_2[L2_2] = "special"
    L13_1 = L1_2
  end
  L1_2 = A0_2.reward_type
  L2_2 = L2_1.reward_type
  L2_2 = L2_2.item
  if L1_2 == L2_2 then
    L1_2 = L1_1.items
    L1_2 = L1_2.by_id
    L2_2 = A0_2.reward_id
    L1_2 = L1_2[L2_2]
    L2_2 = L1_2.category
    L3_2 = L2_1.item_category_types
    L3_2 = L3_2.soul_stone
    if L2_2 == L3_2 then
      L2_2 = L1_1
      L3_2 = L2_2
      L2_2 = L2_2.get_hero_with_stone
      L4_2 = A0_2.reward_id
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = L9_1.is_legend
      L4_2 = L2_2.id
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = "legend_hero"
        return L3_2
      else
        L3_2 = L9_1.is_unic
        L4_2 = L2_2.id
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L3_2 = "unic_hero"
          return L3_2
        end
      end
    else
      L2_2 = L1_2.category
      L3_2 = L2_1.item_category_types
      L3_2 = L3_2.pet_soul_stone
      if L2_2 == L3_2 then
        L2_2 = "pet"
        return L2_2
      end
    end
  end
  L1_2 = A0_2.reward_type
  L2_2 = L2_1.extra_reward_type
  L2_2 = L2_2.rune_rnd
  if L1_2 == L2_2 then
    L1_2 = tonumber
    L2_2 = A0_2.reward_tag
    L1_2 = L1_2(L2_2)
    if 5 <= L1_2 then
      L2_2 = "special"
      return L2_2
    end
  end
  L1_2 = A0_2.reward_type
  L1_2 = L13_1[L1_2]
  return L1_2
end

L12_1.classify = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L4_2 = A1_2.reward_id
  L3_2.reward_id = L4_2
  L4_2 = A1_2.reward_type
  L3_2.reward_type = L4_2
  L4_2 = A1_2.reward_tag
  L3_2.reward_tag = L4_2
  L4_2 = A1_2.level_name
  L3_2.level_name = L4_2
  if A2_2 then
    L4_2 = pairs
    L5_2 = A2_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L3_2[L7_2] = L8_2
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L12_1.merge = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.reward_id
    L8_2 = L6_2.reward_id
    if L7_2 == L8_2 then
      L7_2 = A1_2.level_name
      L8_2 = L6_2.level_name
      if L7_2 == L8_2 then
        L7_2 = L6_2.amount
        L8_2 = A1_2.reward_amount
        L7_2 = L7_2 + L8_2
        L6_2.amount = L7_2
        return
      end
    end
  end
  L2_2 = L12_1.merge
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = A1_2.reward_amount
  L5_2.amount = L6_2
  L6_2 = L12_1.calc_priority
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2.priority = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.merge_items = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.reward_type
    L8_2 = L6_2.reward_type
    if L7_2 == L8_2 then
      L7_2 = A1_2.level_name
      L8_2 = L6_2.level_name
      if L7_2 == L8_2 then
        L7_2 = A1_2.reward_tag
        if L7_2 then
          L7_2 = A1_2.reward_tag
          if L7_2 ~= "" then
            L7_2 = A1_2.reward_tag
            L8_2 = L6_2.reward_tag
            if L7_2 ~= L8_2 then
              goto lbl_28
            end
          end
        end
        L7_2 = L6_2.amount
        L8_2 = A1_2.reward_amount
        L7_2 = L7_2 + L8_2
        L6_2.amount = L7_2
        return
      end
    end
    ::lbl_28::
  end
  L2_2 = L12_1.merge
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = A1_2.reward_amount
  L5_2.amount = L6_2
  L6_2 = L12_1.calc_priority
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2.priority = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.merge_resources = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.merge_resources
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L12_1.merge_relic_socket_coins = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.reward_type
    L8_2 = L6_2.reward_type
    if L7_2 == L8_2 then
      L7_2 = A1_2.level_name
      L8_2 = L6_2.level_name
      if L7_2 == L8_2 then
        L7_2 = L3_1.instance
        L7_2 = L7_2.model
        L7_2 = L7_2.pair_chests
        L8_2 = A1_2.reward_id
        L7_2 = L7_2[L8_2]
        L8_2 = L7_2
        L7_2 = L7_2.get_quantums_configuration
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        L10_2 = L6_2.amount
        L11_2 = L7_2 * L8_2
        L10_2 = L10_2 + L11_2
        L6_2.amount = L10_2
        return
      end
    end
  end
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.pair_chests
  L3_2 = A1_2.reward_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2
  L2_2 = L2_2.get_quantums_configuration
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  L5_2 = L12_1.merge
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = {}
  L9_2 = L2_2 * L3_2
  L8_2.amount = L9_2
  L9_2 = L12_1.calc_priority
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L8_2.priority = L9_2
  L5_2(L6_2, L7_2, L8_2)
end

L12_1.merge_pair_chest = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.reward_id
    L8_2 = L6_2.reward_id
    if L7_2 == L8_2 then
      L7_2 = A1_2.level_name
      L8_2 = L6_2.level_name
      if L7_2 == L8_2 then
        L7_2 = L6_2.level
        L7_2 = L7_2 + 1
        L6_2.level = L7_2
        return
      end
    end
  end
  L2_2 = L12_1.merge
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L5_2.level = 1
  L6_2 = L12_1.calc_priority
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2.priority = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.merge_perks = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.reward_type
    L8_2 = L6_2.reward_type
    if L7_2 == L8_2 then
      L7_2 = A1_2.reward_tag
      L8_2 = L6_2.reward_tag
      if L7_2 == L8_2 then
        L7_2 = A1_2.level_name
        L8_2 = L6_2.level_name
        if L7_2 == L8_2 then
          L7_2 = L6_2.amount
          L8_2 = A1_2.reward_amount
          L7_2 = L7_2 + L8_2
          L6_2.amount = L7_2
          return
        end
      end
    end
  end
  L2_2 = L12_1.merge
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = A1_2.reward_amount
  L5_2.amount = L6_2
  L6_2 = L12_1.calc_priority
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2.priority = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.merge_skin_chest = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.reward_id
    L8_2 = L6_2.reward_id
    if L7_2 == L8_2 then
      L7_2 = A1_2.level_name
      L8_2 = L6_2.level_name
      if L7_2 == L8_2 then
        L7_2 = L6_2.amount
        L8_2 = A1_2.reward_amount
        L7_2 = L7_2 + L8_2
        L6_2.amount = L7_2
        return
      end
    end
  end
  L2_2 = L12_1.merge
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = A1_2.reward_amount
  L5_2.amount = L6_2
  L6_2 = L12_1.calc_priority
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2.priority = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.merge_legend_hero = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.reward_id
    L8_2 = L6_2.reward_id
    if L7_2 == L8_2 then
      L7_2 = A1_2.level_name
      L8_2 = L6_2.level_name
      if L7_2 == L8_2 then
        L7_2 = L6_2.amount
        L8_2 = A1_2.reward_amount
        L7_2 = L7_2 + L8_2
        L6_2.amount = L7_2
        return
      end
    end
  end
  L2_2 = L12_1.merge
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = A1_2.reward_amount
  L5_2.amount = L6_2
  L6_2 = L12_1.calc_priority
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2.priority = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.merge_unic_hero = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.reward_id
    L8_2 = L6_2.reward_id
    if L7_2 == L8_2 then
      L7_2 = A1_2.level_name
      L8_2 = L6_2.level_name
      if L7_2 == L8_2 then
        L7_2 = L6_2.amount
        L8_2 = A1_2.reward_amount
        L7_2 = L7_2 + L8_2
        L6_2.amount = L7_2
        return
      end
    end
  end
  L2_2 = L12_1.merge
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = A1_2.reward_amount
  L5_2.amount = L6_2
  L6_2 = L12_1.calc_priority
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2.priority = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.merge_pet = L14_1
L14_1 = {}
L15_1 = L2_1.extra_reward_type
L15_1 = L15_1.skin_chest
L14_1[L15_1] = 1
L15_1 = L2_1.extra_reward_type
L15_1 = L15_1.pair_chest
L14_1[L15_1] = 1.1
L15_1 = L2_1.reward_type
L15_1 = L15_1.pet_coins
L14_1[L15_1] = 1.2
L15_1 = L2_1.reward_type
L15_1 = L15_1.pet_fragments
L14_1[L15_1] = 1.3
L15_1 = L2_1.extra_reward_type
L15_1 = L15_1.rune_rnd
L14_1[L15_1] = 1.4
L15_1 = L2_1.reward_type
L15_1 = L15_1.energy
L14_1[L15_1] = 1.5
L15_1 = L2_1.reward_type
L15_1 = L15_1.relic_coins
L14_1[L15_1] = 1.6
L15_1 = L2_1.reward_type
L15_1 = L15_1.elixir
L14_1[L15_1] = 1.7
L15_1 = L2_1.reward_type
L15_1 = L15_1.sign_chaos
L14_1[L15_1] = 1.8
L15_1 = L2_1.reward_type
L15_1 = L15_1.sign_order
L14_1[L15_1] = 1.9
L15_1 = L2_1.reward_type
L15_1 = L15_1.sign_nature
L14_1[L15_1] = 2
L15_1 = L2_1.reward_type
L15_1 = L15_1.sign_darkness
L14_1[L15_1] = 2.1
L15_1 = L2_1.reward_type
L15_1 = L15_1.sign_soul
L14_1[L15_1] = 2.2
L15_1 = {}
L16_1 = L2_1.reward_type
L16_1 = L16_1.avatar
L15_1[L16_1] = 1
L16_1 = L2_1.reward_type
L16_1 = L16_1.relic
L15_1[L16_1] = 2
L16_1 = L2_1.reward_type
L16_1 = L16_1.relic_socket_coins
L15_1[L16_1] = 3
L16_1 = L2_1.reward_type
L16_1 = L16_1.skin
L15_1[L16_1] = 4
L16_1 = L2_1.extra_reward_type
L16_1 = L16_1.rune_rnd
L15_1[L16_1] = 5

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  if A1_2 == "items" then
    L3_2 = L1_1.items
    L3_2 = L3_2.by_id
    L4_2 = A0_2.reward_id
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L4_2 = L3_2.category
      L5_2 = L2_1.item_category_types
      L5_2 = L5_2.rune_spark
      if L4_2 == L5_2 then
        L4_2 = L3_2.quality
        L4_2 = L4_2 / 10
        L2_2 = 1 - L4_2
      else
        L4_2 = L3_2.category
        L5_2 = L2_1.item_category_types
        L5_2 = L5_2.enchanting
        if L4_2 == L5_2 then
          L4_2 = L3_2.quality
          L4_2 = L4_2 / 10
          L2_2 = 2 - L4_2
        end
      end
    end
  elseif A1_2 == "resources" then
    L3_2 = A0_2.reward_type
    L2_2 = L14_1[L3_2]
    L3_2 = A0_2.reward_type
    L4_2 = L2_1.extra_reward_type
    L4_2 = L4_2.rune_rnd
    if L3_2 == L4_2 then
      L3_2 = tonumber
      L4_2 = A0_2.reward_tag
      L3_2 = L3_2(L4_2)
      L4_2 = L2_2 + 0.1
      L5_2 = L3_2 / 100
      L2_2 = L4_2 - L5_2
    end
  elseif A1_2 == "special" then
    L3_2 = A0_2.reward_type
    L2_2 = L15_1[L3_2]
  elseif A1_2 == "perks" then
    L3_2 = A0_2.reward_type
    L4_2 = L2_1.extra_reward_type
    L4_2 = L4_2.battle_pass_unlock
    if L3_2 == L4_2 then
      L2_2 = 1
    else
      L3_2 = A0_2.reward_id
      L3_2 = L3_2 / 10
      L2_2 = 1 - L3_2
    end
  end
  return L2_2
end

L12_1.class_priority = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.level
  L1_2 = L1_2.id
  L1_2 = L1_2 * 10
  L2_2 = L12_1.classify
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L12_1.class_priority
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2 + L3_2
  return L4_2
end

L12_1.calc_priority = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_season_def
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2.rewards
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if A0_2 then
      L8_2 = L7_2.level_name
      if L8_2 ~= A0_2 then
        goto lbl_22
      end
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    ::lbl_22::
  end
  L3_2 = L12_1.collect
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L11_1
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L3_2[L9_2]
    if L10_2 then
      L10_2 = ipairs
      L11_2 = L3_2[L9_2]
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L4_2
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
      end
    end
  end
  return L4_2
end

L10_1.get_processed_rewards_by_level = L16_1
return L10_1
