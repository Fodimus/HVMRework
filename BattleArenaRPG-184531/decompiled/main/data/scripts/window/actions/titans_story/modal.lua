local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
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
L15_1 = "window.actions.titans_story.pass_panel"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.anim.money_get"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.resource_drop_label"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.actions.titans_story.bank_panel"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L1_1
L18_1 = L18_1(L19_1)
L18_1.name = "titans_story_modal"

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/titans_story/titans_story_window.layout"
  L1_2 = {}
  A0_2._item_animation = L1_2
  A0_2._pass_animation = false
  A0_2._time = 1
  L1_2 = {}
  A0_2._book_art = L1_2
  L1_2 = {}
  A0_2._containers = L1_2
end

L18_1._init = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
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

L18_1.update = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.titans_story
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
        L5_2 = L5_2.titans_story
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

L18_1.get_action_info = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = "titans_story"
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
  L1_2 = A0_2.synergy_label
  if not L1_2 then
    L1_2 = L16_1
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "synergy_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.synergy_label = L1_2
  end
  L1_2 = A0_2.bank_panel
  if not L1_2 then
    L1_2 = L17_1
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2.bank_panel = L1_2
  end
  L1_2 = A0_2.bank_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L1_2 = L14_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.pass_info_block = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_progress
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "label"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = L1_2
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

L18_1.on_show = L19_1
L19_1 = 4
L20_1 = 52
L21_1 = 116

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.bank_panel
  L3_2 = L2_2
  L2_2 = L2_2.get_width
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_progress
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_track_fill
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2.pass_info_block
  L7_2 = L6_2
  L6_2 = L6_2.get_offset
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = L20_1
  L8_2 = L8_2 + L4_2
  L8_2 = L8_2 + L6_2
  L8_2 = L8_2 + L2_2
  L9_2 = L1_2.canvasSize
  L9_2 = L9_2.height
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L1_2.canvasSize = L7_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "list"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = L20_1
  L9_2 = L6_2 + L9_2
  L10_2 = L7_2.top
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.position = L8_2
  L8_2 = {}
  L9_2 = L4_2
  L10_2 = L1_2.size
  L10_2 = L10_2.height
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.size = L8_2
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "progress"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L10_2 = L20_1
  L10_2 = L10_2 + L6_2
  L10_2 = L10_2 + L4_2
  L10_2 = L10_2 + L2_2
  L11_2 = L19_1
  L10_2 = L10_2 - L11_2
  L11_2 = L8_2.position
  L11_2 = L11_2.left
  L10_2 = L10_2 - L11_2
  L11_2 = L8_2.size
  L11_2 = L11_2.height
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.size = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.fill_track
  L11_2 = L4_2
  L12_2 = L5_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2.bank_panel
  L10_2 = L9_2
  L9_2 = L9_2.set_position
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = L20_1
  L12_2 = L12_2 + L6_2
  L12_2 = L12_2 + L4_2
  L13_2 = L19_1
  L12_2 = L12_2 - L13_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  L9_2(L10_2, L11_2, L12_2, L13_2)
end

