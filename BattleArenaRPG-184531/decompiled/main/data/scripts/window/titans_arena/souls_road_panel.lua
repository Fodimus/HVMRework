local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.rewards_fill"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.season_battle.reward_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_info_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.trophy_road_base"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()
L11_1 = 40

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2._root = A1_2
  A0_2.scene = A2_2
  L3_2 = L5_1
  L4_2 = A0_2._root
  L5_2 = "titans_arena"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.reward_popup = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.ThreadsMgr
  L3_2 = L3_2()
  A0_2.thread = L3_2
  L3_2 = {}
  L4_2 = {}
  A0_2.items = L4_2
  A0_2._widgets = L3_2
  A0_2.time = 1
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_souls
  L2_2 = L2_2(L3_2)
  A0_2.all_souls = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.get_max_souls
  L2_2 = L2_2(L3_2)
  A0_2.max_souls = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_ui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_progress
  L2_2(L3_2)
end

L10_1.setup = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_progress
  L1_2(L2_2)
end

L10_1.update_content = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_arena
  return L1_2
end

L10_1.get_model = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_souls_road
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.road
  L4_2 = {}
  A0_2.items = L4_2
  L4_2 = ipairs
  L5_2 = L3_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L9_2.def = L8_2
    L10_2 = L1_1.prepear_reward_data
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L9_2.reward_data = L10_2
    L11_2 = L1_2
    L10_2 = L1_2.souls_reward_is_taken
    L12_2 = L8_2.id
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.is_taken = L10_2
    L10_2 = L8_2.progress_target
    L9_2.progress = L10_2
    L10_2 = L8_2.progress_target
    L11_2 = A0_2.all_souls
    L10_2 = L10_2 <= L11_2
    L9_2.is_ready = L10_2
    L10_2 = L8_2.reward_type
    L11_2 = L9_1.reward_type
    L11_2 = L11_2.none
    if L10_2 == L11_2 then
      L10_2 = L8_2.reward_amount
      if L10_2 == 1 then
        L10_2 = L9_2.reward_data
        L10_2.amount = nil
      end
    end
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.items
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
end

L10_1.fill_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2._root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards_container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = {}
  A0_2._widgets = L2_2
  L2_2 = A0_2.items
  L2_2 = #L2_2
  L3_2 = L11_1
  L3_2 = L2_2 * L3_2
  L4_2 = L1_2.width
  L4_2 = L4_2 - L3_2
  L4_2 = L4_2 / L2_2
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = L2_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/treasure/reward_empty.layout"
    L13_2 = ""
    L14_2 = L1_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L11_2 = {}
    L12_2 = L5_2
    L13_2 = 10
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L10_2.position = L11_2
    L11_2 = L11_1
    L11_2 = L5_2 + L11_2
    L5_2 = L11_2 + L4_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2._widgets
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L12_2 = A0_2
    L11_2 = A0_2.update_widget
    L13_2 = L10_2
    L14_2 = A0_2.items
    L14_2 = L14_2[L9_2]
    L15_2 = nil
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
end

L10_1.fill_ui = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_max_souls
  L3_2 = L3_2(L4_2)
  A0_2.max_souls = L3_2
  L3_2 = A0_2.old_souls
  if not L3_2 then
    L3_2 = A0_2.all_souls
  end
  L4_2 = 0
  L5_2 = nil
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = A0_2._widgets
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.left
    L13_2 = L11_2.width
    L13_2 = 0.5 * L13_2
    L12_2 = L12_2 + L13_2
    L6_2[L10_2] = L12_2
    L12_2 = A0_2.items
    L12_2 = L12_2[L10_2]
    L13_2 = L12_2.is_ready
    if L13_2 then
      L4_2 = L6_2[L10_2]
    elseif not L5_2 then
      L13_2 = L6_2[L10_2]
      L13_2 = L13_2 - L4_2
      L14_2 = A0_2.items
      L15_2 = L10_2 - 1
      L14_2 = L14_2[L15_2]
      if L14_2 then
        L15_2 = L14_2.progress
        if L15_2 then
          goto lbl_46
        end
      end
      L15_2 = 0
      ::lbl_46::
      L16_2 = L3_2 - L15_2
      L17_2 = L12_2.progress
      L17_2 = L17_2 - L15_2
      L17_2 = L16_2 / L17_2
      L5_2 = L13_2 * L17_2
      L4_2 = L4_2 + L5_2
    end
  end
  L7_2 = L2_2.size
  L7_2 = L7_2.width
  L2_2.progressRange = L7_2
  L2_2.progressPosition = L4_2
