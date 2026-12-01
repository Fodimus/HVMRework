local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.actions.bingo_titans.bingo_chest_opening_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_info_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.animation"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.defs"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L2_1
L12_1 = L12_1(L13_1)
L12_1.parent_visible = true
L12_1.name = "dont_miss_bingo_chest_modal"

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/bingo_titans/dont_miss_chest.layout"
  A0_2.timer = 0
  A0_2.icon_reskin = A1_2
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/bingo_titans/bingo_chest_locked.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards_back"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/bingo_titans/back_shadow.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.eventClickOutside
  
  function L3_2()
    local L0_3, L1_3
    A0_2.full_close = true
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_state
  L1_2(L2_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L4_2 = L2_2
  L3_2 = L2_2.get_chest_rewards
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_bingo_chest_level
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L6_2(L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L4_2 = #L3_2
  if 0 < L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "scroll_list"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "scroll_content"
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.destroyAllChilds
    L6_2(L7_2)
    L6_2 = 0
    L7_2 = 40
    L8_2 = 2
    L9_2 = L4_2.height
    L10_2 = L4_2.width
    L11_2 = ""
    L13_2 = L2_2
    L12_2 = L2_2.has_advance_donate_pass
    L15_2 = L1_2
    L14_2 = L1_2.server_time
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L14_2(L15_2)
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
    if L12_2 then
      L11_2 = "#67e600"
    end
    L12_2 = ipairs
    L13_2 = L3_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L18_2 = L5_2
      L17_2 = L5_2.createWidget
      L19_2 = "Widget"
      L20_2 = "PanelEmpty"
      L21_2 = MyGUI
      L21_2 = L21_2.IntCoord
      L22_2 = L6_2
      L23_2 = 0
      L24_2 = L7_2
      L25_2 = L7_2
      L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
      L22_2 = MyGUI
      L22_2 = L22_2.Align
      L23_2 = "Left Top"
      L22_2 = L22_2(L23_2)
      L23_2 = "reward_"
      L24_2 = L15_2
      L23_2 = L23_2 .. L24_2
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L16_2.color = L11_2
      L18_2 = L6_1.setup_button_click
      L19_2 = L17_2
      
      function L20_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = L7_1.get_reward_info
        L1_3 = L16_2
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L1_3 = L0_3.title
          if L1_3 then
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.show_popup
            L3_3 = L17_2
            L4_3 = L0_3.title
            L1_3(L2_3, L3_3, L4_3)
          end
        end
      end
      
      L18_2(L19_2, L20_2)
      L18_2 = L5_1.fill_event_reward
      L19_2 = L17_2
      L20_2 = L16_2
      L21_2 = {}
      L21_2.is_small = true
      L18_2(L19_2, L20_2, L21_2)
      L18_2 = L6_2 + L7_2
      L6_2 = L18_2 + L8_2
    end
    L12_2 = L6_2 - L8_2
    if L10_2 > L12_2 then
      L13_2 = math
      L13_2 = L13_2.floor
      L14_2 = L10_2 - L12_2
      L14_2 = L14_2 * 0.5
      L13_2 = L13_2(L14_2)
      L15_2 = L5_2
      L14_2 = L5_2.getChildCount
      L14_2 = L14_2(L15_2)
      L15_2 = 0
      L16_2 = L14_2 - 1
      L17_2 = 1
      for L18_2 = L15_2, L16_2, L17_2 do
        L20_2 = L5_2
        L19_2 = L5_2.getChildAt
        L21_2 = L18_2
        L19_2 = L19_2(L20_2, L21_2)
        L20_2 = MyGUI
        L20_2 = L20_2.IntPoint
        L21_2 = L19_2.left
        L21_2 = L21_2 + L13_2
        L22_2 = L19_2.top
        L20_2 = L20_2(L21_2, L22_2)
        L19_2.position = L20_2
      end
      L12_2 = L10_2
    end
    L13_2 = MyGUI
    L13_2 = L13_2.IntSize
    L14_2 = L12_2
    L15_2 = L9_2
    L13_2 = L13_2(L14_2, L15_2)
    L5_2.size = L13_2
    L13_2 = MyGUI
    L13_2 = L13_2.IntSize
    L14_2 = L12_2
    L15_2 = L9_2
    L13_2 = L13_2(L14_2, L15_2)
    L4_2.canvasSize = L13_2
  end
end

L12_1.fill_chest_rewards = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L8_1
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

L12_1.show_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_chest_rewards
  L1_2(L2_2)
  L1_2 = "locked"
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.bingo_titans
  L4_2 = L3_2.bingo_chest_level
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "wnd_caption"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["bingo_titans.chest_name_with_level"]
  L7_2.level = L4_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "pass_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/bingo_titans/"
  L9_2 = A0_2.icon_reskin
  L10_2 = "/icon_pass_gold.nxi"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L6_2 = L3_2
  L5_2 = L3_2.has_advance_donate_pass
  L8_2 = L2_2
  L7_2 = L2_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  if L5_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "refresh_button"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "pass_button"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "open_button"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "pass_icon"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L1_2 = "normal"
    L5_2 = "purple_glow.nxa"
    L6_2 = L9_1.load_skeleton_animation
    L7_2 = {}
    L7_2.scale = 0.2
    L8_2 = "/images/animations/"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2.skelet = L8_2
    L7_2.shared = true
    L6_2 = L6_2(L7_2)
    L7_2 = A0_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.AddThread
    L9_2 = L6_2.controller
    L7_2(L8_2, L9_2)
    L7_2 = Sandbox
    L7_2 = L7_2.Container
    L7_2 = L7_2()
    L8_2 = L6_2.controller
    L9_2 = L8_2
    L8_2 = L8_2.StartAnimation
    L10_2 = "Start"
    L11_2 = 0
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "anim_scene_w"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.object = L7_2
    L9_2 = L7_2
    L8_2 = L7_2.AddObject
    L10_2 = L6_2.container
    L8_2(L9_2, L10_2)
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "dont_miss_caption"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = TRSTR
    L9_2 = L9_2["bingo_titans.dont_miss_chest_advanced_pass"]
    L8_2.caption = L9_2
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "dont_miss_rewards"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = TRSTR
    L9_2 = L9_2["bingo_titans.congratulate_advanced_pass"]
    L8_2.caption = L9_2
  else
    L6_2 = L3_2
    L5_2 = L3_2.has_donate_pass
    L8_2 = L2_2
    L7_2 = L2_2.server_time
    L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    if L5_2 then
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "pass_button"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = TRSTR
      L6_2 = L6_2.bingo_titans_upgrade_neutral
      L5_2.caption = L6_2
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "refresh_button"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = TRSTR
      L6_2 = L6_2["chest_info.open"]
      L5_2.caption = L6_2
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "pass_icon"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = application
      L6_2 = L6_2.resources
      L7_2 = L6_2
      L6_2 = L6_2.GetDelayedImage
      L8_2 = "gamedata/art/bingo_titans/"
      L9_2 = A0_2.icon_reskin
      L10_2 = "/icon_pass_advanced.nxi"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.image = L6_2
      L1_2 = "normal"
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "dont_miss_caption"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = TRSTR
      L6_2 = L6_2["bingo_titans.dont_miss_chest_normal_pass"]
      L5_2.caption = L6_2
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "dont_miss_rewards"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["bingo_titans.congratulate_normal_pass"]
      L9_2 = L11_1.bingo_titans_settings
      L9_2 = L9_2.advanced_chest_coef
      L7_2.coef = L9_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.caption = L6_2
    else
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "dont_miss_caption"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = TRSTR
      L6_2 = L6_2["bingo_titans.dont_miss_chest_no_pass"]
      L5_2.caption = L6_2
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "dont_miss_rewards"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = TRSTR
      L6_2 = L6_2["bingo_titans.congratulate_no_pass"]
      L5_2.caption = L6_2
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "chest_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/bingo_titans/bingo_chest_"
  L9_2 = L1_2
  L10_2 = ".nxi"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
end

L12_1.update_state = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = require
    L1_3 = "window.choose_pass.choose_bingo_titans_pass"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_state
    L1_3(L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L12_1.on_pass_button_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.open_and_refresh
  L2_2(L3_2)
end

L12_1.on_refresh_button_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.open_and_refresh
  L2_2(L3_2)
end

L12_1.on_open_button_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L1_1.instance
    L1_3 = L0_3.model
    L1_3 = L1_3.actions
    L1_3 = L1_3.bingo_titans
    L3_3 = L1_3
    L2_3 = L1_3.has_donate_pass
    L4_3 = L1_1.instance
    L5_3 = L4_3
    L4_3 = L4_3.server_time
    L4_3, L5_3 = L4_3(L5_3)
    L2_3 = L2_3(L3_3, L4_3, L5_3)
    if L2_3 then
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.collect_chest
      L2_3(L3_3)
    end
    A0_2.need_refresh = true
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.close
    L2_3(L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L12_1.open_and_refresh = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.instance
  L2_2 = L3_1.open_bingo_chest
  L3_2 = {}
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.execute_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.bingo_titans
  L5_2 = {}
  L5_2.mechanics = "bingo_chest"
  L6_2 = L4_2.bingo_chest_level
  L5_2.k1 = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.has_advance_donate_pass
  L9_2 = L1_2
  L8_2 = L1_2.server_time
  L8_2, L9_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2 = 2
    if L6_2 then
      goto lbl_28
    end
  end
  L6_2 = 1
  ::lbl_28::
  L5_2.k2 = L6_2
  L6_2 = L10_1.stat_rewards
  L7_2 = L2_2.rewards
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L4_1
  L7_2 = {}
  L8_2 = {}
  L8_2.type = "bingo_chest"
  L8_2.scale = 0.3
  L7_2[1] = L8_2
  L8_2 = {}
  L9_2 = L2_2.rewards
  L8_2[1] = L9_2
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.show
  L7_2(L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.wait_close
  L7_2(L8_2)
end

L12_1.collect_chest = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L12_1.on_close = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.full_close = true
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L12_1.on_close_button_MouseButtonClick = L13_1
return L12_1
