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
L14_1 = "window.actions.depths_chaos.bank_panel"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "depths_chaos_tr_modal"
L14_1.parent_visible = true

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/depths_chaos/trophy_road_window.layout"
  A0_2._time = 0
  L2_2 = {}
  A0_2._containers = L2_2
  A0_2._window = A1_2
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_road_model
  L2_2 = L2_2(L3_2)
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
  L4_2 = L3_1
  L5_2 = A0_2.root
  L6_2 = "none"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.reward_popup = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.get_current_progress
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "stars_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "start_counter"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L11_1.int_to_string
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/depths_chaos/common/progress.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "icon"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.image = L6_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "first_star_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.image = L6_2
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
  L1_2 = L1_2.depths_chaos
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
    L8_2 = L7_2.pass_level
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "stars"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "star_count"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L7_2
  L10_2 = L7_2.is_trophy_reward_taken
  L12_2 = L5_2.id
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L7_2
  L11_2 = L7_2.is_trophy_reward_taken
  L13_2 = L6_2.id
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L10_2 or L12_2
  if not L10_2 then
    L12_2 = L11_2
  end
  if L12_2 then
    L9_2.visible = false
  else
    L13_2 = L11_1.int_to_string
    L14_2 = L6_2.progress_target
    L13_2 = L13_2(L14_2)
    L9_2.caption = L13_2
    L13_2 = MyGUI
    L13_2 = L13_2.IntSize
    L14_2 = 13
    L15_2 = 34
    L13_2 = L13_2(L14_2, L15_2)
    L9_2.size = L13_2
    L13_2 = L5_1.create_image_widget
    L14_2 = L8_2
    L15_2 = {}
    L15_2.w = 16
    L15_2.h = 16
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = application
    L14_2 = L14_2.resources
    L15_2 = L14_2
    L14_2 = L14_2.GetDelayedImage
    L16_2 = "gamedata/art/depths_chaos/common/progress.nxi"
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.image = L14_2
    L14_2 = MyGUI
    L14_2 = L14_2.IntPoint
    L15_2 = 17
    L16_2 = 9
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.position = L14_2
  end
  if not L12_2 then
    L13_2 = L4_1.setup_button_click
    L15_2 = A1_2
    L14_2 = A1_2.findWidget
    L16_2 = "stars"
    L14_2 = L14_2(L15_2, L16_2)
    
    function L15_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_notification_popup
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3["depths_chaos.tr_progress_info"]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L13_2(L14_2, L15_2)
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
  L2_2 = A0_2.pass_level
  L1_2.pass_level = L2_2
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
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "icon"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "tick_cell"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.visible = L10_2
  L14_2 = not L10_2
  L11_2.visible = L14_2
  if L12_2 then
    L14_2 = not L10_2
    L12_2.visible = L14_2
  end
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "pass_icon"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L7_2.pass_level
  L16_2 = nil
  if L15_2 then
    L17_2 = "/icon_pass_"
    L18_2 = L15_2
    L16_2 = L17_2 .. L18_2
  end
  if L15_2 and L15_2 ~= "golden" then
    L18_2 = A1_2
    L17_2 = A1_2.findWidget
    L19_2 = "item_animation"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L17_2.object
    if not L18_2 then
      L18_2 = L4_1.create_legend_animation
      L19_2 = A1_2
      L20_2 = A0_2.thread
      L21_2 = {}
      L21_2.scale = 0.4
      L18_2(L19_2, L20_2, L21_2)
    end
  end
  L17_2 = application
  L17_2 = L17_2.resources
  L18_2 = L17_2
  L17_2 = L17_2.GetDelayedImage
  L19_2 = "gamedata/art/depths_chaos/common"
  L20_2 = L16_2
  L21_2 = ".nxi"
  L19_2 = L19_2 .. L20_2 .. L21_2
  L17_2 = L17_2(L18_2, L19_2)
  L14_2.image = L17_2
  L17_2 = MyGUI
  L17_2 = L17_2.IntPoint
  L18_2 = 50
  L19_2 = L14_2.top
  L17_2 = L17_2(L18_2, L19_2)
  L14_2.position = L17_2
  L18_2 = A0_2
  L17_2 = A0_2.update_reward
  L19_2 = L3_2
  L20_2 = L7_2
  L21_2 = L8_2
  L17_2(L18_2, L19_2, L20_2, L21_2)
  L18_2 = A0_2
  L17_2 = A0_2.update_reward
  L19_2 = L4_2
  L20_2 = L6_2
  L21_2 = L9_2
  L17_2(L18_2, L19_2, L20_2, L21_2)
  L17_2 = A0_2._containers
  L18_2 = L6_2.id
  L17_2[L18_2] = A1_2
  L17_2 = A0_2._containers
  L18_2 = L7_2.id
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
    L11_2 = L7_2
    L10_2 = L7_2.get_pass
    L13_2 = L6_2
    L12_2 = L6_2.server_time
    L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    L11_2 = L6_1.depths_chaos_pass_levels
    L11_2 = L11_2.by_level
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L11_2 = L6_1.depths_chaos_pass_levels
      L11_2 = L11_2.by_level
      L11_2 = L11_2[L10_2]
      L11_2 = L11_2.id
      if L11_2 then
        goto lbl_45
      end
    end
    L11_2 = 0
    ::lbl_45::
    L12_2 = L6_1.depths_chaos_pass_levels
    L12_2 = L12_2.by_id
    L13_2 = L11_2 + 1
    L12_2 = L12_2[L13_2]
    if L12_2 then
      L12_2 = L6_1.depths_chaos_pass_levels
      L12_2 = L12_2.by_id
      L13_2 = L11_2 + 1
      L12_2 = L12_2[L13_2]
      L12_2 = L12_2.level
      L13_2 = A2_2.pass_level
      if L12_2 == L13_2 then
        L5_2.visible = true
        L13_2 = L5_2
        L12_2 = L5_2.changeWidgetSkin
        L14_2 = "nx_common_gold_button"
        L12_2(L13_2, L14_2)
        L12_2 = TRSTR
        L12_2 = L12_2["season_battle.button.unlock"]
        L5_2.caption = L12_2
      end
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = L2_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_road_model
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "area"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.bank_panel
  L5_2 = L4_2
  L4_2 = L4_2.get_width
  L4_2 = L4_2(L5_2)
  L5_2 = 52
  L6_2 = 80
  L7_2 = 70
  L8_2 = A0_2._rewards
  L8_2 = L8_2.free
  L8_2 = #L8_2
  L8_2 = L8_2 * L6_2
  L9_2 = nil
  L10_2 = nil
  L12_2 = L2_2
  L11_2 = L2_2.get_current_progress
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
  L14_2 = L3_2.canvasSize
  L14_2 = L14_2.height
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L3_2.canvasSize = L12_2
  L13_2 = L3_2
  L12_2 = L3_2.findWidget
  L14_2 = "list"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = {}
  L14_2 = L8_2
  L15_2 = L3_2.size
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
  L14_2 = L3_2
  L13_2 = L3_2.findWidget
  L15_2 = "progress"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = {}
  L15_2 = L8_2 + L4_2
  L16_2 = L13_2.size
  L16_2 = L16_2.height
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.size = L14_2
  L15_2 = L13_2
  L14_2 = L13_2.findWidget
  L16_2 = "track"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = {}
  L16_2 = L9_2
  L17_2 = L14_2.size
  L17_2 = L17_2.height
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L14_2.size = L15_2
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
    if L3_2 then
      L3_2 = A0_2._season_def
      L3_2 = L3_2.to
      if L3_2 then
        goto lbl_26
      end
    end
    L3_2 = 0
    ::lbl_26::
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

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.choose_pass.choose_depths_chaos_pass_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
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
  L7_2 = L3_2.pass_level
  if L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.has_pass
    L9_2 = L5_2
    L10_2 = L3_2.pass_level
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
    L12_2 = L12_2["depths_chaos_common.trophy_road_hint"]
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
    L13_2 = L6_2
    L12_2 = L6_2.get_pass_for_level
    L14_2 = L3_2.pass_level
    L12_2 = L12_2(L13_2, L14_2)
    if not L12_2 then
      L12_2 = 0
    end
    L13_2 = TRSTR
    L14_2 = "depths_chaos.pass_name."
    L15_2 = L12_2
    L14_2 = L14_2 .. L15_2
    L13_2 = L13_2[L14_2]
    L14_2 = L0_1.format
    L15_2 = {}
    L16_2 = TRSTR
    L16_2 = L16_2["season_reward.need_pass"]
    L17_2 = L11_2
    L18_2 = L13_2
    L19_2 = "#ffffff"
    L17_2 = L17_2 .. L18_2 .. L19_2
    L15_2.pass = L17_2
    L15_2[1] = L16_2
    L14_2 = L14_2(L15_2)
    L15_2 = L10_2.status
    if L15_2 then
      L15_2 = L10_2.status
      L16_2 = "\n"
      L17_2 = L14_2
      L15_2 = L15_2 .. L16_2 .. L17_2
      L10_2.status = L15_2
    else
      L15_2 = "#0fe7ff"
      L16_2 = L14_2
      L15_2 = L15_2 .. L16_2
      L10_2.status = L15_2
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
    L7_2.road = "depths_chaos"
    L7_2.is_action = false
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
      L10_2 = L8_2.pass_level
      if not L10_2 then
        L10_2 = "free"
      end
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
            L11_2 = L11_2.titans_rune_rnd
            if L10_2 == L11_2 then
              L10_2 = L6_2.drop_rune_rnd
              if L10_2 then
                L10_2 = L6_2.drop_rune_rnd
                L10_2 = #L10_2
                if 0 < L10_2 then
                  L10_2 = require
                  L11_2 = "window.titans.rune.random_rune_modal"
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
    L6_2 = A2_2.pass_level
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.has_pass
      L8_2 = L4_2
      L9_2 = A2_2.pass_level
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if not L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.show_pass_window
        L8_2 = A2_2.pass_level
        L6_2(L7_2, L8_2)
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
  L1_2 = A0_2._window
  if L1_2 then
    L1_2 = A0_2._window
    L2_2 = L1_2
    L1_2 = L1_2.fill_pass_icon
    L1_2(L2_2)
  end
end

L14_1.update_pass_icon = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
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

L14_1.show_chest_open = L16_1

function L16_1(A0_2)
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
  L3_2 = A0_2
  L2_2 = A0_2.update_pass_icon
  L2_2(L3_2)
end

L14_1.update_rewards = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos.tr_progress_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_first_star_MouseButtonClick = L16_1

function L16_1(A0_2)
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

L14_1.on__Main_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos.tr_progress_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_stars_panel_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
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

L14_1.process_events = L16_1

function L16_1(A0_2)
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

L14_1.scroll_to_current = L16_1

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

L14_1.buy_pass = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_rewards
  L1_2(L2_2)
end

L14_1.on_buy_pass = L16_1

function L16_1(A0_2)
  local L1_2
  A0_2._lock_close = true
end

L14_1.lock = L16_1

function L16_1(A0_2)
  local L1_2
  A0_2._lock_close = nil
end

L14_1.unlock = L16_1
return L14_1
