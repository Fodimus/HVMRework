local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.reward_popup"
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
L12_1 = "utils.animation"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.vip.vip_shop_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.notification_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.actions.story_event.pass_panel"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "story_event_modal"

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/story_event/story_event_window.layout"
  L1_2 = {}
  A0_2._item_animation = L1_2
  A0_2._pass_animation = false
  A0_2._time = 1
  L1_2 = {}
  A0_2._book_art = L1_2
  L1_2 = {}
  A0_2._containers = L1_2
end

L15_1._init = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._time
  if 1 < L3_2 then
    L3_2 = A0_2._time
    L3_2 = L3_2 - 1
    A0_2._time = L3_2
    L3_2 = A0_2._action_info
    L3_2 = L3_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    L3_2 = L3_2 - L2_2
    if L3_2 < 0 then
      A0_2._need_close = true
    end
  end
  L3_2 = A0_2._need_close
  if L3_2 then
    L3_2 = A0_2._lock_close
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.close
      L3_2(L4_2)
    end
  end
end

L15_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.story_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.def
    if L4_2 then
      L4_2 = L3_2.end_at
      if L2_2 < L4_2 then
        L4_2 = L3_2
        L5_2 = L1_2.model
        L5_2 = L5_2.actions
        L5_2 = L5_2.story_event
        L6_2 = L5_2
        L5_2 = L5_2.get_main_rewards
        L7_2 = L2_2
        L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
        return L4_2, L5_2, L6_2, L7_2
    end
  end
  else
    L4_2 = nil
    return L4_2
  end
end

L15_1.get_action_info = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = "story_event"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.reward_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_action_info
  L1_2, L2_2 = L1_2(L2_2)
  A0_2._rewards = L2_2
  A0_2._action_info = L1_2
  L1_2 = A0_2._action_info
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
  L1_2 = L14_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.pass_info_block = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_earned_stars
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "start_counter"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L4_2 = " "
  L5_2 = TRSTR
  L5_2 = L5_2.icon_star
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.caption = L3_2
  L2_2 = A0_2.pass_info_block
  L3_2 = L2_2
  L2_2 = L2_2.fill
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.draw_rewards
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_list
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.scroll_to_current
  L2_2(L3_2)
end

L15_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.pass_info_block
  L3_2 = L2_2
  L2_2 = L2_2.get_offset
  L2_2 = L2_2(L3_2)
  L3_2 = 52
  L4_2 = 80
  L5_2 = 116
  L6_2 = L5_2
  L7_2 = nil
  L8_2 = math
  L8_2 = L8_2.min
  L10_2 = A0_2
  L9_2 = A0_2.get_earned_stars
  L9_2 = L9_2(L10_2)
  L10_2 = L4_1.story_event_settings
  L10_2 = L10_2.max_stars_count
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = nil
  L10_2 = 4
  L11_2 = ipairs
  L12_2 = A0_2._rewards
  L12_2 = L12_2.free
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.progress_target
    if L8_2 <= L16_2 and not L7_2 then
      L7_2 = L6_2
      if L9_2 then
        L16_2 = L15_2.progress_target
        L17_2 = L9_2.progress_target
        L16_2 = L16_2 - L17_2
        L17_2 = L9_2.progress_target
        L17_2 = L8_2 - L17_2
        L18_2 = L17_2 * L4_2
        L18_2 = L18_2 / L16_2
        L19_2 = L15_2.progress_target
        if L19_2 == L8_2 then
          L19_2 = L15_2.before_art
          if L19_2 then
            L19_2 = L7_2 + L4_2
            L7_2 = L19_2 + L5_2
          else
            L19_2 = L4_2 / 2
            L7_2 = L7_2 + L19_2
          end
        else
          L19_2 = L9_2.before_art
          if L19_2 then
            L19_2 = L4_2 / 2
            L19_2 = L17_2 * L19_2
            L18_2 = L19_2 / L16_2
            L7_2 = L7_2 + L18_2
          else
            L19_2 = L7_2 + L18_2
            L20_2 = L4_2 / 2
            L7_2 = L19_2 - L20_2
          end
        end
      else
        L16_2 = L4_2 / 2
        L17_2 = L15_2.progress_target
        L16_2 = L16_2 / L17_2
        L16_2 = L8_2 * L16_2
        L7_2 = L7_2 + L16_2
      end
    else
      L9_2 = L15_2
    end
    L16_2 = L6_2 + L4_2
    L17_2 = L15_2.before_art
    L17_2 = L5_2 or L17_2
    if not L17_2 or not L5_2 then
      L17_2 = 0
    end
    L6_2 = L16_2 + L17_2
  end
  L11_2 = {}
  L12_2 = L3_2 + L6_2
  L12_2 = L12_2 + L2_2
  L13_2 = L1_2.canvasSize
  L13_2 = L13_2.height
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L1_2.canvasSize = L11_2
  L12_2 = L1_2
  L11_2 = L1_2.findWidget
  L13_2 = "list"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L2_2 + L3_2
  L14_2 = L11_2.top
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.position = L12_2
  L12_2 = {}
  L13_2 = L5_2 + L6_2
  L14_2 = L1_2.size
  L14_2 = L14_2.height
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.size = L12_2
  L13_2 = L1_2
  L12_2 = L1_2.findWidget
  L14_2 = "progress"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = {}
  L14_2 = L3_2 + L2_2
  L14_2 = L14_2 + L6_2
  L14_2 = L14_2 - L10_2
  L15_2 = L12_2.position
  L15_2 = L15_2.left
  L14_2 = L14_2 - L15_2
  L15_2 = L12_2.size
  L15_2 = L15_2.height
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.size = L13_2
  L14_2 = L12_2
  L13_2 = L12_2.findWidget
  L15_2 = "track"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = {}
  L15_2 = L3_2 + L2_2
  L16_2 = L12_2.position
  L16_2 = L16_2.left
  L15_2 = L15_2 - L16_2
  L15_2 = L15_2 + L7_2
  L16_2 = L13_2.size
  L16_2 = L16_2.height
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.size = L14_2
end

