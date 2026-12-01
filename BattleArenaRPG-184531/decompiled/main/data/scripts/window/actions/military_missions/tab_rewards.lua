local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.season_battle.reward_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_fill"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_info_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.military_missions.pass_panel"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.actions.military_missions.bank_panel"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.anim.money_get"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = require
L16_1 = "ui.tab_page_base"
L15_1, L16_1 = L15_1(L16_1)
L14_1 = L14_1(L15_1, L16_1)

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/actions/military_missions/tab_rewards.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.tab_name = "rewards"
  L2_2 = {}
  A0_2._containers = L2_2
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.reward_popup
  if not L1_2 then
    L1_2 = L5_1
    L2_2 = A0_2.root
    L3_2 = "military_missions"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.reward_popup = L1_2
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "first_point_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/military_missions/glory_big.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2.pass_info_block
  if not L1_2 then
    L1_2 = L11_1
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2.pass_info_block = L1_2
  end
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L1_2 = A0_2.bank_panel
  if not L1_2 then
    L1_2 = L12_1
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2.bank_panel = L1_2
  end
  L1_2 = A0_2.bank_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L1_2 = A0_2._containers
  L1_2 = L1_2[1]
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_rewards
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.fill_data
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.draw_rewards
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to_current
  L1_2(L2_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_model
  return L1_2(L2_2)
end

L14_1.get_model = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = {}
  L1_2.free = L2_2
  L2_2 = {}
  L1_2.donate = L2_2
  A0_2._rewards = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_trophy_rewards
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  if L3_2 then
    L5_2 = L3_2.by_id_sorted
    if L5_2 then
      goto lbl_22
    end
  end
  L5_2 = {}
  ::lbl_22::
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.donate
    if L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2._rewards
      L10_2 = L10_2.donate
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2._rewards
      L10_2 = L10_2.free
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
end

L14_1.fill_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L2_2.x = 0
  L2_2.y = 0
  L3_2 = 1
  L4_2 = A0_2._rewards
  L4_2 = L4_2.free
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = A0_2
    L7_2 = A0_2.set_rewards_cell
    L9_2 = L1_2
    L10_2 = L2_2
    L11_2 = L6_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end

L14_1.draw_rewards = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A1_2
  L4_2 = A1_2.createWidget
  L6_2 = "Widget"
  L7_2 = "PanelEmpty"
  L8_2 = MyGUI
  L8_2 = L8_2.IntCoord
  L9_2 = A2_2.x
  L10_2 = A2_2.y
  L11_2 = 80
  L12_2 = 216
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = MyGUI
  L9_2 = L9_2.Align
  L9_2 = L9_2()
  L10_2 = "container_"
  L11_2 = A3_2
  L10_2 = L10_2 .. L11_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/story_event/reward_cell.layout"
  L8_2 = ""
  L9_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L5_2.inheritsPick = true
  L4_2.inheritsPick = true
  L7_2 = A0_2
  L6_2 = A0_2.setup_container
  L8_2 = L4_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_container
  L8_2 = L4_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A2_2.x
  L7_2 = L5_2.size
  L7_2 = L7_2.width
  L6_2 = L6_2 + L7_2
  A2_2.x = L6_2
end

L14_1.set_rewards_cell = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward_donate_item_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "reward_item_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._rewards
  L5_2 = L5_2.donate
  L5_2 = L5_2[A2_2]
  L6_2 = A0_2._rewards
  L6_2 = L6_2.free
  L6_2 = L6_2[A2_2]
  L8_2 = A0_2
  L7_2 = A0_2.setup_reward
  L9_2 = L3_2
  L10_2 = L5_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_reward
  L9_2 = L4_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L1_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.get_model
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.is_trophy_reward_taken
  L11_2 = L5_2.id
  L12_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L8_2
  L10_2 = L8_2.is_trophy_reward_taken
  L12_2 = L6_2.id
  L13_2 = L7_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L9_2 or L11_2
  if not L9_2 then
    L11_2 = L10_2
  end
  if not L11_2 then
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "stars"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L6_1.setup_button_click
    L14_2 = L12_2
    
    function L15_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_first_point_MouseButtonClick
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L13_2(L14_2, L15_2)
  end
end

L14_1.setup_container = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.prepear_reward_data
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.progress_target
  L1_2.progress_target = L2_2
  L2_2 = A0_2.donate
  L1_2.donate = L2_2
  L2_2 = L1_2.chest_type
  if L2_2 == "glory" then
    L1_2.chest_type = nil
    L1_2.string_type = "fix_icon"
    L1_2.icon = "gamedata/art/military_missions/glory_big.nxi"
  end
  return L1_2
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "take_button"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.try_take_item
    L3_3 = L3_2
    L4_3 = A2_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
  A1_2.inheritsPick = false
  A1_2.needMouse = true
  L3_2.inheritsPick = true
  L5_2 = L6_1.setup_button_click
  L6_2 = A1_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_reward_icon_click
    L3_3 = L3_2
    L4_3 = A2_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
end

L14_1.setup_reward = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward_donate_item_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "reward_item_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_model
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2._rewards
  L7_2 = L7_2.free
  L7_2 = L7_2[A2_2]
  L8_2 = A0_2._rewards
  L8_2 = L8_2.donate
  L8_2 = L8_2[A2_2]
  L10_2 = L6_2
  L9_2 = L6_2.is_trophy_reward_taken
  L11_2 = L8_2.id
  L12_2 = L5_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L6_2
  L10_2 = L6_2.is_trophy_reward_taken
  L12_2 = L7_2.id
  L13_2 = L5_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L9_2 or L11_2
  if not L9_2 then
    L11_2 = L10_2
  end
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "star_count"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L8_1.int_to_string
  L14_2 = L7_2.progress_target
  L13_2 = L13_2(L14_2)
  L14_2 = TRSTR
  L14_2 = L14_2.icon_glory
  L13_2 = L13_2 .. L14_2
  L12_2.caption = L13_2
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "tick_cell"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.visible = L11_2
  L14_2 = not L11_2
  L12_2.visible = L14_2
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "pass_icon"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L8_2.donate_id
  L16_2 = L2_1.military_settings
  L16_2 = L16_2.advanced_pass_donate_id
  L15_2 = L15_2 == L16_2
  if L15_2 then
    L16_2 = "icon_pass_advanced"
    if L16_2 then
      goto lbl_61
    end
  end
  L16_2 = "icon_pass"
  ::lbl_61::
  if L15_2 then
    L18_2 = A1_2
    L17_2 = A1_2.findWidget
    L19_2 = "item_animation"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L17_2.object
    if not L18_2 then
      L18_2 = L6_1.create_legend_animation
      L19_2 = A1_2
      L20_2 = A0_2.window
      L20_2 = L20_2.thread
      L21_2 = {}
      L21_2.scale = 0.4
      L18_2(L19_2, L20_2, L21_2)
    end
  end
  L17_2 = application
  L17_2 = L17_2.resources
  L18_2 = L17_2
  L17_2 = L17_2.GetDelayedImage
  L19_2 = "gamedata/art/military_missions/"
  L20_2 = L16_2
  L21_2 = "_mini.nxi"
  L19_2 = L19_2 .. L20_2 .. L21_2
  L17_2 = L17_2(L18_2, L19_2)
  L14_2.image = L17_2
  L18_2 = A0_2
  L17_2 = A0_2.update_reward
  L19_2 = L3_2
  L20_2 = L8_2
  L21_2 = L9_2
  L17_2(L18_2, L19_2, L20_2, L21_2)
  L18_2 = A0_2
  L17_2 = A0_2.update_reward
  L19_2 = L4_2
  L20_2 = L7_2
  L21_2 = L10_2
  L17_2(L18_2, L19_2, L20_2, L21_2)
  L17_2 = A0_2._containers
  L18_2 = L7_2.id
  L17_2[L18_2] = A1_2
  L17_2 = A0_2._containers
  L18_2 = L8_2.id
  L17_2[L18_2] = A1_2
end

L14_1.update_container = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "taken"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = A3_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "take_button"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_model
  L7_2 = L7_2(L8_2)
  L9_2 = L7_2
  L8_2 = L7_2.is_trophy_reward_available
  L10_2 = A2_2.id
  L11_2 = L6_2
  L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
  if L8_2 then
    L10_2 = not A3_2
    L5_2.visible = L10_2
    L11_2 = L5_2
    L10_2 = L5_2.changeWidgetSkin
    L12_2 = "nx_common_green_button"
    L10_2(L11_2, L12_2)
    L10_2 = TRSTR
    L10_2 = L10_2["month_bonus_chest.get"]
    L5_2.caption = L10_2
  elseif L9_2 == "need pass" then
    L11_2 = L5_2
    L10_2 = L5_2.changeWidgetSkin
    L12_2 = "nx_common_gold_button"
    L10_2(L11_2, L12_2)
    L10_2 = TRSTR
    L10_2 = L10_2["season_battle.button.unlock"]
    L5_2.caption = L10_2
    L10_2 = A2_2.donate_id
    L12_2 = L7_2
    L11_2 = L7_2.get_advanced_pass_donate_id
    L11_2 = L11_2(L12_2)
    if L10_2 == L11_2 then
      L11_2 = L7_2
      L10_2 = L7_2.has_pass
      L12_2 = L6_2
      L14_2 = L7_2
      L13_2 = L7_2.get_pass_donate_id
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      L5_2.visible = L10_2
    else
      L5_2.visible = true
    end
  else
    L5_2.visible = false
  end
  L10_2 = L15_1
  L11_2 = A2_2
  L10_2 = L10_2(L11_2)
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "reward"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L9_1.fill_event_reward
  L13_2 = L11_2
  L14_2 = L10_2
  L15_2 = {}
  L15_2.is_small = true
  L15_2.disabled = A3_2
  L15_2.hide_tick = true
  L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
  L11_2.inheritsPick = true
  L12_2.inheritsPick = true
  L13_2.inheritsPick = true
end

L14_1.update_reward = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "area"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.pass_info_block
  L4_2 = L3_2
  L3_2 = L3_2.get_offset
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.bank_panel
  L5_2 = L4_2
  L4_2 = L4_2.get_width
  L4_2 = L4_2(L5_2)
  L5_2 = 52 + L3_2
  L6_2 = 80
  L7_2 = 70
  L8_2 = A0_2._rewards
  L8_2 = L8_2.free
  L8_2 = #L8_2
  L8_2 = L8_2 * L6_2
  L9_2 = nil
  L10_2 = nil
  L12_2 = L1_2
  L11_2 = L1_2.get_current_progress
  L11_2 = L11_2(L12_2)
  L12_2 = ipairs
  L13_2 = A0_2._rewards
  L13_2 = L13_2.free
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.progress_target
    if L11_2 <= L17_2 then
      L17_2 = L15_2 - 1
      L9_2 = L17_2 * L6_2
      if L10_2 then
        L17_2 = L16_2.progress_target
        L18_2 = L10_2.progress_target
        L17_2 = L17_2 - L18_2
        L18_2 = L10_2.progress_target
        L18_2 = L11_2 - L18_2
        L19_2 = L18_2 * L6_2
        L19_2 = L19_2 / L17_2
        L20_2 = L16_2.progress_target
        if L20_2 == L11_2 then
          L9_2 = L9_2 + L6_2
        else
          L9_2 = L9_2 + L19_2
        end
        L9_2 = L9_2 - 10
        break
      end
      L17_2 = L16_2.progress_target
      L17_2 = L11_2 / L17_2
      L17_2 = L7_2 * L17_2
      L9_2 = L9_2 + L17_2
      break
    else
      L10_2 = L16_2
    end
  end
  L12_2 = {}
  L13_2 = L8_2 + L5_2
  L13_2 = L13_2 + L4_2
  L14_2 = L2_2.canvasSize
  L14_2 = L14_2.height
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L2_2.canvasSize = L12_2
  L13_2 = L2_2
  L12_2 = L2_2.findWidget
  L14_2 = "list"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = MyGUI
  L13_2 = L13_2.IntPoint
  L14_2 = L5_2
  L15_2 = L12_2.top
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.position = L13_2
  L13_2 = {}
  L14_2 = L8_2
  L15_2 = L2_2.size
  L15_2 = L15_2.height
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.size = L13_2
  L13_2 = A0_2.bank_panel
  L14_2 = L13_2
  L13_2 = L13_2.set_position
  L15_2 = MyGUI
  L15_2 = L15_2.IntPoint
  L16_2 = L8_2 + L5_2
  L17_2 = L12_2.top
  L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L15_2(L16_2, L17_2)
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  if not L9_2 then
    L9_2 = L8_2 + L4_2
  end
  L14_2 = L2_2
  L13_2 = L2_2.findWidget
  L15_2 = "progress"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = {}
  L15_2 = L8_2 + L3_2
  L15_2 = L15_2 + L4_2
  L16_2 = L13_2.size
  L16_2 = L16_2.height
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.size = L14_2
  L15_2 = L13_2
  L14_2 = L13_2.findWidget
  L16_2 = "track"
  L14_2 = L14_2(L15_2, L16_2)
  if 0 < L9_2 then
    L9_2 = L9_2 + L3_2
  end
  L15_2 = {}
  L16_2 = L9_2
  L17_2 = L14_2.size
  L17_2 = L17_2.height
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L14_2.size = L15_2
end

L14_1.setup_list = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L1_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_trophy_next_reward
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if L3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "area"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "list"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2._containers
    L7_2 = L3_2.id
    L6_2 = L6_2[L7_2]
    if L6_2 then
      L7_2 = L5_2.left
      L8_2 = L6_2.left
      L7_2 = L7_2 + L8_2
      L8_2 = L4_2.width
      L9_2 = L6_2.width
      L8_2 = L8_2 - L9_2
      L8_2 = L8_2 / 2
      L7_2 = L7_2 - L8_2
      L8_2 = MyGUI
      L8_2 = L8_2.IntPoint
      L9_2 = math
      L9_2 = L9_2.max
      L10_2 = 0
      L11_2 = math
      L11_2 = L11_2.min
      L12_2 = L4_2.canvasSize
      L12_2 = L12_2.width
      L13_2 = L4_2.width
      L12_2 = L12_2 - L13_2
      L13_2 = L7_2
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L9_2 = -L9_2
      L10_2 = 0
      L8_2 = L8_2(L9_2, L10_2)
      L4_2.scrollPos = L8_2
    end
  end
end

L14_1.scroll_to_current = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.endless_bank_ready
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.has_avail_trophy_reward
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = L4_2
  end
  return L5_2
end

L14_1.get_need_notification = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L2_2 = A1_2.world_change
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_rewards
      L2_2(L3_2)
    end
  end
end

L14_1.process_events = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L14_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_rewards
  L1_2(L2_2)
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L1_2 = A0_2.bank_panel
  L2_2 = L1_2
  L1_2 = L1_2.update_panel
  L1_2(L2_2)
end

L14_1.on_show_modal = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["military_missions.progress_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_first_point_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_popup = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_notification_popup = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.is_trophy_reward_available
  L8_2 = A2_2.id
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2 = A0_2.window
    L7_2 = L6_2
    L6_2 = L6_2.lock
    L6_2(L7_2)
    L6_2 = L4_1.event_take_trophy_reward
    L7_2 = {}
    L8_2 = A2_2.id
    L7_2.reward_id = L8_2
    L7_2.road = "military_missions"
    L7_2.is_action = true
    L6_2 = L6_2(L7_2)
    L8_2 = L3_2
    L7_2 = L3_2.execute_drop
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L5_2
      L8_2 = L5_2.get_trophy_reward
      L10_2 = A2_2.id
      L11_2 = L4_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = {}
      L9_2.mechanics = "military_missions"
      L10_2 = L5_2.season_id
      L9_2.k1 = L10_2
      L10_2 = L8_2.id
      L9_2.k2 = L10_2
      L10_2 = L8_2.donate_id
      L9_2.k3 = L10_2
      L10_2 = A0_2.window
      L10_2 = L10_2.thread
      L11_2 = L10_2
      L10_2 = L10_2.AddThread
      
      function L12_2()
        local L0_3, L1_3, L2_3
        L0_3 = L6_2.force_checker
        if L0_3 then
          L0_3 = L3_2
          L1_3 = L0_3
          L0_3 = L0_3.force_checker
          L2_3 = L6_2.force_checker
          L0_3(L1_3, L2_3)
        end
      end
      
      L10_2(L11_2, L12_2)
      L10_2 = L6_2.military_road_progress
      if L10_2 then
        L10_2 = L6_2.military_road_progress
        if 0 < L10_2 then
          L11_2 = A0_2
          L10_2 = A0_2.show_progress_drop
          L12_2 = L6_2.military_road_progress
          L13_2 = A1_2
          L10_2(L11_2, L12_2, L13_2)
          L11_2 = A0_2
          L10_2 = A0_2.setup_list
          L10_2(L11_2)
      end
      else
        L10_2 = L8_2.reward_type
        L11_2 = L3_1.extra_reward_type
        L11_2 = L11_2.none
        if L10_2 == L11_2 then
          L10_2 = L8_2.reward_tag
          if L10_2 ~= "" then
            L10_2 = L8_2.reward_tag
            if L10_2 ~= "glory" then
              L10_2 = L3_2.model
              L10_2 = L10_2.user
              L10_2 = L10_2.pvp_arena
              L11_2 = L10_2
              L10_2 = L10_2.get_current_league_level
              L13_2 = L3_2
              L12_2 = L3_2.server_time
              L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2)
              L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
              L12_2 = L8_2.reward_tag
              L9_2.k1 = L12_2
              L9_2.k2 = L11_2
              L12_2 = A0_2.window
              L13_2 = L12_2
              L12_2 = L12_2.show_chest_open
              L14_2 = A1_2
              L15_2 = L7_2
              L16_2 = L6_2
              L12_2(L13_2, L14_2, L15_2, L16_2)
          end
        end
        else
          L10_2 = L6_2.chests
          if L10_2 then
            L10_2 = L6_2.chests
            L10_2 = L10_2[1]
            if L10_2 then
              L10_2 = A0_2.window
              L11_2 = L10_2
              L10_2 = L10_2.show_chest_open
              L12_2 = A1_2
              L13_2 = L7_2
              L14_2 = L6_2
              L10_2(L11_2, L12_2, L13_2, L14_2)
          end
          else
            L10_2 = L8_2.reward_type
            L11_2 = L3_1.extra_reward_type
            L11_2 = L11_2.rune_rnd
            if L10_2 == L11_2 then
              L10_2 = L6_2.drop_rune_rnd
              if L10_2 then
                L10_2 = L6_2.drop_rune_rnd
                L10_2 = #L10_2
                if 0 < L10_2 then
                  L10_2 = require
                  L11_2 = "window.rune.random_rune_modal"
                  L10_2 = L10_2(L11_2)
                  L11_2 = L10_2
                  L12_2 = L6_2.drop_rune_rnd
                  L13_2 = L7_2
                  L11_2 = L11_2(L12_2, L13_2)
                  L13_2 = L11_2
                  L12_2 = L11_2.show
                  L12_2(L13_2)
                end
              end
            else
              L10_2 = L8_2.reward_type
              L11_2 = L3_1.extra_reward_type
              L11_2 = L11_2.pair_chest
              if L10_2 == L11_2 then
                L10_2 = application
                L10_2 = L10_2.stat
                L11_2 = L10_2
                L10_2 = L10_2.send_event
                L12_2 = "gain"
                L13_2 = L0_1.merge
                L14_2 = L9_2
                L15_2 = {}
                L15_2.count = 1
                L15_2.value = 1
                L15_2.type = "pair_chest"
                L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2)
                L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
              else
                L10_2 = L6_1.drop_rewards_widget
                L11_2 = A1_2
                L12_2 = L7_2
                L10_2(L11_2, L12_2)
              end
            end
          end
        end
      end
      L10_2 = L7_1.stat_rewards
      L11_2 = L6_2.rewards
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L11_2 = A0_2
      L10_2 = A0_2.update_rewards
      L10_2(L11_2)
    end
    L8_2 = A0_2.window
    L9_2 = L8_2
    L8_2 = L8_2.unlock
    L8_2(L9_2)
  else
    L6_2 = A2_2.donate
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.has_pass
      L8_2 = L4_2
      L9_2 = A2_2.donate
      L9_2 = L9_2.id
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if not L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.show_pass_modal
        L6_2(L7_2)
    end
    else
      L7_2 = A0_2
      L6_2 = A0_2.on_reward_icon_click
      L8_2 = A1_2
      L9_2 = A2_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

