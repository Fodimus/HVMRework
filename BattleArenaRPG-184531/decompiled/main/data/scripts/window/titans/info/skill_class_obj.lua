local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.hero_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.context"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.resource_drop_label"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()
L11_1 = L0_1.class
L11_1 = L11_1()

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2.size = 56
  A0_2.widgetType = 1
  A0_2.parent = A2_2
  A0_2.window = A1_2
  A0_2.data = A3_2
  L5_2 = A1_2
  L4_2 = A1_2.get_skill_item_layout
  L4_2 = L4_2(L5_2)
  A0_2.item_layout = L4_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.item_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  L5_2 = L3_2
  L4_2 = L3_2.eventMouseButtonClick
  
  function L6_2(...)
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_mouse_click
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "add"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L6_1.setup_button_click
    L6_2 = L4_2
    
    function L7_2(...)
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2.window
      L1_3 = L0_3
      L0_3 = L0_3.on_skill_add_click
      L2_3 = A0_2.data
      L3_3 = A0_2.root
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L5_2(L6_2, L7_2)
  end
  return L3_2
end

L11_1.createWidget = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  if not L1_2 then
    return
  end
  L1_2 = A0_2.parent
  L1_2 = L1_2.unit_data
  L2_2 = A0_2.data
  L3_2 = L1_2.rank
  L4_2 = A0_2.data
  L4_2 = L4_2.group_def
  L4_2 = L4_2.unlock
  L3_2 = L3_2 >= L4_2
  L2_2.unlocked = L3_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.skill_list_update_widget
  L4_2 = A0_2.root
  L5_2 = A0_2.data
  L2_2(L3_2, L4_2, L5_2)
end

L11_1.updateWidget = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_skill_popup
  L3_2 = A0_2.root
  L4_2 = A0_2.data
  L1_2(L2_2, L3_2, L4_2)
end

L11_1.on_mouse_click = L12_1
L12_1 = L0_1.class
L13_1 = L11_1
L12_1 = L12_1(L13_1)

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L12_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2.widgetType = 2
  L6_2 = A1_2
  L5_2 = A1_2.get_connection_item_layout
  L5_2 = L5_2(L6_2)
  A0_2.item_layout = L5_2
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.createWidget
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "connect_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = L6_1.setup_button_click
      L9_2 = L7_2
      
      function L10_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = A0_2.window
        L1_3 = L1_3.on_patronage_connect_MouseButtonClick
        if L1_3 then
          L1_3 = A0_2.parent
          L2_3 = L1_3
          L1_3 = L1_3.show_skill_popup
          L3_3 = nil
          L4_3 = A0_2.data
          L1_3 = L1_3(L2_3, L3_3, L4_3)
          L2_3 = A0_2.window
          L3_3 = L2_3
          L2_3 = L2_3.on_patronage_connect_MouseButtonClick
          L4_3 = L6_2
          L5_3 = A0_3
          L6_3 = L1_3
          L2_3(L3_3, L4_3, L5_3, L6_3)
        end
      end
      
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