L15_1.setup_list = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.story_event
  L3_2 = L1_2
  L2_2 = L1_2.has_reward
  L4_2 = L2_1.instance
  L5_2 = A0_2._earned_stars
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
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
  L6_2 = L6_2[L3_2]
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
    L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2)
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = -L9_2
    L10_2 = 0
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.scrollPos = L8_2
  else
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "track"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L5_2.left
    L9_2 = L7_2.size
    L9_2 = L9_2.width
    L8_2 = L8_2 + L9_2
    L9_2 = L4_2.width
    L8_2 = L8_2 - L9_2
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = math
    L10_2 = L10_2.max
    L11_2 = 0
    L12_2 = math
    L12_2 = L12_2.min
    L13_2 = L4_2.canvasSize
    L13_2 = L13_2.width
    L14_2 = L4_2.width
    L13_2 = L13_2 - L14_2
    L14_2 = L8_2
    L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = -L10_2
    L11_2 = 0
    L9_2 = L9_2(L10_2, L11_2)
    L4_2.scrollPos = L9_2
  end
end

L15_1.scroll_to_current = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_action_info
  L1_2, L2_2 = L1_2(L2_2)
  A0_2._rewards = L2_2
  A0_2._action_info = L1_2
  L1_2 = A0_2._action_info
  if L1_2 then
    L1_2 = A0_2.pass_info_block
    L2_2 = L1_2
    L1_2 = L1_2.fill
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.setup_list
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.update_rewards
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L15_1.on_show_modal = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L2_2.x = 0
  L4_2 = A0_2
  L3_2 = A0_2.set_book_art
  L5_2 = L1_2
  L6_2 = 1
  L7_2 = L2_2
  L8_2 = 0
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = 2
  L4_2 = 1
  L5_2 = A0_2._rewards
  L5_2 = L5_2.free
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.set_rewards_cell
    L10_2 = L1_2
    L11_2 = L2_2
    L12_2 = L7_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = A0_2._rewards
    L8_2 = L8_2.free
    L8_2 = L8_2[L7_2]
    L8_2 = L8_2.before_art
    if L8_2 then
      L8_2 = A0_2._rewards
      L8_2 = L8_2.free
      L8_2 = L8_2[L7_2]
      L8_2 = L8_2.progress_target
      L10_2 = A0_2
      L9_2 = A0_2.get_earned_stars
      L9_2 = L9_2(L10_2)
      L8_2 = L8_2 - L9_2
      L10_2 = A0_2
      L9_2 = A0_2.set_book_art
      L11_2 = L1_2
      L12_2 = L3_2
      L13_2 = L2_2
      L14_2 = L8_2
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
      L3_2 = L3_2 + 1
    end
  end
