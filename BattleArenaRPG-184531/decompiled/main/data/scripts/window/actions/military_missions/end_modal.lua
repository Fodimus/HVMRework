local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "military_missions_end"

function L8_1(A0_2)
  local L1_2, L2_2
  A0_2._action = "military_missions"
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/military_missions/end_modal.layout"
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["action.military_missions.title"]
  L1_2.caption = L2_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.military_missions
  L4_2 = L2_2
  L3_2 = L2_2.get_last_active_def
  L3_2 = L3_2(L4_2)
  L4_2 = "icon_pass_common"
  if L3_2 then
    L5_2 = L3_2.start_at
    L5_2 = L5_2 + 1
    L7_2 = L2_2
    L6_2 = L2_2.has_advance_donate_pass
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L4_2 = "icon_pass_advanced"
    else
      L7_2 = L2_2
      L6_2 = L2_2.has_donate_pass
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L4_2 = "icon_pass"
      end
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "pass_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/military_missions/"
  L9_2 = L4_2
  L10_2 = ".nxi"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "caption_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_1.center_widgets_in_container_h
  L8_2 = L6_2
  L9_2 = {}
  L10_2 = L5_2
  L11_2 = L1_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = 0
  L7_2(L8_2, L9_2, L10_2)
end

L7_1.setup_window = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.complete_action
  L1_2(L2_2)
end

L7_1.on_take_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.complete_action
  L1_2(L2_2)
end

L7_1.on_window_close_pressed = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.complete_action
  L1_2(L2_2)
end

L7_1.on_window_take_pressed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.season_id
  return L2_2
end

L7_1.get_action_season_id = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._animate_open_thread
  if L1_2 then
    return
  end
  A0_2._complete_action = true
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L3_2 = A0_2._action
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L4_2 = L3_2.need_collect_rewards
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_action_season_id
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.complete_action
  L6_2 = {}
  L7_2 = A0_2._action
  L6_2.action = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = L1_2
  L6_2 = L1_2.execute_drop
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = {}
    L8_2 = A0_2._action
    L7_2.k1 = L4_2
    L7_2[1] = L8_2
    L8_2 = L6_1.stat_rewards
    L9_2 = L5_2.rewards
    L10_2 = L7_2
    L11_2 = {}
    L12_2 = A0_2._action
    L11_2.mechanics = L12_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = Sandbox
    L8_2 = L8_2.LuaThread
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
      L0_3 = L6_2
      A0_2._drop = L0_3
      L0_3 = L5_2.force_checker
      if L0_3 then
        L0_3 = L1_2
        L1_3 = L0_3
        L0_3 = L0_3.get_checker
        L2_3 = L5_2.force_checker
        L0_3 = L0_3(L1_3, L2_3)
        while L0_3 do
          L1_3 = L0_3.triggered
          if not L1_3 then
            break
          end
          L1_3 = L1_2
          L2_3 = L1_3
          L1_3 = L1_3.force_checker
          L3_3 = L5_2.force_checker
          L1_3(L2_3, L3_3)
          L2_3 = L0_3
          L1_3 = L0_3.process
          L3_3 = L1_2
          L1_3(L2_3, L3_3)
        end
      end
      L0_3 = L5_2.chests
      if L0_3 then
        L0_3 = next
        L1_3 = L5_2.chests
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = {}
          L1_3 = {}
          L2_3 = A0_2.root
          L3_3 = L2_3
          L2_3 = L2_3.findWidget
          L4_3 = "take"
          L2_3 = L2_3(L3_3, L4_3)
          L3_3 = {}
          L4_3 = L2_3.absolutePosition
          L4_3 = L4_3.left
          L5_3 = L2_3.absolutePosition
          L5_3 = L5_3.top
          L3_3[1] = L4_3
          L3_3[2] = L5_3
          L4_3 = ipairs
          L5_3 = L5_2.chests
          L4_3, L5_3, L6_3 = L4_3(L5_3)
          for L7_3, L8_3 in L4_3, L5_3, L6_3 do
            L9_3 = L8_3.rewards
            L10_3 = {}
            L10_3.scale = 0.3
            L10_3.chest_pos = L3_3
            L11_3 = L8_3.type
            L10_3.type = L11_3
            L11_3 = L8_3.level
            L10_3.league = L11_3
            L11_3 = table
            L11_3 = L11_3.insert
            L12_3 = L0_3
            L13_3 = L10_3
            L11_3(L12_3, L13_3)
            L11_3 = table
            L11_3 = L11_3.insert
            L12_3 = L1_3
            L13_3 = L9_3
            L11_3(L12_3, L13_3)
          end
          L4_3 = require
          L5_3 = "window.season_battle.multy_chest_opening_modal"
          L4_3 = L4_3(L5_3)
          L5_3 = L4_3
          L6_3 = L0_3
          L7_3 = L1_3
          L8_3 = L6_2
          L5_3 = L5_3(L6_3, L7_3, L8_3)
          L7_3 = L5_3
          L6_3 = L5_3.show
          L6_3(L7_3)
          L7_3 = L5_3
          L6_3 = L5_3.wait_close
          L6_3(L7_3)
        end
      end
      L0_3 = L5_2.drop_rune_rnd
      if L0_3 then
        L0_3 = L5_2.drop_rune_rnd
        L0_3 = #L0_3
        if 0 < L0_3 then
          L0_3 = require
          L1_3 = "window.rune.random_rune_modal"
          L0_3 = L0_3(L1_3)
          L1_3 = L0_3
          L2_3 = L5_2.drop_rune_rnd
          L3_3 = L6_2
          L1_3 = L1_3(L2_3, L3_3)
          L3_3 = L1_3
          L2_3 = L1_3.show
          L2_3(L3_3)
          L3_3 = L1_3
          L2_3 = L1_3.wait_close
          L2_3(L3_3)
        end
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.drop_rewards
      L2_3 = L6_2
      L3_3 = L5_2.rewards
      L0_3(L1_3, L2_3, L3_3)
      A0_2._animate_open_thread = nil
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    
    L8_2 = L8_2(L9_2)
    A0_2._animate_open_thread = L8_2
  else
    L8_2 = A0_2
    L7_2 = A0_2.close
    L7_2(L8_2)
  end