L18_1.setup_list = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = 80
  L3_2 = 0
  L4_2 = A0_2.bank_panel
  L5_2 = L4_2
  L4_2 = L4_2.get_width
  L4_2 = L4_2(L5_2)
  L5_2 = nil
  L6_2 = nil
  L7_2 = ipairs
  L8_2 = A0_2._rewards
  L8_2 = L8_2.free
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.progress_target
    if A1_2 <= L12_2 and not L5_2 then
      L5_2 = L3_2
      if L6_2 then
        L12_2 = L11_2.progress_target
        L13_2 = L6_2.progress_target
        L12_2 = L12_2 - L13_2
        L13_2 = L6_2.progress_target
        L13_2 = A1_2 - L13_2
        L14_2 = L13_2 * L2_2
        L14_2 = L14_2 / L12_2
        L15_2 = L11_2.progress_target
        if L15_2 == A1_2 then
          L15_2 = L11_2.before_art
          if L15_2 then
            L15_2 = L5_2 + L2_2
            L16_2 = L21_1
            L5_2 = L15_2 + L16_2
          else
            L15_2 = L2_2 / 2
            L5_2 = L5_2 + L15_2
          end
        else
          L15_2 = L6_2.before_art
          if L15_2 then
            L15_2 = L2_2 / 2
            L15_2 = L13_2 * L15_2
            L14_2 = L15_2 / L12_2
            L5_2 = L5_2 + L14_2
          else
            L15_2 = L5_2 + L14_2
            L16_2 = L2_2 / 2
            L5_2 = L15_2 - L16_2
          end
        end
      else
        L12_2 = L2_2 / 2
        L13_2 = L11_2.progress_target
        L12_2 = L12_2 / L13_2
        L12_2 = A1_2 * L12_2
        L13_2 = L21_1
        L13_2 = L13_2 + L5_2
        L5_2 = L13_2 + L12_2
      end
    else
      L6_2 = L11_2
    end
    L12_2 = L3_2 + L2_2
    L13_2 = L11_2.before_art
    if L13_2 then
      L13_2 = L21_1
      if L13_2 then
        goto lbl_69
      end
    end
    L13_2 = 0
    ::lbl_69::
    L3_2 = L12_2 + L13_2
  end
  L7_2 = L3_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L18_1.get_track_fill = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.pass_info_block
  L4_2 = L3_2
  L3_2 = L3_2.get_offset
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.progress
  if L4_2 ~= nil then
    L4_2 = A0_2.progress_track
    if L4_2 ~= nil then
      goto lbl_20
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "progress"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.progress = L4_2
  L4_2 = A0_2.progress
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "track"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.progress_track = L4_2
  ::lbl_20::
  L4_2 = 0
  L6_2 = A0_2
  L5_2 = A0_2.get_progress
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._rewards
  L6_2 = L6_2.free
  L7_2 = A0_2._rewards
  L7_2 = L7_2.free
  L7_2 = #L7_2
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.progress_target
  if L5_2 > L6_2 then
    L4_2 = 50
  end
  L6_2 = A0_2.progress_track
  L7_2 = {}
  L8_2 = L20_1
  L8_2 = L8_2 + L3_2
  L9_2 = A0_2.progress
  L9_2 = L9_2.position
  L9_2 = L9_2.left
  L8_2 = L8_2 - L9_2
  L9_2 = A2_2 or L9_2
  if not A2_2 then
    L9_2 = A1_2
  end
  L8_2 = L8_2 + L9_2
  L8_2 = L8_2 + L4_2
  L9_2 = A0_2.progress_track
  L9_2 = L9_2.size
  L9_2 = L9_2.height
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.size = L7_2
end

L18_1.fill_track = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.titans_story
  L3_2 = A0_2
  L2_2 = A0_2.get_progress
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.has_reward
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "area"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "list"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._containers
  L7_2 = L7_2[L4_2]
  if L7_2 then
    L8_2 = L6_2.left
    L9_2 = L7_2.left
    L8_2 = L8_2 + L9_2
    L9_2 = L5_2.width
    L10_2 = L7_2.width
    L9_2 = L9_2 - L10_2
    L9_2 = L9_2 / 2
    L8_2 = L8_2 - L9_2
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = math
    L10_2 = L10_2.max
    L11_2 = 0
    L12_2 = math
    L12_2 = L12_2.min
    L13_2 = L5_2.canvasSize
    L13_2 = L13_2.width
    L14_2 = L5_2.width
    L13_2 = L13_2 - L14_2
    L14_2 = L8_2
    L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2, L14_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L10_2 = -L10_2
    L11_2 = 0
    L9_2 = L9_2(L10_2, L11_2)
    L5_2.scrollPos = L9_2
  else
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "track"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2._rewards
    L9_2 = L9_2.free
    L10_2 = A0_2._rewards
    L10_2 = L10_2.free
    L10_2 = #L10_2
    L9_2 = L9_2[L10_2]
    L9_2 = L9_2.progress_target
    L10_2 = nil
    if L2_2 >= L9_2 then
      L11_2 = L5_2.canvasSize
      L11_2 = L11_2.width
      L12_2 = L5_2.width
      L10_2 = L11_2 - L12_2
    else
      if L2_2 == 0 then
        L11_2 = 0
        if L11_2 then
          goto lbl_81
          L10_2 = L11_2 or L10_2
        end
      end
      L11_2 = L6_2.left
      L12_2 = L8_2.size
      L12_2 = L12_2.width
      L11_2 = L11_2 + L12_2
      L12_2 = L5_2.width
      L10_2 = L11_2 - L12_2
    end
    ::lbl_81::
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = 0
    L14_2 = math
    L14_2 = L14_2.min
    L15_2 = L5_2.canvasSize
    L15_2 = L15_2.width
    L16_2 = L5_2.width
    L15_2 = L15_2 - L16_2
    L16_2 = L10_2
    L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = -L12_2
    L13_2 = 0
    L11_2 = L11_2(L12_2, L13_2)
    L5_2.scrollPos = L11_2
  end
