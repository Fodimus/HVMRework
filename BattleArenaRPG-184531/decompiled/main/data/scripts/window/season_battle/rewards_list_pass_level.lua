local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.season_battle.rewards_list_item"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.season_battle.fake_rewards_list_item"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.reward_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.season_battle.additional_features_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.season_battle.rewards_list_modal"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L2_1
L10_1 = L10_1(L11_1)
L10_1.name = "rewards_list_pass_level"
L10_1.parent_visible = true

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.window = A2_2
  A0_2.layout = "ui/season_battle/rewards_list_pass_level.layout"
  A0_2.def = A1_2
  L3_2 = A1_2.reward_tag
  A0_2.pass_level = L3_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1
  L2_2 = A0_2.root
  L1_2 = L1_2(L2_2)
  A0_2.reward_popup = L1_2
  L1_2 = L8_1
  L2_2 = A0_2.root
  L1_2 = L1_2(L2_2)
  A0_2.fake_reward_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.send_open_stat
  L1_2(L2_2)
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

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_season_def
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = pairs
  L4_2 = L1_2.rewards
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.level_name
    L9_2 = A0_2.pass_level
    if L8_2 == L9_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L3_2 = L9_1.get_processed_rewards_by_level
  L4_2 = A0_2.pass_level
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  A0_2.items = L4_2
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.items
    L11_2 = L5_1
    L12_2 = A0_2
    L13_2 = L8_2
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_fake_data
  L4_2(L5_2)
end

L10_1.fill_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.additional_features = L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_battle_pass_donate_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.by_level
  L3_2 = A0_2.pass_level
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = pairs
    L4_2 = L2_2.additional_features
    if not L4_2 then
      L4_2 = {}
    end
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = {}
      L8_2.name = L7_2
      L9_2 = L2_2.level
      L8_2.level_name = L9_2
      L8_2.is_fake = true
      L9_2 = L6_1
      L10_2 = A0_2
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.additional_features
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

L10_1.fill_fake_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.area = L1_2
  L1_2 = L0_1.class
  L2_2 = L3_1.scroll_list_with_popup_delegate
  L1_2 = L1_2(L2_2)
  L1_2.window = A0_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L1_2.baseclass
    L2_3 = L2_3._init
    L3_3 = A0_3
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L1_2._init = L2_2
  
  function L2_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L1_2.getItemsCount = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L1_2.getItemData = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = A0_3.window
    L3_3 = L3_3.items
    L4_3 = A2_3 + 1
    L3_3 = L3_3[L4_3]
    L5_3 = L3_3
    L4_3 = L3_3.createWidget
    L6_3 = A1_3
    L7_3 = A2_3
    return L4_3(L5_3, L6_3, L7_3)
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
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reward_container"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.container = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "fake_container"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.fake_container = L2_2
  L2_2 = A0_2.container
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.setup_scroll_list_as_static_container
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = L1_2
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L2_2.delegate = L3_2
  L3_2 = next
  L4_2 = A0_2.additional_features
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.container
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = A0_2.container
    L5_2 = L5_2.left
    L6_2 = 68
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
    L3_2 = A0_2.fake_container
    L3_2.visible = true
    L3_2 = ipairs
    L4_2 = A0_2.additional_features
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L7_2
      L8_2 = L7_2.createWidget
      L10_2 = A0_2.fake_container
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = MyGUI
      L9_2 = L9_2.IntPoint
      L10_2 = L6_2 - 1
      L11_2 = L8_2.size
      L11_2 = L11_2.width
      L11_2 = L11_2 - 5
      L10_2 = L10_2 * L11_2
      L11_2 = L8_2.position
      L11_2 = L11_2.top
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.position = L9_2
    end
  else
    L3_2 = A0_2.fake_container
    L3_2.visible = false
  end
end

