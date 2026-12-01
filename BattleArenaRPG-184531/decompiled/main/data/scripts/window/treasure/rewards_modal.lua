local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_drop_label"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.effects"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.chest.chest_opening_base_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.unit_utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rewards_fill"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.context"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.string"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "treasure_rewards_modal"
L15_1.parent_visible = true
L15_1.show_sound = "tinkle_click_06"
L16_1 = L10_1.add_soul_stone_animation
L15_1.add_soul_stone_animation = L16_1
L16_1 = L10_1.add_titan_soul_stone_animation
L15_1.add_titan_soul_stone_animation = L16_1
L16_1 = L10_1.load_item_animation
L15_1.load_item_animation = L16_1
L16_1 = L10_1.get_resource_image
L15_1.get_resource_image = L16_1
L16_1 = L10_1.get_resource_color
L15_1.get_resource_color = L16_1
L16_1 = 0.4
L17_1 = 14
L18_1 = 7

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L15_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/treasure/rewards_window.layout"
  L3_2 = L0_1.copy
  L4_2 = A1_2.rewards
  L3_2 = L3_2(L4_2)
  A0_2.full_rewards = L3_2
  L3_2 = A1_2.treasure_final_reward
  A0_2.treasure_final_reward = L3_2
  A0_2.drop = A2_2
  L3_2 = A1_2.chests
  A0_2.chests = L3_2
  L3_2 = {}
  A0_2.packs = L3_2
  L3_2 = A1_2.scores
  A0_2.scores = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_packs
  L3_2(L4_2)
  A0_2.current_pack = 1
  L3_2 = A0_2.packs
  L4_2 = A0_2.current_pack
  L3_2 = L3_2[L4_2]
  A0_2.rewards = L3_2
end

L15_1._init = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = ipairs
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.rewards
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.type
      L13_2 = A0_2.type
      if L12_2 == L13_2 then
        L12_2 = L11_2.id
        L13_2 = A0_2.id
        if L12_2 == L13_2 then
          L12_2 = L11_2.amount
          L13_2 = A0_2.amount
          if L12_2 == L13_2 then
            L12_2 = L6_2.type
            A0_2.chest_type = L12_2
            return
          end
        end
      end
    end
  end
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.type
    L8_2 = A1_2.type
    if L7_2 == L8_2 then
      L7_2 = L6_2.id
      L8_2 = A1_2.id
      if L7_2 == L8_2 then
        L7_2 = L6_2.amount
        L8_2 = A1_2.amount
        L7_2 = L7_2 + L8_2
        L6_2.amount = L7_2
        L7_2 = true
        return L7_2
      end
    end
  end
end

