local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2)
  A0_2.widgetType = 2
  A0_2.size = 20
  A0_2.caption = A1_2
end

L1_1._init = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = 16
  L4_2 = A1_2
  L3_2 = A1_2.createWidget
  L5_2 = "TextBox"
  L6_2 = "nx_label_h3_ol"
  L7_2 = MyGUI
  L7_2 = L7_2.IntCoord
  L8_2 = 0
  L9_2 = 0
  L10_2 = A1_2.size
  L10_2 = L10_2.width
  L10_2 = L10_2 - L2_2
  L11_2 = A1_2.size
  L11_2 = L11_2.height
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = MyGUI
  L8_2 = L8_2.Align
  L8_2 = L8_2.parse
  L9_2 = "Center"
  L8_2 = L8_2(L9_2)
  L9_2 = "text"
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = A0_2.caption
  L3_2.caption = L4_2
  L4_2 = A0_2.icon
  if L4_2 then
    L4_2 = L3_2.textSize
    L4_2 = L4_2.width
    L5_2 = L3_2.width
    L5_2 = L5_2 - L4_2
    L5_2 = L5_2 / 2
    L5_2 = L5_2 - L2_2
    L7_2 = L3_2
    L6_2 = L3_2.createWidget
    L8_2 = "ImageWidget"
    L9_2 = "ng_common_image_keep_aspect"
    L10_2 = MyGUI
    L10_2 = L10_2.IntCoord
    L11_2 = L5_2
    L12_2 = 2
    L13_2 = L2_2
    L14_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = MyGUI
    L11_2 = L11_2.Align
    L11_2 = L11_2.parse
    L12_2 = "Center"
    L11_2 = L11_2(L12_2)
    L12_2 = "icon"
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L7_2 = A0_2.icon
    L6_2.image = L7_2
  end
  return L3_2
end

L1_1.createWidget = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "text"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.caption
    L2_2.caption = L3_2
  end
end

L1_1.updateWidget = L2_1
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L2_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  A0_2.widgetType = 3
  A0_2.icon = A2_2
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.createWidget
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 16
  L4_2 = L2_2.textSize
  L4_2 = L4_2.width
  L5_2 = L2_2.width
  L5_2 = L5_2 - L4_2
  L5_2 = L5_2 / 2
  L5_2 = L5_2 - L3_2
  L7_2 = L2_2
  L6_2 = L2_2.createWidget
  L8_2 = "ImageWidget"
  L9_2 = "ng_common_image_keep_aspect"
  L10_2 = MyGUI
  L10_2 = L10_2.IntCoord
  L11_2 = L5_2
  L12_2 = 2
  L13_2 = L3_2
  L14_2 = L3_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = MyGUI
  L11_2 = L11_2.Align
  L11_2 = L11_2.parse
  L12_2 = "Center"
  L11_2 = L11_2(L12_2)
  L12_2 = "icon"
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = A0_2.icon
  L6_2.image = L7_2
  return L2_2
end

L2_1.createWidget = L3_1
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2.window = A1_2
  A0_2.heroes = A2_2
  A0_2.widgetType = 1
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_delegate_size
  L3_2 = L3_2(L4_2)
  A0_2.size = L3_2
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = {}
  L5_2 = 1
  L6_2 = 6
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "cell"
    L12_2 = L8_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L4_2[L8_2] = L9_2
    L9_2 = A0_2.heroes
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L9_2 = L4_2[L8_2]
      L9_2.visible = true
      L9_2 = A0_2.window
      L10_2 = L9_2
      L9_2 = L9_2.fill_hero_list_widget
      L11_2 = L4_2[L8_2]
      L12_2 = A0_2.heroes
      L12_2 = L12_2[L8_2]
      L9_2(L10_2, L11_2, L12_2)
    else
      L9_2 = L4_2[L8_2]
      L9_2.visible = false
    end
  end
end

L3_1.updateWidget = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_delegate_layout
  return L1_2(L2_2)
end

