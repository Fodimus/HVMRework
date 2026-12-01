local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.actions.depths_chaos.quest_item"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.depths_chaos.quest_pass_panel"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.season_battle.reward_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.tab_page_base"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.depths_chaos.tab_rewards"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = require
L14_1 = "window.guild.festive_event.tab_quests"
L13_1, L14_1 = L13_1(L14_1)
L12_1 = L12_1(L13_1, L14_1)
L13_1 = L11_1.scroll_to
L12_1.scroll_to = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/guild/festive_event/common_quests_tab.layout"
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1
  L2_2 = A0_2.root
  L3_2 = "depths_chaos_quests_trophy_road"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.reward_popup = L1_2
  L1_2 = L5_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.pass_info_block = L1_2
  L1_2 = A0_2.pass_info_block
  L1_2 = L1_2.root
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = 5
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = 6
  L4_2 = 3
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.scrollBegin
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2._animate_scroll_thread
    if L0_3 then
      L0_3 = A0_2.window
      L0_3 = L0_3.thread
      L1_3 = L0_3
      L0_3 = L0_3.RemoveThread
      L2_3 = A0_2._animate_scroll_thread
      L0_3(L1_3, L2_3)
      A0_2._animate_scroll_thread = nil
    end
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty_message"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = 6
  L5_2 = 103
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty_timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = 6
  L5_2 = 123
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
end

L12_1.create_ui_elements = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "page"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L7_1.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.wait_quests = 0
  A0_2.hide_quests = 0
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L3_2 = true
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update
  L3_2 = 0
  L1_2(L2_2, L3_2)
  A0_2._lock = nil
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos_quests
  return L1_2
end

L12_1.get_model = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.visible_quests
  if not L2_2 or A1_2 then
    L2_2 = {}
    A0_2.visible_quests = L2_2
    L2_2 = ipairs
    L4_2 = A0_2
    L3_2 = A0_2.get_model
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.get_visible_quests
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L3_2(L4_2)
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.visible_quests
      L9_2 = L4_1
      L10_2 = A0_2
      L11_2 = L6_2
      L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  end
  L2_2 = A0_2.visible_quests
  A0_2.items = L2_2
end

L12_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L1_2 = math
  L1_2 = L1_2.max
  L2_2 = 180
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = A0_2.items
  L4_2 = #L4_2
  L4_2 = L4_2 / 2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 * 86
  L3_2 = L3_2 + 2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.pass_info_block
  L3_2 = L2_2
  L2_2 = L2_2.get_offset
  L2_2 = L2_2(L3_2)
  if 0 < L2_2 then
    L3_2 = L2_2 + 10
    if L3_2 then
      goto lbl_25
    end
  end
  L3_2 = 0
  ::lbl_25::
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "area"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "active_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.items
  L6_2 = #L6_2
  L6_2 = 0 < L6_2
  L5_2.visible = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "empty_message"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.items
  L7_2 = #L7_2
  L7_2 = L7_2 == 0
  L6_2.visible = L7_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L1_2
  L8_2 = L5_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = 0
  L9_2 = L4_2.width
  L9_2 = L9_2 - L3_2
  L9_2 = L9_2 - L1_2
  L9_2 = L9_2 / 2
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L3_2 + L7_2
  L8_2 = 0
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "group_caption"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "timer_caption"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = L6_2.left
  L10_2 = L6_2.textSize
  L10_2 = L10_2.width
  L9_2 = L9_2 + L10_2
  L9_2 = L9_2 + 4
  L10_2 = L7_2.top
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.position = L8_2
  L8_2 = A0_2.list
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L1_2
  L11_2 = A0_2.list
  L11_2 = L11_2.height
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.size = L9_2
  L8_2 = A0_2.list
  L9_2 = A0_2.list
  L9_2 = L9_2.size
  L8_2.canvasSize = L9_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = L4_2.width
  L11_2 = L3_2 + L1_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L4_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.canvasSize = L8_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "lists_cont"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L4_2.canvasSize
  L8_2.size = L9_2
  L8_2 = A0_2.list
  L9_2 = L8_2
  L8_2 = L8_2.redrawAllItems
  L8_2(L9_2)
end

