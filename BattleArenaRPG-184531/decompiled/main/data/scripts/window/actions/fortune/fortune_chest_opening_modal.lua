local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.chest.chest_opening_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.anim.money_get"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.relic_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "fortune_chest_opening_modal"

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A3_2
  L4_2 = A3_2.extract
  L6_2 = A2_2[1]
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L9_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = {}
  L9_2 = A2_2[1]
  L8_2[1] = L9_2
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.full_drop = A3_2
  A0_2.layout = "ui/actions/fortune/fortune_chest_opening_window.layout"
  A0_2.chests = A2_2
  A0_2.visual_data = A1_2
  A0_2.current_chest = 1
end

L9_1._init = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L1_2.absolutePosition
  L3_2 = L3_2.left
  L3_2 = L3_2 + 282
  L4_2 = L1_2.absolutePosition
  L4_2 = L4_2.top
  L4_2 = L4_2 + 90
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.chest_pos = L2_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.prepare_gui
  L3_2 = A0_2
  L4_2 = ...
  L2_2(L3_2, L4_2)
end

L9_1.prepare_gui = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = A0_2.data
  L2_2 = L2_2.type
  L1_2.type = L2_2
  L2_2 = A0_2.chest_scene
  L1_2.container = L2_2
  L2_2 = A0_2.thread
  L1_2.thread = L2_2
  L2_2 = A0_2.data
  L2_2 = L2_2.scale
  L1_2.scale = L2_2
  L2_2 = A0_2.data
  L2_2 = L2_2.chest_pos
  L1_2.pos = L2_2
  L1_2.animation_name = "/images/chests.nxa#fortune_chest"
  return L1_2
end

L9_1.get_chest_anim_data = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A0_2.rewards
  L3_2 = L3_2[1]
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = 0
    L3_3 = 0
    L4_3 = A0_3.type
    L5_3 = L3_1.reward_type
    L5_3 = L5_3.item
    if L4_3 == L5_3 then
      L4_3 = L4_1
      L5_3 = L4_3
      L4_3 = L4_3.get_hero_with_stone
      L6_3 = A0_3.id
      L4_3 = L4_3(L5_3, L6_3)
      if L4_3 then
        L5_3 = L5_1.is_legend
        L6_3 = L4_3.id
        L5_3 = L5_3(L6_3)
        if L5_3 then
          L2_3 = 1
        else
          L5_3 = L5_1.is_unic
          L6_3 = L4_3.id
          L5_3 = L5_3(L6_3)
          if L5_3 then
            L2_3 = 1.1
          end
        end
      end
    end
    L4_3 = A1_3.type
    L5_3 = L3_1.reward_type
    L5_3 = L5_3.item
    if L4_3 == L5_3 then
      L4_3 = L4_1
      L5_3 = L4_3
      L4_3 = L4_3.get_hero_with_stone
      L6_3 = A1_3.id
      L4_3 = L4_3(L5_3, L6_3)
      if L4_3 then
        L5_3 = L5_1.is_legend
        L6_3 = L4_3.id
        L5_3 = L5_3(L6_3)
        if L5_3 then
          L3_3 = 1
        else
          L5_3 = L5_1.is_unic
          L6_3 = L4_3.id
          L5_3 = L5_3(L6_3)
          if L5_3 then
            L3_3 = 1.1
          end
        end
      end
    end
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.is_skin_coins_reward
    L6_3 = A0_3
    L4_3 = L4_3(L5_3, L6_3)
    if L4_3 then
      L2_3 = 0.5
    end
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.is_skin_coins_reward
    L6_3 = A1_3
    L4_3 = L4_3(L5_3, L6_3)
    if L4_3 then
      L3_3 = 0.5
    end
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.is_unique_reward
    L6_3 = A0_3
    L4_3 = L4_3(L5_3, L6_3)
    if L4_3 then
      L2_3 = 2
    end
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.is_unique_reward
    L6_3 = A1_3
    L4_3 = L4_3(L5_3, L6_3)
    if L4_3 then
      L3_3 = 2
    end
    L4_3 = L2_3 > L3_3
    return L4_3
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2.rewards
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = {}
      L13_2 = L11_2
      L12_2[1] = L13_2
      L13_2 = L11_2.type
      L14_2 = L3_1.reward_type
      L14_2 = L14_2.item
      if L13_2 == L14_2 then
        L13_2 = L4_1
        L14_2 = L13_2
        L13_2 = L13_2.is_artifact_item
        L15_2 = L11_2.id
        L13_2 = L13_2(L14_2, L15_2)
        if L13_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L1_2
          L15_2 = 1
          L16_2 = L12_2
          L13_2(L14_2, L15_2, L16_2)
      end
      else
        L13_2 = L11_2.type
        L14_2 = L3_1.reward_type
        L14_2 = L14_2.hero
        if L13_2 == L14_2 then
          L12_2.can_clean = true
        end
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L1_2
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L2_2 = A0_2.data
  L2_2 = L2_2.multiple_chests
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.rewards_sort
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.rewards = L2_2
  else
    A0_2.rewards = L1_2
  end
