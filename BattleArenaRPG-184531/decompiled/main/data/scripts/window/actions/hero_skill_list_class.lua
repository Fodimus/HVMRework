local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L5_1 = "model.battle.hero"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2.size = 56
  A0_2.widgetType = 1
  A0_2.window = A1_2
  A0_2.parent = A2_2
  A0_2.data = A3_2
  L5_2 = A1_2
  L4_2 = A1_2.get_item_layout
  L4_2 = L4_2(L5_2)
  A0_2.item_layout = L4_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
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
  L4_2 = L3_2.position
  L5_2 = A1_2.height
  L6_2 = L3_2.height
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 / 2
  L4_2.top = L5_2
  L3_2.position = L4_2
  L6_2 = L3_2
  L5_2 = L3_2.eventMouseButtonPressed
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2.parent
    L1_3 = L0_3
    L0_3 = L0_3.get_item_data
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    if L0_3 then
      L1_3 = A0_2.window
      L2_3 = L1_3
      L1_3 = L1_3.show_skill_popup
      L3_3 = A1_2
      L4_3 = L0_3
      L1_3(L2_3, L3_3, L4_3)
    end
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.skill_list_create_widget
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  return L3_2
end

L7_1.createWidget = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.update
  if not L3_2 then
    return
  end
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.skill_list_update_widget
  L5_2 = A1_2
  L6_2 = A0_2.data
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L7_1.updateWidget = L8_1
L8_1 = L0_1.class
L8_1 = L8_1()

function L9_1(A0_2, A1_2)
  A0_2.size = 17
  A0_2.widgetType = 2
  A0_2.caption = A1_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "TextBox"
  L5_2 = "nx_label_h4_blue"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 2
  L8_2 = 0
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L9_2 = L9_2 - 4
  L10_2 = 16
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2()
  L8_2 = "caption"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = L2_2
  L3_2 = L2_2.setProperty
  L5_2 = "TextAlign"
  L6_2 = "Center"
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = L2_2
  L3_2 = L2_2.setProperty
  L5_2 = "TextColour"
  L6_2 = "#a9d9ec"
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.createWidget = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "caption"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.caption
  L2_2.caption = L3_2
end

L8_1.updateWidget = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.root = A1_2
  A0_2.window = A2_2
  L3_2 = A0_2.window
  L4_2 = {}
  L3_2.skill_list = L4_2
  L3_2 = {}
  A0_2._items_list = L3_2
  L3_2 = A0_2.window
  L4_2 = L5_1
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
end

L6_1._init = L9_1

function L9_1(A0_2, A1_2)
  A0_2.hero_def = A1_2
end

L6_1.set_hero_def = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.hero_data = A1_2
  L2_2 = L4_1
  L3_2 = A0_2.hero_data
  L2_2 = L2_2(L3_2)
  A0_2.hero = L2_2
end

L6_1.set_hero_data = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.window
  L1_2 = L1_2.skill_list
  L1_2 = #L1_2
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.window
    L6_2 = L6_2.skill_list
    L6_2[L5_2] = nil
  end
  L2_2 = {}
  A0_2._items_list = L2_2
  L2_2 = assert
  L3_2 = L2_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.hero_def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.groups
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.resonance_effect
  if L3_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2._items_list
    L5_2 = L8_1
    L6_2 = TRSTR
    L6_2 = L6_2["resonance.unique_ability"]
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2._items_list
    L5_2 = L7_1
    L6_2 = A0_2.window
    L7_2 = A0_2
    L8_2 = {}
    L8_2.is_resonance = true
    L9_2 = A0_2.hero_def
    L9_2 = L9_2.resonance_effect
    L8_2.def = L9_2
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2, L7_2, L8_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2._items_list
    L5_2 = L8_1
    L6_2 = TRSTR
    L6_2 = L6_2["hero_info.skills"]
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  end
  L3_2 = 1
  L4_2 = #L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = {}
    L7_2.idx = L6_2
    L8_2 = L2_2[L6_2]
    L8_2 = L8_2.skill_id
    L7_2.id = L8_2
    L8_2 = L2_2[L6_2]
    L7_2.group_def = L8_2
    L8_2 = L2_2[L6_2]
    L8_2 = L8_2.icon
    L7_2.icon = L8_2
    L8_2 = L2_1.skills
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L7_2.def = L8_2
    L9_2 = A0_2.hero_data
    L9_2 = L9_2.skills
    L9_2 = L9_2[L6_2]
    L7_2.level = L9_2
    L9_2 = L7_2.level
    L9_2 = 0 < L9_2
    L7_2.unlocked = L9_2
    L9_2 = L7_2.id
    L10_2 = A0_2.hero_def
    L10_2 = L10_2.basic_skill
    L10_2 = L10_2.id
    if L9_2 ~= L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.window
      L10_2 = L10_2.skill_list
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2._items_list
      L11_2 = L7_1
      L12_2 = A0_2.window
      L13_2 = A0_2
      L14_2 = L7_2
      L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2, L14_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  end
  L3_2 = A0_2._delegate
  if L3_2 then
    L3_2 = A0_2._delegate
    L4_2 = A0_2._items_list
    L3_2.items = L4_2
  end
  L3_2 = A0_2.window
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "skill_list"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.updateData
  L4_2(L5_2)