L12_1.update_content = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A0_2._lock
  if L4_2 then
    return
  end
  L4_2 = L1_1.instance
  L6_2 = A0_2
  L5_2 = A0_2.get_model
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L5_2 = L5_2.need_reset
  L8_2 = L4_2
  L7_2 = L4_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  if L5_2 then
    return
  end
  L6_2 = A2_2
  L5_2 = A2_2.get_info
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.take_depths_chaos_quest
  L7_2 = {}
  L8_2 = A2_2.id
  L7_2.id = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L9_2 = A2_2
    L8_2 = A2_2.get_info
    L8_2 = L8_2(L9_2)
    L9_2 = L4_2.depths_chaos
    L10_2 = L9_2
    L9_2 = L9_2.get_league_info
    L9_2, L10_2 = L9_2(L10_2)
    L11_2 = {}
    L12_2 = "depths_chaos_quest"
    L13_2 = L5_2.id
    L11_2.k1 = L13_2
    L13_2 = L5_2.variant
    L11_2.k2 = L13_2
    L11_2.k4 = L9_2
    L11_2.k5 = L10_2
    L11_2[1] = L12_2
    L12_2 = L2_1.stat_rewards
    L13_2 = L6_2.rewards
    if not L13_2 then
      L13_2 = {}
    end
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = L6_2.depths_chaos_road_progress
    if L12_2 then
      L12_2 = L6_2.depths_chaos_road_progress
      if 0 < L12_2 then
        L12_2 = application
        L12_2 = L12_2.stat
        L13_2 = L12_2
        L12_2 = L12_2.receive
        L14_2 = {}
        L14_2.mechanics = L11_2
        L14_2.currency = "depths_chaos_quest_progress"
        L15_2 = L6_2.depths_chaos_road_progress
        L14_2.amount = L15_2
        L15_2 = L4_2.model
        L15_2 = L15_2.depths_chaos_quests_trophy_road
        L16_2 = L15_2
        L15_2 = L15_2.get_current_progress
        L15_2 = L15_2(L16_2)
        L14_2.value = L15_2
        L12_2(L13_2, L14_2)
        L12_2 = A0_2.window
        L13_2 = L12_2
        L12_2 = L12_2.show_progress_drop
        L14_2 = L6_2.depths_chaos_road_progress
        L15_2 = A1_2
        L16_2 = A0_2.window
        L16_2 = L16_2.root
        L17_2 = L16_2
        L16_2 = L16_2.findWidget
        L18_2 = "drop_target_rewards"
        L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
        L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      end
    end
    L12_2 = L6_2.depths_chaos_souls
    if L12_2 then
      L12_2 = L6_2.depths_chaos_souls
      if 0 < L12_2 then
        L12_2 = application
        L12_2 = L12_2.stat
        L13_2 = L12_2
        L12_2 = L12_2.receive
        L14_2 = {}
        L14_2.mechanics = L11_2
        L14_2.currency = "depths_chaos_souls"
        L15_2 = L6_2.depths_chaos_souls
        L14_2.amount = L15_2
        L15_2 = L4_2.model
        L15_2 = L15_2.user
        L15_2 = L15_2.resources
        L15_2 = L15_2.depths_chaos_souls
        L14_2.value = L15_2
        L12_2(L13_2, L14_2)
        L12_2 = A0_2.window
        L13_2 = L12_2
        L12_2 = L12_2.show_souls_drop
        L14_2 = L6_2.depths_chaos_souls
        L15_2 = A1_2
        L12_2(L13_2, L14_2, L15_2)
      end
    end
    L13_2 = L7_2
    L12_2 = L7_2.free
    L12_2(L13_2)
    L13_2 = A3_2
    L12_2 = A3_2.anim_update
    L14_2 = A1_2
    L12_2(L13_2, L14_2)
    L12_2 = L8_2.state
    L13_2 = L9_1.quest_state
    L13_2 = L13_2.taken
    if L12_2 == L13_2 then
      L12_2 = A0_2._anim_thread
      if not L12_2 then
        L12_2 = Sandbox
        L12_2 = L12_2.LuaThread
        
        function L13_2()
          local L0_3, L1_3
          while true do
            L0_3 = A0_2.wait_quests
            if not (0 < L0_3) then
              break
            end
            L0_3 = coroutine
            L0_3 = L0_3.yield
            L1_3 = 0.2
            L0_3(L1_3)
          end
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.fill_data
          L0_3(L1_3)
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.update_ui
          L0_3(L1_3)
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.update_content
          L0_3(L1_3)
          A0_2._anim_thread = nil
        end
        
        L12_2 = L12_2(L13_2)
        A0_2._anim_thread = L12_2
        L12_2 = A0_2.window
        L12_2 = L12_2.thread
        L13_2 = L12_2
        L12_2 = L12_2.AddThread
        L14_2 = A0_2._anim_thread
        L12_2(L13_2, L14_2)
      end
    end
  end