L12_1.createWidget = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.root
  if not L1_2 then
    return
  end
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.updateWidget
  L3_2 = A0_2
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "legend_frame"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "legend_frame"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  end
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "icon"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findSkinWidget
  L5_2 = "frame"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.colour = "#ffe21d"
  L4_2 = A0_2.window
  L4_2 = L4_2.fill_connection_skill
  if L4_2 then
    L4_2 = A0_2.window
    L5_2 = L4_2
    L4_2 = L4_2.fill_connection_skill
    L6_2 = L1_2
    L7_2 = A0_2.data
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = A0_2.data
  L4_2 = L4_2.unlocked
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.get_hero_model
  L5_2 = L5_2(L6_2)
  if not L4_2 or not L5_2 then
    return
  end
  L7_2 = L5_2
  L6_2 = L5_2.get_patronage_units
  L6_2 = L6_2(L7_2)
  L7_2 = TRSTR
  L7_2 = L7_2.LEVEL
  L8_2 = " "
  L9_2 = A0_2.data
  L9_2 = L9_2.level
  L7_2 = L7_2 .. L8_2 .. L9_2
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "name"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L10_2 = "skill."
  L11_2 = A0_2.data
  L11_2 = L11_2.id
  L12_2 = ".name"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L8_2.caption = L9_2
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "level"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.caption = L7_2
  L9_2 = L5_2
  L8_2 = L5_2.get_max_linked_heroes
  L8_2 = L8_2(L9_2)
  L9_2 = 1
  L10_2 = 3
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L1_2
    L13_2 = L1_2.findWidget
    L15_2 = "connect_"
    L16_2 = L12_2
    L15_2 = L15_2 .. L16_2
    L13_2 = L13_2(L14_2, L15_2)
    if L13_2 then
      L15_2 = L13_2
      L14_2 = L13_2.findWidget
      L16_2 = "free"
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = L13_2
      L15_2 = L13_2.findWidget
      L17_2 = "hero_icon"
      L15_2 = L15_2(L16_2, L17_2)
      L17_2 = L13_2
      L16_2 = L13_2.findWidget
      L18_2 = "connect_frame"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = L6_2[L12_2]
      if L17_2 then
        L15_2.visible = true
        L16_2.visible = false
        L14_2.visible = false
        L18_2 = L2_1.units
        L18_2 = L18_2.by_id
        L18_2 = L18_2[L17_2]
        if L18_2 then
          L19_2 = L8_1.instance
          L19_2 = L19_2.model
          L19_2 = L19_2.heroes
          L19_2 = L19_2[L17_2]
          L20_2 = L19_2
          L19_2 = L19_2.dump
          L19_2 = L19_2(L20_2)
          L20_2 = L7_1.fill_layout
          L21_2 = L15_2
          L22_2 = L19_2
          L20_2(L21_2, L22_2)
        end
      else
        L14_2.visible = true
        L16_2.visible = true
        L15_2.visible = false
        if L12_2 > L8_2 then
          L14_2.multistate = 2
        else
          L14_2.multistate = 1
        end
        L18_2 = 1
        L19_2 = ipairs
        L20_2 = L2_1.titans_connection_skill
        L20_2 = L20_2.by_rank_sorted
        L19_2, L20_2, L21_2 = L19_2(L20_2)
        for L22_2, L23_2 in L19_2, L20_2, L21_2 do
          L24_2 = L23_2.count
          if L12_2 >= L24_2 then
            L18_2 = L23_2.rank
            L24_2 = L23_2.count
            if L24_2 == L12_2 then
              break
            end
          end
        end
        L19_2 = L1_1.titan_rank_to_color
        L20_2 = L18_2
        L19_2 = L19_2(L20_2)
        L16_2.colour = L19_2
      end
    end
  end
end

L12_1.updateWidget = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.root = A1_2
  A0_2.window = A2_2
  L3_2 = A0_2.window
  L4_2 = L4_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/notification_popup2.layout"
  L8_2 = ""
  L9_2 = A0_2.window
  L9_2 = L9_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = {}
  L6_2.resizable = true
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.skill_popup = L4_2
  L3_2 = {}
  A0_2._items_list = L3_2
end

L10_1._init = L13_1

function L13_1(A0_2, A1_2)
  A0_2.unit_def = A1_2
end

L10_1.set_unit_def = L13_1

function L13_1(A0_2, A1_2)
  A0_2.unit_data = A1_2
end

L10_1.set_unit_data = L13_1

function L13_1(A0_2, A1_2)
  A0_2.battle_unit = A1_2
end

L10_1.set_unit_model = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skill_area"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
end