end

L18_1.scroll_to_current = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.bank_panel
  L2_2 = L1_2
  L1_2 = L1_2.update_panel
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

L18_1.on_show_modal = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L2_2.x = 0
  L3_2 = 1
  L4_2 = 1
  L5_2 = A0_2._rewards
  L5_2 = L5_2.free
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    if L7_2 == 1 then
      L9_2 = A0_2
      L8_2 = A0_2.set_book_art
      L10_2 = L1_2
      L11_2 = L3_2
      L12_2 = L2_2
      L13_2 = A0_2._rewards
      L13_2 = L13_2.free
      L13_2 = L13_2[L7_2]
      L13_2 = L13_2.before_art
      L14_2 = 0
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L3_2 = L3_2 + 1
    end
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
    if L8_2 and L7_2 ~= 1 then
      L8_2 = A0_2._rewards
      L8_2 = L8_2.free
      L8_2 = L8_2[L7_2]
      L8_2 = L8_2.progress_target
      L10_2 = A0_2
      L9_2 = A0_2.get_progress
      L9_2 = L9_2(L10_2)
      L8_2 = L8_2 - L9_2
      L10_2 = A0_2
      L9_2 = A0_2.set_book_art
      L11_2 = L1_2
      L12_2 = L3_2
      L13_2 = L2_2
      L14_2 = A0_2._rewards
      L14_2 = L14_2.free
      L14_2 = L14_2[L7_2]
      L14_2 = L14_2.before_art
      L15_2 = L8_2
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      L3_2 = L3_2 + 1
    end
  end
end

L18_1.draw_rewards = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L6_2 = 0 < A5_2
  L7_2 = A0_2._book_art
  L7_2 = L7_2[A2_2]
  if not L7_2 then
    L8_2 = MyGUI
    L8_2 = L8_2.LayoutManager
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.loadLayout
    L10_2 = "ui/story_event/book_art.layout"
    L11_2 = ""
    L12_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L7_2 = L8_2[1]
    L8_2 = A0_2._book_art
    L8_2[A2_2] = L7_2
  end
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "anim_art"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "art"
  L9_2 = L9_2(L10_2, L11_2)
  if L6_2 then
    L10_2 = "art_lock.nxi"
    if L10_2 then
      goto lbl_36
    end
  end
  L10_2 = "art_"
  L11_2 = A4_2
  L12_2 = ".nxi"
  L10_2 = L10_2 .. L11_2 .. L12_2
  ::lbl_36::
  if not L6_2 then
    L9_2.visible = false
    L8_2.visible = true
    L11_2 = L5_1.create_delayed_container
    L12_2 = {}
    L13_2 = {}
    L14_2 = 40
    L15_2 = 80
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.pos = L13_2
    L11_2 = L11_2(L12_2)
    L8_2.object = L11_2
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
    L15_2 = "/images/animations/titans_story_ch_"
    L16_2 = A4_2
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
    L9_2.visible = true
    L8_2.visible = false
    L11_2 = application
    L11_2 = L11_2.resources
    L12_2 = L11_2
    L11_2 = L11_2.GetDelayedImage
    L13_2 = "gamedata/art/titans_story/chapters/"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L9_2.image = L11_2
  end
  L12_2 = L7_2
  L11_2 = L7_2.findWidget
  L13_2 = "read_lb"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.visible = false
  L12_2 = {}
  L13_2 = A3_2.x
  L14_2 = 0
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L7_2.position = L12_2
  L12_2 = A3_2.x
  L13_2 = L7_2.size
  L13_2 = L13_2.width
  L12_2 = L12_2 + L13_2
  A3_2.x = L12_2