L14_1.try_take_item = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_pass_window
  L1_2(L2_2)
end

L14_1.show_pass_modal = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.buy_pass
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.buy_pass = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L1_2 = A0_2.bank_panel
  L2_2 = L1_2
  L1_2 = L1_2.update_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_rewards
  L1_2(L2_2)
end

L14_1.on_buy_pass = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L2_2 = 1
  L3_2 = A0_2._rewards
  L3_2 = L3_2.free
  L3_2 = #L3_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = L1_2
    L6_2 = L1_2.findWidget
    L8_2 = "container_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.update_container
      L9_2 = L6_2
      L10_2 = L5_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

L14_1.update_rewards = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = L15_1
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_model
  L6_2 = L6_2(L7_2)
  L7_2 = L3_2.donate
  if L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.has_pass
    L9_2 = L5_2
    L10_2 = L3_2.donate
    L10_2 = L10_2.id
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L7_2 = not L7_2
  end
  L8_2 = L3_2.progress_target
  L10_2 = L6_2
  L9_2 = L6_2.get_current_progress
  L11_2 = L5_2
  L9_2 = L9_2(L10_2, L11_2)
  L8_2 = L8_2 - L9_2
  L9_2 = nil
  if 0 < L8_2 then
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["military_missions.trophy_road_hint"]
    L11_2.count = L8_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L9_2 = L10_2
  end
  L10_2 = L10_1.get_reward_info
  L11_2 = L3_2
  L10_2 = L10_2(L11_2)
  if L9_2 then
    L11_2 = "#0fe7ff"
    L12_2 = L9_2
    L11_2 = L11_2 .. L12_2
    L10_2.status = L11_2
  end
  if L7_2 then
    L11_2 = L7_1.get_legend_hero_color
    L11_2 = L11_2()
    L12_2 = L3_2.donate
    L12_2 = L12_2.id
    L13_2 = L2_1.military_settings
    L13_2 = L13_2.advanced_pass_donate_id
    if L12_2 == L13_2 then
      L12_2 = TRSTR
      L12_2 = L12_2["military_missions.pass_name_advanced"]
      if L12_2 then
        goto lbl_59
      end
    end
    L12_2 = TRSTR
    L12_2 = L12_2["military_missions.pass_name"]
    ::lbl_59::
    L13_2 = L0_1.format
    L14_2 = {}
    L15_2 = TRSTR
    L15_2 = L15_2["season_reward.need_pass"]
    L16_2 = L11_2
    L17_2 = L12_2
    L18_2 = "#ffffff"
    L16_2 = L16_2 .. L17_2 .. L18_2
    L14_2.pass = L16_2
    L14_2[1] = L15_2
    L13_2 = L13_2(L14_2)
    L14_2 = L10_2.status
    if L14_2 then
      L14_2 = L10_2.status
      L15_2 = "\n"
      L16_2 = L13_2
      L14_2 = L14_2 .. L15_2 .. L16_2
      L10_2.status = L14_2
    else
      L14_2 = "#0fe7ff"
      L15_2 = L13_2
      L14_2 = L14_2 .. L15_2
      L10_2.status = L14_2
    end
  end
  L11_2 = A0_2.reward_popup
  L12_2 = L11_2
  L11_2 = L11_2.update_info
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  L11_2 = A0_2.reward_popup
  L11_2 = L11_2.root
  L12_2 = L11_2
  L11_2 = L11_2.show_on_widget
  L13_2 = A1_2
  L11_2(L12_2, L13_2)