L10_1.create_skill_list = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._unit_skills_list
  L2_2 = A0_2.unit_def
  L2_2 = L2_2.id
  if L1_2 == L2_2 then
    return
  end
  L1_2 = A0_2.unit_def
  L1_2 = L1_2.id
  A0_2._unit_skills_list = L1_2
  L1_2 = assert
  L2_2 = L2_1.skill_slots
  L2_2 = L2_2.by_id
  L3_2 = A0_2.unit_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.groups
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  A0_2._items_list = L2_2
  L2_2 = 1
  L3_2 = #L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    L7_2 = {}
    L7_2.idx = L5_2
    L8_2 = L6_2.skill_id
    L7_2.id = L8_2
    L7_2.group_def = L6_2
    L8_2 = L6_2.icon
    L7_2.icon = L8_2
    L8_2 = L2_1.skills
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L7_2.def = L8_2
    L9_2 = A0_2.unit_data
    L9_2 = L9_2.skills
    L9_2 = L9_2[L5_2]
    L7_2.level = L9_2
    L9_2 = A0_2.unit_data
    L9_2 = L9_2.rank
    L10_2 = L6_2.unlock
    L9_2 = L9_2 >= L10_2
    L7_2.unlocked = L9_2
    L9_2 = L7_2.id
    L10_2 = A0_2.unit_def
    L10_2 = L10_2.basic_skill
    L10_2 = L10_2.id
    if L9_2 ~= L10_2 then
      L9_2 = L7_2.def
      L9_2 = L9_2.active_type
      L10_2 = L5_1.skill_active_type
      L10_2 = L10_2.connection
      if L9_2 == L10_2 then
        L9_2 = L12_1
        if L9_2 then
          goto lbl_65
        end
      end
      L9_2 = L11_1
      ::lbl_65::
      L10_2 = L9_2
      L11_2 = A0_2.window
      L12_2 = A0_2
      L13_2 = L7_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L7_2.def
      L11_2 = L11_2.active_type
      L12_2 = L5_1.skill_active_type
      L12_2 = L12_2.connection
      if L11_2 == L12_2 then
        L11_2 = 0
        if L11_2 then
          goto lbl_80
        end
      end
      L11_2 = L5_2
      ::lbl_80::
      L10_2.priority = L11_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2._items_list
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A0_2._items_list
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_skills_list
  L2_2(L3_2)
end

L10_1.fill_skills = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.destroyAllChilds
  L1_2(L2_2)
  L1_2 = 0
  L2_2 = 2
  L3_2 = ipairs
  L4_2 = A0_2._items_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.createWidget
    L10_2 = A0_2.container
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L1_2
    L11_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.position = L9_2
    L7_2.root = L8_2
    L9_2 = L8_2.height
    L9_2 = L2_2 + L9_2
    L10_2 = A0_2._items_list
    L11_2 = L6_2 + 1
    L10_2 = L10_2[L11_2]
    if L10_2 then
      L10_2 = 4
      if L10_2 then
        goto lbl_31
      end
    end
    L10_2 = 2
    ::lbl_31::
    L2_2 = L9_2 + L10_2
  end
  L3_2 = A0_2.container
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = A0_2.container
  L5_2 = L5_2.canvasSize
  L5_2 = L5_2.width
  L6_2 = L2_2 + 2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.canvasSize = L4_2
end

L10_1.fill_skills_list = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._items_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.updateWidget
    L6_2(L7_2)
  end
end

L10_1.update_layouts = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.window
  L1_2 = L1_2.skill_popup
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.skill_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = ipairs
  L2_2 = A0_2.resource_labels
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.discard
    L6_2(L7_2)
  end
end

