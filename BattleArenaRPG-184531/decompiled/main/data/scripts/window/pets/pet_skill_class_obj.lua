local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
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
L9_1 = L0_1.class
L9_1 = L9_1()
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2.size = 56
  A0_2.widgetType = 1
  A0_2.parent = A2_2
  A0_2.window = A1_2
  A0_2.data = A3_2
  L5_2 = A1_2
  L4_2 = A1_2.get_item_layout
  L4_2 = L4_2(L5_2)
  A0_2.item_layout = L4_2
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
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
  L4_2 = L3_2.eventMouseButtonPressed
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_pressed
    L6_3 = A1_2
    L4_3(L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "add"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L6_1.setup_button_click
    L6_2 = L4_2
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.get_data
      L3_3 = A1_2
      L1_3 = L1_3(L2_3, L3_3)
      if not L1_3 then
        return
      end
      L2_3 = A0_2.window
      L3_3 = L2_3
      L2_3 = L2_3.on_skill_add_click
      L4_3 = L1_3
      L5_3 = A1_2
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L5_2(L6_2, L7_2)
  end
  return L3_2
end

L10_1.createWidget = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.parent
  L2_2 = L2_2.container
  L3_2 = L2_2
  L2_2 = L2_2.getIndexByWidget
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.parent
  L3_2 = L3_2._items_list
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.data
  return L4_2
end

L10_1.get_data = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A2_2.update
  if not L4_2 then
    return
  end
  L4_2 = A0_2.data
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.skill_list_update_widget
  L7_2 = A1_2
  L8_2 = L4_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L10_1.updateWidget = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_data
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.window
    L4_2 = L3_2
    L3_2 = L3_2.show_skill_popup
    L5_2 = A1_2
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L10_1.on_mouse_pressed = L11_1
L11_1 = L0_1.class
L12_1 = L10_1
L11_1 = L11_1(L12_1)

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L11_1.baseclass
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

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.createWidget
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "connect"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
    L4_2 = L6_1.setup_button_click
    L5_2 = L3_2
    
    function L6_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2.window
      L2_3 = L1_3
      L1_3 = L1_3.on_choose_owner_MouseButtonClick
      L3_3 = A1_2
      L1_3(L2_3, L3_3)
    end
    
    L4_2(L5_2, L6_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "setup"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
    L5_2 = L6_1.setup_button_click
    L6_2 = L4_2
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2.window
      L2_3 = L1_3
      L1_3 = L1_3.on_choose_owner_MouseButtonClick
      L3_3 = A1_2
      L1_3(L2_3, L3_3)
    end
    
    L5_2(L6_2, L7_2)
  end
  return L2_2
end

L11_1.createWidget = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A2_2.update
  if not L4_2 then
    return
  end
  L4_2 = L11_1.baseclass
  L4_2 = L4_2.updateWidget
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.data
  L4_2 = L4_2.unlocked
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.get_hero_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.get_owner
  L6_2 = L6_2(L7_2)
  L7_2 = not L6_2
  L7_2 = not L7_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "icon"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "connect"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "add"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "level"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "cost"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "hero_cell"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "setup"
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.visible = false
  L8_2.visible = true
  L14_2.visible = false
  L9_2.visible = false
  if not L4_2 then
    return
  end
  if not L7_2 then
    L9_2.visible = true
    L10_2.visible = false
    L15_2 = TRSTR
    L15_2 = L15_2["pets.skill.connection.choose"]
    L11_2.caption = L15_2
    L15_2 = "#0fe7ff"
    L16_2 = TRSTR
    L16_2 = L16_2["pets.skill.connection.change"]
    L15_2 = L15_2 .. L16_2
    L12_2.caption = L15_2
  else
    L15_2 = L2_1.units
    L15_2 = L15_2.by_id
    L15_2 = L15_2[L6_2]
    if L15_2 then
      L16_2 = L8_1.instance
      L16_2 = L16_2.model
      L16_2 = L16_2.heroes
      L16_2 = L16_2[L6_2]
      L17_2 = L16_2
      L16_2 = L16_2.dump
      L16_2 = L16_2(L17_2)
      L17_2 = L7_1.fill_layout
      L18_2 = L13_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
      L13_2.visible = true
      L8_2.visible = false
      L9_2.visible = false
      L14_2.visible = true
    end
  end
end

L11_1.updateWidget = L12_1

function L12_1(A0_2, A1_2, A2_2)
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

L9_1._init = L12_1

function L12_1(A0_2, A1_2)
  A0_2.pet_def = A1_2
end

L9_1.set_pet_def = L12_1

function L12_1(A0_2, A1_2)
  A0_2.pet_data = A1_2
end

L9_1.set_pet_data = L12_1

function L12_1(A0_2, A1_2)
  A0_2.pet = A1_2
end

L9_1.set_pet_model = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = assert
  L2_2 = L2_1.skill_slots
  L2_2 = L2_2.by_id
  L3_2 = A0_2.pet_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.groups
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  A0_2._items_list = L2_2
  L2_2 = ipairs
  L3_2 = L1_2.by_skill_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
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
    L9_2 = A0_2.pet_data
    L9_2 = L9_2.skills
    L9_2 = L9_2[L5_2]
    L7_2.level = L9_2
    L9_2 = L7_2.level
    L9_2 = 0 < L9_2
    L7_2.unlocked = L9_2
    L9_2 = L7_2.id
    L10_2 = A0_2.pet_def
    L10_2 = L10_2.basic_skill
    L10_2 = L10_2.id
    L9_2 = L9_2 == L10_2
    L7_2.basic_skill = L9_2
    L9_2 = L7_2.def
    L9_2 = L9_2.active_type
    L10_2 = L5_1.skill_active_type
    L10_2 = L10_2.connection
    if L9_2 == L10_2 then
      L9_2 = L11_1
      if L9_2 then
        goto lbl_61
      end
    end
    L9_2 = L10_1
    ::lbl_61::
    L10_2 = L9_2
    L11_2 = A0_2.window
    L12_2 = A0_2
    L13_2 = L7_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2._items_list
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

L9_1.fill_skills = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._delegate
  if L1_2 then
    L1_2 = next
    L2_2 = A0_2._items_list
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2._delegate
      L2_2 = A0_2._items_list
      L1_2.items = L2_2
    end
  end
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.updateData
  L1_2(L2_2)
end

L9_1.update_layouts = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2 = L1_2.skill_popup
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.skill_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L9_1.on_window_close = L12_1

function L12_1(A0_2, A1_2)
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
  L7_2 = A0_2.basic_skill
  if L7_2 then
    if L2_2 ~= "" then
      L7_2 = L2_2
      L8_2 = [[


]]
      L9_2 = TRSTR
      L9_2 = L9_2["pets.skill_tab.skill_stars_decr"]
      L2_2 = L7_2 .. L8_2 .. L9_2
    else
      L7_2 = TRSTR
      L2_2 = L7_2["pets.skill_tab.skill_stars_decr"]
    end
  end
  if L2_2 ~= "" then
    L7_2 = "#0fe7ff"
    L8_2 = L2_2
    L2_2 = L7_2 .. L8_2
  end
  return L2_2
end

L9_1.create_skill_stat = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.create_skill_stat
  L4_2 = A2_2
  L5_2 = A0_2.pet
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
  L5_2 = L5_2["pet.skill_popup.parameter"]
  L6_2 = " "
  L7_2 = TRSTR
  L8_2 = "ATTR_"
  L9_2 = A2_2.def
  L9_2 = L9_2.plus_attr
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = TRSTR
  L7_2 = "skill."
  L8_2 = A2_2.id
  L9_2 = ".name"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
  L7_2 = TRSTR
  L8_2 = "skill."
  L9_2 = A2_2.id
  L10_2 = ".descr"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2 = L7_2[L8_2]
  L8_2 = A2_2.def
  L8_2 = L8_2.active_type
  L9_2 = L5_1.skill_active_type
  L9_2 = L9_2.connection
  if L8_2 == L9_2 then
    L8_2 = L7_2
    L9_2 = "\n"
    L10_2 = TRSTR
    L10_2 = L10_2["pet.connection_skill.descr"]
    L7_2 = L8_2 .. L9_2 .. L10_2
  end
  L8_2 = L7_2
  L9_2 = "\n"
  L10_2 = L5_2
  L11_2 = L4_2
  L7_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
  L8_2 = A0_2.window
  L8_2 = L8_2.skill_popup
  L9_2 = L8_2
  L8_2 = L8_2.show_on_widget_vert
  L10_2 = A1_2
  L11_2 = {}
  L11_2.name = L6_2
  L11_2.description = L7_2
  L8_2(L9_2, L10_2, L11_2)
end

L9_1.show_skill_popup = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.get_skill_icon
  L6_2 = A2_2.icon
  L5_2 = L5_2(L6_2)
  L4_2.image = L5_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L7_2 = "skill."
  L8_2 = A2_2.id
  L9_2 = ".name"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
  L5_2.caption = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "requirement"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A2_2.unlocked
  if L7_2 then
    L4_2.colour = "#ffffff"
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
    L8_2 = A0_2.pet
    L8_2 = L8_2.attribs
    L8_2 = L8_2.SKILL_LEVEL
    if L8_2 then
      L8_2 = A0_2.pet
      L8_2 = L8_2.attribs
      L8_2 = L8_2.SKILL_LEVEL
      if 0 < L8_2 then
        L8_2 = L7_2
        L9_2 = "#29FF4D+"
        L10_2 = A0_2.pet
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
    L6_2.visible = false
  else
    L4_2.colour = "#777777"
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "level"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L6_2.visible = true
    L7_2 = A2_2.group_def
    L7_2 = L7_2.unlock
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["hero_info.skill_requirement_format"]
    L11_2 = L1_1.rank_to_color
    L12_2 = L7_2
    L11_2 = L11_2(L12_2)
    L12_2 = "["
    L13_2 = L1_1.rank_to_name
    L14_2 = L7_2
    L13_2 = L13_2(L14_2)
    L14_2 = "]"
    L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
    L9_2.quality = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L6_2.caption = L8_2
  end
end

L9_1.skill_list_update_widget = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skill_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L2_2 = {}
  L3_2 = A0_2._items_list
  L2_2.items = L3_2
  L3_2 = A0_2.window
  L2_2.window = L3_2
  A0_2._delegate = L2_2
  L3_2 = A0_2.container
  L3_2.delegate = L2_2
end

L9_1.create_skill_list = L12_1
return L9_1
