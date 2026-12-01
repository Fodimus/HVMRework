local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.item_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.chest_probes.soulstone_list_modal"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2)
  A0_2.size = 34
  A0_2.widgetType = 1
  A0_2.item_def = A1_2
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/chest_probes/chest_item_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L10_1.createWidget = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "item_probe"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = string
  L5_2 = L5_2.format
  L6_2 = "%.2f"
  L7_2 = A0_2.item_def
  L7_2 = L7_2.probe
  if not L7_2 then
    L7_2 = 100
  end
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = "%"
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L5_2 = A0_2.item_def
  L5_2 = L5_2.type
  if L5_2 == "empty" then
    L6_2 = A0_2
    L5_2 = A0_2.setup_empty_cell
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = A0_2.item_def
    L5_2 = L5_2.type
    if L5_2 == "money" then
      L6_2 = A0_2
      L5_2 = A0_2.setup_resource_cell
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
    else
      L5_2 = A0_2.item_def
      L5_2 = L5_2.type
      if L5_2 == "slot" then
        L5_2 = A0_2.item_def
        L5_2 = L5_2.drop_def
        L5_2 = L5_2.drop_type
        L6_2 = L3_1.drop_type
        L6_2 = L6_2.gems
        if L5_2 ~= L6_2 then
          L6_2 = L3_1.drop_type
          L6_2 = L6_2.boss_attackpoints
          if L5_2 ~= L6_2 then
            goto lbl_52
          end
        end
        L7_2 = A0_2
        L6_2 = A0_2.setup_resource_cell
        L8_2 = A1_2
        L9_2 = L5_2
        L6_2(L7_2, L8_2, L9_2)
        goto lbl_55
        ::lbl_52::
        L7_2 = A0_2
        L6_2 = A0_2.setup_slot_cell
        L8_2 = A1_2
        L6_2(L7_2, L8_2)
      end
    end
  end
  ::lbl_55::
end

L10_1.updateWidget = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "item_title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.item_def
  L4_2 = L4_2.reward_type
  if not L4_2 then
    L4_2 = A2_2
  end
  L5_2 = L3_1.reward_type
  L5_2 = L5_2.skin_coins_rnd3
  if L4_2 == L5_2 then
    L5_2 = L3_1.reward_type
    L4_2 = L5_2.skin_coins
  end
  L5_2 = nil
  L6_2 = L3_1.drop_type
  L6_2 = L6_2.boss_attackpoints
  if A2_2 == L6_2 then
    L6_2 = L3_1.reward_type
    L6_2 = L6_2._tostring
    L7_2 = L3_1.reward_type
    L7_2 = L7_2.boss_attackpoints
    L5_2 = L6_2[L7_2]
  else
    L6_2 = L3_1.reward_type
    L6_2 = L6_2._tostring
    L5_2 = L6_2[L4_2]
  end
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2[L5_2]
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = " #0fe7ff(x"
  L8_2 = L2_1.int_to_string
  L9_2 = A0_2.item_def
  L9_2 = L9_2.amount
  L8_2 = L8_2(L9_2)
  L9_2 = ")"
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
  L3_2.caption = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_1.resource_cell
  L8_2 = L6_2
  L9_2 = {}
  L9_2.resource_name = L5_2
  L7_2(L8_2, L9_2)
  L6_2.visible = true
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "icon"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "action_container"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "relic_container"
  L9_2 = L9_2(L10_2, L11_2)
  L7_2.visible = false
  L8_2.visible = false
  L9_2.visible = false
end

L10_1.setup_resource_cell = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "item_title"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["chest_probes.empty_name"]
  L2_2.caption = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "item_container"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "action_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "relic_container"
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.visible = false
  L5_2.visible = false
  L6_2.visible = false
end

