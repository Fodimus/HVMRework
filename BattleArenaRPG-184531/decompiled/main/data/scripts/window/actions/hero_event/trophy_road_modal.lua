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
L4_1 = "window.season_battle.reward_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_info_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.string"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.constants"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.hero_event.bank_panel"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "hero_event_tr_modal"

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/hero_event/trophy_road_window.layout"
  A0_2._time = 0
  L1_2 = {}
  A0_2._containers = L1_2
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.hero_event
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.is_active
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
    return
  end
  L5_2 = L2_2
  L4_2 = L2_2.get_season_def
  L4_2 = L4_2(L5_2)
  A0_2._season_def = L4_2
  L4_2 = A0_2._season_def
  L4_2 = L4_2.reskin
  A0_2._reskin = L4_2
  L4_2 = "he_attack"
  L5_2 = A0_2._season_def
  L5_2 = L5_2.presale_reskin
  if L5_2 ~= "common" then
    L6_2 = "he_attack_"
    L7_2 = L5_2
    L4_2 = L6_2 .. L7_2
  end
  L6_2 = L3_1
  L7_2 = A0_2.root
  L8_2 = "none"
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.reward_popup = L6_2
  L7_2 = L2_2
  L6_2 = L2_2.get_current_progress
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "start_counter"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L11_1.int_to_string
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  L9_2 = " "
  L10_2 = TRSTR
  L10_2 = L10_2.icon_he_attack
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "first_star_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = images
  L8_2 = L8_2.icons
  L8_2 = L8_2.currency
  L8_2 = L8_2[L4_2]
  L7_2.image = L8_2
  L7_2 = A0_2.bank_panel
  if not L7_2 then
    L7_2 = L13_1
    L8_2 = A0_2
    L7_2 = L7_2(L8_2)
    A0_2.bank_panel = L7_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.fill_data
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.draw_rewards
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_list
  L7_2(L8_2)
  L7_2 = A0_2.bank_panel
  L8_2 = L7_2
  L7_2 = L7_2.fill
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.scroll_to_current
  L7_2(L8_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.hero_event
  return L1_2
end

L14_1.get_road_model = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_active
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_rewards
    L1_2(L2_2)
    L1_2 = A0_2.bank_panel
    L2_2 = L1_2
    L1_2 = L1_2.update_panel
    L1_2(L2_2)
  end
end

L14_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = {}
  L1_2.free = L2_2
  L2_2 = {}
  L1_2.donate = L2_2
  A0_2._rewards = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_road_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  if L2_2 then
    L4_2 = L2_2.by_id_sorted
    if L4_2 then
      goto lbl_18
    end
  end
  L4_2 = {}
  ::lbl_18::
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.donate
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2._rewards
      L9_2 = L9_2.donate
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2._rewards
      L9_2 = L9_2.free
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L8_2 = A0_2
  L7_2 = A0_2.get_road_model
  L7_2 = L7_2(L8_2)
  L9_2 = L7_2
  L8_2 = L7_2.is_trophy_reward_taken
  L10_2 = L5_2.id
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.is_trophy_reward_taken
  L11_2 = L6_2.id
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L8_2 or L10_2
  if not L8_2 then
    L10_2 = L9_2
  end
  if not L10_2 then
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "stars"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L4_1.setup_button_click
    L13_2 = L11_2
    
    function L14_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_notification_popup
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3["hero_event.tr_progress_info"]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L12_2(L13_2, L14_2)
  end
end

L14_1.setup_container = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.prepear_reward_data
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.progress_target
  L1_2.progress_target = L2_2
  L2_2 = A0_2.donate
  L1_2.donate = L2_2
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
  L5_2 = L4_1.setup_button_click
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
  L5_2 = L4_1.setup_button_click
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
  L6_2 = A0_2
  L5_2 = A0_2.get_road_model
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._rewards
  L6_2 = L6_2.free
  L6_2 = L6_2[A2_2]
  L7_2 = A0_2._rewards
  L7_2 = L7_2.donate
  L7_2 = L7_2[A2_2]
  L9_2 = L5_2
  L8_2 = L5_2.is_trophy_reward_taken
  L10_2 = L7_2.id
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L5_2
  L9_2 = L5_2.is_trophy_reward_taken
  L11_2 = L6_2.id
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L8_2 or L10_2
  if not L8_2 then
    L10_2 = L9_2
  end
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "star_count"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L11_1.int_to_string
  L13_2 = L6_2.progress_target
  L12_2 = L12_2(L13_2)
  L13_2 = TRSTR
  L13_2 = L13_2.icon_he_attack
  L12_2 = L12_2 .. L13_2
  L11_2.caption = L12_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "tick_cell"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.visible = L10_2
  L13_2 = not L10_2
  L11_2.visible = L13_2
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "pass_icon"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L7_2.donate_id
  L15_2 = L6_1.hero_event_settings
  L15_2 = L15_2.advanced_pass_donate_id
  L14_2 = L14_2 == L15_2
  if L14_2 then
    L15_2 = "/icon_pass_advanced"
    if L15_2 then
      goto lbl_56
    end
  end
  L15_2 = "/icon_pass"
  ::lbl_56::
  if L14_2 then
    L17_2 = A1_2
    L16_2 = A1_2.findWidget
    L18_2 = "item_animation"
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L16_2.object
    if not L17_2 then
      L17_2 = L4_1.create_legend_animation
      L18_2 = A1_2
      L19_2 = A0_2.thread
      L20_2 = {}
      L20_2.scale = 0.4
      L17_2(L18_2, L19_2, L20_2)
    end
  end
  L16_2 = application
  L16_2 = L16_2.resources
  L17_2 = L16_2
  L16_2 = L16_2.GetDelayedImage
  L18_2 = "gamedata/art/hero_event/"
  L19_2 = A0_2._reskin
  L20_2 = L15_2
  L21_2 = ".nxi"
  L18_2 = L18_2 .. L19_2 .. L20_2 .. L21_2
  L16_2 = L16_2(L17_2, L18_2)
  L13_2.image = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = 50
  L18_2 = L13_2.top
  L16_2 = L16_2(L17_2, L18_2)
  L13_2.position = L16_2
  L17_2 = A0_2
  L16_2 = A0_2.update_reward
  L18_2 = L3_2
  L19_2 = L7_2
  L20_2 = L8_2
  L16_2(L17_2, L18_2, L19_2, L20_2)
  L17_2 = A0_2
  L16_2 = A0_2.update_reward
  L18_2 = L4_2
  L19_2 = L6_2
  L20_2 = L9_2
  L16_2(L17_2, L18_2, L19_2, L20_2)
  L16_2 = A0_2._containers
  L17_2 = L6_2.id
  L16_2[L17_2] = A1_2
  L16_2 = A0_2._containers
  L17_2 = L7_2.id
  L16_2[L17_2] = A1_2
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
  L6_2 = L2_1.instance
  L8_2 = A0_2
  L7_2 = A0_2.get_road_model
  L7_2 = L7_2(L8_2)
  L9_2 = L7_2
  L8_2 = L7_2.is_trophy_reward_available
  L10_2 = A2_2.id
  L12_2 = L6_2
  L11_2 = L6_2.server_time
  L11_2, L12_2, L13_2, L14_2, L15_2 = L11_2(L12_2)
  L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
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
    L5_2.visible = true
    L11_2 = L5_2
    L10_2 = L5_2.changeWidgetSkin
    L12_2 = "nx_common_gold_button"
    L10_2(L11_2, L12_2)
    L10_2 = TRSTR
    L10_2 = L10_2["season_battle.button.unlock"]
    L5_2.caption = L10_2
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
  L12_2 = L5_1.fill_event_reward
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_road_model
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "area"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.bank_panel
  L6_2 = L5_2
  L5_2 = L5_2.get_width
  L5_2 = L5_2(L6_2)
  L6_2 = 52
  L7_2 = 80
  L8_2 = 70
  L9_2 = A0_2._rewards
  L9_2 = L9_2.free
  L9_2 = #L9_2
  L9_2 = L9_2 * L7_2
  L10_2 = nil
  L11_2 = nil
  L13_2 = L3_2
  L12_2 = L3_2.get_current_progress
  L12_2 = L12_2(L13_2)
  L13_2 = ipairs
  L14_2 = A0_2._rewards
  L14_2 = L14_2.free
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.progress_target
    if L12_2 <= L18_2 then
      L18_2 = L16_2 - 1
      L10_2 = L18_2 * L7_2
      if L11_2 then
        L18_2 = L17_2.progress_target
        L19_2 = L11_2.progress_target
        L18_2 = L18_2 - L19_2
        L19_2 = L11_2.progress_target
        L19_2 = L12_2 - L19_2
        L20_2 = L19_2 * L7_2
        L20_2 = L20_2 / L18_2
        L21_2 = L17_2.progress_target
        if L21_2 == L12_2 then
          L10_2 = L10_2 + L7_2
        else
          L10_2 = L10_2 + L20_2
        end
        L10_2 = L10_2 - 10
        break
      end
      L18_2 = L17_2.progress_target
      L18_2 = L12_2 / L18_2
      L18_2 = L8_2 * L18_2
      L10_2 = L10_2 + L18_2
      break
    else
      L11_2 = L17_2
    end
  end
  L13_2 = {}
  L14_2 = L9_2 + L6_2
  L14_2 = L14_2 + L5_2
  L15_2 = L4_2.canvasSize
  L15_2 = L15_2.height
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L4_2.canvasSize = L13_2
  L14_2 = L4_2
  L13_2 = L4_2.findWidget
  L15_2 = "list"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = {}
  L15_2 = L9_2
  L16_2 = L4_2.size
  L16_2 = L16_2.height
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.size = L14_2
  L14_2 = A0_2.bank_panel
  L15_2 = L14_2
  L14_2 = L14_2.set_position
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = L9_2 + L6_2
  L18_2 = L13_2.top
  L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L16_2(L17_2, L18_2)
  L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  if not L10_2 then
    L10_2 = L9_2 + L5_2
  end
  L15_2 = L4_2
  L14_2 = L4_2.findWidget
  L16_2 = "progress"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L14_2.position
  L15_2 = L15_2.left
  L15_2 = L6_2 - L15_2
  L16_2 = {}
  L17_2 = L9_2 + L5_2
  L18_2 = L14_2.size
  L18_2 = L18_2.height
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  L14_2.size = L16_2
  L17_2 = L14_2
  L16_2 = L14_2.findWidget
  L18_2 = "track"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = {}
  L18_2 = L10_2
  L19_2 = L16_2.size
  L19_2 = L19_2.height
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  L16_2.size = L17_2
end

L14_1.setup_list = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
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
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._season_def
    L3_2 = L3_2.to
    if not L3_2 then
      L3_2 = 0
    end
    L3_2 = L3_2 - L2_2
    if L3_2 < 0 then
      A0_2._need_close = true
    end
  end
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2._lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L14_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_road_model
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.is_active
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    L3_2 = nil
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L14_1.check_active = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.choose_pass.choose_hero_event_pass_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L14_1.show_pass_window = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L7_1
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
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_notification_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_close_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = L15_1
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_road_model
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
    L13_2 = "hero_event_"
    L14_2 = A0_2._reskin
    L15_2 = ".trophy_road_hint"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2 = L12_2[L13_2]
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
    L11_2 = L9_1.get_legend_hero_color
    L11_2 = L11_2()
    L12_2 = L3_2.donate
    L12_2 = L12_2.id
    L13_2 = L6_1.hero_event_settings
    L13_2 = L13_2.advanced_pass_donate_id
    if L12_2 == L13_2 then
      L12_2 = TRSTR
      L12_2 = L12_2["hero_event.pass_name_advanced"]
      if L12_2 then
        goto lbl_63
      end
    end
    L12_2 = TRSTR
    L12_2 = L12_2["hero_event.pass_name"]
    ::lbl_63::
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

function L16_1(A0_2)
  local L1_2
  if not A0_2 then
    L1_2 = "free"
    return L1_2
  else
    L1_2 = L6_1.hero_event_settings
    L1_2 = L1_2.advanced_pass_donate_id
    if A0_2 == L1_2 then
      L1_2 = "tier2"
      return L1_2
    else
      L1_2 = "tier1"
      return L1_2
    end
  end
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_road_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.is_trophy_reward_available
  L8_2 = A2_2.id
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2 = L8_1.event_take_trophy_reward
    L7_2 = {}
    L8_2 = A2_2.id
    L7_2.reward_id = L8_2
    L7_2.road = "hero_event"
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
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = {}
      L11_2 = L5_2
      L10_2 = L5_2.get_trophy_road_mechanic
      L10_2 = L10_2(L11_2)
      L9_2.mechanics = L10_2
      L10_2 = L8_2.id
      L9_2.k1 = L10_2
      L10_2 = L16_1
      L11_2 = L8_2.donate_id
      L10_2 = L10_2(L11_2)
      L9_2.k2 = L10_2
      L10_2 = L8_2.reward_type
      L11_2 = L12_1.extra_reward_type
      L11_2 = L11_2.none
      if L10_2 == L11_2 then
        L10_2 = L8_2.reward_tag
        if L10_2 ~= "" then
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
          L13_2 = A0_2
          L12_2 = A0_2.show_chest_open
          L14_2 = A1_2
          L15_2 = L7_2
          L16_2 = L6_2
          L12_2(L13_2, L14_2, L15_2, L16_2)
      end
      else
        L10_2 = L6_2.chests
        if L10_2 then
          L10_2 = L6_2.chests
          L10_2 = L10_2[1]
          if L10_2 then
            L11_2 = A0_2
            L10_2 = A0_2.show_chest_open
            L12_2 = A1_2
            L13_2 = L7_2
            L14_2 = L6_2
            L10_2(L11_2, L12_2, L13_2, L14_2)
        end
        else
          L10_2 = L8_2.reward_type
          L11_2 = L12_1.extra_reward_type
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
            L11_2 = L12_1.extra_reward_type
            L11_2 = L11_2.titan_fragment_rnd
            if L10_2 == L11_2 then
              L10_2 = L6_2.drop_titan_fragment_rnd
              if L10_2 then
                L10_2 = {}
                L10_2.scale = 0.3
                L11_2 = L3_2.model
                L11_2 = L11_2.user
                L12_2 = L11_2
                L11_2 = L11_2.get_chest_level
                L13_2 = L3_2
                L11_2 = L11_2(L12_2, L13_2)
                L10_2.league = L11_2
                L10_2.type = "titans_advanced"
                L11_2 = require
                L12_2 = "window.titans.chest_opening_modal"
                L11_2 = L11_2(L12_2)
                L12_2 = L11_2
                L13_2 = L10_2
                L14_2 = {}
                L15_2 = L6_2.drop_titan_fragment_rnd
                L14_2[1] = L15_2
                L15_2 = L7_2
                L12_2 = L12_2(L13_2, L14_2, L15_2)
                L14_2 = L12_2
                L13_2 = L12_2.show
                L13_2(L14_2)
              end
            else
              L10_2 = L8_2.reward_type
              L11_2 = L12_1.extra_reward_type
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
                L10_2 = L4_1.drop_rewards_widget
                L11_2 = A1_2
                L12_2 = L7_2
                L10_2(L11_2, L12_2)
              end
            end
          end
        end
      end
      L10_2 = L9_1.stat_rewards
      L11_2 = L6_2.rewards
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L11_2 = A0_2
      L10_2 = A0_2.update_rewards
      L10_2(L11_2)
      L10_2 = A0_2.scene
      L10_2 = L10_2.on_take_trophy
      if L10_2 then
        L10_2 = A0_2.scene
        L11_2 = L10_2
        L10_2 = L10_2.on_take_trophy
        L10_2(L11_2)
      end
    end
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
        L6_2 = A0_2.show_pass_window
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

L14_1.try_take_item = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.left
  L8_2 = A1_2.absolutePosition
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = ipairs
  L8_2 = A3_2.chests
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rewards
    L13_2 = {}
    L13_2.scale = 0.18
    L13_2.chest_pos = L6_2
    L14_2 = L11_2.type
    L13_2.type = L14_2
    L14_2 = L11_2.level
    L13_2.league = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = require
  L8_2 = "window.offers_shop.multy_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L14_1.show_chest_open = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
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

L14_1.update_rewards = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["hero_event.tr_progress_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_first_star_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.root
    L1_2 = L1_2.alpha
    if 1 <= L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.on_window_close_pressed
      L1_2(L2_2)
    end
  end
end

L14_1.on__Main_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["hero_event.tr_progress_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_stars_panel_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if A1_2 then
    L2_2 = A1_2.world_change
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.check_active
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.update_rewards
        L2_2(L3_2)
      end
    end
  end
end

L14_1.process_events = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L2_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_road_model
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

L14_1.scroll_to_current = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_popup = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = require
  L4_2 = "window.vip.vip_shop_modal"
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = L6_1.donate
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
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
  end
  
  L4_2(L5_2, L6_2)
end

L14_1.buy_pass = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_rewards
  L1_2(L2_2)
end

L14_1.on_buy_pass = L17_1

function L17_1(A0_2)
  local L1_2
  A0_2._lock_close = true
end

L14_1.lock = L17_1

function L17_1(A0_2)
  local L1_2
  A0_2._lock_close = nil
end

L14_1.unlock = L17_1
return L14_1