end

L15_1.draw_rewards = L16_1
L16_1 = {}
L17_1 = 6
L18_1 = 2
L19_1 = 3
L20_1 = 4
L21_1 = 5
L22_1 = 1
L23_1 = 7
L24_1 = 8
L25_1 = 9
L26_1 = 10
L16_1[1] = L17_1
L16_1[2] = L18_1
L16_1[3] = L19_1
L16_1[4] = L20_1
L16_1[5] = L21_1
L16_1[6] = L22_1
L16_1[7] = L23_1
L16_1[8] = L24_1
L16_1[9] = L25_1
L16_1[10] = L26_1

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = 0 < A4_2
  L6_2 = A0_2._book_art
  L6_2 = L6_2[A2_2]
  if not L6_2 then
    L7_2 = MyGUI
    L7_2 = L7_2.LayoutManager
    L7_2 = L7_2.getInstancePtr
    L7_2 = L7_2()
    L8_2 = L7_2
    L7_2 = L7_2.loadLayout
    L9_2 = "ui/story_event/book_art.layout"
    L10_2 = ""
    L11_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L6_2 = L7_2[1]
    L7_2 = A0_2._book_art
    L7_2[A2_2] = L6_2
    L7_2 = L5_1.setup_button_click
    L9_2 = L6_2
    L8_2 = L6_2.findWidget
    L10_2 = "art"
    L8_2 = L8_2(L9_2, L10_2)
    
    function L9_2()
      local L0_3, L1_3, L2_3
      L0_3 = L5_2
      if not L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.open_book
        L2_3 = A2_2
        L0_3(L1_3, L2_3)
      end
    end
    
    L7_2(L8_2, L9_2)
    L7_2 = L5_1.setup_button_click
    L9_2 = L6_2
    L8_2 = L6_2.findWidget
    L10_2 = "anim_art"
    L8_2 = L8_2(L9_2, L10_2)
    
    function L9_2()
      local L0_3, L1_3, L2_3
      L0_3 = L5_2
      if not L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.open_book
        L2_3 = A2_2
        L0_3(L1_3, L2_3)
      end
    end
    
    L7_2(L8_2, L9_2)
  end
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "anim_art"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L6_2
  L8_2 = L6_2.findWidget
  L10_2 = "art"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L16_1[A2_2]
  if L5_2 then
    L10_2 = "art_lock.nxi"
    if L10_2 then
      goto lbl_49
    end
  end
  L10_2 = "art_"
  L11_2 = L9_2
  L12_2 = ".nxi"
  L10_2 = L10_2 .. L11_2 .. L12_2
  ::lbl_49::
  if not L5_2 then
    L8_2.visible = false
    L7_2.visible = true
    L11_2 = L5_1.create_delayed_container
    L12_2 = {}
    L13_2 = {}
    L14_2 = 40
    L15_2 = 80
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.pos = L13_2
    L11_2 = L11_2(L12_2)
    L7_2.object = L11_2
    L13_2 = L11_2
    L12_2 = L11_2.GetTransformModificator
    L12_2 = L12_2(L13_2)
    L13_2 = Sandbox
    L13_2 = L13_2.Vector2f
    L14_2 = 1
    L15_2 = 2
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.Translate = L13_2
    L13_2 = L11_1.load_skeleton_animation
    L14_2 = {}
    L15_2 = "/images/animations/story_event_ch_"
    L16_2 = L9_2
    L17_2 = ".nxa"
    L15_2 = L15_2 .. L16_2 .. L17_2
    L14_2.skelet = L15_2
    L14_2.shared = true
    L14_2.scale = 0.436
    L13_2 = L13_2(L14_2)
    L14_2 = A0_2.thread
    L15_2 = L14_2
    L14_2 = L14_2.AddThread
    L16_2 = L13_2.controller
    L14_2(L15_2, L16_2)
    L14_2 = L13_2.controller
    L15_2 = L14_2
    L14_2 = L14_2.StartAnimation
    L16_2 = "Loop"
    L17_2 = 0
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L11_2
    L14_2 = L11_2.AddObject
    L16_2 = L13_2.container
    L14_2(L15_2, L16_2)
  else
    L8_2.visible = true
    L7_2.visible = false
    L11_2 = application
    L11_2 = L11_2.resources
    L12_2 = L11_2
    L11_2 = L11_2.GetDelayedImage
    L13_2 = "gamedata/art/story_event/chapters/"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L8_2.image = L11_2
  end
  L12_2 = L6_2
  L11_2 = L6_2.findWidget
  L13_2 = "read_lb"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = not L5_2
  L11_2.visible = L12_2
  L12_2 = {}
  L13_2 = A3_2.x
  L14_2 = 0
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L6_2.position = L12_2
  L12_2 = A3_2.x
  L13_2 = L6_2.size
  L13_2 = L13_2.width
  L12_2 = L12_2 + L13_2
  A3_2.x = L12_2
