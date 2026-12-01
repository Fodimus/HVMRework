local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.item_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.pvp_arena.pvp_arena_chest_opening_modal"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L7_1
L8_1 = L8_1(L9_1)
L8_1.name = "minigame_tower_chest_opening"

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.get_chest_anim_data
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2.animation_name = "/images/scenes/dungeon/map/chest.nxa"
  return L1_2
end

L8_1.get_chest_anim_data = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2.money_widgets = L1_2
end

L8_1.prepare_money_widgets = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = {}
  L3_2 = "add_gold_label_button"
  L4_2 = "add_crystals_label_button"
  L5_2 = "currency_label_root"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
  end
end

L8_1.on_show = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L6_2 = A0_2.reward_scale
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = nil
  L8_2 = nil
  L9_2 = L1_1.reward_type
  L9_2 = L9_2._tostring
  L10_2 = A1_2.type
  L9_2 = L9_2[L10_2]
  if not L9_2 then
    L9_2 = ""
  end
  L10_2 = A1_2.type
  L11_2 = L1_1.reward_type
  L11_2 = L11_2.item
  if L10_2 == L11_2 then
    L10_2 = L3_1.items
    L10_2 = L10_2.by_id
    L11_2 = A1_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2.category
    L12_2 = L1_1.item_category_types
    L12_2 = L12_2.soul_stone
    if L11_2 == L12_2 then
      L11_2 = A2_2
      L12_2 = "ui/chests/big_sphere_cell.layout"
      L11_2 = L11_2(L12_2)
      L7_2 = L11_2
      if not A4_2 then
        L12_2 = A0_2
        L11_2 = A0_2.add_soul_stone_animation
        L13_2 = A1_2.id
        L14_2 = L7_2
        L11_2(L12_2, L13_2, L14_2)
      end
      L11_2 = A0_2.has_stone_bonus
      if L11_2 then
        L12_2 = L7_2
        L11_2 = L7_2.findSkinWidget
        L13_2 = "x_value"
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          L12_2 = A1_2.amount
          if 1 < L12_2 then
            L11_2.textColour = "#29FF4D"
          end
        end
      end
    else
      L11_2 = L10_2.category
      L12_2 = L1_1.item_category_types
      L12_2 = L12_2.titan_soul_stone
      if L11_2 == L12_2 then
        L11_2 = A2_2
        L12_2 = "ui/chests/big_sphere_cell.layout"
        L11_2 = L11_2(L12_2)
        L7_2 = L11_2
        if not A4_2 then
          L12_2 = A0_2
          L11_2 = A0_2.add_titan_soul_stone_animation
          L13_2 = A1_2.id
          L14_2 = L7_2
          L11_2(L12_2, L13_2, L14_2)
        end
      else
        L11_2 = L3_1
        L12_2 = L11_2
        L11_2 = L11_2.is_artifact_item
        L13_2 = A1_2.id
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          L11_2 = A2_2
          L12_2 = "ui/chests/big_sphere_cell.layout"
          L11_2 = L11_2(L12_2)
          L7_2 = L11_2
          if not A4_2 then
            L12_2 = A0_2
            L11_2 = A0_2.load_item_animation
            L13_2 = L7_2
            L11_2(L12_2, L13_2)
          end
        else
          L11_2 = A2_2
          L12_2 = "ui/chests/medium_item_cell.layout"
          L11_2 = L11_2(L12_2)
          L7_2 = L11_2
        end
      end
    end
    L12_2 = L7_2
    L11_2 = L7_2.findWidget
    L13_2 = "item_container"
    L11_2 = L11_2(L12_2, L13_2)
    L8_2 = L11_2
    if L6_2 < 1 then
      L12_2 = L8_2
      L11_2 = L8_2.changeWidgetSkin
      L13_2 = "nx_item_38x33_text"
      L11_2(L12_2, L13_2)
    end
    L11_2 = L4_1.fill_layout
    L12_2 = L8_2
    L13_2 = A1_2
    L11_2(L12_2, L13_2)
    L12_2 = L7_2
    L11_2 = L7_2.setUserString
    L13_2 = "drop_to"
    L15_2 = L8_2
    L14_2 = L8_2.getUserString
    L16_2 = "drop_to"
    L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
    L11_2 = A1_2.id
    L12_2 = L3_1.settings
    L12_2 = L12_2.action_artifact_item_id
    if L11_2 == L12_2 then
      L12_2 = L7_2
      L11_2 = L7_2.setUserString
      L13_2 = "drop_to"
      L14_2 = "actions"
      L11_2(L12_2, L13_2, L14_2)
    end
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = L8_2.size
    L12_2 = L12_2.width
    L12_2 = L12_2 * L6_2
    L13_2 = L8_2.size
    L13_2 = L13_2.height
    L13_2 = L13_2 * L6_2
    L11_2 = L11_2(L12_2, L13_2)
    L8_2.size = L11_2
    if A3_2 then
      L12_2 = L7_2
      L11_2 = L7_2.eventMouseButtonPressed
      
      function L13_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = A3_2
        L1_3 = L0_3
        L0_3 = L0_3.show_baloon_popup
        L2_3 = L8_2
        L3_3 = L2_1.get_item_full_descr
        L4_3 = A1_2.id
        L3_3, L4_3 = L3_3(L4_3)
        L0_3(L1_3, L2_3, L3_3, L4_3)
      end
      
      L11_2(L12_2, L13_2)
    end
  else
    L10_2 = A1_2.type
    if L10_2 == "tower_key" then
      L10_2 = A2_2
      L11_2 = "ui/chests/medium_item_cell.layout"
      if not L11_2 then
        L11_2 = A5_2
      end
      L10_2 = L10_2(L11_2)
      L7_2 = L10_2
      L11_2 = L7_2
      L10_2 = L7_2.findSkinWidget
      L12_2 = "item_container"
      L10_2 = L10_2(L11_2, L12_2)
      L8_2 = L10_2
      L10_2 = L5_1.scale_item_widget
      L11_2 = L8_2
      L12_2 = L6_2
      L10_2(L11_2, L12_2)
      L10_2 = images
      L10_2 = L10_2.isometric_tutorial
      L10_2 = L10_2.tower_key_item
      L8_2.image = L10_2
      L12_2 = L7_2
      L11_2 = L7_2.setUserString
      L13_2 = "drop_to"
      L14_2 = "items"
      L11_2(L12_2, L13_2, L14_2)
      if A3_2 then
        L12_2 = L7_2
        L11_2 = L7_2.eventMouseButtonPressed
        
        function L13_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A3_2
          L1_3 = L0_3
          L0_3 = L0_3.show_baloon_popup
          L2_3 = L8_2
          L3_3 = TRSTR
          L3_3 = L3_3["isometric_tutor.island_6.tower_key_descr"]
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L11_2(L12_2, L13_2)
      end
    else
      L10_2 = A2_2
      L11_2 = "ui/chests/medium_item_cell.layout"
      if not L11_2 then
        L11_2 = A5_2
      end
      L10_2 = L10_2(L11_2)
      L7_2 = L10_2
      L11_2 = A0_2
      L10_2 = A0_2.get_resource_image
      L12_2 = A1_2.type
      L10_2 = L10_2(L11_2, L12_2)
      L12_2 = A0_2
      L11_2 = A0_2.get_resource_color
      L13_2 = A1_2.type
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = L7_2
      L12_2 = L7_2.findSkinWidget
      L14_2 = "item_container"
      L12_2 = L12_2(L13_2, L14_2)
      L8_2 = L12_2
      L12_2 = L5_1.scale_item_widget
      L13_2 = L8_2
      L14_2 = L6_2
      L12_2(L13_2, L14_2)
      L8_2.image = L10_2
      L13_2 = L7_2
      L12_2 = L7_2.setUserString
      L14_2 = "create_fireworks"
      L15_2 = L1_1.reward_type
      L15_2 = L15_2._tostring
      L16_2 = A1_2.type
      L15_2 = L15_2[L16_2]
      L12_2(L13_2, L14_2, L15_2)
      L13_2 = L7_2
      L12_2 = L7_2.setUserString
      L14_2 = "item_amount"
      L15_2 = A1_2.amount
      L12_2(L13_2, L14_2, L15_2)
      L13_2 = L7_2
      L12_2 = L7_2.findSkinWidget
      L14_2 = "x_value"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L11_2
      L14_2 = "x"
      L15_2 = L6_1.int_to_string
      L16_2 = A1_2.amount
      L15_2 = L15_2(L16_2)
      L13_2 = L13_2 .. L14_2 .. L15_2
      L12_2.caption = L13_2
      if A3_2 then
        L13_2 = L7_2
        L12_2 = L7_2.eventMouseButtonPressed
        
        function L14_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
          L0_3 = A3_2
          L1_3 = L0_3
          L0_3 = L0_3.show_baloon_popup
          L2_3 = L8_2
          L3_3 = TRSTR
          L4_3 = L1_1.extra_reward_type
          L4_3 = L4_3._tostring
          L5_3 = A1_2.type
          L4_3 = L4_3[L5_3]
          L3_3 = L3_3[L4_3]
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L12_2(L13_2, L14_2)
      end
    end
  end
  return L7_2
end

L8_1.create_item_widget = L9_1
return L8_1