L21_1 = {}
L21_1.artifact = 100
L21_1.gems = 12
L21_1.unic_soul_stone = 11
L21_1.legend_soul_stone = 10
L21_1.soul_stone = 9
L21_1.rune = 8
L21_1.item = 7

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L19_1
    L10_2 = L8_2
    L11_2 = A1_2
    L9_2(L10_2, L11_2)
    L9_2 = L8_2.chest_type
    if L9_2 then
      L8_2.priority = 0
      L9_2 = L8_2.type
      L8_2.chest_priority = L9_2
      L9_2 = L2_1.items
      L9_2 = L9_2.by_id
      L10_2 = L8_2.id
      L9_2 = L9_2[L10_2]
      if L9_2 then
        L10_2 = L9_2.category
        if L10_2 then
          L10_2 = L8_2.type
          L11_2 = L9_2.category
          L10_2 = L10_2 + L11_2
          L8_2.chest_priority = L10_2
        end
      end
      if L9_2 then
        L10_2 = L9_2.category
        L11_2 = L9_1.item_category_types
        L11_2 = L11_2.soul_stone
        if L10_2 == L11_2 then
          L10_2 = L2_1
          L11_2 = L10_2
          L10_2 = L10_2.get_hero_with_stone
          L12_2 = L8_2.id
          L10_2 = L10_2(L11_2, L12_2)
          if L10_2 then
            L11_2 = L11_1.is_premium
            L12_2 = L10_2.id
            L11_2 = L11_2(L12_2)
            if L11_2 then
              L11_2 = L8_2.chest_priority
              L11_2 = L11_2 + 1
              L8_2.chest_priority = L11_2
            end
          end
        end
      end
      L10_2 = L2_1
      L11_2 = L10_2
      L10_2 = L10_2.is_artifact_item
      L12_2 = L8_2.id
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L10_2 = L21_1.artifact
        L8_2.priority = L10_2
        L8_2.skip_chest = true
      end
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    else
      L9_2 = L20_1
      L10_2 = L3_2
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      if not L9_2 then
        L9_2 = L8_2.type
        L10_2 = L9_1.extra_reward_type
        L10_2 = L10_2.item
        if L9_2 == L10_2 then
          L9_2 = L2_1.items
          L9_2 = L9_2.by_id
          L10_2 = L8_2.id
          L9_2 = L9_2[L10_2]
          L10_2 = L9_2.category
          L11_2 = L9_1.item_category_types
          L11_2 = L11_2.soul_stone
          if L10_2 == L11_2 then
            L10_2 = L2_1
            L11_2 = L10_2
            L10_2 = L10_2.get_hero_with_stone
            L12_2 = L8_2.id
            L10_2 = L10_2(L11_2, L12_2)
            if L10_2 then
              L11_2 = L11_1.is_premium
              L12_2 = L10_2.id
              L11_2, L12_2 = L11_2(L12_2)
              if L11_2 then
                L13_2 = L12_2
                L14_2 = "_soul_stone"
                L13_2 = L13_2 .. L14_2
                L13_2 = L21_1[L13_2]
                if not L13_2 then
                  L13_2 = 0
                end
                L8_2.priority = L13_2
              else
                L13_2 = L21_1.soul_stone
                L8_2.priority = L13_2
              end
            end
          else
            L10_2 = L21_1.item
            L8_2.priority = L10_2
          end
        else
          L9_2 = L9_1.extra_reward_type
          L9_2 = L9_2._tostring
          L10_2 = L8_2.type
          L9_2 = L9_2[L10_2]
          L10_2 = L21_1[L9_2]
          if not L10_2 then
            L10_2 = 1
          end
          L8_2.priority = L10_2
        end
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  if A2_2 and 0 < A2_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L3_2
    L6_2 = {}
    L7_2 = L9_1.reward_type
    L7_2 = L7_2.none
    L6_2.type = L7_2
    L6_2.tag = "treasure_scores"
    L6_2.amount = A2_2
    L6_2.priority = 99
    L4_2(L5_2, L6_2)
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    if L2_3 == L3_3 then
      L2_3 = A0_3.chest_priority
      if L2_3 then
        L2_3 = A1_3.chest_priority
        if L2_3 then
          L2_3 = A0_3.chest_priority
          L3_3 = A1_3.chest_priority
          L2_3 = L2_3 > L3_3
          return L2_3
        end
      end
    end
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  return L3_2
end

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 0
  L2_2 = {}
  L3_2 = L22_1
  L4_2 = A0_2.full_rewards
  L5_2 = A0_2.chests
  L6_2 = A0_2.scores
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.collect_rewards = L3_2
  L3_2 = A0_2.collect_rewards
  L3_2 = #L3_2
  L4_2 = ipairs
  L5_2 = A0_2.collect_rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L1_2 = L1_2 + 1
    L9_2 = #L2_2
    L9_2 = L9_2 + 1
    L2_2[L9_2] = L8_2
    L9_2 = L17_1
    if L1_2 == L9_2 or L7_2 == L3_2 then
      L9_2 = A0_2.packs
      L10_2 = A0_2.packs
      L10_2 = #L10_2
      L10_2 = L10_2 + 1
      L9_2[L10_2] = L2_2
      L9_2 = {}
      L2_2 = L9_2
      L1_2 = 0
    end
  end
end

L15_1.fill_packs = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "background"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L13_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.treasure
  L3_2 = L2_2
  L2_2 = L2_2.get_season_def
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.reskin
    if L3_2 then
      goto lbl_20
    end
  end
  L3_2 = "default"
  ::lbl_20::
  L4_2 = "shared/gamedata/art/treasure/rewards_back_"
  L5_2 = L3_2
  L4_2 = L4_2 .. L5_2
  L5_2 = application
  L5_2 = L5_2.background_file
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L1_2.background = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.init_gui
  L5_2(L6_2)
end

L15_1.on_show = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.prepare_gui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.prepare_scene
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.prepare_data
  L1_2(L2_2)
  A0_2.state = "prepare"
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2(...)
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_items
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