end

L15_1.set_book_art = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "window.actions.story_event.story_event_book_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L15_1.open_book = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A1_2
  L4_2 = A1_2.createWidget
  L6_2 = "Widget"
  L7_2 = "PanelEmpty"
  L8_2 = MyGUI
  L8_2 = L8_2.IntCoord
  L9_2 = A2_2.x
  L10_2 = 0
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

L15_1.set_rewards_cell = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_action_info
  L2_2, L3_2 = L2_2(L3_2)
  _ = L3_2
  A0_2._action_info = L2_2
  L2_2 = A0_2._action_info
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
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

L15_1.update_rewards = L17_1

function L17_1(A0_2, A1_2, A2_2)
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
  L7_2 = L2_1.instance
  L9_2 = L7_2
  L8_2 = L7_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L7_2.model
  L9_2 = L9_2.actions
  L9_2 = L9_2.story_event
  L11_2 = L9_2
  L10_2 = L9_2.is_trophy_reward_taken
  L12_2 = L5_2.num
  L13_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L12_2 = L9_2
  L11_2 = L9_2.is_trophy_reward_taken
  L13_2 = L6_2.num
  L14_2 = L8_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = L10_2 or L12_2
  if not L10_2 then
    L12_2 = L11_2
  end
  if not L12_2 then
    L14_2 = A1_2
    L13_2 = A1_2.findWidget
    L15_2 = "stars"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L5_1.setup_button_click
    L15_2 = L13_2
    
    function L16_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_notification_popup
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3["story_event.stars_info"]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L14_2(L15_2, L16_2)
  end
end

L15_1.setup_container = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.extra_reward_type
  L1_2 = L1_2._tostring
  L2_2 = A0_2.type
  L1_2 = L1_2[L2_2]
  L2_2 = {}
  L2_2.string_type = L1_2
  L3_2 = A0_2.type
  L2_2.type = L3_2
  L3_2 = A0_2.id
  L2_2.id = L3_2
  L3_2 = A0_2.amount
  L2_2.amount = L3_2
  L3_2 = A0_2.tag
  L2_2.tag = L3_2
  L3_2 = A0_2.progress_target
  L2_2.progress_target = L3_2
  L3_2 = A0_2.need_donate
  L2_2.need_donate = L3_2
  L3_2 = L2_2.string_type
  if L3_2 == "none" then
    L3_2 = A0_2.tag
    if L3_2 then
      L3_2 = A0_2.tag
      if L3_2 ~= "" then
        L3_2 = A0_2.tag
        L2_2.chest_type = L3_2
      end
    end
  end
  return L2_2
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "take_button"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.click_item
    L3_3 = L3_2
    L4_3 = A2_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L17_1
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_1.setup_button_click
  L7_2 = L3_2
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_reward_click
    L2_3 = L3_2
    L3_3 = L5_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L6_2(L7_2, L8_2)
end

