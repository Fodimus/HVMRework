local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rewards_fill"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.campaign.chest_opening_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_info_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.season_battle.reward_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.context"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "twiste_fortune_wnd"
L10_1.parent_visible = true
L11_1 = 15
L12_1 = {}
L12_1.halloween = "fortune_reward_window_halloween.layout"

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  if A2_2 then
    L3_2 = L12_1[A2_2]
    if L3_2 then
      L3_2 = "ui/actions/twiste_choose/"
      L4_2 = L12_1[A2_2]
      L3_2 = L3_2 .. L4_2
      A0_2.layout = L3_2
  end
  else
    A0_2.layout = "ui/actions/twiste_choose/fortune_reward_window.layout"
  end
  L3_2 = A1_2.drop
  A0_2._drop = L3_2
  L3_2 = A1_2.cmd
  A0_2.cmd = L3_2
  L3_2 = A0_2.cmd
  L3_2 = L3_2.is_multy
  A0_2.is_multy = L3_2
end

L10_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards_lb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.is_multy
  if L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2["twiste_choose.reward_wnd_multy"]
    if L2_2 then
      goto lbl_18
    end
  end
  L2_2 = TRSTR
  L2_2 = L2_2["twiste_choose.reward_wnd"]
  ::lbl_18::
  L1_2.caption = L2_2
  L2_2 = L8_1
  L3_2 = A0_2.root
  L4_2 = "none"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.reward_popup = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rewards_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = {}
  A0_2._rewards_data = L4_2
  L4_2 = ipairs
  L5_2 = A0_2.cmd
  L5_2 = L5_2.fortune_rewards
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_1.twiste_fortune_rewards
    L9_2 = L9_2.by_num
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = L11_1
      if L8_2 == L10_2 then
        L10_2 = L9_1.instance
        L10_2 = L10_2.model
        L10_2 = L10_2.twiste_choose
        L11_2 = L10_2
        L10_2 = L10_2.fill_main_reward
        L12_2 = L9_2
        L10_2 = L10_2(L11_2, L12_2)
        L9_2 = L10_2
      end
      L10_2 = MyGUI
      L10_2 = L10_2.LayoutManager
      L10_2 = L10_2.getInstancePtr
      L10_2 = L10_2()
      L11_2 = L10_2
      L10_2 = L10_2.loadLayout
      L12_2 = "ui/actions/twiste_choose/twiste_fortune_reward.layout"
      L13_2 = ""
      L14_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
      L10_2 = L10_2[1]
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L12_2 = A0_2
      L11_2 = A0_2.fill_reward_widget
      L13_2 = L9_2
      L14_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2._rewards_data
      L14_2 = {}
      L14_2.reward = L9_2
      L14_2.widget = L10_2
      L14_2.rew_w = L11_2
      L12_2(L13_2, L14_2)
      L13_2 = L10_2
      L12_2 = L10_2.eventMouseButtonClick
      
      function L14_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_reward_click
        L2_3 = L11_2
        L3_3 = L9_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L12_2(L13_2, L14_2)
    end
  end
  L4_2 = A0_2._rewards_data
  L4_2 = #L4_2
  if L4_2 < 5 then
    L5_2 = A0_2
    L4_2 = A0_2.resize
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = 182
    L8_2 = 112
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  end
  L4_2 = L4_1.center_widgets_in_container_h
  L5_2 = L2_2
  L6_2 = L3_2
  L7_2 = nil
  L8_2 = nil
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L10_1.on_show = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L2_1.prepear_reward_data
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.chest_type
  if L4_2 then
    L4_2 = L3_2.amount
    if L4_2 == 1 then
      L3_2.amount = nil
    end
  end
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "reward_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.fill_event_reward
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = {}
  L8_2.is_small = true
  L8_2.disabled = false
  L8_2.TextAlign = "HCenter Bottom"
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  return L6_2
end

L10_1.fill_reward_widget = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_drop
  L1_2(L2_2)
end

L10_1.on_take_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_drop
  L1_2(L2_2)
end

L10_1.on_window_close_pressed = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_drop
  L1_2(L2_2)
end

