local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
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
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.actions.fortune.reward_item"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_drop_label"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.chest"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.actions.fortune.fortune_chest_opening_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.message_box"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.random"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.money_get"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "utils.time"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = require
L18_1 = "ui.tab_page_base"
L17_1, L18_1, L19_1, L20_1, L21_1 = L17_1(L18_1)
L16_1 = L16_1(L17_1, L18_1, L19_1, L20_1, L21_1)
L16_1.name = "fortune"
L17_1 = 3
L18_1 = "fortune"
L19_1 = 4
L20_1 = 189

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/actions/fortune/fortune_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L17_1
  A0_2._item_step = L2_2
end

L16_1._init = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_window_gui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_background
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_info
  L1_2(L2_2)
  L1_2 = A0_2.resource_label
  if not L1_2 then
    L1_2 = L7_1
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "resource_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.resource_label = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.load_animations
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to_reward
  L1_2(L2_2)
end

L16_1.on_show = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "resource_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_resource_panel_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_badge"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_pass_badge_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "roll_gems"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_roll_gems_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "roll_coins"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_roll_coins_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "video"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_video_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "check_click"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_check_click_tap
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "legend_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_legend_panel_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L16_1.create_ui_elements = L21_1

function L21_1(A0_2, ...)
  local L1_2
  L1_2 = A0_2._on_execute_drop
  if L1_2 then
    return
  end
  A0_2._stop_anim = true
end

L16_1.on_check_click_tap = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.set_unic_rewards_panel_visible
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L16_1.check_window_gui = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.window
  L4_2 = L4_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.def
  L3_2 = L3_2.season_def
  A0_2._season_def = L3_2
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.fortune
  L6_2 = L4_2
  L5_2 = L4_2.build_show_reward_list
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2._all_rewards = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.setup_rewards
  L5_2(L6_2)
end

L16_1.fill_data = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = application
  L1_2 = L1_2.resources
  L2_2 = L1_2
  L1_2 = L1_2.GetDelayedImage
  L3_2 = "gamedata/art/actions/fortune_border.nxi"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/actions/fortune_border.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.SetTextureRect
  L5_2 = L1_2.TextureX
  L6_2 = L1_2.TextureY
  L7_2 = L1_2.TextureH
  L6_2 = L6_2 + L7_2
  L7_2 = L1_2.TextureW
  L8_2 = L1_2.TextureH
  L8_2 = -L8_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "arrow_top"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.image = L1_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "arrow_buttom"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.image = L2_2
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/actions/fortune_shadow.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "bg_shadow_left"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.image = L5_2
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/actions/fortune_shadow.nxi"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.SetTextureRect
  L10_2 = L7_2.TextureX
  L11_2 = L7_2.TextureW
  L10_2 = L10_2 + L11_2
  L11_2 = L7_2.TextureY
  L12_2 = L7_2.TextureW
  L12_2 = -L12_2
  L13_2 = L7_2.TextureH
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "bg_shadow_right"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.image = L7_2
  L9_2 = A0_2.window
  L9_2 = L9_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "check_click"
  L9_2 = L9_2(L10_2, L11_2)
  A0_2._check_click = L9_2
end

L16_1.setup_background = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = ipairs
  L2_2 = A0_2._all_rewards
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.items
    L8_2 = L6_1
    L9_2 = A0_2
    L10_2 = L5_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "list"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  A0_2.scroll_w = L1_2
  L3_2 = A0_2.scroll_w
  L3_2 = L3_2.scroll
  A0_2._last_scroll = L3_2
  A0_2._container = L2_2
  L3_2 = A0_2.scroll_w
  L4_2 = L3_2
  L3_2 = L3_2.scrollBegin
  
  function L5_2()
    local L0_3, L1_3
    A0_2._scroll_start = true
    L0_3 = A0_2.scroll_w
    L0_3 = L0_3.scroll
    A0_2._last_scroll = L0_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.scroll_w
  L4_2 = L3_2
  L3_2 = L3_2.scrollComplete
  
  function L5_2(A0_3, A1_3)
    A0_2._scroll_start = nil
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = A0_2.items
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.create_widget
    L11_2 = L2_2
    L12_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = L8_2
    L10_2 = L8_2.update_widget
    L10_2(L11_2)
    L11_2 = L8_2
    L10_2 = L8_2.update_visual
    L12_2 = A0_2.scroll_w
    L13_2 = L2_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L9_2.size
    L10_2 = L10_2.width
    L11_2 = L8_2._tr
    L11_2 = L11_2.Scale
    L10_2 = L10_2 * L11_2
    L10_2 = L3_2 + L10_2
    L11_2 = L17_1
    L3_2 = L10_2 + L11_2
    L10_2 = L9_2.size
    L10_2 = L10_2.width
    A0_2._element_size = L10_2
  end
  L4_2 = L17_1
  L4_2 = L3_2 - L4_2
  A0_2._container_size = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L17_1
  L5_2 = L3_2 - L5_2
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.size = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L17_1
  L5_2 = L3_2 - L5_2
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.canvasSize = L4_2
end

L16_1.setup_rewards = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._season_def
  L1_2 = L1_2.coins_icon
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "info_lb"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["fortune.info"]
  L6_2 = "#{icon_"
  L7_2 = L1_2
  L8_2 = "}"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2.coins = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = L1_1.instance
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "resource_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "video"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.video_ad
  L6_2 = L5_2
  L5_2 = L5_2.is_enabled
  L7_2 = "fortune"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L4_2.visible = true
    L5_2 = L2_2.video_ad
    L6_2 = L5_2
    L5_2 = L5_2.is_available
    L7_2 = "fortune"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L4_2.stateSelected = true
      L5_2 = L2_1.video_ad
      L5_2 = L5_2.by_mechanics
      L6_2 = L18_1
      L5_2 = L5_2[L6_2]
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = "#{icon_camera}"
      L9_2 = " +"
      L10_2 = L5_2.reward_amount
      L11_2 = "#{icon_"
      L12_2 = L1_2
      L13_2 = "}"
      L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L4_2.caption = L6_2
    else
      L4_2.stateSelected = false
      L6_2 = A0_2
      L5_2 = A0_2.update_video_timer
      L5_2(L6_2)
    end
  else
    L4_2.visible = false
    L5_2 = MyGUI
    L5_2 = L5_2.IntPoint
    L6_2 = L4_2.left
    L7_2 = L4_2.top
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.position = L5_2
  end
  L5_2 = L2_2.model
  L5_2 = L5_2.fortune
  L7_2 = L5_2
  L6_2 = L5_2.have_pass
  L9_2 = L2_2
  L8_2 = L2_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "pass_badge"
  L7_2 = L7_2(L8_2, L9_2)
  if L6_2 then
    L8_2 = application
    L8_2 = L8_2.resources
    L9_2 = L8_2
    L8_2 = L8_2.GetDelayedImage
    L10_2 = "gamedata/art/actions/double_badge.nxi"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.image = L8_2
  else
    L8_2 = application
    L8_2 = L8_2.resources
    L9_2 = L8_2
    L8_2 = L8_2.GetDelayedImage
    L10_2 = "gamedata/art/actions/double_badge_disabled.nxi"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.image = L8_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.set_button
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.update_progress
  L8_2(L9_2)
end