L15_1.init_gui = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "wnd_title"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  A0_2.resource_labels = L3_2
  L3_2 = {}
  L3_2.gems = "add_crystals_label_button"
  A0_2.money_widgets = L3_2
  L3_2 = pairs
  L4_2 = A0_2.money_widgets
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.findWidget
    L11_2 = "icon"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2
    L9_2 = L9_2.setUserString
    L11_2 = "resource"
    L12_2 = L6_2
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = L7_1
    L10_2 = L8_2
    L11_2 = A0_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = "configure_"
    L11_2 = L6_2
    L12_2 = "_label"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L10_2 = L6_1[L10_2]
    if L10_2 then
      L10_2 = "configure_"
      L11_2 = L6_2
      L12_2 = "_label"
      L10_2 = L10_2 .. L11_2 .. L12_2
      L10_2 = L6_1[L10_2]
      L11_2 = L9_2
      L10_2(L11_2)
    end
    L10_2 = A0_2.resource_labels
    L10_2[L6_2] = L9_2
  end
  L3_2 = L4_1.absolute_center
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2.start_position = L3_2
end

L15_1.prepare_gui = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "Window"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.ControllerManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.createItem
  L4_2 = "ControllerFadeAlpha"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.alpha = 0
  L2_2.alpha = 1
  L2_2.coef = 0.5
  L3_2 = MyGUI
  L3_2 = L3_2.ControllerManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.addItem
  L5_2 = L1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_effects_scene
  L3_2 = L3_2(L4_2)
  A0_2.animation_scene = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2.stars_container = L3_2
  L3_2 = A0_2.animation_scene
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.stars_container
  L3_2(L4_2, L5_2)
  L3_2 = L8_1.show_reward
  L4_2 = {}
  L5_2 = A0_2.stars_container
  L4_2.container = L5_2
  L5_2 = A0_2.thread
  L4_2.thread = L5_2
  L3_2 = L3_2(L4_2)
  A0_2.show_reward_effect = L3_2
end

L15_1.prepare_scene = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2.curr_chest = 0
  L1_2 = {}
  A0_2.current_items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.build_positions
  L1_2(L2_2)
  L1_2 = TRSTR
  L1_2 = L1_2.take
  L3_2 = A0_2
  L2_2 = A0_2.has_next
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = TRSTR
    L1_2 = L2_2.NEXT
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = L1_2
end

L15_1.prepare_data = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.rewards
  L3_2 = A0_2
  L2_2 = A0_2.get_reward_position
  L4_2 = #L1_2
  L2_2(L3_2, L4_2)
end

L15_1.build_positions = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = 70
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L2_2.height
  L6_2 = L6_2 / 2
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = {}
  A0_2.items_positions = L7_2
  L7_2 = L18_1
  if A1_2 > L7_2 then
    L7_2 = math
    L7_2 = L7_2.ceil
    L8_2 = A1_2 / 2
    L7_2 = L7_2(L8_2)
    L6_2[1] = L7_2
    L7_2 = L6_2[1]
    L7_2 = A1_2 - L7_2
    L6_2[2] = L7_2
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = math
    L8_2 = L8_2.floor
    L9_2 = L2_2.width
    L9_2 = L9_2 - 18
    L10_2 = L6_2[1]
    L9_2 = L9_2 / L10_2
    L8_2 = L8_2(L9_2)
    L9_2 = 70
    L7_2 = L7_2(L8_2, L9_2)
    L4_2 = L7_2
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = L2_2.height
    L9_2 = 2 * L5_2
    L8_2 = L8_2 - L9_2
    L8_2 = L8_2 / 2
    L7_2 = L7_2(L8_2)
    L3_2[1] = L7_2
    L7_2 = L3_2[1]
    L7_2 = L7_2 + L5_2
    L3_2[2] = L7_2
  else
    L6_2[1] = A1_2
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = math
    L8_2 = L8_2.floor
    L9_2 = L2_2.width
    L9_2 = L9_2 - 18
    L10_2 = L6_2[1]
    L9_2 = L9_2 / L10_2
    L8_2 = L8_2(L9_2)
    L9_2 = 70
    L7_2 = L7_2(L8_2, L9_2)
    L4_2 = L7_2
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = L2_2.height
    L8_2 = L8_2 - L5_2
    L8_2 = L8_2 / 2
    L7_2 = L7_2(L8_2)
    L3_2[1] = L7_2
  end
  L7_2 = 0
  L8_2 = 0
  L9_2 = 0
  L10_2 = 1
  L11_2 = A1_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = L6_2[L7_2]
    if L14_2 then
      L14_2 = L6_2[L7_2]
      if not (L14_2 < 1) then
        goto lbl_98
      end
    end
    L7_2 = L7_2 + 1
    L14_2 = L6_2[L7_2]
    L14_2 = L14_2 * L4_2
    L15_2 = math
    L15_2 = L15_2.max
    L16_2 = math
    L16_2 = L16_2.floor
    L17_2 = L2_2.width
    L17_2 = L17_2 - L14_2
    L17_2 = L17_2 / 2
    L16_2 = L16_2(L17_2)
    L17_2 = 0
    L15_2 = L15_2(L16_2, L17_2)
    L8_2 = L15_2
    L9_2 = L3_2[L7_2]
    ::lbl_98::
    L14_2 = A0_2.items_positions
    L15_2 = {}
    L16_2 = math
    L16_2 = L16_2.floor
    L17_2 = L4_2 / 2
    L17_2 = L8_2 + L17_2
    L16_2 = L16_2(L17_2)
    L17_2 = math
    L17_2 = L17_2.floor
    L18_2 = L5_2 / 2
    L18_2 = L9_2 + L18_2
    L17_2, L18_2 = L17_2(L18_2)
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L15_2[3] = L18_2
    L14_2[L13_2] = L15_2
    L8_2 = L8_2 + L4_2
    L14_2 = L6_2[L7_2]
    L14_2 = L14_2 - 1
    L6_2[L7_2] = L14_2
  end