L15_1.setup_reward = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward_donate_item_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "reward_item_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.story_event
  L8_2 = A0_2._rewards
  L8_2 = L8_2.free
  L8_2 = L8_2[A2_2]
  L9_2 = A0_2._rewards
  L9_2 = L9_2.donate
  L9_2 = L9_2[A2_2]
  L11_2 = L7_2
  L10_2 = L7_2.is_trophy_reward_taken
  L12_2 = L9_2.num
  L13_2 = L6_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L12_2 = L7_2
  L11_2 = L7_2.is_trophy_reward_taken
  L13_2 = L8_2.num
  L14_2 = L6_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = L10_2 or L12_2
  if not L10_2 then
    L12_2 = L11_2
  end
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "star_count"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L8_2.progress_target
  L15_2 = TRSTR
  L15_2 = L15_2.icon_star
  L14_2 = L14_2 .. L15_2
  L13_2.caption = L14_2
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "tick_cell"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.visible = L12_2
  L15_2 = not L12_2
  L13_2.visible = L15_2
  L16_2 = A1_2
  L15_2 = A1_2.findWidget
  L17_2 = "pass_icon"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L9_2.need_donate
  L18_2 = L7_2
  L17_2 = L7_2.get_advanced_pass_donate_id
  L17_2 = L17_2(L18_2)
  L16_2 = L16_2 == L17_2
  if L16_2 then
    L17_2 = "advanced_pass_icon"
    if L17_2 then
      goto lbl_60
    end
  end
  L17_2 = "pass_icon"
  ::lbl_60::
  L18_2 = A0_2._item_animation
  L18_2 = L18_2[A2_2]
  if not L18_2 and L16_2 then
    L18_2 = L5_1.create_legend_animation
    L19_2 = A1_2
    L20_2 = A0_2.thread
    L21_2 = {}
    L21_2.scale = 0.4
    L18_2(L19_2, L20_2, L21_2)
    L18_2 = A0_2._item_animation
    L18_2[A2_2] = true
  end
  L18_2 = application
  L18_2 = L18_2.resources
  L19_2 = L18_2
  L18_2 = L18_2.GetDelayedImage
  L20_2 = "gamedata/art/story_event/"
  L21_2 = L17_2
  L22_2 = "_mini.nxi"
  L20_2 = L20_2 .. L21_2 .. L22_2
  L18_2 = L18_2(L19_2, L20_2)
  L15_2.image = L18_2
  L19_2 = A0_2
  L18_2 = A0_2.update_reward
  L20_2 = L3_2
  L21_2 = L9_2
  L22_2 = L10_2
  L18_2(L19_2, L20_2, L21_2, L22_2)
  L19_2 = A0_2
  L18_2 = A0_2.update_reward
  L20_2 = L4_2
  L21_2 = L8_2
  L22_2 = L11_2
  L18_2(L19_2, L20_2, L21_2, L22_2)
  L18_2 = A0_2._containers
  L19_2 = L8_2.num
  L18_2[L19_2] = A1_2
  L18_2 = A0_2._containers
  L19_2 = L9_2.num
  L18_2[L19_2] = A1_2
end

L15_1.update_container = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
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
  L7_2 = L6_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.story_event
  L9_2 = L7_2
  L8_2 = L7_2.can_take_reward
  L10_2 = L6_2
  L11_2 = A2_2
  L13_2 = A0_2
  L12_2 = A0_2.get_earned_stars
  L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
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
  elseif L9_2 == "doesnt have pass" or L9_2 == "doesnt have advance pass" then
    L5_2.visible = true
    if L9_2 == "doesnt have advance pass" then
      L11_2 = L7_2
      L10_2 = L7_2.has_donate_pass
      L13_2 = L6_2
      L12_2 = L6_2.server_time
      L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      if not L10_2 then
        L5_2.visible = false
      end
    end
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
  L10_2 = L17_1
  L11_2 = A2_2
  L10_2 = L10_2(L11_2)
  A1_2.inheritsPick = true
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "reward"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L6_1.fill_event_reward
  L13_2 = L11_2
  L14_2 = L10_2
  L15_2 = {}
  L15_2.is_small = true
  L15_2.disabled = A3_2
  L15_2.hide_tick = true
  L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
end