L16_1.set_info = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.set_info
  L1_2(L2_2)
end

L16_1.on_show_modal = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.video_ad_fortune_coins_reward
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.set_info
    L2_2(L3_2)
  else
    L2_2 = A1_2.world_change
    if L2_2 then
    end
  end
end

L16_1.process_events = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
end

L16_1.on_close = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
  A0_2._on_execute_drop = nil
  A0_2._stop_anim = nil
  L1_2 = A0_2._animate_scroll_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._animate_scroll_thread
    L1_2(L2_2, L3_2)
    A0_2._animate_scroll_thread = nil
  end
  L1_2 = A0_2._animate_legend_progress_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._animate_legend_progress_thread
    L1_2(L2_2, L3_2)
    A0_2._animate_legend_progress_thread = nil
  end
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to_reward
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.state_button
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L16_1.on_hide = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.update_dots
    if L1_2 then
      L1_2 = A0_2.window
      L2_2 = L1_2
      L1_2 = L1_2.update_dots
      L1_2(L2_2)
    end
  end
end

L16_1.update_dots = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.fortune
  L4_2 = L2_2
  L3_2 = L2_2.get_coins
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_progress
  L7_2 = L1_2
  L6_2 = L1_2.server_time
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_need_progress
  L8_2 = L1_2
  L7_2 = L1_2.server_time
  L7_2, L8_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2.rewards
  L6_2 = L6_2.next_reward
  L6_2 = L6_2 ~= 0
  return L6_2
end

L16_1.get_need_notification = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.show_popup = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = TRSTR
  L2_2 = L2_2["fortune.find_coins.info"]
  L4_2 = A0_2
  L3_2 = A0_2.show_popup
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.on_resource_panel_click = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_pass_wnd
  L2_2(L3_2)
end

L16_1.on_pass_badge_click = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._progress_chest_anim
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "progress_chest_animation"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L8_1
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.load
    L5_2 = {}
    L6_2 = L2_1.fortune_settings
    L6_2 = L6_2.progress_chest_type
    L5_2.type = L6_2
    L5_2.widget = L1_2
    L5_2.shadow = false
    L6_2 = {}
    L7_2 = L1_2.width
    L7_2 = L7_2 * 0.5
    L8_2 = L1_2.height
    L8_2 = L8_2 * 0.5
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.pos = L6_2
    L5_2.scale = 0.25
    L3_2(L4_2, L5_2)
    A0_2._progress_chest_anim = L2_2
    L3_2 = L1_1.instance
    L4_2 = L3_2.model
    L4_2 = L4_2.fortune
    L5_2 = L4_2
    L4_2 = L4_2.get_progress
    L7_2 = L3_2
    L6_2 = L3_2.server_time
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    L5_2 = L3_2.model
    L5_2 = L5_2.fortune
    L6_2 = L5_2
    L5_2 = L5_2.get_need_progress
    L8_2 = L3_2
    L7_2 = L3_2.server_time
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    if L4_2 >= L5_2 then
      L6_2 = A0_2._progress_chest_anim
      L7_2 = L6_2
      L6_2 = L6_2.play
      L8_2 = "chest_ready"
      L9_2 = true
      L6_2(L7_2, L8_2, L9_2)
    else
      L6_2 = A0_2._progress_chest_anim
      L7_2 = L6_2
      L6_2 = L6_2.play
      L8_2 = "static"
      L6_2(L7_2, L8_2)
    end
  end
end

L16_1.load_animations = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._on_execute_drop = nil
  A0_2._stop_anim = nil
  L1_2 = A0_2._animate_scroll_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._animate_scroll_thread
    L1_2(L2_2, L3_2)
    A0_2._animate_scroll_thread = nil
  end
  L1_2 = A0_2._animate_legend_progress_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._animate_legend_progress_thread
    L1_2(L2_2, L3_2)
    A0_2._animate_legend_progress_thread = nil
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to_reward
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.state_button
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L16_1.on_reload_wnd = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.fortune
  L2_2 = L1_2.rewards
  L2_2 = L2_2.next_reward
  L3_2 = L2_2 or L3_2
  if L2_2 == 0 or not L2_2 then
    L3_2 = nil
  end
  return L3_2
end

L16_1.get_next_reward = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_next_reward
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.scroll_w
  L3_2 = not L1_2
  L3_2 = not L3_2
  L3_2 = not L3_2
  L2_2.manualScroll = L3_2
end

L16_1.update_scroll_status = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_ready
    L6_2 = L6_2(L7_2)
    if L6_2 then
      return L4_2
    end
  end
end

L16_1.find_reward_item = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.update_scroll_status
  L1_2(L2_2)
  L1_2 = nil
  L3_2 = A0_2
  L2_2 = A0_2.get_next_reward
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.find_reward_item
    L3_2 = L3_2(L4_2)
    L1_2 = L3_2
    if not L1_2 then
      return
    end
    while true do
      L3_2 = L19_1
      if not (L1_2 < L3_2) then
        break
      end
      A0_2.transfer = -1
      L4_2 = A0_2
      L3_2 = A0_2.update_visual
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.find_reward_item
      L3_2 = L3_2(L4_2)
      L1_2 = L3_2
      A0_2.transfer = nil
    end
    ::lbl_25::
    L3_2 = A0_2.items
    L3_2 = #L3_2
    L4_2 = L19_1
    L3_2 = L3_2 - L4_2
    if L1_2 > L3_2 then
      A0_2.transfer = 1
      L4_2 = A0_2
      L3_2 = A0_2.update_visual
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.find_reward_item
      L3_2 = L3_2(L4_2)
      L1_2 = L3_2
      A0_2.transfer = nil
      goto lbl_25
    end
  else
    L3_2 = L1_1.instance
    L4_2 = L13_1
    L5_2 = L3_2.rand
    L5_2 = L5_2.seed
    L4_2 = L4_2(L5_2)
    L6_2 = L4_2
    L5_2 = L4_2.random
    L7_2 = L19_1
    L8_2 = A0_2.items
    L8_2 = #L8_2
    L9_2 = L19_1
    L8_2 = L8_2 - L9_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L1_2 = L5_2
  end
  L3_2 = A0_2.items
  L3_2 = L3_2[L1_2]
  L4_2 = L3_2.widget
  L5_2 = L4_2.position
  L5_2 = L5_2.left
  L6_2 = L20_1
  L5_2 = L5_2 - L6_2
  L6_2 = math
  L6_2 = L6_2.abs
  L7_2 = A0_2.scroll_w
  L7_2 = L7_2.scroll
  L7_2 = L7_2 - L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = 0
  while true do
    L8_2 = A0_2._element_size
    L8_2 = L8_2 * 0.25
    if not (L6_2 > L8_2 and L7_2 < 6) then
      break
    end
    L8_2 = A0_2.scroll_w
    L8_2.scroll = L5_2
    L9_2 = A0_2
    L8_2 = A0_2.update_visual
    L8_2(L9_2)
    L8_2 = L4_2.position
    L8_2 = L8_2.left
    L9_2 = L20_1
    L5_2 = L8_2 - L9_2
    L8_2 = math
    L8_2 = L8_2.abs
    L9_2 = A0_2.scroll_w
    L9_2 = L9_2.scroll
    L9_2 = L9_2 - L5_2
    L8_2 = L8_2(L9_2)
    L6_2 = L8_2
    L7_2 = L7_2 + 1
  end
  L8_2 = A0_2.scroll_w
  L8_2.scroll = L5_2