L10_1.on_window_close = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = ""
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    if 100 < A0_3 then
      L1_3 = L3_1.int_to_string
      L2_3 = math
      L2_3 = L2_3.floor
      L3_3 = A0_3
      L2_3, L3_3 = L2_3(L3_3)
      return L1_3(L2_3, L3_3)
    end
    return A0_3
  end
  
  L4_2 = A0_2.level
  if L4_2 == 0 then
    return L2_2
  end
  L4_2 = A0_2.level
  L5_2 = A0_2.def
  L6_2 = L2_1.buffs
  L6_2 = L6_2.by_id
  L7_2 = A0_2.def
  L7_2 = L7_2.buff_id
  L6_2 = L6_2[L7_2]
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = ipairs
  L8_2 = A0_2.group_def
  L8_2 = L8_2.growths
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.compare_with_null
    if not L12_2 then
      L13_2 = A0_2.group_def
      L13_2 = L13_2.init_level
      if not (L4_2 > L13_2) then
        goto lbl_107
      end
    end
    L13_2 = L11_2.field
    L14_2 = L11_2.descr_type
    L15_2 = L11_2.mul
    L16_2 = L11_2.value
    L17_2 = nil
    if L13_2 and L13_2 ~= "" and L14_2 and L14_2 ~= "" and L15_2 and L15_2 ~= 0 and L16_2 and L16_2 ~= 0 then
      if L12_2 then
        L18_2 = L5_2[L13_2]
        if not L18_2 then
          L18_2 = L6_2[L13_2]
        end
        if not L18_2 then
          L19_2 = string
          L19_2 = L19_2.match
          L20_2 = L13_2
          L21_2 = "script_arg(%d)"
          L19_2 = L19_2(L20_2, L21_2)
          L18_2 = L19_2 or L18_2
          if L19_2 then
            L20_2 = A0_2.def
            L20_2 = L20_2.script_args
            L21_2 = tonumber
            L22_2 = L19_2
            L21_2 = L21_2(L22_2)
            L18_2 = L20_2[L21_2]
          end
        end
        if L18_2 then
          L19_2 = L4_2 - 1
          L19_2 = L16_2 * L19_2
          L17_2 = L18_2 + L19_2
        end
      else
        L18_2 = A0_2.group_def
        L18_2 = L18_2.init_level
        L18_2 = L4_2 - L18_2
        L17_2 = L16_2 * L18_2
      end
      if L17_2 and L17_2 ~= 0 then
        if L2_2 ~= "" or not L2_2 then
          L18_2 = L2_2
          L19_2 = "\n"
          L2_2 = L18_2 .. L19_2
        end
        L18_2 = L2_2
        L19_2 = L0_1.format
        L20_2 = {}
        L21_2 = TRSTR
        L22_2 = "skill_growth."
        L23_2 = L14_2
        L22_2 = L22_2 .. L23_2
        L21_2 = L21_2[L22_2]
        L22_2 = L3_2
        L23_2 = L17_2 * L15_2
        L22_2 = L22_2(L23_2)
        L20_2.growth = L22_2
        L20_2[1] = L21_2
        L19_2 = L19_2(L20_2)
        L2_2 = L18_2 .. L19_2
      end
    end
    ::lbl_107::
  end
  if L2_2 ~= "" then
    L7_2 = "#0fe7ff"
    L8_2 = L2_2
    L2_2 = L7_2 .. L8_2
  end
  return L2_2
end

L10_1.create_skill_stat = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.create_skill_stat
  L4_2 = A2_2
  L5_2 = A0_2.battle_unit
  L5_2 = L5_2.attribs
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ""
  if L3_2 ~= "" then
    L5_2 = [[


]]
    L6_2 = L3_2
    L4_2 = L5_2 .. L6_2
  end
  L5_2 = TRSTR
  L6_2 = "skill."
  L7_2 = A2_2.id
  L8_2 = ".name"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L6_2 = TRSTR
  L7_2 = "skill."
  L8_2 = A2_2.id
  L9_2 = ".descr"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
  L7_2 = A2_2.def
  L7_2 = L7_2.active_type
  L8_2 = L5_1.skill_active_type
  L8_2 = L8_2.connection
  if L7_2 == L8_2 then
    L7_2 = L6_2
    L8_2 = "\n"
    L9_2 = TRSTR
    L9_2 = L9_2["titans.connection_skill.descr"]
    L6_2 = L7_2 .. L8_2 .. L9_2
  end
  L7_2 = L6_2
  L8_2 = L4_2
  L6_2 = L7_2 .. L8_2
  if A1_2 then
    L7_2 = A0_2.window
    L7_2 = L7_2.skill_popup
    L8_2 = L7_2
    L7_2 = L7_2.show_on_widget_vert
    L9_2 = A1_2
    L10_2 = {}
    L10_2.name = L5_2
    L10_2.description = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = {}
  L7_2.name = L5_2
  L7_2.description = L6_2
  L8_2 = A2_2.level
  L7_2.level = L8_2
  return L7_2