end

L18_1.set_book_art = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2)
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

L18_1.set_rewards_cell = L22_1

function L22_1(A0_2)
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

L18_1.update_rewards = L22_1

function L22_1(A0_2, A1_2, A2_2)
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
  L9_2 = L9_2.titans_story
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
      L4_3 = L4_3["titans_story.synergy_info"]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L14_2(L15_2, L16_2)
  end
end

L18_1.setup_container = L22_1

function L22_1(A0_2)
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

function L23_1(A0_2, A1_2, A2_2)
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
  L5_2 = L22_1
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

L18_1.setup_reward = L23_1

function L23_1(A0_2, A1_2, A2_2)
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
  L7_2 = L7_2.titans_story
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
  L15_2 = L15_2.icon_synergy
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
  L20_2 = "gamedata/art/titans_story/"
  L21_2 = L17_2
  L22_2 = ".nxi"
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

L18_1.update_container = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2)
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
  L7_2 = L7_2.titans_story
  L9_2 = L7_2
  L8_2 = L7_2.can_take_reward
  L11_2 = L6_2
  L10_2 = L6_2.server_time
  L10_2 = L10_2(L11_2)
  L11_2 = A2_2
  L13_2 = A0_2
  L12_2 = A0_2.get_progress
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
  L10_2 = L22_1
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

L18_1.update_reward = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L2_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.titans_story
  L6_2 = L3_2
  L5_2 = L3_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_progress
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
      L0_3 = L8_1.titans_story_take_reward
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
          L3_3.mechanics = "titans_story"
          L3_3.k1 = L2_3
          L4_3 = A2_2.num
          L3_3.k2 = L4_3
          L4_3 = L9_1.stat_rewards
          L5_3 = L0_3.rewards
          L6_3 = L3_3
          L7_3 = {}
          L7_3.mechanics = "titans_story"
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
        L2_3 = L2_3.setup_list
        L2_3(L3_3)
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.update_rewards
        L2_3(L3_3)
      end
    end
    
    L9_2(L10_2, L11_2)
  end
end

L18_1.click_item = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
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
      L6_2 = A5_2.drop_rune_rnd
      if L6_2 then
        L6_2 = A5_2.drop_rune_rnd
        L6_2 = #L6_2
        if 0 < L6_2 then
          L6_2 = require
          L7_2 = "window.rune.random_rune_modal"
          L6_2 = L6_2(L7_2)
          L7_2 = L6_2
          L8_2 = A5_2.drop_rune_rnd
          L9_2 = A2_2
          L7_2 = L7_2(L8_2, L9_2)
          L9_2 = L7_2
          L8_2 = L7_2.show
          L8_2(L9_2)
      end
      else
        L7_2 = A0_2
        L6_2 = A0_2.drop_synergy
        L8_2 = A2_2
        L9_2 = A1_2
        L6_2(L7_2, L8_2, L9_2)
        L6_2 = L5_1.drop_rewards_widget
        L7_2 = A1_2
        L8_2 = A2_2
        L6_2(L7_2, L8_2)
      end
    end
  end
end

