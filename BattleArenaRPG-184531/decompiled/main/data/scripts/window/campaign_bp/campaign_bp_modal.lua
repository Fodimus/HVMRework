local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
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
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.campaign_bp.reward_item"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.reward_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.choose_pass.campaign_bp_pass_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "campaign_bp_modal"
L11_1.skip_checker_present = true
L12_1 = 6
L13_1 = {}
L14_1 = 1
L15_1 = 2
L16_1 = 3
L17_1 = 4
L18_1 = 5
L19_1 = 6
L13_1[1] = L14_1
L13_1[2] = L15_1
L13_1[3] = L16_1
L13_1[4] = L17_1
L13_1[5] = L18_1
L13_1[6] = L19_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/campaign_bp/campaign_bp_window.layout"
  A0_2.time = 0
end

L11_1._init = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L13_1
  return L1_2
end

L11_1.get_order = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L12_1
  return L1_2
end

L11_1.get_r_count = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "map_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/campaign_bp/map_bg.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.campaign_battle_pass
  A0_2.model = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_timer
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_star
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_pass
  L3_2(L4_2)
  L3_2 = {}
  A0_2.items = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.create_road
  L3_2(L4_2)
  L3_2 = L7_1
  L4_2 = A0_2.root
  L5_2 = "campaign_bp"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.reward_popup = L3_2
  L3_2 = L10_1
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
  A0_2.info_popup = L3_2
end

L11_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_timer
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_items
  L1_2(L2_2)
end

L11_1.on_show_modal = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.items
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.progress_target
    L4_2 = A0_2.stars
    if L3_2 <= L4_2 then
      L3_2 = 1
      return L3_2
    end
  end
  L3_2 = 0
  return L3_2
end

L11_1.get_line_state = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.dump_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L4_2 = A0_2
  L3_2 = A0_2.get_order
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L3_2(L4_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_2[L6_2]
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "reward_"
    L11_2 = L6_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2.inheritsPick = true
      L9_2 = L6_1
      L10_2 = A0_2
      L11_2 = L7_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L9_2
      L10_2 = L9_2.create_widget
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      L10_2 = A0_2.items
      L10_2[L6_2] = L9_2
    end
  end
  L2_2 = 1
  L4_2 = A0_2
  L3_2 = A0_2.get_r_count
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "line_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.get_line_state
      L9_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.multistate = L7_2
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_items
  L2_2(L3_2)
end

L11_1.create_road = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L3_2 = A0_2
  L2_2 = A0_2.get_order
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2)
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.items
    L6_2 = L6_2[L5_2]
    L8_2 = L6_2
    L7_2 = L6_2.update_widget
    L7_2(L8_2)
  end
end

L11_1.update_items = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "star_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_user_campaign_stars
  L2_2 = L2_2(L3_2)
  A0_2.stars = L2_2
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "progress_bar"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "progress_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.model
  L6_2 = L5_2
  L5_2 = L5_2.dump_rewards
  L5_2 = L5_2(L6_2)
  L6_2 = nil
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.def
    L6_2 = L12_2.progress_target
    L12_2 = L11_2.def
    L12_2 = L12_2.progress_target
    if L2_2 < L12_2 then
      break
    end
  end
  if not L6_2 or L6_2 <= 0 then
    L3_2.progressRange = L2_2
    L3_2.progressPosition = L2_2
    L4_2.caption = L2_2
  else
    L3_2.progressRange = L6_2
    L3_2.progressPosition = L2_2
    L7_2 = L2_2
    L8_2 = "/"
    L9_2 = L6_2
    L7_2 = L7_2 .. L8_2 .. L9_2
    L4_2.caption = L7_2
  end
end

L11_1.fill_star = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.have_pass
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "buy_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "pass_frame"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L2_2
  L3_2.visible = L5_2
  L5_2 = L3_2.visible
  L5_2 = not L5_2
  L4_2.visible = L5_2
end

L11_1.fill_pass = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.get_end_time
  L1_2 = L1_2(L2_2)
  A0_2._end_time = L1_2
end

L11_1.fill_timer = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 <= 0 then
    L2_2 = A0_2.time
    L2_2 = L2_2 + 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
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

L11_1.update = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._end_time
  L2_2 = L2_2 - L1_2
  if L2_2 < 0 then
    A0_2._need_close = true
    L2_2 = 0
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "timer_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "timer"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.timediff_tostring
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
end