L10_1.setup_empty_cell = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "item_title"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.item_def
  L3_2 = L3_2.drop_def
  L4_2 = L3_1.drop_type
  L4_2 = L4_2._tostring
  L5_2 = L3_2.drop_type
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2.item_def
  L5_2 = L5_2.variants
  if 1 < L5_2 then
    L5_2 = "\n#FFFFFF\208\156\208\190\208\182\208\181\209\130 \209\129\208\190\208\180\208\181\209\128\208\182\208\176\209\130\209\140 \209\141\208\187\208\181\208\188\208\181\208\189\209\130\209\139 \209\128\208\176\208\183\208\189\209\139\209\133 \208\178\208\184\208\180\208\190\208\178"
    L6_2 = TRSTR
    L6_2 = L6_2[""]
    L5_2 = L5_2 .. L6_2
    if L5_2 then
      goto lbl_21
    end
  end
  L5_2 = ""
  ::lbl_21::
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "icon"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "action_container"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "relic_container"
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.visible = false
  L7_2.visible = false
  L8_2.visible = false
  L9_2.visible = false
  L10_2 = L1_1.setup_button_click
  L11_2 = L7_2
  
  function L12_2()
    local L0_3, L1_3
  end
  
  L10_2(L11_2, L12_2)
  L10_2 = L4_2
  L12_2 = A0_2
  L11_2 = A0_2.get_item_category_by_drop_type
  L13_2 = L3_2.drop_type
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L12_2 = L7_1
    L13_2 = L12_2
    L12_2 = L12_2.get_items_by_category
    L14_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = ipairs
    L14_2 = L12_2 or L14_2
    if not L12_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L17_2.quality
      L19_2 = L3_2.quality
      if L18_2 == L19_2 then
        L18_2 = L4_1.fill_layout
        L19_2 = L6_2
        L20_2 = L17_2
        L18_2(L19_2, L20_2)
        L5_2 = ""
        L18_2 = TRSTR
        L19_2 = "item."
        L20_2 = L17_2.id
        L21_2 = ".name"
        L19_2 = L19_2 .. L20_2 .. L21_2
        L10_2 = L18_2[L19_2]
        L6_2.visible = true
        break
      end
    end
  else
    L12_2 = L3_2.drop_type
    L13_2 = L3_1.drop_type
    L13_2 = L13_2.parts_item
    if L12_2 ~= L13_2 then
      L12_2 = L3_2.drop_type
      L13_2 = L3_1.drop_type
      L13_2 = L13_2.reel_item
      if L12_2 ~= L13_2 then
        L12_2 = L3_2.drop_type
        L13_2 = L3_1.drop_type
        L13_2 = L13_2.synthetics_item
        if L12_2 ~= L13_2 then
          L12_2 = L3_2.drop_type
          L13_2 = L3_1.drop_type
          L13_2 = L13_2.fragment_item
          if L12_2 ~= L13_2 then
            L12_2 = L3_2.drop_type
            L13_2 = L3_1.drop_type
            L13_2 = L13_2.titan_fragment
            if L12_2 ~= L13_2 then
              goto lbl_168
            end
          end
        end
      end
    end
    L12_2 = L5_1.quality_to_color
    L13_2 = L3_2.quality
    L12_2 = L12_2(L13_2)
    L13_2 = L5_1.quality_to_name
    L14_2 = L3_2.quality
    L13_2 = L13_2(L14_2)
    L6_2.shader = nil
    L14_2 = application
    L14_2 = L14_2.resources
    L15_2 = L14_2
    L14_2 = L14_2.GetDelayedImage
    L16_2 = "gamedata/art/item_icon/unknown_item.jpg"
    L14_2 = L14_2(L15_2, L16_2)
    L6_2.image = L14_2
    L6_2.frame_color = L12_2
    L14_2 = nil
    L15_2 = L0_1.format
    L16_2 = {}
    L17_2 = TRSTR
    L17_2 = L17_2["chest_probe.item_descr_format"]
    L16_2.color = L13_2
    L16_2[1] = L17_2
    L15_2 = L15_2(L16_2)
    L10_2 = L15_2
    L15_2 = L3_2.drop_type
    L16_2 = L3_1.drop_type
    L16_2 = L16_2.fragment_item
    if L15_2 ~= L16_2 then
      L15_2 = L3_2.drop_type
      L16_2 = L3_1.drop_type
      L16_2 = L16_2.titan_fragment
      if L15_2 ~= L16_2 then
        goto lbl_160
      end
    end
    L15_2 = images
    L15_2 = L15_2.icons
    L15_2 = L15_2.loot
    L14_2 = L15_2.icon_fragment
    L15_2 = L0_1.format
    L16_2 = {}
    L17_2 = TRSTR
    L17_2 = L17_2["chest_probe.fragment_descr_format"]
    L16_2.color = L13_2
    L16_2[1] = L17_2
    L15_2 = L15_2(L16_2)
    L10_2 = L15_2
    L15_2 = L3_2.drop_type
    L16_2 = L3_1.drop_type
    L16_2 = L16_2.titan_fragment
    if L15_2 == L16_2 then
      L15_2 = L0_1.format
      L16_2 = {}
      L17_2 = TRSTR
      L17_2 = L17_2.titan_fragment_descr_format
      L16_2.quality = L13_2
      L16_2[1] = L17_2
      L15_2 = L15_2(L16_2)
      L10_2 = L15_2
    end
    ::lbl_160::
    L16_2 = L6_2
    L15_2 = L6_2.findSkinWidget
    L17_2 = "type"
    L15_2 = L15_2(L16_2, L17_2)
    if L15_2 then
      L15_2.image = L14_2
    end
    L6_2.visible = true
    goto lbl_676
    ::lbl_168::
    L12_2 = L3_2.drop_type
    L13_2 = L3_1.drop_type
    L13_2 = L13_2.soul_stone
    if L12_2 == L13_2 then
      L12_2 = images
      L12_2 = L12_2.icons
      L12_2 = L12_2.loot
      L12_2 = L12_2.icon_sphere
      L7_2.image = L12_2
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = TRSTR
      L14_2 = L14_2["fortune.popup.soul_stone"]
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L10_2 = L12_2
      L7_2.visible = true
      L12_2 = L1_1.setup_button_click
      L13_2 = L7_2
      
      function L14_2(A0_3)
        local L1_3, L2_3
        L1_3 = L9_1
        L2_3 = L3_1.drop_type
        L2_3 = L2_3.soul_stone
        L1_3 = L1_3(L2_3)
        L2_3 = L1_3
        L1_3 = L1_3.show
        L1_3(L2_3)
      end
      
      L12_2(L13_2, L14_2)
    else
      L12_2 = L3_2.drop_type
      L13_2 = L3_1.drop_type
      L13_2 = L13_2.legend_soul_stone
      if L12_2 == L13_2 then
        L12_2 = images
        L12_2 = L12_2.icons
        L12_2 = L12_2.loot
        L12_2 = L12_2.icon_legend_sphere
        L7_2.image = L12_2
        L12_2 = L5_1.get_legend_hero_color
        L12_2 = L12_2()
        L13_2 = L0_1.format
        L14_2 = {}
        L15_2 = TRSTR
        L15_2 = L15_2["fortune.popup.legend_soul_stone"]
        L14_2[1] = L15_2
        L13_2 = L13_2(L14_2)
        L10_2 = L12_2 .. L13_2
        L7_2.visible = true
        L12_2 = L1_1.setup_button_click
        L13_2 = L7_2
        
        function L14_2(A0_3)
          local L1_3, L2_3
          L1_3 = L9_1
          L2_3 = L3_1.drop_type
          L2_3 = L2_3.legend_soul_stone
          L1_3 = L1_3(L2_3)
          L2_3 = L1_3
          L1_3 = L1_3.show
          L1_3(L2_3)
        end
        
        L12_2(L13_2, L14_2)
      else
        L12_2 = L3_2.drop_type
        L13_2 = L3_1.drop_type
        L13_2 = L13_2.unic_soul_stone
        if L12_2 == L13_2 then
          L12_2 = images
          L12_2 = L12_2.icons
          L12_2 = L12_2.loot
          L12_2 = L12_2.icon_unic_sphere
          L7_2.image = L12_2
          L12_2 = L5_1.get_legend_hero_color
          L12_2 = L12_2()
          L13_2 = L0_1.format
          L14_2 = {}
          L15_2 = TRSTR
          L15_2 = L15_2.unic_soul_stone_name
          L14_2[1] = L15_2
          L13_2 = L13_2(L14_2)
          L10_2 = L12_2 .. L13_2
          L7_2.visible = true
          L12_2 = L1_1.setup_button_click
          L13_2 = L7_2
          
          function L14_2(A0_3)
            local L1_3, L2_3
            L1_3 = L9_1
            L2_3 = L3_1.drop_type
            L2_3 = L2_3.unic_soul_stone
            L1_3 = L1_3(L2_3)
            L2_3 = L1_3
            L1_3 = L1_3.show
            L1_3(L2_3)
          end
          
          L12_2(L13_2, L14_2)
        else
          L12_2 = L3_2.drop_type
          L13_2 = L3_1.drop_type
          L13_2 = L13_2.titan_soul_stone
          if L12_2 == L13_2 then
            L12_2 = images
            L12_2 = L12_2.icons
            L12_2 = L12_2.loot
            L12_2 = L12_2.icon_titan_sphere
            L7_2.image = L12_2
            L12_2 = L0_1.format
            L13_2 = {}
            L14_2 = TRSTR
            L14_2 = L14_2.reward_titan_soul_stone
            L13_2[1] = L14_2
            L12_2 = L12_2(L13_2)
            L10_2 = L12_2
            L7_2.visible = true
            L12_2 = L1_1.setup_button_click
            L13_2 = L7_2
            
            function L14_2(A0_3)
              local L1_3, L2_3
              L1_3 = L9_1
              L2_3 = L3_1.drop_type
              L2_3 = L2_3.titan_soul_stone
              L1_3 = L1_3(L2_3)
              L2_3 = L1_3
              L1_3 = L1_3.show
              L1_3(L2_3)
            end
            
            L12_2(L13_2, L14_2)
          else
            L12_2 = L3_2.drop_type
            L13_2 = L3_1.drop_type
            L13_2 = L13_2.legend_titan_soul_stone
            if L12_2 == L13_2 then
              L12_2 = images
              L12_2 = L12_2.icons
              L12_2 = L12_2.loot
              L12_2 = L12_2.icon_legend_titan_sphere
              L7_2.image = L12_2
              L12_2 = L5_1.get_legend_hero_color
              L12_2 = L12_2()
              L13_2 = L0_1.format
              L14_2 = {}
              L15_2 = TRSTR
              L15_2 = L15_2.reward_legend_titan_soul_stone
              L14_2[1] = L15_2
              L13_2 = L13_2(L14_2)
              L10_2 = L12_2 .. L13_2
              L7_2.visible = true
              L12_2 = L1_1.setup_button_click
              L13_2 = L7_2
              
              function L14_2(A0_3)
                local L1_3, L2_3
                L1_3 = L9_1
                L2_3 = L3_1.drop_type
                L2_3 = L2_3.legend_titan_soul_stone
                L1_3 = L1_3(L2_3)
                L2_3 = L1_3
                L1_3 = L1_3.show
                L1_3(L2_3)
              end
              
              L12_2(L13_2, L14_2)
            else
              L12_2 = L3_2.drop_type
              L13_2 = L3_1.drop_type
              L13_2 = L13_2.pet_soul_stone
              if L12_2 == L13_2 then
                L12_2 = images
                L12_2 = L12_2.icons
                L12_2 = L12_2.loot
                L12_2 = L12_2.icon_pet_sphere
                L7_2.image = L12_2
                L12_2 = L0_1.format
                L13_2 = {}
                L14_2 = TRSTR
                L14_2 = L14_2["chest_info.label_pet"]
                L13_2[1] = L14_2
                L12_2 = L12_2(L13_2)
                L10_2 = L12_2
                L7_2.visible = true
                L12_2 = L1_1.setup_button_click
                L13_2 = L7_2
                
                function L14_2(A0_3)
                  local L1_3, L2_3
                  L1_3 = L9_1
                  L2_3 = L3_1.drop_type
                  L2_3 = L2_3.pet_soul_stone
                  L1_3 = L1_3(L2_3)
                  L2_3 = L1_3
                  L1_3 = L1_3.show
                  L1_3(L2_3)
                end
                
                L12_2(L13_2, L14_2)
              else
                L12_2 = L3_2.drop_type
                L13_2 = L3_1.drop_type
                L13_2 = L13_2.elemental_stone
                if L12_2 == L13_2 then
                  L12_2 = L4_1.resource_cell
                  L13_2 = L6_2
                  L14_2 = {}
                  L15_2 = "elemental_stone_"
                  L16_2 = L3_2.quality
                  L15_2 = L15_2 .. L16_2
                  L14_2.resource_name = L15_2
                  L12_2(L13_2, L14_2)
                  L12_2 = L0_1.format
                  L13_2 = {}
                  L14_2 = TRSTR
                  L14_2 = L14_2["chest_info.elemental_stone_descr_format"]
                  L15_2 = TRSTR
                  L16_2 = "elemental_stone_"
                  L17_2 = L3_2.quality
                  L18_2 = ".short"
                  L16_2 = L16_2 .. L17_2 .. L18_2
                  L15_2 = L15_2[L16_2]
                  L13_2.color = L15_2
                  L13_2[1] = L14_2
                  L12_2 = L12_2(L13_2)
                  L10_2 = L12_2
                  L6_2.visible = true
                else
                  L12_2 = L3_2.drop_type
                  L13_2 = L3_1.drop_type
                  L13_2 = L13_2.spark_item
                  if L12_2 == L13_2 then
                    L12_2 = L7_1
                    L13_2 = L12_2
                    L12_2 = L12_2.get_items_by_category
                    L14_2 = L3_1.item_category_types
                    L14_2 = L14_2.rune_spark
                    L12_2 = L12_2(L13_2, L14_2)
                    L13_2 = ipairs
                    L14_2 = L12_2 or L14_2
                    if not L12_2 then
                      L14_2 = {}
                    end
                    L13_2, L14_2, L15_2 = L13_2(L14_2)
                    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
                      L18_2 = L17_2.quality
                      L19_2 = L3_2.quality
                      if L18_2 == L19_2 then
                        L18_2 = L4_1.fill_layout
                        L19_2 = L6_2
                        L20_2 = L17_2
                        L18_2(L19_2, L20_2)
                        L5_2 = ""
                        L18_2 = TRSTR
                        L19_2 = "item."
                        L20_2 = L17_2.id
                        L21_2 = ".name"
                        L19_2 = L19_2 .. L20_2 .. L21_2
                        L10_2 = L18_2[L19_2]
                        L6_2.visible = true
                        break
                      end
                    end
                  else
                    L12_2 = L3_2.drop_type
                    L13_2 = L3_1.drop_type
                    L13_2 = L13_2.relic
                    if L12_2 == L13_2 then
                      L9_2.shader = nil
                      L12_2 = application
                      L12_2 = L12_2.resources
                      L13_2 = L12_2
                      L12_2 = L12_2.GetDelayedImage
                      L14_2 = "gamedata/art/item_icon/unknown_item.jpg"
                      L12_2 = L12_2(L13_2, L14_2)
                      L9_2.image = L12_2
                      L12_2 = L5_1.quality_to_color
                      L13_2 = L3_2.quality
                      L12_2 = L12_2(L13_2)
                      L9_2.frame_color = L12_2
                      L12_2 = L0_1.format
                      L13_2 = {}
                      L14_2 = TRSTR
                      L14_2 = L14_2["chest_probes.relic_descr_format"]
                      L15_2 = L5_1.quality_to_name
                      L16_2 = L3_2.quality
                      L15_2 = L15_2(L16_2)
                      L13_2.color = L15_2
                      L13_2[1] = L14_2
                      L12_2 = L12_2(L13_2)
                      L10_2 = L12_2
                      L9_2.visible = true
                    else
                      L12_2 = L3_2.drop_type
                      L13_2 = L3_1.drop_type
                      L13_2 = L13_2.synergy
                      if L12_2 == L13_2 then
                        L12_2 = images
                        L12_2 = L12_2.icons
                        L12_2 = L12_2.currency
                        L12_2 = L12_2.synergy
                        L7_2.image = L12_2
                        L12_2 = "#91ff1c"
                        L13_2 = L0_1.format
                        L14_2 = {}
                        L15_2 = TRSTR
                        L15_2 = L15_2["chest_info.label_synergy"]
                        L14_2[1] = L15_2
                        L13_2 = L13_2(L14_2)
                        L10_2 = L12_2 .. L13_2
                        L7_2.visible = true
                      else
                        L12_2 = L3_2.drop_type
                        L13_2 = L3_1.drop_type
                        L13_2 = L13_2.cyber_item
                        if L12_2 == L13_2 then
                          L12_2 = L6_1.instance
                          L14_2 = L12_2
                          L13_2 = L12_2.server_time
                          L13_2 = L13_2(L14_2)
                          L14_2 = L12_2.model
                          L14_2 = L14_2.actions
                          L14_2 = L14_2.cyber
                          L15_2 = L14_2
                          L14_2 = L14_2.get_info
                          L16_2 = L13_2
                          L14_2 = L14_2(L15_2, L16_2)
                          L14_2 = L14_2.current_season
                          L15_2 = ""
                          if L14_2 then
                            L16_2 = L14_2.card_reskin
                            L15_2 = L16_2 or L15_2
                            if L16_2 then
                              L16_2 = "_"
                              L17_2 = L14_2.card_reskin
                              L15_2 = L16_2 .. L17_2
                            end
                          end
                          L16_2 = "#91ff1c"
                          L17_2 = L0_1.format
                          L18_2 = {}
                          L19_2 = TRSTR
                          L20_2 = "chest_info.label_cyber"
                          L21_2 = L15_2
                          L20_2 = L20_2 .. L21_2
                          L19_2 = L19_2[L20_2]
                          L18_2[1] = L19_2
                          L17_2 = L17_2(L18_2)
                          L10_2 = L16_2 .. L17_2
                          L16_2 = MyGUI
                          L16_2 = L16_2.LayoutManager
                          L16_2 = L16_2.getInstancePtr
                          L16_2 = L16_2()
                          L17_2 = L16_2
                          L16_2 = L16_2.loadLayout
                          L18_2 = "ui/cyber/cyber_item_medium.layout"
                          L19_2 = ""
                          L20_2 = L8_2
                          L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
                          L16_2 = L16_2[1]
                          if L14_2 then
                            L17_2 = L14_2.reskin
                            if L17_2 then
                              goto lbl_477
                            end
                          end
                          L17_2 = ""
                          ::lbl_477::
                          L18_2 = L8_1.fill_random_cyber_chip
                          L19_2 = L16_2
                          L20_2 = {}
                          L21_2 = {}
                          L21_2.reskin = L17_2
                          L21_2.size = 30
                          L18_2(L19_2, L20_2, L21_2)
                          L8_2.visible = true
                        else
                          L12_2 = L3_2.drop_type
                          L13_2 = L3_1.drop_type
                          L13_2 = L13_2.collection_item
                          if L12_2 == L13_2 then
                            L12_2 = "#91ff1c"
                            L13_2 = L0_1.format
                            L14_2 = {}
                            L15_2 = TRSTR
                            L15_2 = L15_2["chest_info.label_collection"]
                            L14_2[1] = L15_2
                            L13_2 = L13_2(L14_2)
                            L10_2 = L12_2 .. L13_2
                            L12_2 = L6_1.instance
                            L14_2 = L12_2
                            L13_2 = L12_2.server_time
                            L13_2 = L13_2(L14_2)
                            L14_2 = L12_2.model
                            L14_2 = L14_2.actions
                            L14_2 = L14_2.collection
                            L15_2 = L14_2
                            L14_2 = L14_2.get_info
                            L16_2 = L13_2
                            L14_2 = L14_2(L15_2, L16_2)
                            L14_2 = L14_2.current_season
                            if L14_2 then
                              L15_2 = L14_2.card_reskin
                              if L15_2 then
                                goto lbl_515
                              end
                            end
                            L15_2 = "common"
                            ::lbl_515::
                            L16_2 = L1_1.get_collection_reskin_image
                            L17_2 = "icon_collection"
                            L18_2 = L15_2
                            L16_2 = L16_2(L17_2, L18_2)
                            L7_2.image = L16_2
                            L7_2.visible = true
                          else
                            L12_2 = L3_2.drop_type
                            L13_2 = L3_1.drop_type
                            L13_2 = L13_2.concrete_item
                            if L12_2 == L13_2 then
                              L12_2 = L3_2.quality
                              if L12_2 then
                                L12_2 = L7_1.items
                                L12_2 = L12_2.by_id
                                L13_2 = L3_2.quality
                                L12_2 = L12_2[L13_2]
                                if L12_2 then
                                  L13_2 = L12_2.category
                                  L14_2 = L3_1.item_category_types
                                  L14_2 = L14_2.hammer_instrument
                                  if L13_2 == L14_2 then
                                    L13_2 = L8_1.get_hammer_reward_phone_icon
                                    L14_2 = L12_2
                                    L13_2 = L13_2(L14_2)
                                    L14_2 = L4_1.fill_layout
                                    L15_2 = L6_2
                                    L16_2 = {}
                                    L17_2 = L3_2.quality
                                    L16_2.id = L17_2
                                    L16_2.image = L13_2
                                    L17_2 = {}
                                    L17_2.quality = 1
                                    L16_2.def = L17_2
                                    L14_2(L15_2, L16_2)
                                    L14_2 = "#91ff1c"
                                    L15_2 = TRSTR
                                    L16_2 = "item."
                                    L17_2 = L3_2.quality
                                    L18_2 = ".name"
                                    L16_2 = L16_2 .. L17_2 .. L18_2
                                    L15_2 = L15_2[L16_2]
                                    L10_2 = L14_2 .. L15_2
                                    L6_2.visible = true
                                  end
                                end
                            end
                            else
                              L12_2 = L3_2.drop_type
                              L13_2 = L3_1.drop_type
                              L13_2 = L13_2.mine_instrument
                              if L12_2 == L13_2 then
                                L12_2 = L7_1
                                L13_2 = L12_2
                                L12_2 = L12_2.get_items_by_category
                                L14_2 = L3_1.item_category_types
                                L14_2 = L14_2.mine_instrument
                                L12_2 = L12_2(L13_2, L14_2)
                                L13_2 = L6_1.instance
                                L13_2 = L13_2.mine_event
                                L14_2 = L13_2
                                L13_2 = L13_2.get_instrument_reskin
                                L13_2 = L13_2(L14_2)
                                L14_2 = L3_2.quality
                                if L14_2 then
                                  L14_2 = ipairs
                                  L15_2 = L12_2 or L15_2
                                  if not L12_2 then
                                    L15_2 = {}
                                  end
                                  L14_2, L15_2, L16_2 = L14_2(L15_2)
                                  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
                                    L19_2 = L18_2.quality
                                    L20_2 = L3_2.quality
                                    if L19_2 == L20_2 then
                                      L19_2 = L8_1.get_mine_reward_phone_icon
                                      L20_2 = L18_2
                                      L21_2 = L13_2
                                      L19_2 = L19_2(L20_2, L21_2)
                                      L20_2 = L4_1.fill_layout
                                      L21_2 = L6_2
                                      L22_2 = {}
                                      L23_2 = L18_2.id
                                      L22_2.id = L23_2
                                      L22_2.image = L19_2
                                      L23_2 = {}
                                      L23_2.quality = 1
                                      L22_2.def = L23_2
                                      L20_2(L21_2, L22_2)
                                      L5_2 = ""
                                      L20_2 = TRSTR
                                      L21_2 = "item."
                                      L22_2 = L18_2.id
                                      L23_2 = ".name"
                                      L21_2 = L21_2 .. L22_2 .. L23_2
                                      L10_2 = L20_2[L21_2]
                                      L6_2.visible = true
                                      break
                                    end
                                  end
                                else
                                  L14_2 = TRSTR
                                  L10_2 = L14_2["special_offers.mine_pack"]
                                  if L13_2 then
                                    L14_2 = L13_2
                                    L15_2 = "_"
                                    L14_2 = L14_2 .. L15_2
                                    if L14_2 then
                                      goto lbl_627
                                    end
                                  end
                                  L14_2 = ""
                                  ::lbl_627::
                                  L15_2 = application
                                  L15_2 = L15_2.resources
                                  L16_2 = L15_2
                                  L15_2 = L15_2.GetDelayedImage
                                  L17_2 = "gamedata/art/mine_event/"
                                  L18_2 = L14_2
                                  L19_2 = "mine_instruments_phone.nxi"
                                  L17_2 = L17_2 .. L18_2 .. L19_2
                                  L15_2 = L15_2(L16_2, L17_2)
                                  L16_2 = L4_1.fill_layout
                                  L17_2 = L6_2
                                  L18_2 = {}
                                  L18_2.id = 4
                                  L18_2.image = L15_2
                                  L19_2 = {}
                                  L19_2.quality = 1
                                  L18_2.def = L19_2
                                  L16_2(L17_2, L18_2)
                                  L6_2.visible = true
                                end
                              else
                                L12_2 = L3_2.drop_type
                                L13_2 = L3_1.drop_type
                                L13_2 = L13_2.common_soul_stone
                                if L12_2 ~= L13_2 then
                                  L12_2 = L3_2.drop_type
                                  L13_2 = L3_1.drop_type
                                  L13_2 = L13_2.common_soul_stone_rnd3
                                  if L12_2 ~= L13_2 then
                                    goto lbl_676
                                  end
                                end
                                L12_2 = application
                                L12_2 = L12_2.resources
                                L13_2 = L12_2
                                L12_2 = L12_2.GetDelayedImage
                                L14_2 = "gamedata/art/coins_heaps/"
                                L15_2 = "common_soul_stone_rnd"
                                L16_2 = ".jpg"
                                L14_2 = L14_2 .. L15_2 .. L16_2
                                L12_2 = L12_2(L13_2, L14_2)
                                L13_2 = L4_1.fill_layout
                                L14_2 = L6_2
                                L15_2 = {}
                                L15_2.id = 4
                                L15_2.image = L12_2
                                L16_2 = {}
                                L16_2.quality = 1
                                L15_2.def = L16_2
                                L13_2(L14_2, L15_2)
                                L13_2 = TRSTR
                                L10_2 = L13_2.common_soul_stone_rnd
                                L6_2.visible = true
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  ::lbl_676::
  L12_2 = L10_2
  L13_2 = " #0fe7ff(x"
  L14_2 = L2_1.int_to_string
  L15_2 = A0_2.item_def
  L15_2 = L15_2.amount
  L14_2 = L14_2(L15_2)
  L15_2 = ")"
  L16_2 = L5_2
  L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
  L2_2.caption = L12_2