L10_1.on_window_take_pressed = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._animate_open_thread
  if L1_2 then
    return
  end
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.cmd
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L0_3 = A0_2._rewards_data
    if not L0_3 then
      L0_3 = {}
    end
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "rewards_panel"
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = ipairs
    L3_3 = L1_2.chests
    if not L3_3 then
      L3_3 = {}
    end
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L7_3 = L0_1.ifind
      L8_3 = L0_3
      
      function L9_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = A0_4.reward
        L2_4 = L1_4.num
        L3_4 = L6_3.index
        L2_4 = L2_4 == L3_4
        return L2_4
      end
      
      L7_3, L8_3 = L7_3(L8_3, L9_3)
      if L7_3 then
        L9_3 = table
        L9_3 = L9_3.remove
        L10_3 = L0_3
        L11_3 = L7_3
        L9_3(L10_3, L11_3)
      end
      if L8_3 then
        L9_3 = L8_3.widget
        if L9_3 then
          goto lbl_33
        end
      end
      L9_3 = L1_3
      ::lbl_33::
      L10_3 = L4_1.absolute_center
      L11_3 = L9_3
      L10_3 = L10_3(L11_3)
      L11_3 = L6_3.rewards
      L12_3 = A0_2._drop
      L13_3 = L12_3
      L12_3 = L12_3.extract
      L14_3 = L11_3
      L12_3 = L12_3(L13_3, L14_3)
      L13_3 = L5_1
      L14_3 = {}
      L15_3 = L6_3.type
      L14_3.type = L15_3
      L15_3 = L6_3.level
      L14_3.league = L15_3
      L14_3.chest_pos = L10_3
      L14_3.scale = 0.3
      L15_3 = {}
      L16_3 = L11_3
      L15_3[1] = L16_3
      L16_3 = L12_3
      L13_3 = L13_3(L14_3, L15_3, L16_3)
      L15_3 = L13_3
      L14_3 = L13_3.show
      L14_3(L15_3)
      L15_3 = L13_3
      L14_3 = L13_3.wait_close
      L14_3(L15_3)
    end
    L2_3 = L1_2.drop_rune_rnd
    if L2_3 then
      L2_3 = L1_2.drop_rune_rnd
      L2_3 = #L2_3
      if 0 < L2_3 then
        L2_3 = L0_1.ifind
        L3_3 = L0_3
        
        function L4_3(A0_4)
          local L1_4, L2_4, L3_4
          L1_4 = A0_4.reward
          L2_4 = L1_4.type
          L3_4 = L6_1.extra_reward_type
          L3_4 = L3_4.rune_rnd
          L2_4 = L2_4 == L3_4
          return L2_4
        end
        
        L2_3, L3_3 = L2_3(L3_3, L4_3)
        if L2_3 then
          L4_3 = table
          L4_3 = L4_3.remove
          L5_3 = L0_3
          L6_3 = L2_3
          L4_3(L5_3, L6_3)
        end
        L4_3 = require
        L5_3 = "window.rune.random_rune_modal"
        L4_3 = L4_3(L5_3)
        L5_3 = L4_3
        L6_3 = L1_2.drop_rune_rnd
        L7_3 = A0_2._drop
        L5_3 = L5_3(L6_3, L7_3)
        L7_3 = L5_3
        L6_3 = L5_3.show
        L6_3(L7_3)
      end
    end
    L2_3 = ipairs
    L3_3 = L0_3
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L7_3 = L4_1.drop_rewards_widget
      L8_3 = L6_3.rew_w
      L9_3 = A0_2._drop
      L7_3(L8_3, L9_3)
    end
    A0_2._animate_open_thread = nil
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.close
    L2_3(L3_3)
  end
  
  L2_2 = L2_2(L3_2)
  A0_2._animate_open_thread = L2_2
end

L10_1.show_drop = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L2_1.prepear_reward_data
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L7_1.get_reward_info
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.title
    if L5_2 then
      L5_2 = A0_2.reward_popup
      L6_2 = L5_2
      L5_2 = L5_2.update_info
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      L5_2 = A0_2.reward_popup
      L5_2 = L5_2.root
      L6_2 = L5_2
      L5_2 = L5_2.show_on_widget
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
    end
  end
end

L10_1.on_reward_click = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._animate_open_thread
  if L2_2 then
    L2_2 = A0_2._animate_open_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L10_1.update = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2._drop
  if L1_2 then
    L1_2 = A0_2._drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L13_1
return L10_1