end

L16_1.scroll_to_reward = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2._on_execute_drop
  if L3_2 then
    return
  end
  L4_2 = A2_2
  L3_2 = A2_2.is_ready
  L3_2 = L3_2(L4_2)
  if L3_2 then
    A0_2._on_execute_drop = true
    L4_2 = L4_1.fortune_take_reward
    L5_2 = {}
    L4_2 = L4_2(L5_2)
    A0_2._on_execute_drop = nil
    L5_2 = L1_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.execute_drop
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L7_2 = A0_2
      L6_2 = A0_2.animated_take
      L8_2 = L5_2
      L9_2 = L4_2
      L10_2 = A2_2
      L11_2 = A1_2
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      L7_2 = A2_2
      L6_2 = A2_2.update_widget
      L8_2 = true
      L6_2(L7_2, L8_2)
    end
    L7_2 = A0_2
    L6_2 = A0_2.update_scroll_status
    L6_2(L7_2)
  else
    L5_2 = A2_2
    L4_2 = A2_2.get_popup_text
    L4_2 = L4_2(L5_2)
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "reward_container"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L16_1.on_reward_clicked = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = {}
  L6_2 = "fortune_take_reward"
  L7_2 = A3_2._def
  L7_2 = L7_2.variant
  if not L7_2 then
    L7_2 = A3_2._def
    L7_2 = L7_2.tag
  end
  L5_2.k1 = L7_2
  L5_2[1] = L6_2
  L6_2 = L5_1.stat_rewards
  L7_2 = A2_2.rewards
  L8_2 = L5_2
  L9_2 = {}
  L9_2.mechanics = "fortune_take_reward"
  L6_2(L7_2, L8_2, L9_2)
  if not A4_2 then
    return
  end
  L7_2 = A4_2
  L6_2 = A4_2.findWidget
  L8_2 = "reward_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_1.instance
  L8_2 = A2_2.force_checker
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.start_thread
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L7_2
      L1_3 = L0_3
      L0_3 = L0_3.get_checker
      L2_3 = A2_2.force_checker
      L0_3 = L0_3(L1_3, L2_3)
      while L0_3 do
        L1_3 = L0_3.triggered
        if not L1_3 then
          break
        end
        L1_3 = L7_2
        L2_3 = L1_3
        L1_3 = L1_3.force_checker
        L3_3 = A2_2.force_checker
        L1_3(L2_3, L3_3)
        L2_3 = L0_3
        L1_3 = L0_3.process
        L3_3 = L7_2
        L1_3(L2_3, L3_3)
      end
    end
    
    L8_2(L9_2, L10_2)
  else
    L8_2 = A2_2.fortune_chest
    if L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.start_thread
      
      function L10_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L0_3 = L7_2.model
        L0_3 = L0_3.user
        L0_3 = L0_3.pvp_arena
        L1_3 = L0_3
        L0_3 = L0_3.get_current_league_level
        L2_3 = L7_2.exec_time
        L0_3, L1_3 = L0_3(L1_3, L2_3)
        L2_3 = {}
        L2_3.type = "fortune_chest"
        L2_3.level = L1_3
        L2_3.mechanics = "fortune"
        L3_3 = {}
        L4_3 = L6_2.absolutePosition
        L4_3 = L4_3.left
        L5_3 = L6_2.absolutePosition
        L5_3 = L5_3.top
        L3_3[1] = L4_3
        L3_3[2] = L5_3
        L4_3 = L10_1
        L5_3 = {}
        L6_3 = L2_3.type
        L5_3.type = L6_3
        L6_3 = L2_3.level
        L5_3.league = L6_3
        L5_3.chest_pos = L3_3
        L5_3.scale = 0.3
        L6_3 = A2_2.fortune_chest
        L7_3 = A1_2
        L4_3 = L4_3(L5_3, L6_3, L7_3)
        L6_3 = L4_3
        L5_3 = L4_3.show
        L5_3(L6_3)
        L6_3 = L4_3
        L5_3 = L4_3.wait_close
        L5_3(L6_3)
        L5_3 = A0_2.window
        L6_3 = L5_3
        L5_3 = L5_3.setup_unique_rewards
        L5_3(L6_3)
      end
      
      L8_2(L9_2, L10_2)
    else
      L9_2 = A1_2
      L8_2 = A1_2.get_locker
      L10_2 = "fortune_coins"
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L9_2 = A0_2.resource_label
        if L9_2 then
          L9_2 = L14_1.create_fireworks
          L10_2 = {}
          L11_2 = {}
          L12_2 = L6_2.absolutePosition
          L12_2 = L12_2.left
          L13_2 = L6_2.width
          L13_2 = L13_2 * 0.5
          L12_2 = L12_2 + L13_2
          L13_2 = L6_2.absolutePosition
          L13_2 = L13_2.top
          L14_2 = L6_2.height
          L14_2 = L14_2 * 0.5
          L13_2 = L13_2 + L14_2
          L11_2[1] = L12_2
          L11_2[2] = L13_2
          L10_2.start_pos = L11_2
          L11_2 = A0_2.resource_label
          L12_2 = L11_2
          L11_2 = L11_2.get_icon_image
          L11_2 = L11_2(L12_2)
          L10_2.icon = L11_2
          L10_2.modal = A0_2
          L11_2 = A0_2.resource_label
          L10_2.to_label = L11_2
          L10_2.locker = L8_2
          L12_2 = L8_2
          L11_2 = L8_2.get_diff
          L11_2 = L11_2(L12_2)
          L10_2.count = L11_2
          
          function L11_2()
            local L0_3, L1_3
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.set_button
            L0_3(L1_3)
          end
          
          L10_2.on_end = L11_2
          L9_2(L10_2)
          L10_2 = A1_2
          L9_2 = A1_2.remove_locker
          L11_2 = L8_2
          L9_2(L10_2, L11_2)
        end
      end
      L9_2 = L9_1.drop_rewards
      L10_2 = L6_2
      L11_2 = A1_2
      L9_2(L10_2, L11_2)
    end
  end
end

L16_1.animated_take = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L1_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "roll_gems"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L4_2 = L2_1.fortune_settings
  L4_2 = L4_2.roll_price_gems
  if L3_2 < L4_2 then
    L5_2 = L5_1.colors
    L5_2 = L5_2.insufficient
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = ""
  ::lbl_19::
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["fortune.roll_price"]
  L9_2 = L5_2
  L10_2 = L4_2
  L11_2 = "#ffffff"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2.value = L9_2
  L7_2.icon = "#{icon_gems}"
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L2_2.caption = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "roll_coins"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_2.model
  L7_2 = L7_2.fortune
  L8_2 = L7_2
  L7_2 = L7_2.get_coins
  L7_2 = L7_2(L8_2)
  L8_2 = L2_1.fortune_settings
  L8_2 = L8_2.roll_price_coins
  if L7_2 < L8_2 then
    L9_2 = L5_1.colors
    L9_2 = L9_2.insufficient
    if L9_2 then
      goto lbl_49
      L5_2 = L9_2 or L5_2
    end
  end
  L5_2 = ""
  ::lbl_49::
  L9_2 = A0_2._season_def
  L9_2 = L9_2.coins_icon
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["fortune.roll_price"]
  L13_2 = L5_2
  L14_2 = L8_2
  L15_2 = "#ffffff"
  L13_2 = L13_2 .. L14_2 .. L15_2
  L11_2.value = L13_2
  L13_2 = "#{icon_"
  L14_2 = L9_2
  L15_2 = "}"
  L13_2 = L13_2 .. L14_2 .. L15_2
  L11_2.icon = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L6_2.caption = L10_2
