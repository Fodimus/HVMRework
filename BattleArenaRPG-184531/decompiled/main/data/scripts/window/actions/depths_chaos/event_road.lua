local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_info_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.dungeon.rewards_panel"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  A0_2.window = A1_2
  L2_2 = A1_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "damage_road"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.root = L2_2
  L2_2 = {}
  A0_2._cells = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.by_id_sorted
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = {}
  ::lbl_19::
  A0_2._rewards = L3_2
  L3_2 = ipairs
  L4_2 = A0_2._rewards
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "reward_"
    L11_2 = L6_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A1_2
    L9_2 = A1_2.get_model
    L9_2 = L9_2(L10_2)
    L10_2 = L9_2
    L9_2 = L9_2.is_reward_taken
    L11_2 = L7_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = {}
    L10_2.is_mini_30 = true
    L10_2.disabled = L9_2
    L11_2 = A0_2._rewards
    L11_2 = #L11_2
    if L6_2 == L11_2 then
      L10_2.is_mini_30 = nil
      L10_2.is_small = true
    end
    L11_2 = L5_1.fill_event_reward
    L13_2 = L8_2
    L12_2 = L8_2.findWidget
    L14_2 = "reward_container"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L5_1.prepear_reward_data
    L14_2 = L7_2
    L13_2 = L13_2(L14_2)
    L14_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = A0_2
    L12_2 = A0_2.setup_reward
    L14_2 = L8_2
    L15_2 = L11_2
    L16_2 = L7_2
    L17_2 = L6_2
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.update
  L3_2(L4_2)
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A2_2
  L5_2 = A2_2.findWidget
  L7_2 = "tick"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = A2_2.width
  L9_2 = L5_2.width
  L8_2 = L8_2 - L9_2
  L8_2 = L8_2 / 2
  L7_2 = L7_2(L8_2)
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = A2_2.height
  L10_2 = L5_2.height
  L9_2 = L9_2 - L10_2
  L9_2 = L9_2 / 2
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2.position = L6_2
  L7_2 = A2_2
  L6_2 = A2_2.findWidget
  L8_2 = "x_value"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L6_2.caption
    L9_2 = L6_2
    L8_2 = L6_2.changeWidgetSkin
    L10_2 = "TextBoxSkin"
    L8_2(L9_2, L10_2)
    L9_2 = L6_2
    L8_2 = L6_2.setProperty
    L10_2 = "FontName"
    L11_2 = "ng_main_10_ol"
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L6_2
    L8_2 = L6_2.setProperty
    L10_2 = "TextOutlineColour"
    L11_2 = "#000000"
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L6_2
    L8_2 = L6_2.setProperty
    L10_2 = "TextAlign"
    L11_2 = "Center Bottom"
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = 0
    L10_2 = A2_2.height
    L10_2 = L10_2 - 12
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.position = L8_2
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = A2_2.width
    L10_2 = 12
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.size = L8_2
    L6_2.caption = L7_2
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "reward_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.setUserString
  L10_2 = "dnt_destroy"
  L11_2 = "true"
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A0_2._cells
  L9_2 = A3_2.id
  L8_2 = L8_2[L9_2]
  if not L8_2 then
    L8_2 = L4_1.setup_button_click
    L9_2 = L7_2
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.take_reward
      L3_3 = A0_3
      L4_3 = A3_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L8_2(L9_2, L10_2)
  end
  L8_2 = A0_2._cells
  L9_2 = A3_2.id
  L10_2 = {}
  L10_2.widget = A1_2
  L10_2.index = A4_2
  L8_2[L9_2] = L10_2
end

