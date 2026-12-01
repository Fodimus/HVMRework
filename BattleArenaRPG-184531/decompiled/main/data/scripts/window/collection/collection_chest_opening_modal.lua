local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.chest.chest_opening_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L6_1.name = "collection_chest_opening_modal"

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A3_2
  L4_2 = A3_2.extract
  L6_2 = A2_2[1]
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2[1]
  L8_2 = {}
  L9_2 = A2_2[1]
  L8_2[1] = L9_2
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.full_drop = A3_2
  A0_2.layout = "ui/collection/collection_chest_opening_window.layout"
  A0_2.chests = A2_2
  A0_2.visual_data = A1_2
  A0_2.current_chest = 1
end

L6_1._init = L7_1

function L7_1(A0_2, ...)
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
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.prepare_gui
  L3_2 = A0_2
  L4_2 = ...
  L2_2(L3_2, L4_2)
end

L6_1.prepare_gui = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.prepare_scene
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.prepare_scene = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = "/images/chests.nxa#"
  L2_2 = A0_2.data
  L2_2 = L2_2.type
  L1_2 = L1_2 .. L2_2
  L2_2 = A0_2.data
  L2_2 = L2_2.type
  if L2_2 == "collection" then
    L2_2 = L5_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.collection
    L3_2 = L3_1.collection_seasons
    L3_2 = L3_2.by_id
    L4_2 = L2_2.state
    L4_2 = L4_2.season
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      L3_2 = {}
    end
    L4_2 = L3_2.chest_reskin
    if not L4_2 then
      L4_2 = "common"
    end
    L5_2 = "/images/animations/collection_chest_"
    L6_2 = L4_2
    L7_2 = ".nxa"
    L1_2 = L5_2 .. L6_2 .. L7_2
  end
  L2_2 = {}
  L3_2 = A0_2.data
  L3_2 = L3_2.type
  L2_2.type = L3_2
  L3_2 = A0_2.chest_scene
  L2_2.container = L3_2
  L3_2 = A0_2.thread
  L2_2.thread = L3_2
  L3_2 = A0_2.data
  L3_2 = L3_2.scale
  L2_2.scale = L3_2
  L3_2 = A0_2.data
  L3_2 = L3_2.chest_pos
  L2_2.pos = L3_2
  L2_2.animation_name = L1_2
  return L2_2
end

L6_1.get_chest_anim_data = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = ""
  return L1_2
end

L6_1.format_chest_league = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A0_2.rewards
  L3_2 = L3_2[1]
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = 0
    L3_3 = 0
    L4_3 = A0_3.type
    L5_3 = L2_1.reward_type
    L5_3 = L5_3.item
    if L4_3 == L5_3 then
      L4_3 = L3_1
      L5_3 = L4_3
      L4_3 = L4_3.get_hero_with_stone
      L6_3 = A0_3.id
      L4_3 = L4_3(L5_3, L6_3)
      if L4_3 then
        L2_3 = 0.75
        L5_3 = L4_1.is_premium
        L6_3 = L4_3.id
        L5_3, L6_3 = L5_3(L6_3)
        if L5_3 then
          if L6_3 == "unic" then
            L7_3 = 1.1
            if L7_3 then
              goto lbl_26
              L2_3 = L7_3 or L2_3
            end
          end
          L2_3 = 1
        end
      end
    end
    ::lbl_26::
    L4_3 = A1_3.type
    L5_3 = L2_1.reward_type
    L5_3 = L5_3.item
    if L4_3 == L5_3 then
      L4_3 = L3_1
      L5_3 = L4_3
      L4_3 = L4_3.get_hero_with_stone
      L6_3 = A1_3.id
      L4_3 = L4_3(L5_3, L6_3)
      if L4_3 then
        L3_3 = 0.75
        L5_3 = L4_1.is_premium
        L6_3 = L4_3.id
        L5_3, L6_3 = L5_3(L6_3)
        if L5_3 then
          if L6_3 == "unic" then
            L7_3 = 1.1
            if L7_3 then
              goto lbl_49
              L3_3 = L7_3 or L3_3
            end
          end
          L3_3 = 1
        end
      end
    end
    ::lbl_49::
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
      L14_2 = L2_1.reward_type
      L14_2 = L14_2.item
      if L13_2 == L14_2 then
        L13_2 = L3_1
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
        L14_2 = L2_1.reward_type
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

L6_1.build_rewards = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.type
  L3_2 = L2_1.reward_type
  L3_2 = L3_2.relic
  L2_2 = L2_2 == L3_2
  return L2_2
end

L6_1.is_unique_reward = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_chest
  L1_2 = L1_2 + 1
  L2_2 = A0_2.chests
  L2_2 = #L2_2
  L1_2 = L1_2 <= L2_2
  return L1_2
end

L6_1.has_next = L7_1

function L7_1(A0_2, ...)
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

L6_1.on_next_MouseButtonClick = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L6_1.on_close_MouseButtonClick = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.has_next
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.open_more_chest
    L2_2(L3_2)
  else
    L2_2 = L6_1.baseclass
    L2_2 = L2_2.on_window_close_pressed
    L3_2 = A0_2
    L2_2(L3_2)
  end
end

L6_1.on_window_close_pressed = L7_1

function L7_1(A0_2)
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

L6_1.update_header = L7_1

function L7_1(A0_2)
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
  L2_2 = A0_2.current_chest
  L1_2 = L1_2[L2_2]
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

L6_1.open_more_chest = L7_1
return L6_1