end

L15_1.get_reward_position = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  A0_2.state = "items_fly"
  L1_2 = A0_2.rewards
  L2_2 = A0_2.start_position
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.current_items
    L8_2 = #L8_2
    L8_2 = L8_2 + 1
    L10_2 = A0_2
    L9_2 = A0_2.create_move
    L11_2 = L2_2
    L12_2 = L8_2
    L13_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = ui_event_sound
    L11_2 = "get_item"
    L10_2(L11_2)
    L10_2 = L0_1.pause
    L11_2 = L9_2
    L10_2(L11_2)
    L11_2 = A0_2
    L10_2 = A0_2.create_and_show_item_layout
    L12_2 = L7_2
    L13_2 = L8_2
    L10_2(L11_2, L12_2, L13_2)
    A0_2.curr_chest = L6_2
  end
  A0_2.fill_items_thread = nil
  A0_2.state = "finished"
end

L15_1.fill_items = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = L10_1.create_item_widget
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = A1_2.chest_type
  if L6_2 then
    L6_2 = A1_2.skip_chest
    if not L6_2 then
      L6_2 = MyGUI
      L6_2 = L6_2.LayoutManager
      L6_2 = L6_2.getInstancePtr
      L6_2 = L6_2()
      L7_2 = L6_2
      L6_2 = L6_2.loadLayout
      L8_2 = "ui/common/image_over_cell.layout"
      L9_2 = ""
      L10_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = L6_2[1]
      L7_2 = MyGUI
      L7_2 = L7_2.IntSize
      L8_2 = 20
      L9_2 = 20
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.size = L7_2
      L7_2 = {}
      L8_2 = L5_2.width
      L8_2 = L8_2 - 20
      L9_2 = 0
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L6_2.position = L7_2
      L7_2 = "icon_chest_"
      L8_2 = A1_2.chest_type
      L7_2 = L7_2 .. L8_2
      L8_2 = images
      L8_2 = L8_2.icons
      L8_2 = L8_2[L7_2]
      L6_2.image = L8_2
    end
  end
  L6_2 = L13_1.instance
  L8_2 = L6_2
  L7_2 = L6_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = L6_2.model
  L8_2 = L8_2.treasure
  L9_2 = L8_2
  L8_2 = L8_2.have_pass
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = ""
  if L8_2 then
    L9_2 = "#67EF54"
  end
  L11_2 = L5_2
  L10_2 = L5_2.findSkinWidget
  L12_2 = "x_value"
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L11_2 = L5_2
    L10_2 = L5_2.findWidget
    L12_2 = "counter"
    L10_2 = L10_2(L11_2, L12_2)
  end
  if L10_2 then
    L11_2 = A1_2.amount
    if L11_2 then
      L11_2 = L9_2
      L12_2 = "x"
      L13_2 = L14_1.int_to_string
      L14_2 = A1_2.amount
      L13_2 = L13_2(L14_2)
      L11_2 = L11_2 .. L12_2 .. L13_2
      L10_2.caption = L11_2
    end
  end
  return L5_2
end