L9_1.setup_reward = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2._rewards
  L3_2 = A0_2._rewards
  L3_2 = #L3_2
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "progress"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = tonumber
  L6_2 = L3_2
  L5_2 = L3_2.getUserString
  L7_2 = "TrackMin"
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  if not L4_2 then
    L4_2 = 8
  end
  L5_2 = 0
  L6_2 = 0
  if L2_2 then
    L7_2 = L3_2.width
    if L7_2 then
      goto lbl_25
    end
  end
  L7_2 = 0
  ::lbl_25::
  L8_2 = ipairs
  L9_2 = A0_2._rewards
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = A0_2._cells
    L14_2 = L12_2.id
    L13_2 = L13_2[L14_2]
    L14_2 = L13_2.index
    L15_2 = A0_2._rewards
    L15_2 = #L15_2
    if L14_2 == L15_2 then
      L14_2 = L3_2.width
      if L14_2 then
        goto lbl_48
      end
    end
    L14_2 = L13_2.widget
    L14_2 = L14_2.left
    L15_2 = L13_2.widget
    L15_2 = L15_2.width
    L15_2 = L15_2 / 2
    L14_2 = L14_2 + L15_2
    L15_2 = L3_2.left
    L14_2 = L14_2 - L15_2
    ::lbl_48::
    L15_2 = L12_2.progress_target
    if A1_2 < L15_2 then
      L15_2 = L14_2 - L6_2
      L16_2 = math
      L16_2 = L16_2.max
      L17_2 = 0
      L18_2 = A1_2 - L5_2
      L16_2 = L16_2(L17_2, L18_2)
      L15_2 = L15_2 * L16_2
      L16_2 = math
      L16_2 = L16_2.max
      L17_2 = 1
      L18_2 = L12_2.progress_target
      L18_2 = L18_2 - L5_2
      L16_2 = L16_2(L17_2, L18_2)
      L15_2 = L15_2 / L16_2
      L7_2 = L6_2 + L15_2
      break
    end
    L5_2 = L12_2.progress_target
    L6_2 = L14_2
  end
  if A1_2 <= 0 then
    L8_2 = 0
    return L8_2
  end
  L8_2 = math
  L8_2 = L8_2.min
  L9_2 = L3_2.progressRange
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = 0
  L12_2 = math
  L12_2 = L12_2.floor
  L13_2 = L7_2 - L4_2
  L13_2 = L13_2 + 0.5
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L12_2(L13_2)
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  return L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
end

L9_1.get_progress_position = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.progressPosition = A1_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._rewards
  L5_2 = A0_2._rewards
  L5_2 = #L5_2
  L4_2 = L4_2[L5_2]
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = A0_2._rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2._cells
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    L13_2 = L3_2
    L12_2 = L3_2.is_reward_available
    L14_2 = L10_2.id
    L15_2 = L5_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    if L12_2 then
      L13_2 = A0_2
      L12_2 = A0_2.get_progress_position
      L14_2 = L10_2.progress_target
      L12_2 = L12_2(L13_2, L14_2)
      L12_2 = A1_2 >= L12_2
    end
    L13_2 = L11_2.available
    if L13_2 ~= L12_2 then
      L11_2.available = L12_2
      if L12_2 then
        L13_2 = L8_1.add_anim
        L14_2 = L11_2.widget
        L15_2 = {}
        L15_2.name = "/images/animations/item_back.nxa"
        L16_2 = L10_2.id
        L17_2 = L4_2.id
        if L16_2 == L17_2 then
          L16_2 = 0.3
          if L16_2 then
            goto lbl_54
          end
        end
        L16_2 = 0.2
        ::lbl_54::
        L15_2.scale = L16_2
        L15_2.need_pulse = true
        L13_2(L14_2, L15_2)
      else
        L13_2 = L11_2.widget
        L14_2 = L13_2
        L13_2 = L13_2.findWidget
        L15_2 = "container"
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = L13_2.Thread
        L15_2 = L14_2
        L14_2 = L14_2.Clear
        L14_2(L15_2)
        L14_2 = L13_2.Transform
        L14_2.Scale = 1
        L14_2 = L11_2.widget
        L15_2 = L14_2
        L14_2 = L14_2.findWidget
        L16_2 = "reward_animation"
        L14_2 = L14_2(L15_2, L16_2)
        L14_2.object = nil
      end
    end
  end
end