end

L16_1.set_button = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.fortune
  L4_2 = L2_2
  L3_2 = L2_2.have_pass
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = ipairs
  L5_2 = A0_2.items
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.update_data
    if L3_2 then
      L11_2 = 2
      if L11_2 then
        goto lbl_19
      end
    end
    L11_2 = 1
    ::lbl_19::
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.update_widget
    L9_2(L10_2)
  end
end

L16_1.update_data = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._animate_legend_progress_thread
  if L1_2 then
    return
  end
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.fortune
  L3_2 = L1_2.model
  L3_2 = L3_2.fortune
  L4_2 = L3_2
  L3_2 = L3_2.get_need_progress
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = math
  L4_2 = L4_2.min
  L6_2 = L2_2
  L5_2 = L2_2.get_progress
  L8_2 = L1_2
  L7_2 = L1_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2 * 10
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "progress_bar"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_2 * 10
  L6_2.progressRange = L7_2
  L6_2.progressPosition = L5_2
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "progress_label"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L2_2
  L8_2 = L2_2.get_progress
  L11_2 = L1_2
  L10_2 = L1_2.server_time
  L10_2, L11_2 = L10_2(L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = "/"
  L10_2 = L3_2
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
  L7_2 = A0_2._progress_chest_anim
  if L7_2 and L3_2 <= L4_2 then
    L7_2 = A0_2._progress_chest_anim
    L8_2 = L7_2
    L7_2 = L7_2.play
    L9_2 = "chest_ready"
    L10_2 = true
    L7_2(L8_2, L9_2, L10_2)
  end
end

L16_1.update_progress = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.transfer
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.transfer_item_to_end
    L1_2(L2_2)
  end
  L1_2 = A0_2._last_scroll
  L2_2 = A0_2.scroll_w
  L2_2 = L2_2.scroll
  L1_2 = L1_2 - L2_2
  if L1_2 <= 0 then
    L1_2 = 1
    if L1_2 then
      goto lbl_16
    end
  end
  L1_2 = -1
  ::lbl_16::
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A0_2.items
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.update_visual
    L10_2 = A0_2.scroll_w
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 and L1_2 == 1 then
      L9_2 = A0_2.items
      L9_2 = #L9_2
      L10_2 = L19_1
      L9_2 = L9_2 - L10_2
      if L6_2 >= L9_2 then
        L2_2 = 1
    end
    elseif L8_2 and L1_2 == -1 then
      L9_2 = L19_1
      if L6_2 <= L9_2 then
        L2_2 = -1
      end
    end
  end
  A0_2.transfer = L2_2
  L3_2 = A0_2.scroll_w
  L3_2 = L3_2.scroll
  A0_2._last_scroll = L3_2
end

L16_1.update_visual = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.transfer
  if L1_2 == 1 then
    L1_2 = 1
    L2_2 = A0_2.items
    L2_2 = L2_2[L1_2]
    L3_2 = A0_2._element_size
    L4_2 = L2_2._tr
    L4_2 = L4_2.Scale
    L3_2 = L3_2 * L4_2
    L5_2 = A0_2
    L4_2 = A0_2.find_swap_border_item
    L6_2 = L1_2
    L7_2 = false
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.transfer_item
    L7_2 = L1_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A0_2.scroll_w
    L5_2 = L5_2.scroll
    L6_2 = L5_2 - L3_2
    L7_2 = L17_1
    L6_2 = L6_2 - L7_2
    L7_2 = A0_2.scroll_w
    L7_2.scroll = L6_2
  else
    L1_2 = A0_2.items
    L1_2 = #L1_2
    L2_2 = A0_2.items
    L2_2 = L2_2[L1_2]
    L3_2 = A0_2._element_size
    L4_2 = L2_2._tr
    L4_2 = L4_2.Scale
    L3_2 = L3_2 * L4_2
    L5_2 = A0_2
    L4_2 = A0_2.find_swap_border_item
    L6_2 = L1_2
    L7_2 = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.transfer_item
    L7_2 = L1_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A0_2.scroll_w
    L5_2 = L5_2.scroll
    L6_2 = L5_2 + L3_2
    L7_2 = L17_1
    L6_2 = L6_2 + L7_2
    L7_2 = A0_2.scroll_w
    L7_2.scroll = L6_2
  end
end

L16_1.transfer_item_to_end = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  if not A1_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[fortune] can't find new place for reward"
    L2_2(L3_2)
    L2_2 = A0_2.items
    L2_2 = #L2_2
    return L2_2
  end
  L2_2 = A0_2.items
  L2_2 = L2_2[A1_2]
  L3_2 = A0_2.items
  L3_2 = #L3_2
  L4_2 = 0
  L5_2 = A0_2.items
  L5_2 = L5_2[L3_2]
  L6_2 = L5_2.widget
  L6_2 = L6_2.position
  L6_2 = L6_2.left
  L7_2 = L20_1
  L6_2 = L6_2 - L7_2
  L7_2 = A0_2.scroll_w
  L7_2 = L7_2.scroll
  L6_2 = L6_2 - L7_2
  while 0 < L6_2 and A1_2 < L3_2 do
    L7_2 = -2
    L8_2 = 1
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L3_2 + L10_2
      L12_2 = A0_2.items
      L12_2 = #L12_2
      if L11_2 > L12_2 then
        L12_2 = A0_2.items
        L12_2 = #L12_2
        L11_2 = L11_2 - L12_2
      elseif L11_2 <= 0 then
        L12_2 = A0_2.items
        L12_2 = #L12_2
        L11_2 = L11_2 + L12_2
      end
      L12_2 = A0_2.items
      L12_2 = L12_2[L11_2]
      if L11_2 ~= A1_2 then
        L13_2 = L12_2._def
        L13_2 = L13_2.type
        L14_2 = L2_2._def
        L14_2 = L14_2.type
        if L13_2 == L14_2 then
          L13_2 = L2_2._def
          L13_2 = L13_2.drop_type
          if not L13_2 then
            goto lbl_68
          end
          L13_2 = L2_2._def
          L13_2 = L13_2.drop_type
          L14_2 = L12_2._def
          L14_2 = L14_2.drop_type
          if L13_2 == L14_2 then
            goto lbl_68
          end
        end
      end
      L4_2 = L4_2 + 1
      ::lbl_68::
    end
    if L4_2 == 4 then
      return L3_2
    end
    L4_2 = 0
    L3_2 = L3_2 - 1
    L7_2 = A0_2.items
    L5_2 = L7_2[L3_2]
    L7_2 = L5_2.widget
    L7_2 = L7_2.position
    L7_2 = L7_2.left
    L8_2 = L20_1
    L7_2 = L7_2 - L8_2
    L8_2 = A0_2.scroll_w
    L8_2 = L8_2.scroll
    L6_2 = L7_2 - L8_2
  end
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = "[fortune] can't find new good place for reward"
  L7_2(L8_2)
  L7_2 = A0_2.items
  L7_2 = #L7_2
  return L7_2
end

L16_1.find_swap_item = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.items
  L3_2 = L3_2[A1_2]
  if A2_2 then
    L4_2 = 1
    if L4_2 then
      goto lbl_10
    end
  end
  L4_2 = A0_2.items
  L4_2 = #L4_2
  ::lbl_10::
  if A2_2 then
    L5_2 = -1
    if L5_2 then
      goto lbl_16
    end
  end
  L5_2 = 1
  ::lbl_16::
  L6_2 = 0
  while 0 < L4_2 do
    L7_2 = A0_2.items
    L7_2 = #L7_2
    if not (L4_2 <= L7_2) then
      break
    end
    L7_2 = L5_2 * L4_2
    L8_2 = L5_2 * A1_2
    if not (L7_2 > L8_2) then
      break
    end
    L7_2 = -2
    L8_2 = 2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L4_2 + L10_2
      L12_2 = A0_2.items
      L12_2 = #L12_2
      if L11_2 > L12_2 then
        L12_2 = A0_2.items
        L12_2 = #L12_2
        L11_2 = L11_2 - L12_2
      elseif L11_2 <= 0 then
        L12_2 = A0_2.items
        L12_2 = #L12_2
        L11_2 = L11_2 + L12_2
      end
      L12_2 = A0_2.items
      L12_2 = L12_2[L11_2]
      if L11_2 ~= A1_2 then
        L13_2 = L12_2._def
        L13_2 = L13_2.type
        L14_2 = L3_2._def
        L14_2 = L14_2.type
        if L13_2 == L14_2 then
          L13_2 = L3_2._def
          L13_2 = L13_2.drop_type
          if not L13_2 then
            goto lbl_66
          end
          L13_2 = L3_2._def
          L13_2 = L13_2.drop_type
          L14_2 = L12_2._def
          L14_2 = L14_2.drop_type
          if L13_2 == L14_2 then
            goto lbl_66
          end
        end
      end
      L6_2 = L6_2 + 1
      ::lbl_66::
    end
    if L6_2 == 5 then
      return L4_2
    end
    L6_2 = 0
    L4_2 = L4_2 - L5_2
  end
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = "[fortune] can't find new good place for reward"
  L7_2(L8_2)
  if A2_2 then
    L7_2 = 1
    if L7_2 then
      goto lbl_84
    end
  end
  L7_2 = A0_2.items
  L7_2 = #L7_2
  ::lbl_84::
  return L7_2
end

L16_1.find_swap_border_item = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A2_2 then
    A2_2 = A1_2 - 1
    if A2_2 <= 0 then
      L3_2 = A0_2.items
      A2_2 = #L3_2
    end
  end
  L3_2 = A0_2.items
  L3_2 = L3_2[A1_2]
  L4_2 = table
  L4_2 = L4_2.remove
  L5_2 = A0_2.items
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.items
  L6_2 = A2_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = ipairs
  L5_2 = A0_2.items
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L8_2._id = L7_2
  end
end

L16_1.transfer_item = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._animate_scroll_thread
  if not L1_2 then
    L1_2 = A0_2._on_execute_drop
    if not L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  L3_2 = L2_1.fortune_settings
  L3_2 = L3_2.roll_price_gems
  if L2_2 >= L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.action_roll
    L6_2 = L3_1.currency
    L6_2 = L6_2.gems
    L7_2 = L3_2
    L8_2 = L2_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  else
    L4_2 = L11_1.need_more_gems
    L5_2 = {}
    L5_2.cost = L3_2
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.set_button
  L4_2(L5_2)
end

L16_1.on_roll_gems_click = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._animate_scroll_thread
  if not L1_2 then
    L1_2 = A0_2._on_execute_drop
    if not L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.fortune
  L3_2 = L2_2
  L2_2 = L2_2.get_coins
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.fortune_settings
  L3_2 = L3_2.roll_price_coins
  if L2_2 >= L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.action_roll
    L6_2 = L3_1.currency
    L6_2 = L6_2.fortune_coins
    L7_2 = L3_2
    L8_2 = L2_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  else
    L4_2 = A0_2._season_def
    L4_2 = L4_2.coins_icon
    L5_2 = L12_1.show
    L6_2 = {}
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["actions.need_more_resource_format"]
    L8_2.cost = L3_2
    L10_2 = "#{icon_"
    L11_2 = L4_2
    L12_2 = "}"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L8_2.resource = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = "\n"
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["fortune.need_more_coins"]
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2.text = L7_2
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2.GO_TO
    L7_2.text = L8_2
    
    function L8_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.go_to_arena
      L0_3(L1_3)
    end
    
    L7_2.on = L8_2
    L6_2.ok = L7_2
    L7_2 = {}
    L7_2.red = true
    L6_2.cancel = L7_2
    L5_2(L6_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.set_button
  L4_2(L5_2)
end

L16_1.on_roll_coins_click = L21_1

function L21_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._check_click
  if L2_2 then
    L2_2 = A0_2._check_click
    L2_2.needMouse = A1_2
  end
end

L16_1.check_window_click = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "roll_gems"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "roll_coins"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "video"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = A1_2
end

L16_1.state_button = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = {}
  L5_2 = "fortune"
  L4_2.k1 = "roll"
  L4_2[1] = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.find_reward_item
  L5_2 = L5_2(L6_2)
  L6_2 = L4_1.fortune_rotation
  L7_2 = {}
  L7_2.price = A1_2
  L6_2 = L6_2(L7_2)
  A0_2._on_execute_drop = true
  L7_2 = L1_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2._on_execute_drop = nil
  if L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.animate_progress
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.update_dots
    L8_2(L9_2)
    L8_2 = L6_2.rewards
    if L8_2 then
      L8_2 = next
      L9_2 = L6_2.rewards
      L8_2 = L8_2(L9_2)
      if L8_2 then
        goto lbl_34
      end
    end
    L8_2 = L6_2.force_checker
    ::lbl_34::
    if L8_2 == "chest_select" then
      if L5_2 then
        L8_2 = A0_2.items
        L8_2 = L8_2[L5_2]
        if L8_2 then
          goto lbl_41
        end
      end
      L8_2 = nil
      ::lbl_41::
      if L8_2 then
        L10_2 = A0_2
        L9_2 = A0_2.animated_take
        L11_2 = L7_2
        L12_2 = L6_2
        L13_2 = L8_2
        L14_2 = L8_2.widget
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
        L10_2 = L8_2
        L9_2 = L8_2.update_widget
        L11_2 = true
        L9_2(L10_2, L11_2)
      end
    end
    L8_2 = Sandbox
    L8_2 = L8_2.LuaThread
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.check_window_click
      L2_3 = true
      L0_3(L1_3, L2_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.state_button
      L2_3 = false
      L0_3(L1_3, L2_3)
      L0_3 = A0_2.scroll_w
      L0_3.manualScroll = false
      L0_3 = A0_2.scroll_w
      L0_3 = L0_3.scroll
      A0_2._last_scroll = L0_3
      L0_3 = A0_2._container
      L0_3 = L0_3.width
      L0_3 = L0_3 / 2
      L1_3 = 1000
      L2_3 = 1500
      while 0 < L0_3 do
        L3_3 = coroutine
        L3_3 = L3_3.yield
        L3_3 = L3_3()
        L4_3 = A0_2._stop_anim
        if L4_3 then
          L4_3 = A0_2
          L5_3 = L4_3
          L4_3 = L4_3.stop_anim
          L6_3 = L1_3
          L7_3 = L2_3
          L4_3(L5_3, L6_3, L7_3)
        end
        L4_3 = L1_3 * L3_3
        L5_3 = A0_2.scroll_w
        L6_3 = A0_2.scroll_w
        L6_3 = L6_3.scroll
        L6_3 = L6_3 + L4_3
        L5_3.scroll = L6_3
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.update_visual
        L5_3(L6_3)
        L0_3 = L0_3 - L4_3
        L5_3 = math
        L5_3 = L5_3.min
        L6_3 = L2_3 * L3_3
        L6_3 = L1_3 + L6_3
        L7_3 = 1200
        L5_3 = L5_3(L6_3, L7_3)
        L1_3 = L5_3
      end
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.check_window_click
      L5_3 = false
      L3_3(L4_3, L5_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.find_reward_item
      L3_3 = L3_3(L4_3)
      if not L3_3 then
        L4_3 = log
        L4_3 = L4_3.info
        L5_3 = "[fortune] can't find reward widget"
        L4_3(L5_3)
        A0_2._animate_scroll_thread = nil
        A0_2._stop_anim = nil
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.fill_data
        L4_3(L5_3)
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.scroll_to_reward
        L4_3(L5_3)
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.state_button
        L6_3 = true
        L4_3(L5_3, L6_3)
        return
      end
      L4_3 = A0_2.items
      L4_3 = L4_3[L3_3]
      L5_3 = L4_3.widget
      L5_3 = L5_3.position
      L5_3 = L5_3.left
      L6_3 = L20_1
      L5_3 = L5_3 - L6_3
      L6_3 = A0_2.scroll_w
      L6_3 = L6_3.scroll
      L6_3 = L5_3 - L6_3
      L7_3 = A0_2._element_size
      L8_3 = L17_1
      L7_3 = L7_3 + L8_3
      if 0 <= L6_3 then
        L0_3 = L6_3
      else
        L8_3 = A0_2._container
        L8_3 = L8_3.width
        L0_3 = L8_3 + L6_3
      end
      L8_3 = A0_2._container
      L8_3 = L8_3.width
      L8_3 = L8_3 / 3
      if L0_3 < L8_3 then
        L8_3 = A0_2._container
        L8_3 = L8_3.width
        L0_3 = L0_3 + L8_3
      end
      L8_3 = math
      L8_3 = L8_3.ceil
      L9_3 = L1_3 * L1_3
      L10_3 = A0_2._element_size
      L10_3 = L0_3 - L10_3
      L11_3 = L17_1
      L10_3 = L10_3 - L11_3
      L10_3 = 2 * L10_3
      L9_3 = L9_3 / L10_3
      L8_3 = L8_3(L9_3)
      L2_3 = -L8_3
      L8_3 = A0_2._element_size
      L9_3 = nil
      while L7_3 < L0_3 do
        L10_3 = coroutine
        L10_3 = L10_3.yield
        L10_3 = L10_3()
        L11_3 = math
        L11_3 = L11_3.max
        L12_3 = L2_3 * L10_3
        L12_3 = L1_3 + L12_3
        L13_3 = L8_3
        L11_3 = L11_3(L12_3, L13_3)
        L1_3 = L11_3
        L9_3 = L1_3 * L10_3
        L11_3 = A0_2.scroll_w
        L12_3 = A0_2.scroll_w
        L12_3 = L12_3.scroll
        L12_3 = L12_3 + L9_3
        L11_3.scroll = L12_3
        L11_3 = A0_2
        L12_3 = L11_3
        L11_3 = L11_3.update_visual
        L11_3(L12_3)
        L11_3 = A0_2._container
        L11_3 = L11_3.width
        L11_3 = L11_3 / 5
        if L0_3 < L11_3 then
          L11_3 = L4_3.widget
          L11_3 = L11_3.position
          L11_3 = L11_3.left
          L12_3 = L20_1
          L5_3 = L11_3 - L12_3
          L11_3 = A0_2.scroll_w
          L11_3 = L11_3.scroll
          L0_3 = L5_3 - L11_3
        else
          L0_3 = L0_3 - L9_3
        end
      end
      L10_3 = L4_3.widget
      L10_3 = L10_3.position
      L10_3 = L10_3.left
      L11_3 = L20_1
      L5_3 = L10_3 - L11_3
      L10_3 = A0_2.scroll_w
      L10_3 = L10_3.scroll
      L0_3 = L5_3 - L10_3
      while 3 < L0_3 do
        L10_3 = coroutine
        L10_3 = L10_3.yield
        L10_3 = L10_3()
        L11_3 = A0_2.scroll_w
        L12_3 = A0_2.scroll_w
        L12_3 = L12_3.scroll
        L13_3 = L8_3 * L10_3
        L12_3 = L12_3 + L13_3
        L11_3.scroll = L12_3
        L11_3 = A0_2
        L12_3 = L11_3
        L11_3 = L11_3.update_visual
        L11_3(L12_3)
        L11_3 = L4_3.widget
        L11_3 = L11_3.position
        L11_3 = L11_3.left
        L12_3 = L20_1
        L5_3 = L11_3 - L12_3
        L11_3 = A0_2.scroll_w
        L11_3 = L11_3.scroll
        L0_3 = L5_3 - L11_3
      end
      L10_3 = A0_2.scroll_w
      L10_3.scroll = L5_3
      L10_3 = A0_2
      L11_3 = L10_3
      L10_3 = L10_3.update_visual
      L10_3(L11_3)
      L10_3 = L0_1.pause
      L11_3 = 0.2
      L10_3(L11_3)
      L11_3 = L4_3
      L10_3 = L4_3.update_widget
      L12_3 = true
      L10_3(L11_3, L12_3)
      L10_3 = L0_1.pause
      L11_3 = 0.5
      L10_3(L11_3)
      A0_2._animate_scroll_thread = nil
      A0_2._stop_anim = nil
      L10_3 = A0_2
      L11_3 = L10_3
      L10_3 = L10_3.update_scroll_status
      L10_3(L11_3)
      L10_3 = A0_2
      L11_3 = L10_3
      L10_3 = L10_3.state_button
      L12_3 = true
      L10_3(L11_3, L12_3)
    end
    
    L8_2 = L8_2(L9_2)
    A0_2._animate_scroll_thread = L8_2
  end
  L8_2 = application
  L8_2 = L8_2.stat
  L9_2 = L8_2
  L8_2 = L8_2.spent
  L10_2 = {}
  L11_2 = L3_1.currency
  L11_2 = L11_2._tostring
  L11_2 = L11_2[A1_2]
  L10_2.currency = L11_2
  L10_2.amount = A2_2
  L10_2.mechanics = L4_2
  L11_2 = A3_2 - A2_2
  L10_2.value = L11_2
  L8_2(L9_2, L10_2)
end

L16_1.action_roll = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.fortune
  L4_2 = L2_2
  L3_2 = L2_2.get_need_progress
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = math
  L4_2 = L4_2.min
  L6_2 = L2_2
  L5_2 = L2_2.get_progress
  L8_2 = L1_2
  L7_2 = L1_2.server_time
  L7_2, L8_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2 * 10
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "progress_bar"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_2 * 10
  L6_2.progressRange = L7_2
  L7_2 = Sandbox
  L7_2 = L7_2.LuaThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L5_2
    L1_3 = L6_2.progressPosition
    L0_3 = L0_3 - L1_3
    L1_3 = math
    L1_3 = L1_3.abs
    L2_3 = L0_3 / 5
    L1_3 = L1_3(L2_3)
    if 0 <= L0_3 then
      L2_3 = 1
      if L2_3 then
        goto lbl_14
      end
    end
    L2_3 = -1
    ::lbl_14::
    while true do
      L3_3 = L0_3 * L2_3
      if not (0 < L3_3) then
        break
      end
      L3_3 = coroutine
      L3_3 = L3_3.yield
      L3_3()
      L3_3 = L6_2.progressPosition
      L4_3 = L1_3 * L2_3
      L3_3 = L3_3 + L4_3
      L6_2.progressPosition = L3_3
      L3_3 = L1_3 * L2_3
      L0_3 = L0_3 - L3_3
      L3_3 = math
      L3_3 = L3_3.floor
      L4_3 = L6_2.progressPosition
      L4_3 = L4_3 / 10
      L3_3 = L3_3(L4_3)
      L4_3 = L6_2
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "progress_label"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = L3_3
      L6_3 = "/"
      L7_3 = L3_2
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3.caption = L5_3
    end
    L3_3 = L1_2.model
    L3_3 = L3_3.fortune
    L4_3 = L3_3
    L3_3 = L3_3.get_need_progress
    L5_3 = L1_2
    L6_3 = L5_3
    L5_3 = L5_3.server_time
    L5_3, L6_3, L7_3 = L5_3(L6_3)
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
    L3_2 = L3_3
    L3_3 = L6_2
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "progress_label"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L2_2
    L5_3 = L4_3
    L4_3 = L4_3.get_progress
    L6_3 = L1_2
    L7_3 = L6_3
    L6_3 = L6_3.server_time
    L6_3, L7_3 = L6_3(L7_3)
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    L5_3 = "/"
    L6_3 = L3_2
    L4_3 = L4_3 .. L5_3 .. L6_3
    L3_3.caption = L4_3
    L3_3 = A0_2._progress_chest_anim
    if L3_3 then
      L3_3 = L4_2
      L4_3 = L3_2
      if L3_3 >= L4_3 then
        L3_3 = A0_2._progress_chest_anim
        L4_3 = L3_3
        L3_3 = L3_3.play
        L5_3 = "chest_ready"
        L6_3 = true
        L3_3(L4_3, L5_3, L6_3)
      end
    end
    A0_2._animate_legend_progress_thread = nil
  end
  
  L7_2 = L7_2(L8_2)
  A0_2._animate_legend_progress_thread = L7_2
end

L16_1.animate_progress = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._animate_scroll_thread
  if not L2_2 then
    L2_2 = A0_2._on_execute_drop
    if not L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = L1_1.instance
  L3_2 = L2_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = "fortune"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.send_event
    L5_2 = "option_click"
    L6_2 = {}
    L6_2.mechanics = "video_adv"
    L7_2 = L18_1
    L6_2.k1 = L7_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = L1_1.instance
    L3_2 = L3_2.video_ad
    L4_2 = L3_2
    L3_2 = L3_2.show_ad
    L5_2 = L18_1
    L6_2 = {}
    L3_2(L4_2, L5_2, L6_2)
  else
    L3_2 = L2_2.model
    L3_2 = L3_2.video_ad
    L3_2 = L3_2.fortune
    L5_2 = L3_2
    L4_2 = L3_2.get_lost_time
    L7_2 = L2_2
    L6_2 = L2_2.server_time
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_2 = ""
    if L4_2 and 0 <= L4_2 then
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["fortune.video.popup"]
      L9_2 = L15_1.timediff_tostring
      L10_2 = L4_2
      L9_2 = L9_2(L10_2)
      L7_2.time = L9_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2 = L6_2
    else
      L6_2 = TRSTR
      L5_2 = L6_2["video_offer.not_available"]
    end
    L7_2 = A0_2
    L6_2 = A0_2.show_popup
    L8_2 = A1_2
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L16_1.on_video_click = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "video"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.video_ad
  L3_2 = L3_2.fortune
  L5_2 = L3_2
  L4_2 = L3_2.get_lost_time
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  if L4_2 then
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = "#{icon_camera}"
    L8_2 = L15_1.timediff_tostring
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 .. L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L1_2.caption = L5_2
    if L4_2 == 0 then
      A0_2.video_timer = nil
    end
  else
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["#{icon_camera}"]
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L1_2.caption = L5_2
  end
end

L16_1.update_video_timer = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "ui.scene_manager"
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.present
  L4_2 = "ArenaScene"
  L2_2(L3_2, L4_2)
end

L16_1.go_to_arena = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._scroll_start
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_visual
    L2_2(L3_2)
  end
  L2_2 = A0_2._animate_scroll_thread
  if L2_2 then
    L2_2 = A0_2._animate_scroll_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2._animate_legend_progress_thread
  if L2_2 then
    L2_2 = A0_2._animate_legend_progress_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L16_1.update = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2._animate_scroll_thread = nil
  L3_2 = Sandbox
  L3_2 = L3_2.LuaThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.check_window_click
    L2_3 = false
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.find_reward_item
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L1_3 = A0_2.items
      L1_3 = L1_3[L0_3]
      if L1_3 then
        goto lbl_16
      end
    end
    L1_3 = A0_2.items
    L1_3 = L1_3[1]
    ::lbl_16::
    while true do
      L2_3 = L1_3.is_visual
      if not L2_3 then
        break
      end
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3 = L2_3()
      L3_3 = A1_2
      L3_3 = L3_3 * L2_3
      L4_3 = A0_2.scroll_w
      L5_3 = A0_2.scroll_w
      L5_3 = L5_3.scroll
      L5_3 = L5_3 + L3_3
      L4_3.scroll = L5_3
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.update_visual
      L4_3(L5_3)
      L4_3 = math
      L4_3 = L4_3.min
      L5_3 = A1_2
      L6_3 = A2_2
      L6_3 = L6_3 * L2_3
      L5_3 = L5_3 + L6_3
      L6_3 = 1200
      L4_3 = L4_3(L5_3, L6_3)
      A1_2 = L4_3
    end
    L2_3 = L1_3.widget
    L2_3 = L2_3.position
    L2_3 = L2_3.left
    L3_3 = L20_1
    L2_3 = L2_3 - L3_3
    L3_3 = A0_2.scroll_w
    L3_3 = L3_3.scroll
    L3_3 = L2_3 - L3_3
    if L3_3 < 0 then
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.find_reward_item
      L4_3 = L4_3(L5_3)
      L0_3 = L4_3
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.find_swap_item
      L6_3 = L0_3
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.transfer_item
      L7_3 = L0_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.update_visual
      L5_3(L6_3)
    end
    L4_3 = L1_3.widget
    L4_3 = L4_3.position
    L4_3 = L4_3.left
    L5_3 = L20_1
    L2_3 = L4_3 - L5_3
    L4_3 = A0_2.scroll_w
    L4_3 = L4_3.scroll
    L3_3 = L2_3 - L4_3
    L4_3 = A0_2._element_size
    L5_3 = L17_1
    L4_3 = L4_3 + L5_3
    L5_3 = nil
    if 0 <= L3_3 then
      L5_3 = L3_3
    else
      L6_3 = A0_2._container
      L6_3 = L6_3.width
      L5_3 = L6_3 + L3_3
    end
    L6_3 = math
    L6_3 = L6_3.ceil
    L7_3 = A1_2
    L8_3 = A1_2
    L7_3 = L7_3 * L8_3
    L8_3 = A0_2._element_size
    L8_3 = L5_3 - L8_3
    L9_3 = L17_1
    L8_3 = L8_3 - L9_3
    L8_3 = 2 * L8_3
    L7_3 = L7_3 / L8_3
    L6_3 = L6_3(L7_3)
    L6_3 = -L6_3
    A2_2 = L6_3
    L6_3 = A0_2._element_size
    L7_3 = nil
    while L4_3 < L5_3 do
      L8_3 = coroutine
      L8_3 = L8_3.yield
      L8_3 = L8_3()
      L9_3 = math
      L9_3 = L9_3.max
      L10_3 = A1_2
      L11_3 = A2_2
      L11_3 = L11_3 * L8_3
      L10_3 = L10_3 + L11_3
      L11_3 = L6_3
      L9_3 = L9_3(L10_3, L11_3)
      A1_2 = L9_3
      L9_3 = A1_2
      L7_3 = L9_3 * L8_3
      L9_3 = A0_2.scroll_w
      L10_3 = A0_2.scroll_w
      L10_3 = L10_3.scroll
      L10_3 = L10_3 + L7_3
      L9_3.scroll = L10_3
      L9_3 = A0_2
      L10_3 = L9_3
      L9_3 = L9_3.update_visual
      L9_3(L10_3)
      L9_3 = A0_2._container
      L9_3 = L9_3.width
      L9_3 = L9_3 / 5
      if L5_3 < L9_3 then
        L9_3 = L1_3.widget
        L9_3 = L9_3.position
        L9_3 = L9_3.left
        L10_3 = L20_1
        L2_3 = L9_3 - L10_3
        L9_3 = A0_2.scroll_w
        L9_3 = L9_3.scroll
        L5_3 = L2_3 - L9_3
      else
        L5_3 = L5_3 - L7_3
      end
    end
    L8_3 = L1_3.widget
    L8_3 = L8_3.position
    L8_3 = L8_3.left
    L9_3 = L20_1
    L2_3 = L8_3 - L9_3
    L8_3 = A0_2.scroll_w
    L8_3 = L8_3.scroll
    L5_3 = L2_3 - L8_3
    while 3 < L5_3 do
      L8_3 = coroutine
      L8_3 = L8_3.yield
      L8_3 = L8_3()
      L9_3 = A0_2.scroll_w
      L10_3 = A0_2.scroll_w
      L10_3 = L10_3.scroll
      L11_3 = L6_3 * L8_3
      L10_3 = L10_3 + L11_3
      L9_3.scroll = L10_3
      L9_3 = A0_2
      L10_3 = L9_3
      L9_3 = L9_3.update_visual
      L9_3(L10_3)
      L9_3 = L1_3.widget
      L9_3 = L9_3.position
      L9_3 = L9_3.left
      L10_3 = L20_1
      L2_3 = L9_3 - L10_3
      L9_3 = A0_2.scroll_w
      L9_3 = L9_3.scroll
      L5_3 = L2_3 - L9_3
    end
    L8_3 = A0_2.scroll_w
    L8_3.scroll = L2_3
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.update_visual
    L8_3(L9_3)
    L8_3 = L0_1.pause
    L9_3 = 0.2
    L8_3(L9_3)
    L9_3 = L1_3
    L8_3 = L1_3.update_widget
    L10_3 = true
    L8_3(L9_3, L10_3)
    L8_3 = L0_1.pause
    L9_3 = 0.5
    L8_3(L9_3)
    A0_2._animate_scroll_thread = nil
    A0_2._stop_anim = nil
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.update_scroll_status
    L8_3(L9_3)
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.state_button
    L10_3 = true
    L8_3(L9_3, L10_3)
  end
  
  L3_2 = L3_2(L4_2)
  A0_2._animate_scroll_thread = L3_2
end

L16_1.stop_anim = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2._animate_scroll_thread
  if not L2_2 then
    L2_2 = A0_2._on_execute_drop
    if not L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.fortune
  L4_2 = L3_2
  L3_2 = L3_2.get_progress
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.fortune
  L5_2 = L4_2
  L4_2 = L4_2.get_need_progress
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  if L3_2 >= L4_2 then
    L5_2 = L4_1.fortune_take_progress_chest
    L6_2 = {}
    L5_2 = L5_2(L6_2)
    L6_2 = L1_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute_drop
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = L5_2.chest
      L8_2 = {}
      L9_2 = "fortune"
      L8_2.k1 = L3_2
      L10_2 = L7_2.type
      L8_2.k2 = L10_2
      L8_2[1] = L9_2
      L9_2 = application
      L9_2 = L9_2.stat
      L10_2 = L9_2
      L9_2 = L9_2.send_event
      L11_2 = "gain"
      L12_2 = L8_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = L5_1.stat_rewards
      L10_2 = L5_2.rewards
      L11_2 = L8_2
      L12_2 = {}
      L12_2.mechanics = "fortune_chest"
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "progress_chest_animation"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = {}
      L11_2 = L9_2.absolutePosition
      L11_2 = L11_2.left
      L12_2 = L9_2.width
      L12_2 = L12_2 / 2
      L11_2 = L11_2 + L12_2
      L12_2 = L9_2.absolutePosition
      L12_2 = L12_2.top
      L13_2 = L9_2.height
      L13_2 = L13_2 / 2
      L12_2 = L12_2 + L13_2
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L11_2 = require
      L12_2 = "window.campaign.chest_opening_modal"
      L11_2 = L11_2(L12_2)
      L12_2 = L11_2
      L13_2 = {}
      L14_2 = L7_2.type
      L13_2.type = L14_2
      L14_2 = L7_2.level
      L13_2.league = L14_2
      L13_2.chest_pos = L10_2
      L13_2.scale = 0.3
      L14_2 = {}
      L15_2 = L5_2.rewards
      L14_2[1] = L15_2
      L15_2 = L6_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L14_2 = L12_2
      L13_2 = L12_2.show
      L13_2(L14_2)
      L13_2 = A0_2._progress_chest_anim
      L14_2 = L13_2
      L13_2 = L13_2.play
      L15_2 = "static"
      L13_2(L14_2, L15_2)
      L14_2 = A0_2
      L13_2 = A0_2.animate_progress
      L13_2(L14_2)
    end
  else
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["fortune.chest_popup_info"]
    L6_2.count = L4_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L7_2 = A0_2
    L6_2 = A0_2.show_popup
    L8_2 = A1_2
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L16_1.on_legend_panel_click = L21_1
return L16_1