end

L6_1.fill_skills = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.skill_list_w
  L3_2 = L2_2
  L2_2 = L2_2.getIndexByWidget
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._items_list
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L3_2.data
  end
  return L4_2
end

L6_1.get_item_data = L9_1

function L9_1(A0_2)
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

L6_1.on_window_close = L9_1

function L9_1(A0_2, A1_2)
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
  if A1_2 then
    L5_2 = A1_2.SKILL_LEVEL
    L4_2 = L4_2 + L5_2
  end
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
        goto lbl_111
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
    ::lbl_111::
  end
  if L2_2 ~= "" then
    L7_2 = "#0fe7ff"
    L8_2 = L2_2
    L2_2 = L7_2 .. L8_2
  end
  return L2_2
end

L6_1.create_skill_stat = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = [[


]]
  L4_2 = A0_2.create_skill_stat
  L5_2 = A2_2
  L6_2 = A0_2.hero
  L6_2 = L6_2.attribs
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2 .. L4_2
  L4_2 = A0_2.window
  L4_2 = L4_2.skill_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget_vert
  L6_2 = A1_2
  L7_2 = {}
  L8_2 = TRSTR
  L9_2 = "skill."
  L10_2 = A2_2.id
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L7_2.name = L8_2
  L8_2 = TRSTR
  L9_2 = "skill."
  L10_2 = A2_2.id
  L11_2 = ".descr"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L9_2 = L3_2
  L8_2 = L8_2 .. L9_2
  L7_2.description = L8_2
  L4_2(L5_2, L6_2, L7_2)
end

L6_1.show_skill_popup = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "resonance_stars"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "resonance_upgrade"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "legend_frame"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "frame"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.changeWidgetSkin
  L7_2 = "ng_hero_info_skill_frame"
  L5_2(L6_2, L7_2)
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
    L4_2.shader = nil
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
    L8_2 = A0_2.hero
    L8_2 = L8_2.attribs
    L8_2 = L8_2.SKILL_LEVEL
    if L8_2 then
      L8_2 = A0_2.hero
      L8_2 = L8_2.attribs
      L8_2 = L8_2.SKILL_LEVEL
      if 0 < L8_2 then
        L8_2 = L7_2
        L9_2 = "#29FF4D+"
        L10_2 = A0_2.hero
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
    L7_2 = A2_2.group_def
    L7_2 = L7_2.unlock
    L6_2.visible = true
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

L6_1.skill_list_update_widget = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skill_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skill_list_w = L1_2
  L3_2 = L1_2
  L2_2 = L1_2.isTypeOf
  L4_2 = "ItemsList"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = {}
    L3_2 = A0_2._items_list
    L2_2.items = L3_2
    
    function L3_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.window
      L1_3 = L1_3.skill_popup
      L2_3 = L1_3
      L1_3 = L1_3.hide
      L1_3(L2_3)
    end
    
    L2_2.onBeginScroll = L3_2
    L3_2 = A0_2.window
    L2_2.window = L3_2
    A0_2._delegate = L2_2
    L1_2.delegate = L2_2
    return
  end
  L2_2 = {}
  L3_2 = A0_2.window
  L3_2 = L3_2.skill_list
  L2_2.skill_list = L3_2
  L3_2 = A0_2.window
  L2_2.window = L3_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_item_layout
  L3_2 = L3_2(L4_2)
  L2_2.item_layout = L3_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.skill_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.skill_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = A0_3.item_layout
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    L4_3 = L3_3.position
    L5_3 = A1_3.height
    L6_3 = L3_3.height
    L5_3 = L5_3 - L6_3
    L5_3 = L5_3 / 2
    L4_3.top = L5_3
    L3_3.position = L4_3
    L6_3 = L3_3
    L5_3 = L3_3.eventMouseButtonPressed
    
    function L7_3(A0_4, A1_4, A2_4, A3_4)
      local L4_4, L5_4, L6_4
      L4_4 = L2_2
      L5_4 = L4_4
      L4_4 = L4_4.on_mouse_pressed
      L6_4 = A1_3
      L4_4(L5_4, L6_4)
    end
    
    L5_3(L6_3, L7_3)
    L5_3 = A0_3.window
    L6_3 = L5_3
    L5_3 = L5_3.skill_list_create_widget
    L7_3 = A1_3
    L5_3(L6_3, L7_3)
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.skill_list_update_widget
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A3_3
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
  end
  
  L2_2.onItemClick = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L4_3 = A0_3
    L3_3 = A0_3.getItemData
    L5_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.show_skill_popup
    L6_3 = A1_3
    L7_3 = L3_3
    L4_3(L5_3, L6_3, L7_3)
  end
  
  L2_2.on_mouse_pressed = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.window
    L1_3 = L1_3.skill_popup
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
  end
  
  L2_2.onBeginScroll = L3_2
  L1_2.delegate = L2_2
end

L6_1.create_skill_list = L9_1
return L6_1