end

L10_1.setup_slot_cell = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = nil
  L4_2 = L3_1.drop_type
  L4_2 = L4_2.exp_item
  if A1_2 == L4_2 then
    L4_2 = L3_1.item_category_types
    L3_2 = L4_2.exp
  else
    L4_2 = L3_1.drop_type
    L4_2 = L4_2.garbage_item
    if A1_2 == L4_2 then
      L4_2 = L3_1.item_category_types
      L3_2 = L4_2.garbage
    else
      L4_2 = L3_1.drop_type
      L4_2 = L4_2.titan_exp_item
      if A1_2 == L4_2 then
        L4_2 = L3_1.item_category_types
        L3_2 = L4_2.titan_exp
      else
        L4_2 = L3_1.drop_type
        L4_2 = L4_2.titan_spark
        if A1_2 == L4_2 then
          L4_2 = L3_1.item_category_types
          L3_2 = L4_2.titan_spark
        else
          L4_2 = L3_1.drop_type
          L4_2 = L4_2.titan_spark
          if A1_2 == L4_2 then
            L4_2 = L3_1.item_category_types
            L3_2 = L4_2.titan_spark
          end
        end
      end
    end
  end
  return L3_2
end

L10_1.get_item_category_by_drop_type = L11_1
return L10_1