L11_1.update_timer = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.reward_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L11_1.on_close = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._lock_close
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L11_1.on_close_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.model
  L3_2 = L2_2
  L2_2 = L2_2.can_be_taken
  L4_2 = A0_2.stars
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L4_1.take_campaign_bp_reward
    L3_2 = {}
    L4_2 = A1_2.id
    L3_2.id = L4_2
    L2_2 = L2_2(L3_2)
    L3_2 = L2_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.execute_drop
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = {}
      L4_2.mechanics = "campaign_bp"
      L5_2 = tostring
      L6_2 = A1_2.id
      L5_2 = L5_2(L6_2)
      L4_2.k1 = L5_2
      L5_2 = A1_2.def
      L5_2 = L5_2.is_donate
      L4_2.k2 = L5_2
      L5_2 = L9_1.stat_rewards
      L6_2 = L2_2.rewards
      L7_2 = L4_2
      L8_2 = {}
      L8_2.mechanics = "campaign_bp"
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A1_2
      L5_2 = A1_2.drop_reward
      L7_2 = L2_2
      L8_2 = L3_2
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A1_2
      L5_2 = A1_2.update_widget
      L5_2(L6_2)
    end
  else
    L2_2 = A1_2.model
    L3_2 = L2_2
    L2_2 = L2_2.is_taken
    L2_2 = L2_2(L3_2)
    L4_2 = A1_2
    L3_2 = A1_2.get_popup_info
    L3_2 = L3_2(L4_2)
    L4_2 = L7_1.get_reward_info
    L5_2 = L3_2
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      if L2_2 then
        L5_2 = "#0fe7ff"
        L6_2 = TRSTR
        L6_2 = L6_2["season_reward.taken"]
        L5_2 = L5_2 .. L6_2
        L4_2.status = L5_2
      else
        L5_2 = A1_2.def
        L5_2 = L5_2.progress_target
        L6_2 = A0_2.stars
        L7_2 = nil
        if L5_2 > L6_2 then
          L8_2 = "#f2db22"
          L9_2 = L0_1.format
          L10_2 = {}
          L11_2 = TRSTR
          L11_2 = L11_2["season_reward.need_progress"]
          L12_2 = "#ffffff"
          L13_2 = TRSTR
          L13_2 = L13_2.icon_star
          L14_2 = L3_1.int_to_string
          L15_2 = L5_2 - L6_2
          L14_2 = L14_2(L15_2)
          L15_2 = "#ffffff"
          L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
          L10_2.progress_amount = L12_2
          L10_2[1] = L11_2
          L9_2 = L9_2(L10_2)
          L7_2 = L8_2 .. L9_2
        end
        L8_2 = A1_2.def
        L8_2 = L8_2.is_donate
        if L8_2 then
          L8_2 = A0_2.model
          L9_2 = L8_2
          L8_2 = L8_2.have_pass
          L8_2 = L8_2(L9_2)
          if not L8_2 then
            L8_2 = "#f2db22"
            L9_2 = L0_1.format
            L10_2 = {}
            L11_2 = TRSTR
            L11_2 = L11_2["season_reward.need_pass"]
            L12_2 = TRSTR
            L12_2 = L12_2["fortune.pass_mail.title"]
            L10_2.pass = L12_2
            L10_2[1] = L11_2
            L9_2 = L9_2(L10_2)
            L8_2 = L8_2 .. L9_2
            if L7_2 then
              L9_2 = L7_2
              L10_2 = "\n"
              L11_2 = L8_2
              L7_2 = L9_2 .. L10_2 .. L11_2
            else
              L7_2 = L8_2
            end
          end
        end
        L4_2.status = L7_2
      end
      L5_2 = A1_2.widget
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "reward_icon"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = A0_2.reward_popup
      L7_2 = L6_2
      L6_2 = L6_2.update_info
      L8_2 = L4_2
      L9_2 = {}
      L9_2.is_taken = L2_2
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = A0_2.reward_popup
      L6_2 = L6_2.root
      L7_2 = L6_2
      L6_2 = L6_2.show_on_widget
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
end

L11_1.on_item_click = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_pass_wnd
  L1_2(L2_2)
end

L11_1.on_buy_pass_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._lock_close
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = L8_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.fill_pass
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_items
      L1_3(L2_3)
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L11_1.show_pass_wnd = L14_1

function L14_1(A0_2)
  local L1_2
  A0_2._lock_close = true
end

L11_1.lock = L14_1

function L14_1(A0_2)
  local L1_2
  A0_2._lock_close = nil
end

L11_1.unlock = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.info_popup
  if L2_2 then
    L2_2 = A0_2.info_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["campaign_bp.description_2"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L11_1.on_star_panel_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._lock_close
  if L1_2 then
    return
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_window_close_pressed
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_window_close_pressed = L14_1
return L11_1