end

L9_1.build_rewards = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.type
  L3_2 = L3_1.reward_type
  L3_2 = L3_2.relic
  L2_2 = L2_2 == L3_2
  return L2_2
end

L9_1.is_unique_reward = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.getChildCount
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = L1_2
    L7_2 = L1_2.getChildAt
    L9_2 = L6_2 - 1
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.getUserString
      L10_2 = "create_fireworks"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L3_1.reward_type
      L9_2 = L9_2[L8_2]
      L10_2 = L3_1.reward_type
      L10_2 = L10_2.fortune_coins
      if L9_2 == L10_2 then
        return L7_2
      end
    end
  end
end

L9_1.find_fortune_coins_widget = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.state
  if L1_2 == "finished" then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.get_locker
    L3_2 = "fortune_coins"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2._prev_modal
    L3_2 = nil
    if L2_2 then
      L4_2 = L2_2.name
      if L4_2 then
        L4_2 = L2_2.name
        if L4_2 == "fortune_modal" then
          L3_2 = L2_2.resource_label
        end
      end
    end
    if L1_2 and L3_2 then
      L5_2 = A0_2
      L4_2 = A0_2.find_fortune_coins_widget
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = L2_1.create_fireworks
        L6_2 = {}
        L7_2 = {}
        L8_2 = L4_2.absolutePosition
        L8_2 = L8_2.left
        L9_2 = L4_2.width
        L9_2 = L9_2 * 0.5
        L8_2 = L8_2 + L9_2
        L9_2 = L4_2.absolutePosition
        L9_2 = L9_2.top
        L10_2 = L4_2.height
        L10_2 = L10_2 * 0.5
        L9_2 = L9_2 + L10_2
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        L6_2.start_pos = L7_2
        L8_2 = L3_2
        L7_2 = L3_2.get_icon_image
        L7_2 = L7_2(L8_2)
        L6_2.icon = L7_2
        L6_2.modal = L2_2
        L6_2.to_label = L3_2
        L6_2.locker = L1_2
        L8_2 = L1_2
        L7_2 = L1_2.get_diff
        L7_2 = L7_2(L8_2)
        L6_2.count = L7_2
        
        function L7_2()
          local L0_3, L1_3
          L0_3 = L2_2.set_button
          if L0_3 then
            L0_3 = L2_2
            L1_3 = L0_3
            L0_3 = L0_3.set_button
            L0_3(L1_3)
          end
        end
        
        L6_2.on_end = L7_2
        L5_2(L6_2)
        L5_2 = A0_2.drop
        L6_2 = L5_2
        L5_2 = L5_2.remove_locker
        L7_2 = L1_2
        L5_2(L6_2, L7_2)
      end
    end
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.drop_out_items
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
end

L9_1.drop_out_items = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = nil
  L6_2 = A1_2.type
  L7_2 = L3_1.reward_type
  L7_2 = L7_2.relic
  if L6_2 == L7_2 then
    L6_2 = A2_2
    L7_2 = "ui/chests/max_relic_cell.layout"
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
    L6_2 = L7_1.fill_layout
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = A1_2.id
    L8_2.id = L9_2
    L9_2 = A1_2.tag
    L8_2.tag = L9_2
    L6_2(L7_2, L8_2)
    L7_2 = L5_2
    L6_2 = L5_2.setUserString
    L8_2 = "drop_to"
    L9_2 = "items"
    L6_2(L7_2, L8_2, L9_2)
    if A3_2 then
      L7_2 = L5_2
      L6_2 = L5_2.eventMouseButtonPressed
      
      function L8_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = A3_2
        L2_3 = L1_3
        L1_3 = L1_3.show_baloon_popup
        L3_3 = A0_3
        L4_3 = L8_1.get_relic_full_descr
        L5_3 = A1_2.id
        L6_3 = A1_2.tag
        L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
        L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
      end
      
      L6_2(L7_2, L8_2)
    end
  else
    L6_2 = L9_1.baseclass
    L6_2 = L6_2.create_item_widget
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L11_2 = A4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    L5_2 = L6_2
  end
  if not A4_2 then
    L6_2 = A1_2.type
    L7_2 = L3_1.reward_type
    L7_2 = L7_2.relic
    if L6_2 ~= L7_2 then
      L6_2 = A1_2.type
      L7_2 = L3_1.reward_type
      L7_2 = L7_2.skin
      if L6_2 ~= L7_2 then
        L6_2 = A1_2.type
        L7_2 = L3_1.reward_type
        L7_2 = L7_2.avatar
        if L6_2 ~= L7_2 then
          goto lbl_58
        end
      end
    end
    L7_2 = A0_2
    L6_2 = A0_2.load_unique_animation
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  ::lbl_58::
  return L5_2