L9_1.set_progress_position = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "progress"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = tonumber
  L4_2 = L1_2
  L3_2 = L1_2.getUserString
  L5_2 = "TrackMin"
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  if not L2_2 then
    L2_2 = 8
  end
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = 1
  L5_2 = L1_2.width
  L5_2 = L5_2 - L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.progressRange = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.set_progress_position
  L6_2 = A0_2
  L5_2 = A0_2.get_progress_position
  L7_2 = A0_2.window
  L8_2 = L7_2
  L7_2 = L7_2.get_model
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.state
  L7_2 = L7_2.damage
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L9_1.update = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2.window
  L4_2 = L3_2._locked
  if L4_2 then
    return
  end
  L4_2 = L2_1.instance
  L6_2 = L3_2
  L5_2 = L3_2.get_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.is_reward_available
  L8_2 = A2_2.id
  L10_2 = L4_2
  L9_2 = L4_2.server_time
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  if not L6_2 then
    L6_2 = L6_1.get_reward_info
    L7_2 = L5_1.prepear_reward_data
    L8_2 = A2_2
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L7_2(L8_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    if L6_2 then
      L7_2 = L6_2.title
      if not L7_2 then
        L7_2 = ""
      end
      L9_2 = L5_2
      L8_2 = L5_2.is_reward_taken
      L10_2 = A2_2.id
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L8_2 = L7_2
        L9_2 = "\n"
        L10_2 = L0_1.format
        L11_2 = {}
        L12_2 = TRSTR
        L12_2 = L12_2["depths_chaos_event.reward_remaining"]
        L13_2 = L7_1.int_to_string
        L14_2 = math
        L14_2 = L14_2.max
        L15_2 = 0
        L16_2 = A2_2.progress_target
        L17_2 = L5_2.state
        L17_2 = L17_2.damage
        L16_2 = L16_2 - L17_2
        L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2, L16_2)
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
        L11_2.count = L13_2
        L11_2[1] = L12_2
        L10_2 = L10_2(L11_2)
        L7_2 = L8_2 .. L9_2 .. L10_2
      end
      L9_2 = L3_2
      L8_2 = L3_2.show_popup
      L10_2 = A1_2
      L11_2 = L7_2
      L8_2(L9_2, L10_2, L11_2)
    end
    return
  end
  L3_2._locked = true
  L6_2 = L3_1.depths_chaos_event_take_reward
  L7_2 = {}
  L8_2 = A2_2.id
  L7_2.reward_id = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L3_2._locked = false
  if L7_2 then
    L8_2 = L6_2.chests
    if L8_2 then
      L8_2 = L6_2.chests
      L8_2 = L8_2[1]
      if L8_2 then
        L9_2 = L3_2
        L8_2 = L3_2.show_chest_open
        L10_2 = A1_2
        L11_2 = L7_2
        L12_2 = L6_2
        L8_2(L9_2, L10_2, L11_2, L12_2)
    end
    else
      L8_2 = L4_1.drop_rewards_widget
      L9_2 = A1_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L9_2 = L7_2
      L8_2 = L7_2.free
      L8_2(L9_2)
    end
    L8_2 = L6_2.force_checker
    if L8_2 then
      L9_2 = L3_2
      L8_2 = L3_2.start_thread
      
      function L10_2()
        local L0_3, L1_3, L2_3
        L0_3 = L4_2
        L1_3 = L0_3
        L0_3 = L0_3.force_checker
        L2_3 = L6_2.force_checker
        L0_3(L1_3, L2_3)
      end
      
      L8_2(L9_2, L10_2)
    end
    L9_2 = L5_2
    L8_2 = L5_2.is_reward_taken
    L10_2 = A2_2.id
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = A0_2._cells
      L9_2 = A2_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = A0_2._rewards
      L10_2 = A0_2._rewards
      L10_2 = #L10_2
      L9_2 = L9_2[L10_2]
      L10_2 = L8_2.widget
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "reward_container"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L5_1.fill_event_reward
      L12_2 = L10_2
      L13_2 = L5_1.prepear_reward_data
      L14_2 = A2_2
      L13_2 = L13_2(L14_2)
      L14_2 = {}
      L15_2 = A2_2.id
      L16_2 = L9_2.id
      L15_2 = L15_2 == L16_2
      L14_2.is_small = L15_2
      L15_2 = A2_2.id
      L16_2 = L9_2.id
      L15_2 = L15_2 ~= L16_2
      L14_2.is_mini_30 = L15_2
      L14_2.disabled = true
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = A0_2
      L12_2 = A0_2.setup_reward
      L14_2 = L8_2.widget
      L15_2 = L11_2
      L16_2 = A2_2
      L17_2 = L8_2.index
      L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
    end
    L9_2 = L3_2
    L8_2 = L3_2.update_view
    L8_2(L9_2)
  end
end

L9_1.take_reward = L10_1
return L9_1