L15_1.update_reward = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L2_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.story_event
  L6_2 = L3_2
  L5_2 = L3_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_earned_stars
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.has_donate_pass
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2
  L8_2 = L4_2.has_advance_donate_pass
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A2_2.need_donate
  if not L9_2 or L7_2 or L8_2 then
    L9_2 = A2_2.need_donate
    L11_2 = L4_2
    L10_2 = L4_2.get_advanced_pass_donate_id
    L10_2 = L10_2(L11_2)
    if L9_2 ~= L10_2 then
      goto lbl_35
    end
    L10_2 = L4_2
    L9_2 = L4_2.has_advance_donate_pass
    L11_2 = L5_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      goto lbl_35
    end
  end
  L10_2 = A0_2
  L9_2 = A0_2.show_pass_modal
  L9_2(L10_2)
  do return end
  ::lbl_35::
  L9_2 = A2_2.progress_target
  if L6_2 >= L9_2 then
    L10_2 = A0_2
    L9_2 = A0_2.start_thread
    
    function L11_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = L8_1.story_event_take_reward
      L1_3 = {}
      L2_3 = A2_2.num
      L1_3.reward_id = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L2_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.execute_drop
      L3_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L2_3 = L0_3.rewards
        if L2_3 then
          L2_3 = L7_2
          if L2_3 then
            L2_3 = L8_2
            if L2_3 then
              L2_3 = 2
              if L2_3 then
                goto lbl_28
              end
            end
            L2_3 = 1
            if L2_3 then
              goto lbl_28
            end
          end
          L2_3 = 0
          ::lbl_28::
          L3_3 = {}
          L3_3.mechanics = "story_event"
          L3_3.k1 = L2_3
          L4_3 = A2_2.num
          L3_3.k2 = L4_3
          L4_3 = L9_1.stat_rewards
          L5_3 = L0_3.rewards
          L6_3 = L3_3
          L7_3 = {}
          L7_3.mechanics = "story_event"
          L4_3(L5_3, L6_3, L7_3)
        end
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.drop_rewards
        L4_3 = A1_2
        L5_3 = L1_3
        L6_3 = nil
        L7_3 = nil
        L8_3 = L0_3
        L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.update_rewards
        L2_3(L3_3)
      end
    end
    
    L9_2(L10_2, L11_2)
  end
end

L15_1.click_item = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if A3_2 then
    L6_2 = A0_2.pass_info_block
    L7_2 = L6_2
    L6_2 = L6_2.drop_gems
    L8_2 = A2_2
    L6_2(L7_2, L8_2)
  else
    L6_2 = A5_2.chests
    if L6_2 then
      L6_2 = A5_2.chests
      L6_2 = #L6_2
      if 0 < L6_2 then
        L6_2 = {}
        L7_2 = {}
        L8_2 = ipairs
        L9_2 = A5_2.chests
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          L13_2 = L12_2.rewards
          L14_2 = {}
          L14_2.scale = 0.18
          L15_2 = L5_1.absolute_center
          L16_2 = A1_2
          L15_2 = L15_2(L16_2)
          L14_2.chest_pos = L15_2
          L15_2 = L12_2.type
          L14_2.type = L15_2
          L15_2 = L12_2.level
          L14_2.league = L15_2
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L6_2
          L17_2 = L14_2
          L15_2(L16_2, L17_2)
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L7_2
          L17_2 = L13_2
          L15_2(L16_2, L17_2)
        end
        L9_2 = A0_2
        L8_2 = A0_2.multi_animate_open
        L10_2 = L7_2
        L11_2 = A2_2
        L12_2 = L6_2
        L8_2(L9_2, L10_2, L11_2, L12_2)
    end
    else
      L6_2 = L5_1.drop_rewards_widget
      L7_2 = A1_2
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
  end
  L7_2 = A2_2
  L6_2 = A2_2.free
  L6_2(L7_2)
end

L15_1.drop_rewards = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = require
  L5_2 = "window.offers_shop.multy_chest_opening_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = A3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
end