end

L14_1.on_reward_icon_click = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.drop_progress
  L5_2 = A2_2
  L6_2 = A1_2
  L7_2 = "glory"
  L8_2 = "#ca4afa"
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L14_1.show_progress_drop = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  if not L5_2 then
    return
  end
  L6_2 = images
  L6_2 = L6_2.icons
  L6_2 = L6_2.currency
  L6_2 = L6_2[A3_2]
  L7_2 = A0_2.window
  L7_2 = L7_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "progress_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.absoluteLeft
  L10_2 = L7_2.width
  L10_2 = L10_2 * 0.5
  L9_2 = L9_2 + L10_2
  L10_2 = L7_2.absoluteTop
  L11_2 = L7_2.height
  L11_2 = L11_2 * 0.5
  L10_2 = L10_2 + L11_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = L6_1.absolute_center
  L10_2 = L5_2
  L9_2 = L9_2(L10_2)
  L10_2 = L13_1.create_fireworks
  L11_2 = {}
  L12_2 = {}
  L13_2 = L9_2[1]
  L14_2 = L9_2[2]
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.start_pos = L12_2
  L11_2.end_pos = L8_2
  L11_2.icon = L6_2
  L12_2 = A0_2.window
  L11_2.modal = L12_2
  L11_2.count = A2_2
  L11_2.skip_sound = true
  
  function L12_2()
    local L0_3, L1_3
  end
  
  L11_2.on_end = L12_2
  L12_2 = A4_2 or L12_2
  if not A4_2 then
    L12_2 = "#ca4afa"
  end
  L11_2.popup_colour = L12_2
  L10_2(L11_2)
end

L14_1.drop_progress = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = require
  L4_2 = "window.vip.vip_shop_modal"
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2.window
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = L2_1.donate
    L0_3 = L0_3.by_id
    L1_3 = A2_2
    L0_3 = L0_3[L1_3]
    L1_3 = L3_2.purchas_item_select
    L2_3 = L0_3
    L3_3 = A0_2
    L4_3 = A1_2
    L5_3 = true
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_buy_pass
    L1_3(L2_3)
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
  end
  
  L4_2(L5_2, L6_2)
end

L14_1.buy_pass_bank = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2.bank_panel
  if L6_2 then
    L6_2 = A0_2.bank_panel
    L7_2 = L6_2
    L6_2 = L6_2.pass_drop_rewards
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L11_2 = A4_2
    L12_2 = A5_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L7_2 = A2_2
  L6_2 = A2_2.free
  L6_2(L7_2)
end

L14_1.drop_rewards = L16_1
return L14_1