end

L12_1.try_take_quest = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.buy_pass
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.buy_pass = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to
  L3_2 = 0
  L1_2(L2_2, L3_2)
end

L12_1.show_pass_modal = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_content
    L1_2(L2_2)
  end
end

L12_1.on_buy_pass = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._animate_scroll_thread
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._animate_scroll_thread
    L1_2(L2_2, L3_2)
    A0_2._animate_scroll_thread = nil
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_hide = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L12_1.on_close = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2._lock
  if not L4_2 then
    L4_2 = A0_2._anim_thread
    if not L4_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L5_2 = A2_2
  L4_2 = A2_2.get_info
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.show_id
    if L5_2 ~= 0 then
      L5_2 = L4_2.state
      L6_2 = L9_1.quest_state
      L6_2 = L6_2.taken
      if L5_2 == L6_2 then
        goto lbl_21
      end
    end
  end
  do return end
  ::lbl_21::
  L5_2 = L1_1.instance
  L6_2 = L3_1.restart_depths_chaos_quest
  L7_2 = {}
  L8_2 = L4_2.id
  L7_2.id = L8_2
  L6_2 = L6_2(L7_2)
  A0_2._lock = true
  L8_2 = L5_2
  L7_2 = L5_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A0_2.thread
    L9_2 = L8_2
    L8_2 = L8_2.AddThread
    
    function L10_2()
      local L0_3, L1_3, L2_3
      L0_3 = L7_2
      L1_3 = L0_3
      L0_3 = L0_3.free
      L0_3(L1_3)
      L0_3 = A3_2
      L1_3 = L0_3
      L0_3 = L0_3.hide_anim
      L2_3 = A1_2
      L0_3(L1_3, L2_3)
      L0_3 = A0_2._anim_thread
      if not L0_3 then
        L0_3 = Sandbox
        L0_3 = L0_3.LuaThread
        
        function L1_3()
          local L0_4, L1_4, L2_4
          while true do
            L0_4 = A0_2.wait_quests
            if not (0 < L0_4) then
              L0_4 = A0_2.hide_quests
              if not (0 < L0_4) then
                break
              end
            end
            L0_4 = coroutine
            L0_4 = L0_4.yield
            L1_4 = 0.2
            L0_4(L1_4)
          end
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.fill_data
          L2_4 = true
          L0_4(L1_4, L2_4)
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.update_ui
          L0_4(L1_4)
          L0_4 = A3_2
          L1_4 = L0_4
          L0_4 = L0_4.show_anim
          L2_4 = A1_2
          L0_4(L1_4, L2_4)
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.update_content
          L0_4(L1_4)
          A0_2._lock = nil
          A0_2._anim_thread = nil
        end
        
        L0_3 = L0_3(L1_3)
        A0_2._anim_thread = L0_3
        L0_3 = A0_2.window
        L0_3 = L0_3.thread
        L1_3 = L0_3
        L0_3 = L0_3.AddThread
        L2_3 = A0_2._anim_thread
        L0_3(L1_3, L2_3)
      end
    end
    
    L8_2(L9_2, L10_2)
  else
    A0_2._lock = nil
  end
end

L12_1.try_restart_quest = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.show_popup
  L5_2 = A1_2
  L6_2 = TRSTR
  L6_2 = L6_2["depths_chaos_quests.souls_descr"]
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.on_cards_click = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos_quests.scores_descr"]
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.on_scores_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_visible_quests
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2 = L2_2(L3_2)
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_complete
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L12_1.get_need_notification = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._lock
  if L2_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    if L7_2 == "update_depths_chaos_daily_quests" then
      L8_2 = A0_2
      L7_2 = A0_2.fill_data
      L9_2 = true
      L7_2(L8_2, L9_2)
      L8_2 = A0_2
      L7_2 = A0_2.update_content
      L7_2(L8_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_ui
  L2_2(L3_2)
  if A1_2 then
    L2_2 = A1_2.world_change
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_content
      L2_2(L3_2)
    end
  end
end

L12_1.process_events = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._lock
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L3_2 = true
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_ui
  L1_2(L2_2)
end

L12_1.on_show_modal = L13_1
return L12_1