L15_1.multi_animate_open = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = L10_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A2_2.progress_target
  L6_2 = A0_2
  L5_2 = A0_2.get_earned_stars
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 - L5_2
  L5_2 = nil
  L6_2 = L2_1.instance
  L7_2 = L6_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.story_event
  L9_2 = L6_2
  L8_2 = L6_2.server_time
  L8_2 = L8_2(L9_2)
  L10_2 = L7_2
  L9_2 = L7_2.has_advance_donate_pass
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L7_2
  L10_2 = L7_2.has_donate_pass
  L12_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L7_2
  L11_2 = L7_2.get_advanced_pass_donate_id
  L11_2 = L11_2(L12_2)
  L13_2 = L7_2
  L12_2 = L7_2.get_pass_donate_id
  L12_2 = L12_2(L13_2)
  if 0 < L4_2 then
    L13_2 = "#0fe7ff"
    L14_2 = L0_1.format
    L15_2 = {}
    L16_2 = TRSTR
    L16_2 = L16_2["story_event.reward_stars_left"]
    L17_2 = "#ffffff"
    L18_2 = TRSTR
    L18_2 = L18_2.icon_star
    L19_2 = "#0fe7ff"
    L17_2 = L17_2 .. L18_2 .. L19_2
    L15_2.icon_star = L17_2
    L15_2.count = L4_2
    L15_2[1] = L16_2
    L14_2 = L14_2(L15_2)
    L5_2 = L13_2 .. L14_2
    L13_2 = A2_2.need_donate
    if L13_2 == L12_2 then
      if not L10_2 then
        L13_2 = "#0fe7ff"
        L14_2 = L0_1.format
        L15_2 = {}
        L16_2 = TRSTR
        L16_2 = L16_2["story_event.need_pass_and_progress"]
        L17_2 = "#ffffff"
        L18_2 = TRSTR
        L18_2 = L18_2.icon_star
        L19_2 = "#0fe7ff"
        L17_2 = L17_2 .. L18_2 .. L19_2
        L15_2.icon_star = L17_2
        L15_2.count = L4_2
        L15_2[1] = L16_2
        L14_2 = L14_2(L15_2)
        L5_2 = L13_2 .. L14_2
      end
    else
      L13_2 = A2_2.need_donate
      if L13_2 == L11_2 and not L9_2 then
        L13_2 = "#0fe7ff"
        L14_2 = L0_1.format
        L15_2 = {}
        L16_2 = TRSTR
        L16_2 = L16_2["story_event.need_advanced_pass_and_progress"]
        L17_2 = "#ffffff"
        L18_2 = TRSTR
        L18_2 = L18_2.icon_star
        L19_2 = "#0fe7ff"
        L17_2 = L17_2 .. L18_2 .. L19_2
        L15_2.icon_star = L17_2
        L15_2.count = L4_2
        L15_2[1] = L16_2
        L14_2 = L14_2(L15_2)
        L5_2 = L13_2 .. L14_2
      end
    end
  else
    L13_2 = A2_2.need_donate
    if L13_2 == L12_2 then
      if not L10_2 then
        L13_2 = "#0fe7ff"
        L14_2 = L0_1.format
        L15_2 = {}
        L16_2 = TRSTR
        L16_2 = L16_2["story_event.need_pass"]
        L15_2[1] = L16_2
        L14_2 = L14_2(L15_2)
        L5_2 = L13_2 .. L14_2
      end
    else
      L13_2 = A2_2.need_donate
      if L13_2 == L11_2 and not L9_2 then
        L13_2 = "#0fe7ff"
        L14_2 = L0_1.format
        L15_2 = {}
        L16_2 = TRSTR
        L16_2 = L16_2["story_event.need_advanced_pass"]
        L15_2[1] = L16_2
        L14_2 = L14_2(L15_2)
        L5_2 = L13_2 .. L14_2
      end
    end
  end
  L3_2.status = L5_2
  if L3_2 then
    L13_2 = L3_2.title
    if L13_2 then
      L13_2 = A0_2.reward_popup
      L14_2 = L13_2
      L13_2 = L13_2.update_info
      L15_2 = L3_2
      L13_2(L14_2, L15_2)
      L13_2 = A0_2.reward_popup
      L13_2 = L13_2.root
      L14_2 = L13_2
      L13_2 = L13_2.show_on_widget
      L15_2 = A1_2
      L13_2(L14_2, L15_2)
    end
  end
end

L15_1.on_reward_click = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_close_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    A0_2._lock_close = true
    L0_3 = require
    L1_3 = "window.choose_pass.choose_story_event_pass_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    A0_2._lock_close = nil
  end
  
  L1_2(L2_2, L3_2)
end

L15_1.show_pass_modal = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._earned_stars
  if not L1_2 then
    L1_2 = L2_1.instance
    L3_2 = L1_2
    L2_2 = L1_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L1_2.model
    L3_2 = L3_2.actions
    L3_2 = L3_2.story_event
    L5_2 = L3_2
    L4_2 = L3_2.get_stage_stars
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    A0_2._earned_stars = L4_2
  end
  L1_2 = A0_2._earned_stars
  return L1_2
end

L15_1.get_earned_stars = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    A0_2._lock_close = true
    L0_3 = L4_1.donate
    L0_3 = L0_3.by_id
    L1_3 = A2_2
    L0_3 = L0_3[L1_3]
    L1_3 = L12_1.purchas_item_select
    L2_3 = L0_3
    L3_3 = A0_2
    L4_3 = A1_2
    L5_3 = true
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = A0_2.pass_info_block
    L2_3 = L1_3
    L1_3 = L1_3.fill
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.setup_list
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_rewards
    L1_3(L2_3)
    A0_2._lock_close = nil
  end
  
  L3_2(L4_2, L5_2)
