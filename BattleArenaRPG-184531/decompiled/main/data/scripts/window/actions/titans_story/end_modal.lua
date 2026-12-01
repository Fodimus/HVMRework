local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.rewards_fill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.item_cell"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.scene_manager"
L10_1 = L10_1(L11_1)
L7_1.name = "titans_story_end_modal"

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/titans_story/reward_modal.layout"
end

L7_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.complete_action
  L1_2(L2_2)
end

L7_1.on_take_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.complete_action
  L1_2(L2_2)
end

L7_1.on_window_close_pressed = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.complete_action
  L1_2(L2_2)
end

L7_1.on_window_take_pressed = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._animate_open_thread
  if L1_2 then
    return
  end
  A0_2._complete_action = true
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_story
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = L3_2.need_collect_rewards
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
    return
  end
  L4_2 = L2_1.complete_action
  L5_2 = {}
  L5_2.action = "titans_story"
  L4_2 = L4_2(L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = Sandbox
    L6_2 = L6_2.LuaThread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = L5_2
      A0_2._drop = L0_3
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "rewards_panel"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.drop_rewards
      L3_3 = L0_3
      L4_3 = L5_2
      L5_3 = L4_2
      L1_3(L2_3, L3_3, L4_3, L5_3)
      A0_2._animate_open_thread = nil
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.close
      L1_3(L2_3)
    end
    
    L6_2 = L6_2(L7_2)
    A0_2._animate_open_thread = L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.close
    L6_2(L7_2)
  end
end

L7_1.complete_action = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = L4_1.absolute_center
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = A3_2.rewards
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L8_1.reward_type
    L11_2 = L11_2.item
    if L10_2 == L11_2 then
      L10_2 = L9_1.items
      L10_2 = L10_2.by_id
      L11_2 = L9_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = L10_2 or L11_2
      if L10_2 then
        L11_2 = L10_2.category
        L12_2 = L8_1.item_category_types
        L12_2 = L12_2.titan_soul_stone
        L11_2 = L11_2 == L12_2
      end
      if L11_2 then
        L12_2 = MyGUI
        L12_2 = L12_2.LayoutManager
        L12_2 = L12_2.getInstancePtr
        L12_2 = L12_2()
        L13_2 = L12_2
        L12_2 = L12_2.loadLayout
        L14_2 = "ui/chests/medium_item_cell.layout"
        L15_2 = ""
        L16_2 = A1_2
        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
        L12_2 = L12_2[1]
        L13_2 = L6_1.fill_layout
        L14_2 = L12_2
        L15_2 = L9_2
        L13_2(L14_2, L15_2)
        L14_2 = L12_2
        L13_2 = L12_2.setUserString
        L15_2 = "drop_to"
        L16_2 = "heroes"
        L13_2(L14_2, L15_2, L16_2)
        L13_2 = L4_1.drop_rewards_widget
        L14_2 = L12_2
        L15_2 = A2_2
        L13_2(L14_2, L15_2)
      end
    else
      L10_2 = L9_2.type
      L11_2 = L8_1.reward_type
      L11_2 = L11_2.titan_attack
      if L10_2 == L11_2 then
        L10_2 = L3_1.get_reward_icon
        L11_2 = L9_2.type
        L10_2 = L10_2(L11_2)
        L12_2 = A2_2
        L11_2 = A2_2.get_locker
        L13_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2)
        if not L11_2 then
          goto lbl_145
        end
        if L11_2 then
          L13_2 = L11_2
          L12_2 = L11_2.get_diff
          L12_2 = L12_2(L13_2)
          if L12_2 then
            goto lbl_74
          end
        end
        L12_2 = 0
        ::lbl_74::
        L13_2 = L10_1.current_scene
        L14_2 = L13_2
        L13_2 = L13_2.drop_resource
        L15_2 = {}
        L15_2.locker = L11_2
        L15_2.start_pos = L4_2
        L15_2.count = L12_2
        L13_2(L14_2, L15_2)
        L14_2 = A2_2
        L13_2 = A2_2.remove_locker
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
      else
        L10_2 = L9_2.type
        L11_2 = L8_1.reward_type
        L11_2 = L11_2.elemental_stone
        if L10_2 == L11_2 then
          L10_2 = L8_1.elemental_stones
          L10_2 = #L10_2
          L11_2 = 1
          L12_2 = L10_2
          L13_2 = 1
          for L14_2 = L11_2, L12_2, L13_2 do
            L15_2 = "elemental_stone_"
            L16_2 = L14_2
            L15_2 = L15_2 .. L16_2
            L16_2 = L3_1.get_reward_icon
            L17_2 = L8_1.reward_type
            L17_2 = L17_2[L15_2]
            L16_2 = L16_2(L17_2)
            L18_2 = A2_2
            L17_2 = A2_2.get_locker
            L19_2 = L16_2
            L17_2 = L17_2(L18_2, L19_2)
            L18_2 = L10_1.current_scene
            L19_2 = L18_2
            L18_2 = L18_2.drop_resource
            L20_2 = {}
            L20_2.locker = L17_2
            L20_2.start_pos = L4_2
            L21_2 = math
            L21_2 = L21_2.floor
            L22_2 = L9_2.amount
            L22_2 = L22_2 / L10_2
            L21_2 = L21_2(L22_2)
            L20_2.count = L21_2
            L18_2(L19_2, L20_2)
          end
        else
          L10_2 = L3_1.get_reward_icon
          L11_2 = L9_2.type
          L10_2 = L10_2(L11_2)
          L12_2 = A2_2
          L11_2 = A2_2.get_locker
          L13_2 = L10_2
          L11_2 = L11_2(L12_2, L13_2)
          if L11_2 then
            if L11_2 then
              L13_2 = L11_2
              L12_2 = L11_2.get_diff
              L12_2 = L12_2(L13_2)
              if L12_2 then
                goto lbl_135
              end
            end
            L12_2 = 0
            ::lbl_135::
            L13_2 = L10_1.current_scene
            L14_2 = L13_2
            L13_2 = L13_2.drop_resource
            L15_2 = {}
            L15_2.locker = L11_2
            L15_2.start_pos = L4_2
            L15_2.count = L12_2
            L13_2(L14_2, L15_2)
            L14_2 = A2_2
            L13_2 = A2_2.remove_locker
            L15_2 = L11_2
            L13_2(L14_2, L15_2)
          end
        end
      end
    end
    ::lbl_145::
  end
  L5_2 = A3_2.chests
  if L5_2 then
    L5_2 = A3_2.chests
    L5_2 = #L5_2
    if 0 < L5_2 then
      L5_2 = {}
      L6_2 = {}
      L7_2 = ipairs
      L8_2 = A3_2.chests
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L11_2.rewards
        L13_2 = {}
        L13_2.scale = 0.18
        L13_2.chest_pos = L4_2
        L14_2 = L11_2.type
        L13_2.type = L14_2
        L14_2 = L11_2.level
        L13_2.league = L14_2
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L5_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L6_2
        L16_2 = L12_2
        L14_2(L15_2, L16_2)
      end
      L8_2 = A0_2
      L7_2 = A0_2.multi_animate_open
      L9_2 = L6_2
      L10_2 = A2_2
      L11_2 = L5_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  else
    L5_2 = A3_2.drop_rune_rnd
    if L5_2 then
      L5_2 = A3_2.drop_rune_rnd
      L5_2 = #L5_2
      if 0 < L5_2 then
        L5_2 = require
        L6_2 = "window.rune.random_rune_modal"
        L5_2 = L5_2(L6_2)
        L6_2 = L5_2
        L7_2 = A3_2.drop_rune_rnd
        L8_2 = A2_2
        L6_2 = L6_2(L7_2, L8_2)
        L8_2 = L6_2
        L7_2 = L6_2.show
        L7_2(L8_2)
      end
    end
  end
  A0_2._drop = nil
  L6_2 = A2_2
  L5_2 = A2_2.free
  L5_2(L6_2)
end

L7_1.drop_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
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

L7_1.multi_animate_open = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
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

L7_1.update = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._drop
  if L1_2 then
    L1_2 = A0_2._drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = A0_2._complete_action
  if not L1_2 then
    L1_2 = L5_1.instance
    L2_2 = L1_2.model
    L2_2 = L2_2.actions
    L2_2 = L2_2.titans_story
    L4_2 = L2_2
    L3_2 = L2_2.get_info
    L6_2 = L1_2
    L5_2 = L1_2.server_time
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L4_2 = L3_2.need_collect_rewards
    if L4_2 then
      L4_2 = L2_1.complete_action
      L5_2 = {}
      L5_2.action = "titans_story"
      L4_2 = L4_2(L5_2)
      L6_2 = L1_2
      L5_2 = L1_2.execute
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_close = L11_1
return L7_1