L18_1.drop_rewards = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2
  L3_2 = A1_2.get_locker
  L5_2 = "synergy"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2.synergy_label
    if L4_2 then
      L4_2 = L15_1.create_fireworks
      L5_2 = {}
      L6_2 = {}
      L7_2 = A2_2.absolutePosition
      L7_2 = L7_2.left
      L8_2 = A2_2.width
      L8_2 = L8_2 * 0.5
      L7_2 = L7_2 + L8_2
      L8_2 = A2_2.absolutePosition
      L8_2 = L8_2.top
      L9_2 = A2_2.height
      L9_2 = L9_2 * 0.5
      L8_2 = L8_2 + L9_2
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L5_2.start_pos = L6_2
      L6_2 = A0_2.synergy_label
      L7_2 = L6_2
      L6_2 = L6_2.get_icon_image
      L6_2 = L6_2(L7_2)
      L5_2.icon = L6_2
      L5_2.modal = A0_2
      L6_2 = A0_2.synergy_label
      L5_2.to_label = L6_2
      L5_2.locker = L3_2
      L7_2 = L3_2
      L6_2 = L3_2.get_diff
      L6_2 = L6_2(L7_2)
      L5_2.count = L6_2
      L4_2(L5_2)
      L4_2 = A0_2.synergy_label
      L5_2 = L4_2
      L4_2 = L4_2.update_value
      L4_2(L5_2)
    end
  end
end

L18_1.drop_synergy = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2)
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

L18_1.multi_animate_open = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = L10_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A2_2.progress_target
  L6_2 = A0_2
  L5_2 = A0_2.get_progress
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 - L5_2
  L5_2 = nil
  L6_2 = L2_1.instance
  L7_2 = L6_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.titans_story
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
    L16_2 = L16_2["titans_story.need_progress"]
    L17_2 = "#ffffff"
    L18_2 = TRSTR
    L18_2 = L18_2.icon_synergy
    L19_2 = "#0fe7ff"
    L17_2 = L17_2 .. L18_2 .. L19_2
    L15_2.icon = L17_2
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
        L16_2 = L16_2["titans_story.need_pass_and_progress"]
        L17_2 = "#ffffff"
        L18_2 = TRSTR
        L18_2 = L18_2.icon_synergy
        L19_2 = "#0fe7ff"
        L17_2 = L17_2 .. L18_2 .. L19_2
        L15_2.icon = L17_2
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
        L16_2 = L16_2["titans_story.need_advanced_pass_and_progress"]
        L17_2 = "#ffffff"
        L18_2 = TRSTR
        L18_2 = L18_2.icon_synergy
        L19_2 = "#0fe7ff"
        L17_2 = L17_2 .. L18_2 .. L19_2
        L15_2.icon = L17_2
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
        L16_2 = L16_2["titans_story.need_pass"]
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
        L16_2 = L16_2["titans_story.need_advanced_pass"]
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

L18_1.on_reward_click = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L18_1.on_close_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.synergy_label
  if L1_2 then
    L1_2 = A0_2.synergy_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.on_close = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    A0_2._lock_close = true
    L0_3 = require
    L1_3 = "window.choose_pass.choose_titans_story_pass_modal"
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

L18_1.show_pass_modal = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.titans_story
  L5_2 = L3_2
  L4_2 = L3_2.get_progress
  L6_2 = L2_2
  return L4_2(L5_2, L6_2)
end

L18_1.get_progress = L23_1

function L23_1(A0_2, A1_2, A2_2)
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
    L1_3 = A0_2.bank_panel
    L2_3 = L1_3
    L1_3 = L1_3.update_panel
    L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
end

L18_1.buy_pass = L23_1

function L23_1(A0_2, A1_2, A2_2)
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

L18_1.show_notification_popup = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["titans_story.synergy_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L18_1.on_first_star_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["titans_story.synergy_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L18_1.on_synergy_panel_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._is_show_started
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.on_window_close_pressed
    L1_2(L2_2)
  end
end

L18_1.on__Main_MouseButtonClick = L23_1
return L18_1