end

L7_1.complete_action = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rewards_lable"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = require
  L5_2 = "ui.item_cell"
  L4_2 = L4_2(L5_2)
  L5_2 = require
  L6_2 = "ui.relic_cell"
  L5_2 = L5_2(L6_2)
  L6_2 = require
  L7_2 = "model.defs"
  L6_2 = L6_2(L7_2)
  L7_2 = require
  L8_2 = "model.constants"
  L7_2 = L7_2(L8_2)
  L8_2 = require
  L9_2 = "ui.scene_manager"
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L10_2 = L3_2.absolutePosition
  L10_2 = L10_2.left
  L11_2 = L3_2.width
  L11_2 = L11_2 / 2
  L10_2 = L10_2 + L11_2
  L11_2 = L3_2.absolutePosition
  L11_2 = L11_2.top
  L12_2 = L3_2.height
  L12_2 = L12_2 / 2
  L11_2 = L11_2 + L12_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = ipairs
  L11_2 = A2_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.in_chest
    if not L15_2 then
      L15_2 = L14_2.type
      L16_2 = L7_2.reward_type
      L16_2 = L16_2.item
      if L15_2 == L16_2 then
        L15_2 = {}
        L16_2 = L6_2.items
        L16_2 = L16_2.by_id
        L17_2 = L14_2.id
        L16_2 = L16_2[L17_2]
        L17_2 = L16_2 or L17_2
        if L16_2 then
          L17_2 = L16_2.category
          L18_2 = L7_2.item_category_types
          L18_2 = L18_2.soul_stone
          L17_2 = L17_2 == L18_2
        end
        if L17_2 then
          L18_2 = "heroes"
          if L18_2 then
            goto lbl_74
          end
        end
        L18_2 = "items"
        ::lbl_74::
        L15_2.drop_to = L18_2
        L18_2 = MyGUI
        L18_2 = L18_2.LayoutManager
        L18_2 = L18_2.getInstancePtr
        L18_2 = L18_2()
        L19_2 = L18_2
        L18_2 = L18_2.loadLayout
        L20_2 = "ui/chests/medium_item_cell.layout"
        L21_2 = ""
        L22_2 = L3_2
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
        L18_2 = L18_2[1]
        L19_2 = L4_2.fill_layout
        L20_2 = L18_2
        L21_2 = L14_2
        L19_2(L20_2, L21_2)
        L19_2 = L4_1.widget_to_sprite
        L21_2 = L18_2
        L20_2 = L18_2.findWidget
        L22_2 = "item_container"
        L20_2, L21_2, L22_2 = L20_2(L21_2, L22_2)
        L19_2 = L19_2(L20_2, L21_2, L22_2)
        L15_2.image = L19_2
        L15_2.from = L9_2
        L15_2.image_scale = 0.5
        L19_2 = L4_1.drop_item
        L20_2 = L15_2
        L21_2 = A0_2
        L19_2(L20_2, L21_2)
      else
        L15_2 = L14_2.type
        L16_2 = L7_2.reward_type
        L16_2 = L16_2.relic
        if L15_2 == L16_2 then
          L15_2 = {}
          L15_2.drop_to = "items"
          L16_2 = MyGUI
          L16_2 = L16_2.LayoutManager
          L16_2 = L16_2.getInstancePtr
          L16_2 = L16_2()
          L17_2 = L16_2
          L16_2 = L16_2.loadLayout
          L18_2 = "ui/chests/big_relic_cell.layout"
          L19_2 = ""
          L20_2 = L3_2
          L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
          L16_2 = L16_2[1]
          L17_2 = L5_2.fill_layout
          L18_2 = L16_2
          L19_2 = {}
          L20_2 = L14_2.id
          L19_2.id = L20_2
          L20_2 = L14_2.tag
          L19_2.tag = L20_2
          L17_2(L18_2, L19_2)
          L17_2 = L4_1.widget_to_sprite
          L19_2 = L16_2
          L18_2 = L16_2.findWidget
          L20_2 = "item_container"
          L18_2, L19_2, L20_2, L21_2, L22_2 = L18_2(L19_2, L20_2)
          L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
          L15_2.image = L17_2
          L15_2.from = L9_2
          L15_2.image_scale = 0.5
          L17_2 = L4_1.drop_item
          L18_2 = L15_2
          L19_2 = A0_2
          L17_2(L18_2, L19_2)
        else
          L15_2 = L3_1.get_reward_icon
          L16_2 = L14_2.type
          L15_2 = L15_2(L16_2)
          L17_2 = A1_2
          L16_2 = A1_2.get_locker
          L18_2 = L15_2
          L16_2 = L16_2(L17_2, L18_2)
          if L16_2 then
            if L16_2 then
              L18_2 = L16_2
              L17_2 = L16_2.get_diff
              L17_2 = L17_2(L18_2)
              if L17_2 then
                goto lbl_155
              end
            end
            L17_2 = 0
            ::lbl_155::
            L18_2 = L8_2.current_scene
            L19_2 = L18_2
            L18_2 = L18_2.drop_resource
            L20_2 = {}
            L20_2.locker = L16_2
            L20_2.start_pos = L9_2
            L20_2.count = L17_2
            L18_2(L19_2, L20_2)
            L19_2 = A1_2
            L18_2 = A1_2.remove_locker
            L20_2 = L16_2
            L18_2(L19_2, L20_2)
          end
        end
      end
    end
  end
  A0_2._drop = nil
  L11_2 = A1_2
  L10_2 = A1_2.free
  L10_2(L11_2)
end

L7_1.drop_rewards = L8_1

function L8_1(A0_2, A1_2)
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

L7_1.update = L8_1

function L8_1(A0_2)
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
    L3_2 = A0_2._action
    L2_2 = L2_2[L3_2]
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
      L6_2 = A0_2._action
      L5_2.action = L6_2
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

L7_1.on_close = L8_1
return L7_1
