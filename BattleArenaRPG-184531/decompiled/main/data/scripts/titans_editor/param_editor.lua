local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.item_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.relic_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.titan"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.hero"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.titan"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.titan_cell"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "titan_param_editor"
L13_1 = {}
L13_1.level = "\208\157\208\181\208\178\208\181\209\128\208\189\208\190 \208\183\208\176\208\180\208\176\208\189 \209\131\209\128\208\190\208\178\208\181\208\189\209\140"
L13_1.stars = "\208\157\208\181\208\178\208\181\209\128\208\189\208\190 \208\183\208\176\208\180\208\176\208\189\208\190 \209\135\208\184\209\129\208\187\208\190 \208\183\208\178\208\181\208\183\208\180"
L13_1.rank = "\208\157\208\181\208\178\208\181\209\128\208\189\208\190 \208\183\208\176\208\180\208\176\208\189 \209\128\208\176\208\189\208\179"
L13_1.skill = "\208\157\208\181\208\178\208\181\209\128\208\189\208\190 \208\183\208\176\208\180\208\176\208\189 \209\131\209\128\208\190\208\178\208\181\208\189\209\140 \209\129\208\191\208\190\209\129\208\190\208\177\208\189\208\190\209\129\209\130\208\184"
L13_1.rank_for_level = "\208\160\208\176\208\189\208\179 \208\189\208\181 \209\129\208\190\208\190\209\130\209\130\208\178\208\181\209\130\209\129\209\130\208\178\209\131\208\181\209\130 \209\131\209\128\208\190\208\178\208\189\209\142"
L13_1.level_for_stars = "\208\163\209\128\208\190\208\178\208\181\208\189\209\140 \208\189\208\181 \209\129\208\190\208\190\209\130\209\130\208\178\208\181\209\130\209\129\209\130\208\178\209\131\208\181\209\130 \208\183\208\178\208\181\208\183\208\180\208\176\208\188"
L14_1 = {}
L15_1 = "level"
L16_1 = "stars"
L17_1 = "rank"
L14_1[1] = L15_1
L14_1[2] = L16_1
L14_1[3] = L17_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L12_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/titans/editor/param_window.layout"
  A0_2.titan = A1_2
  L4_2 = {}
  A0_2.skill_level = L4_2
  L4_2 = {}
  A0_2.limits = L4_2
  L4_2 = {}
  A0_2.sp_limits = L4_2
  L4_2 = not A2_2
  L4_2 = not L4_2
  A0_2.is_old_unit = L4_2
  A0_2.prev_param = nil
end

L12_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.accepted = false
  L1_2 = A0_2.root
  L1_2.caption = "\208\159\208\176\209\128\208\176\208\188\208\181\209\130\209\128\209\139 \209\130\208\184\209\130\208\176\208\189\208\176"
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ok_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.caption = "\208\148\208\190\208\177\208\176\208\178\208\184\209\130\209\140 \209\130\208\184\209\130\208\176\208\189\208\176"
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "delete_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.caption = "\208\163\208\180\208\176\208\187\208\184\209\130\209\140 \209\130\208\184\209\130\208\176\208\189\208\176"
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "equip_name"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.caption = "\208\173\208\186\208\184\208\191\208\184\209\128\208\190\208\178\208\186\208\176 \209\130\208\184\209\130\208\176\208\189\208\176"
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "relic_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skins_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L1_2 = A0_2.is_old_unit
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.setup_start_param
    L1_2(L2_2)
  end
end

L12_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_base_limits
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_sp_limits
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_base_param
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_skills
  L1_2(L2_2)
end