end

L10_1.setup_progress = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = {}
  L4_2.is_small = true
  L5_2 = A2_2.is_taken
  L4_2.disabled = L5_2
  L4_2.TextAlign = "HCenter Bottom"
  L5_2 = L1_1.fill_event_reward
  L6_2 = A1_2
  L7_2 = A2_2.reward_data
  L8_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L7_2 = {}
    L7_2.name = "/images/animations/legend_item_back.nxa"
    L7_2.scale = 0.5
    L8_2 = A2_2.is_ready
    if L8_2 then
      L8_2 = A2_2.is_taken
      L8_2 = not L8_2
    end
    L7_2.need_pulse = L8_2
    L7_2.no_bliss = true
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "reward_animation"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.object = nil
    L9_2 = L8_1.add_anim
    L10_2 = {}
    L11_2 = L5_2
    L12_2 = L7_2
    L13_2 = L5_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = L4_1.setup_button_click
    L10_2 = A1_2
    
    function L11_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = L6_2
      L4_3 = A2_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L9_2(L10_2, L11_2)
  end
end

L10_1.update_widget = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2._lock_update
  if L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.is_souls_reward_available
  L7_2 = A2_2.def
  L7_2 = L7_2.id
  L8_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L7_2 = A0_2.scene
    L8_2 = L7_2
    L7_2 = L7_2.take_soul_road_reward
    L9_2 = A1_2
    L10_2 = A2_2
    L7_2(L8_2, L9_2, L10_2)
  elseif L6_2 == "need_update" then
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = "[titans_arena]"
    L9_2 = "[souls_road]"
    L10_2 = "wait update"
    L7_2(L8_2, L9_2, L10_2)
  else
    L7_2 = A2_2.progress
    L8_2 = A0_2.all_souls
    L7_2 = L7_2 - L8_2
    L8_2 = nil
    if 0 < L7_2 then
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["titans_arena.soul_road_hint"]
      L10_2.count = L7_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L8_2 = L9_2
    end
    L9_2 = L6_1.get_reward_info
    L10_2 = A2_2.reward_data
    L9_2 = L9_2(L10_2)
    if L8_2 then
      L10_2 = "#0fe7ff"
      L11_2 = L8_2
      L12_2 = TRSTR
      L12_2 = L12_2.icon_titan_soul
      L10_2 = L10_2 .. L11_2 .. L12_2
      L9_2.status = L10_2
    end
    if L9_2 then
      L10_2 = L9_2.title
      if L10_2 then
        L10_2 = A0_2.reward_popup
        L11_2 = L10_2
        L10_2 = L10_2.update_info
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
        L10_2 = A0_2.reward_popup
        L10_2 = L10_2.root
        L11_2 = L10_2
        L10_2 = L10_2.show_on_widget
        L12_2 = A1_2
        L10_2(L11_2, L12_2)
      end
    end
  end
end

L10_1.on_reward_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._lock_update
  if L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.is_ready
    if L6_2 then
      L6_2 = A0_2.scene
      L7_2 = L6_2
      L6_2 = L6_2.take_soul_road_reward
      L8_2 = A0_2._widgets
      L8_2 = L8_2[L4_2]
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
      return
    end
  end
end

L10_1.on_reward_panel_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L10_1.discard = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.progress_animate_thread
  if L2_2 then
    L2_2 = A0_2.progress_animate_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 <= L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
end