L10_1.setup_ui = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = 86
  L2_2 = 4
  L3_2 = 4
  L4_2 = A0_2.container
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "list"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.redrawAllItems
  L5_2(L6_2)
  L5_2 = A0_2.container
  L6_2 = math
  L6_2 = L6_2.ceil
  L7_2 = A0_2.items
  L7_2 = #L7_2
  L7_2 = L7_2 / L2_2
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 * L1_2
  L6_2 = L6_2 + 4
  L3_2 = L3_2 + L6_2
  L7_2 = next
  L8_2 = A0_2.additional_features
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = ipairs
    L8_2 = A0_2.additional_features
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = L11_2
      L12_2 = L11_2.updateWidget
      L14_2 = L11_2.widget
      L12_2(L13_2, L14_2)
    end
    L7_2 = A0_2.fake_container
    L7_2 = L7_2.height
    L3_2 = L3_2 + L7_2
  end
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L4_2.width
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.size = L7_2
  L7_2 = L4_2.size
  L4_2.canvasSize = L7_2
  L7_2 = L4_2.size
  L5_2.size = L7_2
  L7_2 = A0_2.area
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = A0_2.area
  L9_2 = L9_2.canvasSize
  L9_2 = L9_2.width
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.canvasSize = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "Caption"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L9_2 = "season_battle.rewards_list_"
  L10_2 = A0_2.pass_level
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.caption = L8_2
  L8_2 = A0_2.root
  L8_2 = L8_2.width
  L9_2 = L7_2.textSize
  L9_2 = L9_2.width
  L8_2 = L8_2 - L9_2
  L8_2 = L8_2 / 2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "pass_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L9_2.width
  L11_2 = L8_2 - L11_2
  L12_2 = L9_2.position
  L12_2 = L12_2.top
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.position = L10_2
  L11_2 = A0_2
  L10_2 = A0_2.get_pass_level_image
  L10_2 = L10_2(L11_2)
  L9_2.image = L10_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "buy_btn"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "no_buy_lbl"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "info_descr"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["season_battle.battle_pass_description_full"]
  L16_2 = TRSTR
  L17_2 = "season_battle."
  L18_2 = A0_2.pass_level
  L17_2 = L17_2 .. L18_2
  L16_2 = L16_2[L17_2]
  L14_2.pass = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L13_2 = L1_1.instance
  L13_2 = L13_2.model
  L13_2 = L13_2.season_battle
  L13_2 = L13_2.state
  L13_2 = L13_2.progress
  L14_2 = L1_1.instance
  L14_2 = L14_2.model
  L14_2 = L14_2.season_battle
  L15_2 = L14_2
  L14_2 = L14_2.has_battle_pass
  L16_2 = A0_2.pass_level
  L14_2 = L14_2(L15_2, L16_2)
  if L14_2 then
    L10_2.visible = false
    L11_2.visible = true
    L14_2 = TRSTR
    L14_2 = L14_2["season_battle.button.yet_buy"]
    L11_2.caption = L14_2
  else
    L14_2 = L1_1.instance
    L14_2 = L14_2.model
    L14_2 = L14_2.season_battle
    L15_2 = L14_2
    L14_2 = L14_2.has_battle_pass
    L16_2 = A0_2.def
    L16_2 = L16_2.level_name
    L14_2 = L14_2(L15_2, L16_2)
    if not L14_2 then
      L10_2.visible = false
      L11_2.visible = true
      L14_2 = A0_2.def
      L14_2 = L14_2.progress_target
      if L13_2 >= L14_2 then
        L14_2 = L0_1.format
        L15_2 = {}
        L16_2 = TRSTR
        L16_2 = L16_2["season_reward.list.need_pass"]
        L17_2 = TRSTR
        L18_2 = "season_battle."
        L19_2 = A0_2.def
        L19_2 = L19_2.level_name
        L18_2 = L18_2 .. L19_2
        L17_2 = L17_2[L18_2]
        L15_2.pass = L17_2
        L15_2[1] = L16_2
        L14_2 = L14_2(L15_2)
        L11_2.caption = L14_2
      else
        L14_2 = L0_1.format
        L15_2 = {}
        L16_2 = TRSTR
        L16_2 = L16_2["season_reward.list.need_pass_and_progress"]
        L17_2 = TRSTR
        L18_2 = "season_battle."
        L19_2 = A0_2.def
        L19_2 = L19_2.level_name
        L18_2 = L18_2 .. L19_2
        L17_2 = L17_2[L18_2]
        L15_2.pass = L17_2
        L17_2 = "#ffffff"
        L18_2 = TRSTR
        L18_2 = L18_2.icon_season_progress
        L19_2 = L4_1.int_to_string
        L20_2 = A0_2.def
        L20_2 = L20_2.progress_target
        L20_2 = L20_2 - L13_2
        L19_2 = L19_2(L20_2)
        L17_2 = L17_2 .. L18_2 .. L19_2
        L15_2.progress_amount = L17_2
        L15_2[1] = L16_2
        L14_2 = L14_2(L15_2)
        L11_2.caption = L14_2
      end
    else
      L14_2 = A0_2.def
      L14_2 = L14_2.progress_target
      if L13_2 >= L14_2 then
        L14_2 = L1_1.instance
        L14_2 = L14_2.model
        L14_2 = L14_2.season_rewards
        L15_2 = L14_2
        L14_2 = L14_2.can_buy_pass
        L16_2 = A0_2.pass_level
        L14_2 = L14_2(L15_2, L16_2)
        if L14_2 then
          L10_2.visible = true
          L11_2.visible = false
          L15_2 = A0_2.root
          L16_2 = L15_2
          L15_2 = L15_2.findWidget
          L17_2 = "buy_btn_lbl"
          L15_2 = L15_2(L16_2, L17_2)
          L16_2 = TRSTR
          L16_2 = L16_2["season_battle.open"]
          L15_2.caption = L16_2
          L15_2 = A0_2.root
          L16_2 = L15_2
          L15_2 = L15_2.findWidget
          L17_2 = "buy_btn_icon"
          L15_2 = L15_2(L16_2, L17_2)
          L17_2 = A0_2
          L16_2 = A0_2.get_pass_level_image
          L16_2 = L16_2(L17_2)
          L15_2.image = L16_2
        else
          L10_2.visible = false
          L11_2.visible = true
          L15_2 = L0_1.format
          L16_2 = {}
          L17_2 = TRSTR
          L17_2 = L17_2["season_battle.reward_list.text"]
          L18_2 = TRSTR
          L19_2 = "season_battle."
          L20_2 = A0_2.pass_level
          L19_2 = L19_2 .. L20_2
          L18_2 = L18_2[L19_2]
          L16_2.pass = L18_2
          L16_2[1] = L17_2
          L15_2 = L15_2(L16_2)
          L11_2.caption = L15_2
        end
      else
        L10_2.visible = false
        L11_2.visible = true
        L14_2 = L0_1.format
        L15_2 = {}
        L16_2 = TRSTR
        L16_2 = L16_2["season_reward.need_progress"]
        L17_2 = "#ffffff"
        L18_2 = TRSTR
        L18_2 = L18_2.icon_season_progress
        L19_2 = L4_1.int_to_string
        L20_2 = A0_2.def
        L20_2 = L20_2.progress_target
        L20_2 = L20_2 - L13_2
        L19_2 = L19_2(L20_2)
        L17_2 = L17_2 .. L18_2 .. L19_2
        L15_2.progress_amount = L17_2
        L15_2[1] = L16_2
        L14_2 = L14_2(L15_2)
        L11_2.caption = L14_2
      end
    end
  end
end

L10_1.update_content = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = images
  L1_2 = L1_2.icons
  L1_2 = L1_2.season_battle
  L2_2 = A0_2.pass_level
  L3_2 = "_pass"
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2[L2_2]
  return L1_2
end

L10_1.get_pass_level_image = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_buy_btn_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = "window_show"
  L1_2.k1 = "gems_purchase"
  L1_2.k2 = "battle_pass"
  L3_2 = A0_2.pass_level
  L4_2 = "_offer"
  L3_2 = L3_2 .. L4_2
  L1_2.k3 = L3_2
  L1_2[1] = L2_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "window"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end

L10_1.send_open_stat = L11_1
return L10_1