L3_1.get_child_layout = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2
  L2_2 = A1_2.destroyAllChilds
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_child_layout
  L2_2 = L2_2(L3_2)
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = L2_2
  L6_2 = ""
  L7_2 = A1_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A1_2
  L3_2 = A1_2.setUserString
  L5_2 = "Cursor"
  L6_2 = "HAND"
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  L4_2 = 1
  L5_2 = 6
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "cell"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L3_2[L7_2] = L8_2
    L8_2 = L3_2[L7_2]
    L9_2 = L8_2
    L8_2 = L8_2.eventMouseButtonClick
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = tonumber
      L2_3 = string
      L2_3 = L2_3.match
      L3_3 = A0_3.name
      L4_3 = "[0-9].*"
      L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3, L4_3)
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      L2_3 = A0_2.window
      L3_3 = L2_3
      L2_3 = L2_3._on_hero_cell_item_click
      L4_3 = A0_3
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L8_2(L9_2, L10_2)
  end
end

L3_1.createWidget = L4_1
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  L3_2 = 0
  L4_2 = 1
  L5_2 = ipairs
  L6_2 = A1_2.chosen_heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L9_2.idx = nil
    L9_2.line_index = nil
    L9_2.cell_ind = nil
  end
  L5_2 = A1_2.is_resurrect_available
  if L5_2 then
    L5_2 = A1_2._has_dead
    if L5_2 then
      L5_2 = A1_2.create_resurrect_panel
      if L5_2 then
        L6_2 = A1_2
        L5_2 = A1_2.create_resurrect_panel
        L5_2 = L5_2(L6_2)
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = L2_2
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
        L4_2 = L4_2 + 1
      end
    end
  end
  L5_2 = ipairs
  L6_2 = A1_2.heroes_list_season
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2
    L10_2.idx = L8_2
    L11_2 = math
    L11_2 = L11_2.modf
    L12_2 = L8_2 - 1
    L12_2 = L12_2 / 6
    L12_2 = L4_2 + L12_2
    L11_2 = L11_2(L12_2)
    L3_2 = L11_2
    L10_2.line_index = L3_2
  end
  L5_2 = A1_2.heroes_list_season
  L5_2 = L5_2[1]
  if L5_2 then
    L4_2 = L3_2 + 2
  end
  L5_2 = ipairs
  L6_2 = A1_2.heroes_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2
    L10_2.idx = L8_2
    L11_2 = math
    L11_2 = L11_2.modf
    L12_2 = L8_2 - 1
    L12_2 = L12_2 / 6
    L12_2 = L4_2 + L12_2
    L11_2 = L11_2(L12_2)
    L3_2 = L11_2
    L10_2.line_index = L3_2
  end
  L5_2 = A1_2.heroes_list
  L5_2 = L5_2[1]
  if L5_2 then
    L3_2 = L3_2 + 2
  end
  L5_2 = ipairs
  L6_2 = A1_2.heroes_list_not_available
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2
    L10_2.idx = L8_2
    L11_2 = math
    L11_2 = L11_2.modf
    L12_2 = L8_2 - 1
    L12_2 = L12_2 / 6
    L12_2 = L3_2 + L12_2
    L11_2 = L11_2(L12_2)
    L10_2.line_index = L11_2
  end
  L5_2 = next
  L6_2 = A1_2.heroes_list_season
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.get_season_separator_text
    L5_2 = L5_2(L6_2)
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L2_2
    L8_2 = L2_1
    L9_2 = L5_2
    L10_2 = images
    L10_2 = L10_2.icons
    L10_2 = L10_2.depths_chaos_season_hero
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L8_2(L9_2, L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = A1_2.heroes_list_season
    L7_2 = #L7_2
    L7_2 = L7_2 + 5
    L7_2 = L7_2 / 6
    L6_2 = L6_2(L7_2)
    L7_2 = 1
    L8_2 = L6_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = {}
      L12_2 = 1
      L13_2 = 6
      L14_2 = 1
      for L15_2 = L12_2, L13_2, L14_2 do
        L16_2 = A1_2.heroes_list_season
        L17_2 = L10_2 - 1
        L17_2 = L17_2 * 6
        L17_2 = L17_2 + L15_2
        L16_2 = L16_2[L17_2]
        if L16_2 then
          L16_2 = A1_2.heroes_list_season
          L17_2 = L10_2 - 1
          L17_2 = L17_2 * 6
          L17_2 = L17_2 + L15_2
          L16_2 = L16_2[L17_2]
          L16_2.cell_ind = L15_2
        end
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L11_2
        L18_2 = A1_2.heroes_list_season
        L19_2 = L10_2 - 1
        L19_2 = L19_2 * 6
        L19_2 = L19_2 + L15_2
        L18_2 = L18_2[L19_2]
        L16_2(L17_2, L18_2)
      end
      L12_2 = L3_1
      L13_2 = A1_2
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L5_2 = next
  L6_2 = A1_2.heroes_list
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.get_separator_text
    L5_2 = L5_2(L6_2)
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L2_2
    L8_2 = L1_1
    L9_2 = L5_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = A1_2.heroes_list
    L7_2 = #L7_2
    L7_2 = L7_2 + 5
    L7_2 = L7_2 / 6
    L6_2 = L6_2(L7_2)
    L7_2 = 1
    L8_2 = L6_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = {}
      L12_2 = 1
      L13_2 = 6
      L14_2 = 1
      for L15_2 = L12_2, L13_2, L14_2 do
        L16_2 = A1_2.heroes_list
        L17_2 = L10_2 - 1
        L17_2 = L17_2 * 6
        L17_2 = L17_2 + L15_2
        L16_2 = L16_2[L17_2]
        if L16_2 then
          L16_2 = A1_2.heroes_list
          L17_2 = L10_2 - 1
          L17_2 = L17_2 * 6
          L17_2 = L17_2 + L15_2
          L16_2 = L16_2[L17_2]
          L16_2.cell_ind = L15_2
        end
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L11_2
        L18_2 = A1_2.heroes_list
        L19_2 = L10_2 - 1
        L19_2 = L19_2 * 6
        L19_2 = L19_2 + L15_2
        L18_2 = L18_2[L19_2]
        L16_2(L17_2, L18_2)
      end
      L12_2 = L3_1
      L13_2 = A1_2
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L5_2 = next
  L6_2 = A1_2.heroes_list_not_available
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.get_lock_separator_text
    L5_2 = L5_2(L6_2)
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L2_2
    L8_2 = L1_1
    L9_2 = L5_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = A1_2.heroes_list_not_available
    L7_2 = #L7_2
    L7_2 = L7_2 + 5
    L7_2 = L7_2 / 6
    L6_2 = L6_2(L7_2)
    L7_2 = 1
    L8_2 = L6_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = {}
      L12_2 = 1
      L13_2 = 6
      L14_2 = 1
      for L15_2 = L12_2, L13_2, L14_2 do
        L16_2 = A1_2.heroes_list_not_available
        L17_2 = L10_2 - 1
        L17_2 = L17_2 * 6
        L17_2 = L17_2 + L15_2
        L16_2 = L16_2[L17_2]
        if L16_2 then
          L16_2 = A1_2.heroes_list_not_available
          L17_2 = L10_2 - 1
          L17_2 = L17_2 * 6
          L17_2 = L17_2 + L15_2
          L16_2 = L16_2[L17_2]
          L16_2.cell_ind = L15_2
        end
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L11_2
        L18_2 = A1_2.heroes_list_not_available
        L19_2 = L10_2 - 1
        L19_2 = L19_2 * 6
        L19_2 = L19_2 + L15_2
        L18_2 = L18_2[L19_2]
        L16_2(L17_2, L18_2)
      end
      L12_2 = L3_1
      L13_2 = A1_2
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  return L2_2
end

L4_1.fill_heroes = L5_1
return L4_1