end

L9_1.create_item_widget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "item_animation"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L4_2.width
  L6_2 = L4_2.height
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L8_2 = L5_2 * 0.5
  L9_2 = L6_2 * 0.5
  L7_2 = L7_2(L8_2, L9_2)
  L3_2.Translate = L7_2
  L7_2 = L6_1.load_skeleton_animation
  L8_2 = {}
  L8_2.skelet = "/images/animations/legend_item_back.nxa"
  L8_2.scale = 0.6
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = L7_2.controller
  L8_2(L9_2, L10_2)
  L8_2 = L7_2.controller
  L9_2 = L8_2
  L8_2 = L8_2.StartAnimation
  L10_2 = "Loop"
  L11_2 = true
  L8_2(L9_2, L10_2, L11_2)
  L4_2.object = L2_2
  L9_2 = L2_2
  L8_2 = L2_2.AddObject
  L10_2 = L7_2.container
  L8_2(L9_2, L10_2)
end

L9_1.load_unique_animation = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_chest
  L1_2 = L1_2 + 1
  L2_2 = A0_2.chests
  L2_2 = #L2_2
  L1_2 = L1_2 <= L2_2
  return L1_2
end

L9_1.has_next = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.state
  if L1_2 == "finished" then
    L2_2 = A0_2
    L1_2 = A0_2.on_window_close_pressed
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.skip_animation
    L1_2(L2_2)
  end
end

L9_1.on_next_MouseButtonClick = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L9_1.on_close_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.has_next
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.open_more_chest
    L2_2(L3_2)
  else
    L2_2 = L9_1.baseclass
    L2_2 = L2_2.on_window_close_pressed
    L3_2 = A0_2
    L2_2(L3_2)
  end
end

L9_1.on_window_close_pressed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.full_drop
  L2_2 = L1_2
  L1_2 = L1_2.free
  L1_2(L2_2)
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_label"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.format_chest_name
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "league_label"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.format_chest_league
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L9_1.update_header = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.current_chest
  L1_2 = L1_2 + 1
  A0_2.current_chest = L1_2
  L1_2 = {}
  L2_2 = A0_2.chests
  L3_2 = A0_2.current_chest
  L2_2 = L2_2[L3_2]
  L1_2[1] = L2_2
  A0_2.rewards = L1_2
  L1_2 = A0_2.visual_data
  A0_2.data = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.prepare_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
  L1_2 = A0_2.state
  if L1_2 == "prepare" then
    return
  else
    L1_2 = A0_2.fill_items_thread
    if L1_2 then
      L1_2 = A0_2.thread
      L2_2 = L1_2
      L1_2 = L1_2.RemoveThread
      L3_2 = A0_2.fill_items_thread
      L1_2(L2_2, L3_2)
      A0_2.fill_items_thread = nil
    end
    A0_2.state = "prepare"
    L1_2 = Sandbox
    L1_2 = L1_2.LuaThread
    
    function L2_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.drop_out_items
      L0_3(L1_3)
      L0_3 = A0_2.full_drop
      L1_3 = L0_3
      L0_3 = L0_3.extract
      L2_3 = A0_2.chests
      L3_3 = A0_2.current_chest
      L2_3 = L2_3[L3_3]
      L0_3 = L0_3(L1_3, L2_3)
      A0_2.drop = L0_3
      L0_3 = A0_2.chest
      L1_3 = L0_3
      L0_3 = L0_3.load
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.get_chest_anim_data
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      L0_3(L1_3, L2_3, L3_3, L4_3)
      L0_3 = A0_2.chest
      L0_3 = L0_3._skeleton
      L0_3 = L0_3.data
      L1_3 = L0_3
      L0_3 = L0_3.SetMix
      L2_3 = "chest_opening"
      L3_3 = "chest_opened_2"
      L4_3 = 0
      L0_3(L1_3, L2_3, L3_3, L4_3)
      L0_3 = A0_2.chest
      L0_3 = L0_3._skeleton
      A0_2.skeleton = L0_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.draw_chest_gui
      L0_3(L1_3)
    end
    
    L1_2 = L1_2(L2_2)
    A0_2.fill_items_thread = L1_2
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    L3_2 = A0_2.fill_items_thread
    L1_2(L2_2, L3_2)
  end
end

L9_1.open_more_chest = L10_1

function L10_1(A0_2, ...)
  local L1_2
  L1_2 = "#FFFFFF"
  return L1_2
end

L9_1.get_resource_color = L10_1
return L9_1