end

L15_1.buy_pass = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L13_1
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

L15_1.show_notification_popup = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["story_event.stars_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L15_1.on_first_star_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["story_event.stars_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L15_1.on_stars_panel_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "progress"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "track"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.width
  L4_2 = 0
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = 0
  L7_2 = L2_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.size = L5_2
  L5_2 = L3_2 / 1.5
  while L3_2 > L4_2 do
    L6_2 = coroutine
    L6_2 = L6_2.yield
    L6_2 = L6_2()
    L7_2 = L5_2 * L6_2
    L4_2 = L4_2 + L7_2
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = L4_2
    L9_2 = L2_2.height
    L7_2 = L7_2(L8_2, L9_2)
    L2_2.size = L7_2
  end
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L3_2
  L8_2 = L2_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L2_2.size = L6_2
end

L15_1.start_progress_animation = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = {}
    L1_3 = ipairs
    L2_3 = A0_2._book_art
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L7_3 = L5_3
      L6_3 = L5_3.findWidget
      L8_3 = "read_lb"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L6_3.visible
      if L7_3 then
        L0_3[L4_3] = L5_3
        L8_3 = L5_3
        L7_3 = L5_3.findWidget
        L9_3 = "anim_art"
        L7_3 = L7_3(L8_3, L9_3)
        L9_3 = L5_3
        L8_3 = L5_3.findWidget
        L10_3 = "art"
        L8_3 = L8_3(L9_3, L10_3)
        L7_3.visible = false
        L8_3.visible = true
        L6_3.visible = false
        L9_3 = application
        L9_3 = L9_3.resources
        L10_3 = L9_3
        L9_3 = L9_3.GetDelayedImage
        L11_3 = "gamedata/art/story_event/chapters/art_lock.nxi"
        L9_3 = L9_3(L10_3, L11_3)
        L8_3.image = L9_3
      else
        break
      end
    end
    L1_3 = L0_1.pause
    L2_3 = 0.3
    L1_3(L2_3)
    L1_3 = pairs
    L2_3 = L0_3
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.show_chapter_animation
      L8_3 = L5_3
      L9_3 = L4_3
      L6_3(L7_3, L8_3, L9_3)
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.start_progress_animation
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L15_1.show_start_animation = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "anim_root"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = true
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "anim_art"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "art"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "read_lb"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 0.3
  L9_2 = L11_1.build_sequency
  L10_2 = {}
  L11_2 = {}
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ControllerScaleX
  L14_2 = L3_2.Transform
  L13_2 = L13_2(L14_2)
  L12_2.Begin = 1
  L12_2.End = 0.05
  L12_2[1] = L13_2
  L11_2.time = L8_2
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = application
    L0_3 = L0_3.resources
    L1_3 = L0_3
    L0_3 = L0_3.GetDelayedImage
    L2_3 = "gamedata/art/story_event/chapters/art_"
    L3_3 = A2_2
    L4_3 = ".nxi"
    L2_3 = L2_3 .. L3_3 .. L4_3
    L0_3 = L0_3(L1_3, L2_3)
    L6_2.image = L0_3
    L0_3 = L4_2
    L5_2.visible = L0_3
    L0_3 = L4_2
    L0_3 = not L0_3
    L6_2.visible = L0_3
    L7_2.visible = true
  end
  
  L11_2.on_end = L13_2
  L11_2[1] = L12_2
  L12_2 = {}
  L13_2 = {}
  L14_2 = Sandbox
  L14_2 = L14_2.ControllerScaleX
  L15_2 = L3_2.Transform
  L14_2 = L14_2(L15_2)
  L13_2.Begin = 0.05
  L13_2.End = 1
  L13_2[1] = L14_2
  L12_2.time = L8_2
  L12_2[1] = L13_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2 = L9_2(L10_2)
  L11_2 = L9_2
  L10_2 = L9_2.Start
  L10_2(L11_2)
  L10_2 = L3_2.Thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

L15_1.show_chapter_animation = L18_1

function L18_1(A0_2)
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

L15_1.on__Main_MouseButtonClick = L18_1
return L15_1