L10_1.update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.souls_road
  L3_2 = L3_2.reset_at
  L3_2 = L3_2 - L2_2
  L4_2 = nil
  if L3_2 < 0 then
    L3_2 = 0
    L4_2 = true
  end
  L5_2 = A0_2._root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "souls_timer"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["titans_arena.souls_update_timer"]
  L7_2 = " "
  L8_2 = L7_1.timediff_tostring
  L9_2 = L3_2
  L8_2 = L8_2(L9_2)
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2.caption = L6_2
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.update_road
    L5_2(L6_2)
  end
end

L10_1.update_timer = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._road_in_update
  if L1_2 then
    return
  end
  A0_2._road_in_update = true
  L1_2 = A0_2.progress_animate_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2.progress_animate_thread
    L1_2(L2_2, L3_2)
    A0_2.progress_animate_thread = nil
    A0_2.old_souls = nil
  end
  A0_2._lock_update = true
  L1_2 = 0.2
  L2_2 = L3_1.build_sequency
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerScaleY
  L7_2 = A0_2._root
  L7_2 = L7_2.Transform
  L6_2 = L6_2(L7_2)
  L5_2.Begin = 1
  L5_2.End = 0.01
  L5_2[1] = L6_2
  L4_2.time = L1_2
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2.scene
    L1_3 = L0_3
    L0_3 = L0_3.do_update_souls_road
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_timer
    L0_3(L1_3)
  end
  
  L4_2.on_end = L6_2
  L4_2[1] = L5_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerScaleY
  L8_2 = A0_2._root
  L8_2 = L8_2.Transform
  L7_2 = L7_2(L8_2)
  L6_2.Begin = 0.01
  L6_2.End = 1
  L6_2[1] = L7_2
  L5_2.time = L1_2
  
  function L7_2()
    local L0_3, L1_3
    A0_2._lock_update = nil
    A0_2._road_in_update = nil
  end
  
  L5_2.on_end = L7_2
  L5_2[1] = L6_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  L3_2 = A0_2._root
  L3_2 = L3_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L10_1.update_road = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.all_souls
  L2_2 = L2_2 - A1_2
  L3_2 = A0_2.max_souls
  L2_2 = L2_2 >= L3_2
  return L2_2
end

L10_1.is_full = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.lock_value = A1_2
  L2_2 = A0_2.all_souls
  L3_2 = A0_2.lock_value
  L2_2 = L2_2 - L3_2
  A0_2.all_souls = L2_2
end

L10_1.lock_souls = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.lock_value
  if L1_2 then
    L1_2 = A0_2.all_souls
    A0_2.old_souls = L1_2
    L1_2 = A0_2.all_souls
    L2_2 = A0_2.lock_value
    L1_2 = L1_2 + L2_2
    A0_2.all_souls = L1_2
    A0_2.lock_value = nil
    L1_2 = true
    return L1_2
  end
end

L10_1.unlock_souls = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.old_souls
  if L1_2 then
    L1_2 = A0_2.progress_animate_thread
    if not L1_2 then
      L1_2 = Sandbox
      L1_2 = L1_2.LuaThread
      
      function L2_2()
        local L0_3, L1_3
        A0_2._lock_update = true
        while true do
          L0_3 = A0_2.all_souls
          L1_3 = A0_2.old_souls
          L0_3 = L0_3 - L1_3
          if not (0 < L0_3) then
            break
          end
          L0_3 = A0_2.old_souls
          L0_3 = L0_3 + 1
          A0_2.old_souls = L0_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.setup_progress
          L0_3(L1_3)
          L0_3 = L0_1.pause
          L1_3 = 0.2
          L0_3(L1_3)
        end
        A0_2.old_souls = nil
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_progress
        L0_3(L1_3)
        A0_2._lock_update = nil
        A0_2.progress_animate_thread = nil
      end
      
      L1_2 = L1_2(L2_2)
      A0_2.progress_animate_thread = L1_2
      L1_2 = A0_2.thread
      L2_2 = L1_2
      L1_2 = L1_2.AddThread
      L3_2 = A0_2.progress_animate_thread
      L1_2(L2_2, L3_2)
    end
  end
end

L10_1.show_progress_anim = L12_1
return L10_1