L12_1.fill_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = pairs
  L2_2 = L14_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L5_2
    L9_2 = "_edit"
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L6_2
    L6_2 = L6_2.eventKeyLostFocus
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3
      L2_3 = tonumber
      L3_3 = A0_3.caption
      L2_3 = L2_3(L3_3)
      if not L2_3 then
        L2_3 = 0
      end
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.fill_sp_limits
      L3_3(L4_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.check_bnt_limit
      L5_3 = L5_2
      L6_3 = L2_3
      L3_3(L4_3, L5_3, L6_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.check_limit
      L5_3 = A0_3
      L6_3 = L5_2
      L3_3(L4_3, L5_3, L6_3)
    end
    
    L6_2(L7_2, L8_2)
  end
end

L12_1.update_base_param = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = tonumber
  L4_2 = A1_2.caption
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A0_2.limits
  L4_2 = L4_2[A2_2]
  if L3_2 > L4_2 then
    A1_2.caption = L4_2
  end
  L5_2 = A0_2.sp_limits
  L5_2 = L5_2[A2_2]
  if L5_2 then
    L5_2 = A0_2.sp_limits
    L5_2 = L5_2[A2_2]
    if L3_2 > L5_2 then
      L5_2 = A0_2.sp_limits
      L5_2 = L5_2[A2_2]
      A1_2.caption = L5_2
    end
  end
end

L12_1.check_limit = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.unit_info = L1_2
  L1_2 = pairs
  L2_2 = L14_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L5_2
    L9_2 = "_edit"
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.titan
    L7_2 = L7_2[L5_2]
    L6_2.caption = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.fill_sp_limits
    L7_2(L8_2)
    L8_2 = A0_2
    L7_2 = A0_2.check_bnt_limit
    L9_2 = L5_2
    L10_2 = A0_2.titan
    L10_2 = L10_2[L5_2]
    L7_2(L8_2, L9_2, L10_2)
  end
  L1_2 = pairs
  L2_2 = A0_2.titan
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L4_2 ~= "choosen_container" then
      L6_2 = A0_2.unit_info
      L6_2[L4_2] = L5_2
    end
  end
  L1_2 = {}
  A0_2.equip = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_equips
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_power
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.unlock_bnt
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "delete_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.stateSelected = true
end

L12_1.setup_start_param = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.skill_list = L1_2
  L1_2 = ipairs
  L2_2 = L2_1.skill_slots
  L2_2 = L2_2.by_id
  L3_2 = A0_2.titan
  L3_2 = L3_2.def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.groups
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L2_1.skills
    L6_2 = L6_2.by_id
    L7_2 = L5_2.skill_id
    L6_2 = L6_2[L7_2]
    L7_2 = A0_2.titan
    L7_2 = L7_2.def
    L7_2 = L7_2.basic_skill
    L7_2 = L7_2.id
    L8_2 = L5_2.skill_id
    if L7_2 ~= L8_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.skill_list
      L9_2 = {}
      L10_2 = L6_2.name
      L9_2.name = L10_2
      L9_2.def = L6_2
      L9_2.group_def = L5_2
      L7_2(L8_2, L9_2)
    else
      L7_2 = {}
      L8_2 = L6_2.name
      L7_2.name = L8_2
      L7_2.def = L6_2
      L7_2.group_def = L5_2
      A0_2.base_skill = L7_2
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skills"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.skill_list
  L2_2.skill_list = L3_2
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.skill_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.skill_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/titans/editor/skill_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L5_3 = A0_3
      L4_3 = A0_3.fill_skill
      L6_3 = A1_3
      L7_3 = A2_3
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L4_3 = A1_3
    L3_3 = A1_3.findWidget
    L5_3 = "name"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A2_3.name
    L3_3.caption = L4_3
    L5_3 = A0_3
    L4_3 = A0_3.get_max_skill_level
    L6_3 = A2_3
    L4_3 = L4_3(L5_3, L6_3)
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "level_edit"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.caption = L4_3
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "ok"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_mouse_clicked
      L2_4 = A1_3
      L3_4 = A2_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "max"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_mouse_max_clicked
      L2_4 = A1_3
      L3_4 = A2_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "level_edit"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventKeyLostFocus
    
    function L7_3(A0_4, A1_4)
      local L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4
      L2_4 = tonumber
      L3_4 = A0_3.window
      L3_4 = L3_4.root
      L4_4 = L3_4
      L3_4 = L3_4.findWidget
      L5_4 = "rank_edit"
      L3_4 = L3_4(L4_4, L5_4)
      L3_4 = L3_4.caption
      L2_4 = L2_4(L3_4)
      L3_4 = A2_3.group_def
      L3_4 = L3_4.unlock
      if L2_4 < L3_4 then
        A0_4.caption = 0
        return
      end
      L3_4 = tonumber
      L4_4 = A0_4.caption
      L3_4 = L3_4(L4_4)
      if not L3_4 then
        L3_4 = 0
      end
      L4_4 = A0_3.window
      L4_4 = L4_4.skill_level
      L5_4 = A2_3.name
      L4_4 = L4_4[L5_4]
      L5_4 = A0_3.window
      L5_4 = L5_4.sp_limits
      L5_4 = L5_4.skill
      if L3_4 > L5_4 then
        L5_4 = A0_3.window
        L5_4 = L5_4.sp_limits
        L5_4 = L5_4.skill
        A0_4.caption = L5_4
      end
      if L4_4 and L4_4 ~= L3_4 then
        L5_4 = A1_3
        L6_4 = L5_4
        L5_4 = L5_4.findWidget
        L7_4 = "ok"
        L5_4 = L5_4(L6_4, L7_4)
        L6_4 = L5_4.caption
        L8_4 = L5_4
        L7_4 = L5_4.changeWidgetSkin
        L9_4 = "nx_common_green_button"
        L7_4(L8_4, L9_4)
        L5_4.caption = L6_4
      end
    end
    
    L5_3(L6_3, L7_3)
    L5_3 = A0_3.window
    L5_3 = L5_3.is_max
    if L5_3 then
      L6_3 = A0_3
      L5_3 = A0_3.on_mouse_max_clicked
      L7_3 = A1_3
      L8_3 = A2_3
      L5_3(L6_3, L7_3, L8_3)
    else
      L5_3 = A0_3.window
      L5_3 = L5_3.is_old_unit
      if L5_3 then
        L6_3 = A1_3
        L5_3 = A1_3.findWidget
        L7_3 = "level_edit"
        L5_3 = L5_3(L6_3, L7_3)
        L6_3 = A0_3.window
        L6_3 = L6_3.titan
        L6_3 = L6_3.skill_level
        L7_3 = A2_3.name
        L6_3 = L6_3[L7_3]
        L5_3.caption = L6_3
        L6_3 = A1_3
        L5_3 = A1_3.findWidget
        L7_3 = "ok"
        L5_3 = L5_3(L6_3, L7_3)
        L6_3 = L5_3.caption
        L8_3 = L5_3
        L7_3 = L5_3.changeWidgetSkin
        L9_3 = "nx_common_green_button"
        L7_3(L8_3, L9_3)
        L5_3.caption = L6_3
      end
    end
    L6_3 = A1_3
    L5_3 = A1_3.updateChilds
    L5_3(L6_3)
  end
  
  L2_2.fill_skill = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L4_3 = A1_3
    L3_3 = A1_3.findWidget
    L5_3 = "level_edit"
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "ok"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L4_3.caption
    L6_3 = A0_3.window
    L6_3 = L6_3.skill_level
    L7_3 = A2_3.name
    L8_3 = tonumber
    L9_3 = L3_3.caption
    L8_3 = L8_3(L9_3)
    if not L8_3 then
      L8_3 = 0
    end
    L6_3[L7_3] = L8_3
    L7_3 = L4_3
    L6_3 = L4_3.changeWidgetSkin
    L8_3 = "nx_common_gold_button"
    L6_3(L7_3, L8_3)
    L4_3.caption = L5_3
  end
  
  L2_2.on_mouse_clicked = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A1_3
    L3_3 = A1_3.findWidget
    L5_3 = "level_edit"
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = A0_3
    L4_3 = A0_3.get_max_skill_level
    L6_3 = A2_3
    L4_3 = L4_3(L5_3, L6_3)
    L3_3.caption = L4_3
    L6_3 = A0_3
    L5_3 = A0_3.on_mouse_clicked
    L7_3 = A1_3
    L8_3 = A2_3
    L5_3(L6_3, L7_3, L8_3)
  end
  
  L2_2.on_mouse_max_clicked = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = 0
    L3_3 = tonumber
    L4_3 = A0_3.window
    L4_3 = L4_3.root
    L5_3 = L4_3
    L4_3 = L4_3.findWidget
    L6_3 = "rank_edit"
    L4_3 = L4_3(L5_3, L6_3)
    L4_3 = L4_3.caption
    L3_3 = L3_3(L4_3)
    L4_3 = A1_3.group_def
    L4_3 = L4_3.unlock
    if L3_3 >= L4_3 then
      L4_3 = A0_3.window
      L4_3 = L4_3.sp_limits
      L2_3 = L4_3.skill
    end
    return L2_3
  end
  
  L2_2.get_max_skill_level = L3_2
  L1_2.delegate = L2_2
end

L12_1.fill_skills = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "equip_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = {}
  A0_2.equip_list = L2_2
  L2_2 = A0_2.unit_info
  L2_2 = L2_2.rank
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = A0_2.unit_info
  L3_2 = L3_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = L10_1.get_ideal_data
  L5_2 = A0_2.unit_info
  L4_2 = L4_2(L5_2)
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = "equip"
    L10_2 = L8_2
    L11_2 = "_level"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L9_2 = L4_2[L9_2]
    if 0 < L9_2 then
      L9_2 = "equip"
      L10_2 = L8_2
      L11_2 = "_id"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L9_2 = L4_2[L9_2]
      L10_2 = L2_1.titans_items
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L9_2]
      L11_2 = L2_1.titans_items_quality
      L11_2 = L11_2.by_id
      L12_2 = L10_2.quality
      L11_2 = L11_2[L12_2]
      L12_2 = L11_2.max_star
      L13_2 = L11_2.max_level
      L14_2 = 1
      L15_2 = 1
      L16_2 = A0_2.is_old_unit
      if L16_2 then
        L16_2 = ipairs
        L17_2 = A0_2.unit_info
        L17_2 = L17_2.equip
        if not L17_2 then
          L17_2 = {}
        end
        L16_2, L17_2, L18_2 = L16_2(L17_2)
        for L19_2, L20_2 in L16_2, L17_2, L18_2 do
          L21_2 = L20_2.slot
          if L21_2 == L8_2 then
            L14_2 = L20_2.level
            L15_2 = L20_2.star
            break
          end
        end
      end
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = A0_2.equip_list
      L18_2 = {}
      L18_2.id = L9_2
      L18_2.level = L14_2
      L19_2 = "equip"
      L20_2 = L8_2
      L21_2 = "_level"
      L19_2 = L19_2 .. L20_2 .. L21_2
      L19_2 = L4_2[L19_2]
      L18_2.ideal_level = L19_2
      L18_2.max_level = L13_2
      L18_2.star = L15_2
      L19_2 = "equip"
      L20_2 = L8_2
      L21_2 = "_star"
      L19_2 = L19_2 .. L20_2 .. L21_2
      L19_2 = L4_2[L19_2]
      L18_2.ideal_stars = L19_2
      L18_2.max_stars = L12_2
      L18_2.equip_def = L10_2
      L19_2 = "equip"
      L20_2 = L8_2
      L21_2 = "_id"
      L19_2 = L19_2 .. L20_2 .. L21_2
      L18_2.name = L19_2
      L18_2.slot = L8_2
      L16_2(L17_2, L18_2)
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "equip"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.itemSize = 50
  L6_2 = {}
  L7_2 = A0_2.equip_list
  L6_2.equip_list = L7_2
  L6_2.window = A0_2
  
  function L7_2(A0_3)
    local L1_3
    L1_3 = A0_3.equip_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L6_2.getItemsCount = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.equip_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L6_2.getItemData = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/titans/editor/equip_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    return L3_3
  end
  
  L6_2.createWidget = L7_2
  
  function L7_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L5_3 = A0_3
      L4_3 = A0_3.fill_equip
      L6_3 = A1_3
      L7_3 = A2_3
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L6_2.updateWidget = L7_2
  
  function L7_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
    L3_3 = A0_3.window
    L3_3 = L3_3.need_equip_clear
    if L3_3 then
      L4_3 = A0_3
      L3_3 = A0_3.all_start_param
      L5_3 = A1_3
      L3_3(L4_3, L5_3)
    end
    L4_3 = A1_3
    L3_3 = A1_3.findWidget
    L5_3 = "id"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A2_3.id
    L3_3.caption = L4_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "item_widget"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L11_1.fill_item_slot
    L6_3 = L4_3
    L7_3 = {}
    L8_3 = A2_3.id
    L7_3.id = L8_3
    L5_3(L6_3, L7_3)
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "add"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_add_mouse_clicked
      L2_4 = A1_3
      L3_4 = A2_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "off"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_off_mouse_clicked
      L2_4 = A1_3
      L3_4 = A2_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "char_max"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_char_max_mouse_clicked
      L2_4 = A1_3
      L3_4 = A2_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    L5_3 = A0_3.window
    L5_3 = L5_3.is_max
    if L5_3 then
      L5_3 = pairs
      L6_3 = A0_3.window
      L6_3 = L6_3.equip_list
      if not L6_3 then
        L6_3 = {}
      end
      L5_3, L6_3, L7_3 = L5_3(L6_3)
      for L8_3, L9_3 in L5_3, L6_3, L7_3 do
        L10_3 = L9_3.slot
        L11_3 = A2_3.slot
        if L10_3 == L11_3 then
          L11_3 = A0_3
          L10_3 = A0_3.load_max_value
          L12_3 = A1_3
          L13_3 = L9_3
          L14_3 = A2_3
          L10_3(L11_3, L12_3, L13_3, L14_3)
        end
      end
    else
      L5_3 = A0_3.window
      L5_3 = L5_3.is_old_unit
      if L5_3 then
        L5_3 = pairs
        L6_3 = A0_3.window
        L6_3 = L6_3.titan
        L6_3 = L6_3.equip
        if not L6_3 then
          L6_3 = {}
        end
        L5_3, L6_3, L7_3 = L5_3(L6_3)
        for L8_3, L9_3 in L5_3, L6_3, L7_3 do
          L10_3 = L9_3.slot
          L11_3 = A2_3.slot
          if L10_3 == L11_3 then
            L11_3 = A0_3
            L10_3 = A0_3.aply_save_value
            L12_3 = A1_3
            L13_3 = A2_3
            L10_3(L11_3, L12_3, L13_3)
            break
          end
        end
      end
    end
    L6_3 = A1_3
    L5_3 = A1_3.updateChilds
    L5_3(L6_3)
  end
  
  L6_2.fill_equip = L7_2
  
  function L7_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = A2_3.level
    if 0 < L3_3 then
      L3_3 = A2_3.star
      if 0 < L3_3 then
        L4_3 = A0_3
        L3_3 = A0_3.on_add_mouse_clicked
        L5_3 = A1_3
        L6_3 = A2_3
        L3_3(L4_3, L5_3, L6_3)
      end
    end
  end
  
  L6_2.aply_save_value = L7_2
  
  function L7_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L5_3 = A0_3
    L4_3 = A0_3.on_add_mouse_clicked
    L6_3 = A1_3
    L7_3 = A3_3
    L4_3(L5_3, L6_3, L7_3)
    L5_3 = A0_3
    L4_3 = A0_3.on_char_max_mouse_clicked
    L6_3 = A1_3
    L7_3 = A2_3
    L4_3(L5_3, L6_3, L7_3)
  end
  
  L6_2.load_max_value = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L3_3 = A1_3
    L2_3 = A1_3.destroyAllChilds
    L2_3(L3_3)
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/titans/editor/equip_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L6_2.all_start_param = L7_2
  
  function L7_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = {}
    L4_3 = A2_3.id
    L3_3.id = L4_3
    L4_3 = A2_3.level
    L3_3.level = L4_3
    L4_3 = A2_3.max_level
    L3_3.max_level = L4_3
    L4_3 = A2_3.star
    L3_3.star = L4_3
    L4_3 = A2_3.max_stars
    L3_3.max_stars = L4_3
    L4_3 = A2_3.slot
    L3_3.slot = L4_3
    L4_3 = A0_3.window
    L4_3 = L4_3.equip
    L5_3 = A2_3.name
    L4_3[L5_3] = L3_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "add"
    L4_3 = L4_3(L5_3, L6_3)
    L4_3.visible = false
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "off"
    L4_3 = L4_3(L5_3, L6_3)
    L4_3.visible = true
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "char_max"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = A2_3.star
    L6_3 = A2_3.ideal_stars
    L5_3 = L5_3 < L6_3
    L4_3.stateSelected = L5_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "item_widget"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L11_1.fill_item_slot
    L6_3 = L4_3
    L7_3 = L3_3
    L5_3(L6_3, L7_3)
    L5_3 = A0_3.window
    L6_3 = L5_3
    L5_3 = L5_3.update_power
    L5_3(L6_3)
  end
  
  L6_2.on_add_mouse_clicked = L7_2
  
  function L7_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = A0_3.window
    L3_3 = L3_3.equip
    L4_3 = A2_3.name
    L3_3[L4_3] = nil
    L3_3 = A0_3.window
    L3_3 = L3_3.is_old_unit
    if L3_3 then
      L3_3 = A0_3.window
      L3_3 = L3_3.titan
      L3_3 = L3_3.equip
      L4_3 = A2_3.slot
      L3_3[L4_3] = nil
    end
    L4_3 = A1_3
    L3_3 = A1_3.findWidget
    L5_3 = "add"
    L3_3 = L3_3(L4_3, L5_3)
    L3_3.visible = true
    L4_3 = A1_3
    L3_3 = A1_3.findWidget
    L5_3 = "off"
    L3_3 = L3_3(L4_3, L5_3)
    L3_3.visible = false
    L4_3 = A0_3
    L3_3 = A0_3.all_start_param
    L5_3 = A1_3
    L3_3(L4_3, L5_3)
    L4_3 = A0_3
    L3_3 = A0_3.fill_equip
    L5_3 = A1_3
    L6_3 = A2_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.update_power
    L3_3(L4_3)
  end
  
  L6_2.on_off_mouse_clicked = L7_2
  
  function L7_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L4_3 = A1_3
    L3_3 = A1_3.findWidget
    L5_3 = "char_max"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L3_3.stateSelected
    if L4_3 then
      L4_3 = {}
      L5_3 = A2_3.id
      L4_3.id = L5_3
      L5_3 = A2_3.ideal_level
      L4_3.level = L5_3
      L5_3 = A2_3.max_level
      L4_3.max_level = L5_3
      L5_3 = A2_3.ideal_stars
      L4_3.star = L5_3
      L5_3 = A2_3.max_stars
      L4_3.max_stars = L5_3
      L5_3 = A2_3.slot
      L4_3.slot = L5_3
      L5_3 = A0_3.window
      L5_3 = L5_3.equip
      L6_3 = A2_3.name
      L5_3[L6_3] = L4_3
      L5_3 = L3_3.caption
      L7_3 = L3_3
      L6_3 = L3_3.changeWidgetSkin
      L8_3 = "nx_common_gold_button"
      L6_3(L7_3, L8_3)
      L3_3.caption = L5_3
      L7_3 = A1_3
      L6_3 = A1_3.findWidget
      L8_3 = "item_widget"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L11_1.fill_item_slot
      L8_3 = L6_3
      L9_3 = L4_3
      L7_3(L8_3, L9_3)
      L7_3 = A0_3.window
      L8_3 = L7_3
      L7_3 = L7_3.update_power
      L7_3(L8_3)
    end
  end
  
  L6_2.on_char_max_mouse_clicked = L7_2
  L5_2.delegate = L6_2
end

L12_1.fill_equips = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit_info
  L2_2 = {}
  L1_2.equip = L2_2
  L1_2 = A0_2.unit_info
  L1_2 = L1_2.skills
  if not L1_2 then
    L1_2 = A0_2.unit_info
    L2_2 = {}
    L1_2.skills = L2_2
  end
  L1_2 = A0_2.unit_info
  L1_2 = L1_2.level
  L2_2 = A0_2.unit_info
  L2_2 = L2_2.rank
  L3_2 = A0_2.unit_info
  L3_2.selected_at = 0
  L3_2 = next
  L4_2 = A0_2.unit_info
  L4_2 = L4_2.skills
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = pairs
    L4_2 = A0_2.skill_list
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A0_2.skill_level
      L9_2 = L7_2.name
      L8_2 = L8_2[L9_2]
      if L8_2 then
        L8_2 = L7_2.group_def
        L8_2 = L8_2.init_level
        if L1_2 >= L8_2 then
          L8_2 = L7_2.group_def
          L8_2 = L8_2.unlock
          if L2_2 >= L8_2 then
            L8_2 = A0_2.unit_info
            L8_2 = L8_2.skills
            L9_2 = A0_2.skill_level
            L10_2 = L7_2.name
            L9_2 = L9_2[L10_2]
            L8_2[L6_2] = L9_2
        end
      end
      else
        L8_2 = A0_2.unit_info
        L8_2 = L8_2.skills
        L8_2[L6_2] = 0
      end
    end
  end
  L3_2 = pairs
  L4_2 = A0_2.equip
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.unit_info
    L8_2 = L8_2.equip
    L9_2 = L7_2.slot
    L10_2 = {}
    L11_2 = L7_2.id
    L10_2.id = L11_2
    L11_2 = L7_2.level
    L10_2.level = L11_2
    L11_2 = L7_2.star
    L10_2.star = L11_2
    L11_2 = L7_2.slot
    L10_2.slot = L11_2
    L8_2[L9_2] = L10_2
  end
  L3_2 = A0_2.skill_list
  L3_2 = #L3_2
  L4_2 = A0_2.unit_info
  L4_2 = L4_2.skills
  L5_2 = L3_2 + 1
  L4_2[L5_2] = 1
end

L12_1.setup_hero_info = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_hero_info
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "label_power"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L7_1
  L3_2 = A0_2.unit_info
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L2_2.gs
  L3_2 = L3_2(L4_2)
  L4_2 = L10_1.get_ideal
  L5_2 = A0_2.unit_info
  L5_2 = L5_2.id
  L6_2 = A0_2.unit_info
  L6_2 = L6_2.level
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L5_2.gs
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.unit_info
  L7_2.gs = L3_2
  L7_2 = A0_2.unit_info
  L7_2.max_gs = L6_2
  L1_2.caption = L3_2
  L7_2 = L9_1.setup_power_percent
  L8_2 = {}
  L8_2.gs = L3_2
  L8_2.max_gs = L6_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "power_percent"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.label = L9_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "power_progress"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.progress_w = L9_2
  L7_2(L8_2)
end

L12_1.update_power = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = "ok_bnt"
  L1_2[1] = L2_2
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.stateSelected = true
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "error"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
end

L12_1.unlock_bnt = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = "ok_bnt"
  L1_2[1] = L2_2
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.stateSelected = false
  end
end

L12_1.lock_bnt = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "equip_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = A1_2
end

L12_1.check_equip_widget = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = L2_1.titans_levels
  L2_2 = L2_2.by_level_sorted
  L2_2 = #L2_2
  L3_2 = L2_1.titans_levels
  L3_2 = L3_2.by_level_sorted
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.level
  L1_2.level = L3_2
  L3_2 = L3_1.max_titan_stars
  L1_2.stars = L3_2
  L3_2 = L3_1.max_titan_rank
  L1_2.rank = L3_2
  L3_2 = L2_1.team_levels
  L3_2 = L3_2.by_level_sorted
  L3_2 = #L3_2
  L4_2 = L2_1.team_levels
  L4_2 = L4_2.by_level_sorted
  L4_2 = L4_2[L3_2]
  L4_2 = L4_2.level
  L1_2.team_level = L4_2
  A0_2.limits = L1_2
end

L12_1.fill_base_limits = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = tonumber
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "stars_edit"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.caption
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = L10_1.get_max_level
  L4_2 = L2_2
  L5_2 = A0_2.limits
  L5_2 = L5_2.team_level
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.level = L3_2
  L3_2 = L1_2.level
  L4_2 = L10_1.get_max_rank
  L5_2 = A0_2.titan
  L5_2 = L5_2.id
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.rank = L4_2
  L4_2 = L2_1.titans_levels
  L4_2 = L4_2.by_level
  L4_2 = L4_2[L3_2]
  L5_2 = L4_2.skill_max_lv
  L1_2.skill = L5_2
  A0_2.sp_limits = L1_2
end

L12_1.fill_sp_limits = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skills"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 1
  L4_2 = L1_2
  L3_2 = L1_2.getChildCount
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = L1_2
    L6_2 = L1_2.getChildAt
    L8_2 = L5_2 - 1
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L1_2
    L7_2 = L1_2.getIndexByWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.skill_list
    L9_2 = L7_2 + 1
    L8_2 = L8_2[L9_2]
    if L8_2 then
      L9_2 = L8_2.def
      L9_2 = L9_2.manual
      if L9_2 then
        L9_2 = 1
        if L9_2 then
          goto lbl_29
        end
      end
      L9_2 = 0
      ::lbl_29::
      L11_2 = L6_2
      L10_2 = L6_2.findWidget
      L12_2 = "level_edit"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = A0_2.skill_level
      L12_2 = L8_2.name
      L13_2 = tonumber
      L14_2 = L10_2.caption
      L13_2 = L13_2(L14_2)
      if not L13_2 then
        L13_2 = L9_2
      end
      L11_2[L12_2] = L13_2
    end
  end
end

L12_1.read_skills = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = A0_2.limits
  L3_2 = pairs
  L4_2 = L14_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = tonumber
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = L7_2
    L12_2 = "_edit"
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2.caption
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      L8_2 = 1
    end
    L1_2[L7_2] = L8_2
  end
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L14_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L1_2[L8_2]
    L10_2 = L2_2[L8_2]
    if L9_2 > L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = {}
      L11_2.name = L8_2
      L12_2 = L2_2[L8_2]
      L11_2.max = L12_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = L1_2.level
  L5_2 = A0_2.sp_limits
  L5_2 = L5_2.level
  if L4_2 > L5_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L3_2
    L6_2 = {}
    L6_2.name = "level_for_stars"
    L7_2 = A0_2.sp_limits
    L7_2 = L7_2.level
    L6_2.max = L7_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = L1_2.rank
  L5_2 = A0_2.sp_limits
  L5_2 = L5_2.rank
  if L4_2 > L5_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L3_2
    L6_2 = {}
    L6_2.name = "rank_for_level"
    L7_2 = A0_2.sp_limits
    L7_2 = L7_2.rank
    L6_2.max = L7_2
    L4_2(L5_2, L6_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.read_skills
  L4_2(L5_2)
  L4_2 = ipairs
  L5_2 = A0_2.skill_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.skill_level
    L10_2 = L8_2.name
    L9_2 = L9_2[L10_2]
    if not L9_2 then
      L9_2 = A0_2.skill_level
      L10_2 = L8_2.name
      L9_2[L10_2] = 0
    end
  end
  L4_2 = A0_2.skill_level
  L5_2 = A0_2.base_skill
  L5_2 = L5_2.name
  L6_2 = A0_2.sp_limits
  L6_2 = L6_2.skill
  L4_2[L5_2] = L6_2
  L4_2 = pairs
  L5_2 = A0_2.skill_level
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.sp_limits
    L9_2 = L9_2.skill
    if L8_2 > L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = {}
      L11_2.name = "skill"
      L12_2 = A0_2.sp_limits
      L12_2 = L12_2.skill
      L11_2.max = L12_2
      L9_2(L10_2, L11_2)
      break
    end
  end
  L4_2 = L3_2[1]
  if not L4_2 then
    L4_2 = A0_2.titan
    L5_2 = A0_2.unit_info
    L6_2 = L4_2.def
    L5_2.def = L6_2
    L5_2 = A0_2.unit_info
    L6_2 = L4_2.id
    L5_2.id = L6_2
    L5_2 = A0_2.unit_info
    L6_2 = L4_2.idx
    L5_2.idx = L6_2
    L5_2 = A0_2.unit_info
    L6_2 = A0_2.skill_level
    L5_2.skill_level = L6_2
    L5_2 = pairs
    L6_2 = L14_1
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A0_2.unit_info
      L11_2 = L1_2[L9_2]
      L10_2[L9_2] = L11_2
    end
  end
  return L3_2
end

L12_1.check_base_param = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.equip
  if L1_2 then
    L1_2 = next
    L2_2 = A0_2.equip
    L1_2 = L1_2(L2_2)
    if L1_2 then
      A0_2.need_equip_clear = true
    end
  end
  L1_2 = {}
  A0_2.equip = L1_2
  L1_2 = {}
  A0_2.unit_info = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.check_base_param
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2[1]
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.unlock_bnt
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.check_equip_widget
    L4_2 = true
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.fill_equips
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_power
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.show_error
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.lock_bnt
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.check_equip_widget
    L4_2 = false
    L2_2(L3_2, L4_2)
  end
  A0_2.need_equip_clear = nil
end

L12_1.on_apply_bnt_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.unit_info = L1_2
  A0_2.is_max = true
  L1_2 = tonumber
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "stars_edit"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.caption
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = 1
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_sp_limits
  L2_2(L3_2)
  L2_2 = A0_2.sp_limits
  L2_2 = L2_2.level
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "level_edit"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_sp_limits
  L3_2(L4_2)
  L3_2 = A0_2.sp_limits
  L3_2 = L3_2.rank
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rank_edit"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_sp_limits
  L4_2(L5_2)
  L4_2 = pairs
  L5_2 = A0_2.titan
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.unit_info
    L9_2[L7_2] = L8_2
  end
  L4_2 = A0_2.unit_info
  L4_2.level = L2_2
  L4_2 = A0_2.unit_info
  L4_2.stars = L1_2
  L4_2 = A0_2.unit_info
  L4_2.rank = L3_2
  L4_2 = pairs
  L5_2 = L14_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.check_bnt_limit
    L11_2 = L8_2
    L12_2 = A0_2.unit_info
    L12_2 = L12_2[L8_2]
    L9_2(L10_2, L11_2, L12_2)
  end
  L4_2 = A0_2.unit_info
  L5_2 = {}
  L4_2.skills = L5_2
  L4_2 = A0_2.titan
  L5_2 = {}
  L4_2.skill_level = L5_2
  L4_2 = A0_2.sp_limits
  L4_2 = L4_2.skill
  L5_2 = ipairs
  L6_2 = A0_2.skill_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.group_def
    L10_2 = L10_2.init_level
    if L2_2 >= L10_2 then
      L10_2 = L9_2.group_def
      L10_2 = L10_2.unlock
      if L3_2 >= L10_2 then
        L10_2 = A0_2.unit_info
        L10_2 = L10_2.skills
        L10_2[L8_2] = L4_2
        L10_2 = A0_2.titan
        L10_2 = L10_2.skill_level
        L11_2 = L9_2.name
        L10_2[L11_2] = L4_2
    end
    else
      L10_2 = A0_2.unit_info
      L10_2 = L10_2.skills
      L10_2[L8_2] = 0
      L10_2 = A0_2.titan
      L10_2 = L10_2.skill_level
      L11_2 = L9_2.name
      L10_2[L11_2] = 0
    end
  end
  L5_2 = A0_2.skill_list
  L5_2 = #L5_2
  L6_2 = A0_2.unit_info
  L6_2 = L6_2.skills
  L7_2 = L5_2 + 1
  L6_2[L7_2] = L4_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "skills"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.updateData
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.on_apply_bnt_MouseButtonClick
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_power
  L6_2(L7_2)
  A0_2.is_max = nil
end

L12_1.on_all_max_bnt_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "error"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ""
  L4_2 = pairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_2
    L10_2 = L8_2.name
    L10_2 = L13_1[L10_2]
    L11_2 = ". "
    L3_2 = L9_2 .. L10_2 .. L11_2
    L9_2 = L8_2.max
    if L9_2 then
      L10_2 = L3_2
      L11_2 = "\208\157\208\181 \208\188\208\190\208\182\208\181\209\130 \208\191\209\128\208\181\208\178\209\139\209\136\208\176\209\130\209\140 "
      L12_2 = L9_2
      L13_2 = ". "
      L3_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
    end
    L10_2 = L3_2
    L11_2 = "\n"
    L3_2 = L10_2 .. L11_2
  end
  L2_2.visible = true
  L2_2.caption = L3_2
end

L12_1.show_error = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ok_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.stateSelected
  if L2_2 then
    A0_2.add_hero = true
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  else
  end
end

L12_1.on_ok_bnt_MouseButtonClick = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ok_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.stateSelected
  if L2_2 then
    A0_2.unit_info = nil
    A0_2.delete_unit = true
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  else
  end
end

L12_1.on_delete_bnt_MouseButtonClick = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.add_hero
  if not L1_2 then
    A0_2.unit_info = nil
  end
end

L12_1.on_close = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.limits
  L3_2 = L3_2[A1_2]
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = A1_2
  L7_2 = "_up"
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = A1_2
  L8_2 = "_down"
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2 < L3_2
  L4_2.stateSelected = L6_2
  L6_2 = 1 < A2_2
  L5_2.stateSelected = L6_2
  L6_2 = A0_2.sp_limits
  L6_2 = L6_2[A1_2]
  if L6_2 then
    L6_2 = A0_2.sp_limits
    L6_2 = L6_2[A1_2]
    if A2_2 >= L6_2 then
      L4_2.stateSelected = false
    end
  end
end

L12_1.check_bnt_limit = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "level_edit"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = tonumber
    L4_2 = L2_2.caption
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 + 1
    L2_2.caption = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.check_bnt_limit
    L6_2 = "level"
    L7_2 = L3_2 + 1
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_sp_limits
    L4_2(L5_2)
    L4_2 = tonumber
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "rank_edit"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2.caption
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = 0
    end
    L6_2 = A0_2
    L5_2 = A0_2.check_bnt_limit
    L7_2 = "rank"
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L12_1.on_level_up_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "level_edit"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = tonumber
    L4_2 = L2_2.caption
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 - 1
    L2_2.caption = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.check_bnt_limit
    L6_2 = "level"
    L7_2 = L3_2 - 1
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_sp_limits
    L4_2(L5_2)
    L4_2 = tonumber
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "rank_edit"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2.caption
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = 0
    end
    L6_2 = A0_2
    L5_2 = A0_2.check_bnt_limit
    L7_2 = "rank"
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L12_1.on_level_down_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "stars_edit"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = tonumber
    L4_2 = L2_2.caption
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 + 1
    L2_2.caption = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.check_bnt_limit
    L6_2 = "stars"
    L7_2 = L3_2 + 1
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_sp_limits
    L4_2(L5_2)
    L4_2 = tonumber
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "level_edit"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2.caption
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = 0
    end
    L6_2 = A0_2
    L5_2 = A0_2.check_bnt_limit
    L7_2 = "level"
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L12_1.on_stars_up_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "stars_edit"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = tonumber
    L4_2 = L2_2.caption
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 - 1
    L2_2.caption = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.check_bnt_limit
    L6_2 = "stars"
    L7_2 = L3_2 - 1
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_sp_limits
    L4_2(L5_2)
    L4_2 = tonumber
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "level_edit"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2.caption
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = 0
    end
    L6_2 = A0_2
    L5_2 = A0_2.check_bnt_limit
    L7_2 = "level"
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L12_1.on_stars_down_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "rank_edit"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = tonumber
    L4_2 = L2_2.caption
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 + 1
    L2_2.caption = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.check_bnt_limit
    L6_2 = "rank"
    L7_2 = L3_2 + 1
    L4_2(L5_2, L6_2, L7_2)
  end
end

L12_1.on_rank_up_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "rank_edit"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = tonumber
    L4_2 = L2_2.caption
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 - 1
    L2_2.caption = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.check_bnt_limit
    L6_2 = "rank"
    L7_2 = L3_2 - 1
    L4_2(L5_2, L6_2, L7_2)
  end
end

L12_1.on_rank_down_MouseButtonClick = L15_1
return L12_1