end

L10_1.show_skill_popup = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.get_skill_icon
  L5_2 = A2_2.icon
  L4_2 = L4_2(L5_2)
  L3_2.image = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "skill."
  L7_2 = A2_2.id
  L8_2 = ".name"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "requirement"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_1.titan_rank_to_color
  L7_2 = A2_2.group_def
  L7_2 = L7_2.unlock
  L6_2 = L6_2(L7_2)
  L8_2 = A1_2
  L7_2 = A1_2.findSkinWidget
  L9_2 = "frame"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.colour = L6_2
  L7_2 = A2_2.unlocked
  if L7_2 then
    L3_2.shader = nil
    L3_2.colour = "#ffffff"
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "level"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L7_2 = TRSTR
    L7_2 = L7_2.LEVEL
    L8_2 = " "
    L9_2 = A2_2.level
    L7_2 = L7_2 .. L8_2 .. L9_2
    L8_2 = A0_2.battle_unit
    L8_2 = L8_2.attribs
    L8_2 = L8_2.SKILL_LEVEL
    if L8_2 then
      L8_2 = A0_2.battle_unit
      L8_2 = L8_2.attribs
      L8_2 = L8_2.SKILL_LEVEL
      if 0 < L8_2 then
        L8_2 = L7_2
        L9_2 = "#29FF4D+"
        L10_2 = A0_2.battle_unit
        L10_2 = L10_2.attribs
        L10_2 = L10_2.SKILL_LEVEL
        if not L10_2 then
          L10_2 = 0
        end
        L7_2 = L8_2 .. L9_2 .. L10_2
      end
    end
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "level"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.caption = L7_2
    L5_2.visible = false
  else
    L3_2.colour = "#777777"
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "level"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L5_2.visible = true
    L7_2 = A2_2.group_def
    L7_2 = L7_2.unlock
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["hero_info.skill_requirement_format"]
    L11_2 = L1_1.titan_rank_to_color
    L12_2 = L7_2
    L11_2 = L11_2(L12_2)
    L12_2 = "["
    L13_2 = L1_1.titan_rank_to_name
    L14_2 = L7_2
    L13_2 = L13_2(L14_2)
    L14_2 = "]"
    L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
    L9_2.quality = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L5_2.caption = L8_2
  end
end

L10_1.skill_list_update_widget = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.resource_labels
  if L1_2 then
    return
  end
  L1_2 = {}
  A0_2.resource_labels = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "elements_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1.elemental_stones
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = L1_2
    L7_2 = L1_2.findWidget
    L9_2 = "elemental_stone_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L9_1
    L9_2 = L7_2
    L10_2 = A0_2.window
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.resource_labels
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = L6_1.setup_button_click
    L10_2 = L7_2
    
    function L11_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2.window
      L1_3 = L1_3.element_popup
      if L1_3 then
        L1_3 = A0_2.window
        L1_3 = L1_3.element_popup
        L2_3 = L1_3
        L1_3 = L1_3.show_on_widget
        L3_3 = A0_3
        L4_3 = L1_1.get_elemental_stone_name
        L5_3 = L6_2
        L4_3, L5_3 = L4_3(L5_3)
        L1_3(L2_3, L3_3, L4_3, L5_3)
      end
    end
    
    L9_2(L10_2, L11_2)
  end
end

L10_1.fill_ressources = L13_1

function L13_1(A0_2)
  local L1_2
  A0_2._unit_skills_list = nil
end

L10_1.reset_cache = L13_1
return L10_1