L15_1.create_item_widget = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = A0_2
  L4_2 = A0_2.create_item_widget
  L6_2 = A3_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = Sandbox
    L1_3 = L1_3.mygui
    L1_3 = L1_3.RenderManager
    L1_3 = L1_3.getInstancePtr
    L1_3 = L1_3()
    L2_3 = L1_3
    L1_3 = L1_3.renderLayout
    L3_3 = {}
    L4_3 = 50
    L5_3 = 50
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    L4_3 = A0_3
    return L1_3(L2_3, L3_3, L4_3)
  end
  
  L8_2 = nil
  L9_2 = true
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = nil
  L7_2 = L4_2
  L6_2 = L4_2.getChildAt
  L8_2 = 0
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = L6_2.size
    L8_2 = L8_2.width
    L9_2 = L6_2.size
    L9_2 = L9_2.height
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.size = L7_2
    L7_2 = {}
    L8_2 = L4_2.width
    L8_2 = L8_2 / 2
    L9_2 = L4_2.height
    L9_2 = L9_2 / 2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2 = L7_2
  else
    L7_2 = {}
    L8_2 = 25
    L9_2 = 25
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2 = L7_2
  end
  L8_2 = L4_2
  L7_2 = L4_2.render
  L7_2(L8_2)
  L7_2 = L0_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.Sprite
  L9_2 = L9_2()
  L10_2 = L4_2.image
  L8_2.Image = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.Image
  L8_2.Hotspot = L5_2
  L8_2 = Sandbox
  L8_2 = L8_2.Container
  L8_2 = L8_2()
  L10_2 = L8_2
  L9_2 = L8_2.AddObject
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.get_item_effect_position
  L11_2 = A2_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.get_fire_animation_param
  L12_2 = L4_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L5_1.load_skeleton_animation
  L12_2 = {}
  L12_2.skelet = "/images/animations/item_show.nxa"
  L13_2 = L10_2.scale
  L12_2.scale = L13_2
  L13_2 = A0_2.thread
  L12_2.thread = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = L10_2.angle
  if L12_2 then
    L12_2 = Sandbox
    L12_2 = L12_2.modules
    L12_2 = L12_2.spine
    if L12_2 then
      L12_2 = L11_2.container
      L13_2 = L12_2
      L12_2 = L12_2.GetTransformModificator
      L12_2 = L12_2(L13_2)
      L13_2 = L10_2.angle
      L14_2 = math
      L14_2 = L14_2.pi
      L13_2 = L13_2 - L14_2
      L12_2.Angle = L13_2
    else
      L12_2 = L11_2.container
      L13_2 = L12_2
      L12_2 = L12_2.GetTransformModificator
      L12_2 = L12_2(L13_2)
      L13_2 = L10_2.angle
      L12_2.Angle = L13_2
    end
  end
  L13_2 = L8_2
  L12_2 = L8_2.AddObject
  L14_2 = L11_2.container
  L12_2(L13_2, L14_2)
  L12_2 = L11_2.controller
  L13_2 = L12_2
  L12_2 = L12_2.StartAnimation
  L14_2 = "fly"
  L15_2 = 0
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = L8_2
  L12_2 = L8_2.GetTransformModificator
  L12_2 = L12_2(L13_2)
  L13_2 = L5_1.build_sequency
  L14_2 = {}
  L14_2.remove_from_scene = L8_2
  L15_2 = {}
  L16_2 = {}
  L17_2 = {}
  L18_2 = Sandbox
  L18_2 = L18_2.ControllerTranslateMove
  L19_2 = L12_2
  L18_2 = L18_2(L19_2)
  L17_2.Begin = A1_2
  L17_2.End = L9_2
  L19_2 = {}
  L20_2 = 0
  L21_2 = -100
  L19_2[1] = L20_2
  L19_2[2] = L21_2
  L17_2.Delta = L19_2
  L17_2[1] = L18_2
  L18_2 = {}
  L19_2 = Sandbox
  L19_2 = L19_2.ControllerScale
  L20_2 = L12_2
  L19_2 = L19_2(L20_2)
  L18_2.Begin = 0.1
  L18_2.End = 1
  L18_2[1] = L19_2
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  L17_2 = L16_1
  L15_2.time = L17_2
  L15_2[1] = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L15_2 = L13_2
  L14_2 = L13_2.Start
  L14_2(L15_2)
  L14_2 = A0_2.stars_container
  L15_2 = L14_2
  L14_2 = L14_2.AddObject
  L16_2 = L8_2
  L14_2(L15_2, L16_2)
  L14_2 = A0_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2
  L14_2(L15_2, L16_2)
  L14_2 = 0.4
  return L14_2
end

L15_1.create_move = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_item_widget
  L6_2 = A1_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = MyGUI
    L1_3 = L1_3.LayoutManager
    L1_3 = L1_3.getInstancePtr
    L1_3 = L1_3()
    L2_3 = L1_3
    L1_3 = L1_3.loadLayout
    L3_3 = A0_3
    L4_3 = ""
    L5_3 = L3_2
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = L1_3[1]
    return L1_3
  end
  
  L8_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_item_layout_position
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2[1]
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = L4_2.width
  L9_2 = L9_2 / 2
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 - L8_2
  L8_2 = L5_2[2]
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = L4_2.height
  L10_2 = L10_2 / 2
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 - L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.position = L6_2
  L6_2 = A0_2.current_items
  L6_2[A2_2] = L4_2
  L8_2 = A0_2
  L7_2 = A0_2.fire_particles
  L10_2 = A0_2
  L9_2 = A0_2.get_item_effect_position
  L11_2 = A2_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.get_fire_animation_param
  L12_2 = L4_2
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = A1_2.is_new
  if L7_2 then
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "new"
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2.visible = true
    end
  end
  return L4_2
end

L15_1.create_and_show_item_layout = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = assert
  L3_2 = A0_2.items_positions
  L3_2 = L3_2[A1_2]
  return L2_2(L3_2)
end

L15_1.get_item_layout_position = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.items_positions
  L2_2 = L2_2[A1_2]
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L2_2[1]
  L6_2 = L3_2.absolutePosition
  L6_2 = L6_2.left
  L5_2 = L5_2 + L6_2
  L6_2 = L2_2[2]
  L7_2 = L3_2.absolutePosition
  L7_2 = L7_2.top
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

L15_1.get_item_effect_position = L23_1

function L23_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  L2_2.scale = 0.5
  return L2_2
end

L15_1.get_fire_animation_param = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.show_baloon_popup = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.show_reward_effect
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.fire_particles = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.resource_labels
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.discard
    L6_2(L7_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.getChildCount
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = 1
  L5_2 = L2_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = L1_2
    L8_2 = L1_2.getChildAt
    L10_2 = L7_2 - 1
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "item_animation"
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2.object = nil
    end
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L12_2 = L1_2
    L11_2 = L1_2.getChildAt
    L13_2 = L7_2 - 1
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L4_1.drop_rewards_widget
    L10_2 = L8_2
    L11_2 = A0_2.drop
    L9_2(L10_2, L11_2)
  end
end

L15_1.drop_out_items = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_pack
  L1_2 = L1_2 + 1
  L2_2 = A0_2.packs
  L2_2 = #L2_2
  L1_2 = L1_2 <= L2_2
  return L1_2
end

L15_1.has_next = L23_1

function L23_1(A0_2, ...)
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

L15_1.on_next_MouseButtonClick = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L15_1.on_close_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.has_next
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.open_more_chest
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.window_close_pressed
    L2_2(L3_2)
  end
end

L15_1.on_window_close_pressed = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.drop_out_items
  L3_2 = A0_2.scene
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.window_close_pressed = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.fill_items_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2.fill_items_thread
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.curr_chest
    L1_2 = L1_2 + 1
    L2_2 = A0_2.rewards
    L2_2 = #L2_2
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = A0_2.rewards
      L5_2 = L5_2[L4_2]
      L6_2 = A0_2.current_items
      L6_2 = #L6_2
      L6_2 = L6_2 + 1
      L8_2 = A0_2
      L7_2 = A0_2.create_and_show_item_layout
      L9_2 = L5_2
      L10_2 = L6_2
      L7_2(L8_2, L9_2, L10_2)
    end
    A0_2.fill_items_thread = nil
    A0_2.state = "finished"
  end
end

L15_1.skip_animation = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.skip_animation
  L1_2(L2_2)
end

L15_1.on_background_MouseButtonPressed = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.current_pack
  L1_2 = L1_2 + 1
  A0_2.current_pack = L1_2
  L1_2 = A0_2.packs
  L2_2 = A0_2.current_pack
  L1_2 = L1_2[L2_2]
  A0_2.rewards = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.prepare_data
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
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.drop_out_items
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_items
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

L15_1.open_more_chest = L23_1
return L15_1
