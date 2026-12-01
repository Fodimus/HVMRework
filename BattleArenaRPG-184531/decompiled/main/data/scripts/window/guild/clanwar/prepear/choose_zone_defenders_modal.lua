local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.busy_indicator"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.player_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.units_controller"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.battle.battle"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L12_1 = L12_1()

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  A0_2.window = A1_2
  A0_2.division_id = A2_2
  L5_2 = assert
  L6_2 = A3_2
  L7_2 = "need members"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.members = L5_2
  A0_2.container = A4_2
  A0_2.cell_layout = "ui/guild/clanwar/division_defender_list_item.layout"
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.members
  L1_2 = #L1_2
  return L1_2
end

L12_1.getItemsCount = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.members
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L12_1.getItemData = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.cell_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "box"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonPressed
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_check_box_pressed
    L3_3 = A0_3
    L4_3 = A1_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L4_2(L5_2, L6_2)
  return L3_2
end

L12_1.createWidget = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A3_2.update
  if L4_2 then
    L4_2 = L8_1.fill_player_cell
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "user_icon"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    L4_2 = L7_1.set_shrinked_name
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "user_name"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A2_2.name
    L4_2(L5_2, L6_2)
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "box"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.findSkinWidget
    L6_2 = "selector"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A2_2.zone_defender
    L5_2 = not L5_2
    L5_2 = not L5_2
    L4_2.visible = L5_2
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "defend"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "element_bg"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A2_2.is_choosen
    if L7_2 then
      L7_2 = "#7bafc7"
      if L7_2 then
        goto lbl_40
      end
    end
    L7_2 = "#307192"
    ::lbl_40::
    L9_2 = L6_2
    L8_2 = L6_2.setProperty
    L10_2 = "Colour"
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = A2_2.ready
    if L8_2 then
      L8_2 = A2_2.correct
    end
    if L8_2 then
      L9_2 = A2_2.is_defender
      if L9_2 then
        L9_2 = A2_2.zone_defender
        if not L9_2 then
          L8_2 = false
          L5_2.visible = true
        end
      end
    end
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "box"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = L8_2
  end
end

L12_1.updateWidget = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.select_item
  L5_2 = A1_2.uid
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.updateData
  L3_2(L4_2)
end

L12_1.onItemClick = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.getIndexByWidget
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.getItemData
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findSkinWidget
  L7_2 = "selector"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.visible
  if not L6_2 then
    L7_2 = A0_2.window
    L8_2 = L7_2
    L7_2 = L7_2.on_add_bnt_click
    L9_2 = A1_2
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  else
    L7_2 = A0_2.window
    L8_2 = L7_2
    L7_2 = L7_2.on_delete_bnt_click
    L9_2 = A1_2
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L12_1.on_check_box_pressed = L13_1
L13_1 = L0_1.class
L13_1 = L13_1()

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  A0_2.window = A1_2
  L4_2 = assert
  L5_2 = A2_2
  L6_2 = "need teams"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.teams = L4_2
  A0_2.container = A3_2
  A0_2.cell_layout = "ui/guild/clanwar/prepear_set_defender_slot.layout"
  A0_2.hero_layout = "ui/hero_cell/nano.layout"
  A0_2.pet_layout = "ui/pets/nano.layout"
  A0_2.titan_layout = "ui/titans/unit_35.layout"
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.teams
  L1_2 = #L1_2
  return L1_2
end

L13_1.getItemsCount = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.teams
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L13_1.getItemData = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.cell_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  return L3_2
end

L13_1.createWidget = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A3_2.update
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "units_container"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.destroyAllChilds
    L5_2(L6_2)
    L5_2 = L11_1.sort_hero_list
    L6_2 = A2_2.team
    L5_2(L6_2)
    L5_2 = L9_1.setup_units_panel
    L6_2 = {}
    L6_2.container = L4_2
    L7_2 = A2_2.team
    L6_2.units = L7_2
    L7_2 = A0_2.hero_layout
    L6_2.hero_layout = L7_2
    L7_2 = A0_2.pet_layout
    L6_2.pet_layout = L7_2
    L7_2 = A0_2.titan_layout
    L6_2.titan_layout = L7_2
    L7_2 = {}
    L7_2.mirror = true
    L6_2.flags = L7_2
    
    function L7_2(...)
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.setup_hero
      L2_3 = ...
      L0_3(L1_3, L2_3)
    end
    
    L6_2.setup_item = L7_2
    L6_2.multy = 5
    L5_2(L6_2)
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "caption"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["clanwar.heroes_slot"]
    L9_2 = A2_2.idx
    L7_2.idx = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
    L5_2 = L2_1.instance
    L6_2 = L5_2.clanwar
    L7_2 = L6_2
    L6_2 = L6_2.is_legend_command
    L8_2 = A2_2.t_id
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "active_frame"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = true
    else
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "active_frame"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = false
    end
    L6_2 = L5_2.clanwar
    L7_2 = L6_2
    L6_2 = L6_2.is_titans_command
    L8_2 = A2_2.t_id
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "titans_frame"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = true
    else
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "titans_frame"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = false
    end
  end
end

L13_1.updateWidget = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L9_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L10_1.get_unit_name
    L3_3 = A1_3.id
    L2_3 = L2_3(L3_3)
    L3_3 = A0_2.window
    L4_3 = L3_3
    L3_3 = L3_3.show_popup
    L5_3 = A0_3
    L6_3 = L2_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L13_1.setup_hero = L14_1
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "clanwar_choose_zone_defenders_modal"

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L14_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/guild/clanwar/choose_zone_defenders_modal.layout"
  A0_2._division_id = A1_2
  A0_2._zone_id = A2_2
  L3_2 = {}
  A0_2.zone_defenders = L3_2
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.clanwar_map_divisions
  L2_2 = A0_2._division_id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.get_zone
  L4_2 = A0_2._zone_id
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._zone = L2_2
  L2_2 = A0_2._zone
  L2_2 = L2_2.def
  L2_2 = L2_2.is_titan
  A0_2._is_titan = L2_2
  L2_2 = L6_1
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "busy"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.busy = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_division_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_btn
  L2_2(L3_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.division_delegate
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "division_list"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L12_1
    L3_2 = A0_2
    L4_2 = A0_2._division_id
    L5_2 = A0_2.division
    L6_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L1_2.delegate = L2_2
    A0_2.division_delegate = L2_2
  else
    L1_2 = A0_2.division_delegate
    L2_2 = A0_2.division
    L1_2.members = L2_2
    L1_2 = A0_2.division_delegate
    L1_2 = L1_2.container
    L2_2 = L1_2
    L1_2 = L1_2.updateData
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_caption
  L1_2(L2_2)
end

L14_1.setup_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._zone
  L1_2 = L1_2.def
  L1_2 = L1_2.defense
  L2_2 = 0
  L3_2 = pairs
  L4_2 = A0_2.zone_defenders
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L2_2 = L2_2 + 1
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "wnd_caption"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["clanwar.wnd.choose_defenders"]
  L5_2 = " ("
  L6_2 = L2_2
  L7_2 = "/"
  L8_2 = L1_2
  L9_2 = ")"
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L3_2.caption = L4_2
end

L14_1.update_caption = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L14_1.update = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L5_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_popup = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = 3
  L2_2 = A0_2.zone_defender
  if L2_2 then
    L1_2 = 2
  else
    L2_2 = A0_2.is_defender
    if L2_2 then
      L1_2 = 1
    else
      L2_2 = A0_2.ready
      if L2_2 then
        L2_2 = A0_2.correct
        if L2_2 then
          goto lbl_19
        end
      end
      L1_2 = 0
    end
  end
  ::lbl_19::
  A0_2.priority = L1_2
end

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = nil
  L2_2 = ipairs
  L3_2 = A0_2.division
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.is_choosen
    if L7_2 then
      L1_2 = L6_2.uid
    end
  end
  L2_2 = L2_1.instance
  L3_2 = L2_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.clanwar_divisions
  L5_2 = L3_2
  L4_2 = L3_2.get_division_members
  L6_2 = A0_2._division_id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L2_2.clanwar
  L7_2 = L6_2
  L6_2 = L6_2.action_update
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.current_season
  if L7_2 then
    L7_2 = L6_2.current_season
    L7_2 = L7_2.id
    if L7_2 then
      goto lbl_34
    end
  end
  L7_2 = 0
  ::lbl_34::
  A0_2.season_id = L7_2
  L8_2 = A0_2._zone
  L9_2 = L8_2
  L8_2 = L8_2.get_defenders
  L11_2 = L2_2
  L10_2 = L2_2.server_time
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L10_2(L11_2)
  L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  A0_2.zone_defenders = L9_2
  L10_2 = ipairs
  L11_2 = L4_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L2_2.clanwar
    L16_2 = L15_2
    L15_2 = L15_2.get_player_info
    L17_2 = L14_2
    L15_2 = L15_2(L16_2, L17_2)
    if L15_2 then
      L16_2 = {}
      L16_2.uid = L14_2
      L17_2 = L15_2.level
      L16_2.level = L17_2
      L17_2 = L15_2.vip_level
      L16_2.vip_level = L17_2
      L17_2 = L15_2.name
      L16_2.name = L17_2
      L17_2 = L15_2.avatar
      if not L17_2 then
        L17_2 = L15_2.icon
      end
      L16_2.avatar = L17_2
      L17_2 = L15_2.role
      L16_2.role = L17_2
      L18_2 = L3_2
      L17_2 = L3_2.squad_is_ready
      L19_2 = L14_2
      L20_2 = L7_2
      L17_2 = L17_2(L18_2, L19_2, L20_2)
      L16_2.ready = L17_2
      L17_2 = L2_2.clanwar
      L18_2 = L17_2
      L17_2 = L17_2.is_defender
      L19_2 = L14_2
      L20_2 = nil
      L21_2 = A0_2._is_titan
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
      L16_2.is_defender = L17_2
      L17_2 = L9_2[L14_2]
      L16_2.zone_defender = L17_2
      L17_2 = L16_2.ready
      if L17_2 then
        L18_2 = L3_2
        L17_2 = L3_2.squad_is_correct
        L19_2 = L14_2
        L20_2 = A0_2._is_titan
        L17_2 = L17_2(L18_2, L19_2, L20_2)
        if L17_2 then
          goto lbl_90
        end
      end
      L17_2 = false
      ::lbl_90::
      L16_2.correct = L17_2
      L17_2 = L15_1
      L18_2 = L16_2
      L17_2(L18_2)
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L5_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    end
  end
  L10_2 = table
  L10_2 = L10_2.sort
  L11_2 = L5_2
  
  function L12_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    if L2_3 == L3_3 then
      L2_3 = A0_3.level
      L3_3 = A1_3.level
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L10_2(L11_2, L12_2)
  A0_2.division = L5_2
  if L1_2 then
    L11_2 = A0_2
    L10_2 = A0_2.select_item
    L12_2 = L1_2
    L10_2(L11_2, L12_2)
  else
    L10_2 = A0_2.division
    L10_2 = L10_2[1]
    if not L10_2 then
      L10_2 = {}
    end
    L12_2 = A0_2
    L11_2 = A0_2.select_item
    L13_2 = L10_2.uid
    L11_2(L12_2, L13_2)
  end
end

L14_1.fill_division_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "setup"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.can_edit
  L4_2 = nil
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.defenders_is_changed
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_16
    end
  end
  L1_2.stateSelected = false
  do return end
  ::lbl_16::
  L2_2 = A0_2._zone
  L2_2 = L2_2.def
  L2_2 = L2_2.defense
  L3_2 = 0
  L4_2 = pairs
  L5_2 = A0_2.zone_defenders
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L3_2 = L3_2 + 1
  end
  L4_2 = L2_2 >= L3_2
  L1_2.stateSelected = L4_2
end

L14_1.update_btn = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.can_edit
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_btn
    L2_2(L3_2)
    return
  end
  L2_2 = L2_1.instance
  L3_2 = {}
  L4_2 = 0
  L5_2 = true
  L6_2 = A0_2._zone
  L6_2 = L6_2.def
  L6_2 = L6_2.defense
  L7_2 = pairs
  L8_2 = A0_2.zone_defenders
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L4_2 = L4_2 + 1
    L12_2 = L0_1.find
    L13_2 = A0_2.division
    
    function L14_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.uid
      L2_3 = L10_2
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L12_2, L13_2 = L12_2(L13_2, L14_2)
    if L13_2 then
      L14_2 = L13_2.ready
      if L14_2 then
        L14_2 = L13_2.zone_defender
        if L14_2 then
          goto lbl_34
        end
      end
    end
    L5_2 = false
    ::lbl_34::
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L3_2
    L16_2 = L10_2
    L14_2(L15_2, L16_2)
  end
  if L6_2 < L4_2 or not L5_2 then
    L8_2 = A0_2
    L7_2 = A0_2.update_btn
    L7_2(L8_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.defenders_is_changed
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    return
  end
  L7_2 = L2_2.clanwar
  L8_2 = L7_2
  L7_2 = L7_2.my_role
  L7_2 = L7_2(L8_2)
  L8_2 = L4_1.clanwar_set_defender
  L9_2 = {}
  L10_2 = A0_2._division_id
  L9_2.division = L10_2
  L10_2 = A0_2._zone_id
  L9_2.zone_id = L10_2
  L9_2.users = L3_2
  L9_2.guild_role = L7_2
  L8_2 = L8_2(L9_2)
  L10_2 = L2_2
  L9_2 = L2_2.execute
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L10_2 = L2_2
    L9_2 = L2_2.force_commit
    L11_2 = false
    L9_2(L10_2, L11_2)
    L10_2 = A0_2
    L9_2 = A0_2.fill_division_data
    L9_2(L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.setup_window
    L9_2(L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.update_btn
    L9_2(L10_2)
  end
end

L14_1.on_setup_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.instance
  L2_2 = A0_2._zone
  L3_2 = L2_2
  L2_2 = L2_2.get_defenders
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = false
  L5_2 = pairs
  L6_2 = A0_2.zone_defenders
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L3_2[L8_2]
    if not L10_2 then
      L4_2 = true
    end
  end
  L5_2 = pairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.zone_defenders
    L10_2 = L10_2[L8_2]
    if not L10_2 then
      L4_2 = true
    end
  end
  return L4_2
end

L14_1.defenders_is_changed = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.user_can_be_added
  L5_2 = A2_2
  L6_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    if L4_2 then
      L5_2 = L0_1.format
      L6_2 = {}
      L7_2 = TRSTR
      L8_2 = "clanwar.wnd.defender."
      L9_2 = L4_2
      L8_2 = L8_2 .. L9_2
      L7_2 = L7_2[L8_2]
      L8_2 = A0_2._zone
      L8_2 = L8_2.def
      L8_2 = L8_2.defense
      L6_2.count = L8_2
      L6_2[1] = L7_2
      L5_2 = L5_2(L6_2)
      L7_2 = A0_2
      L6_2 = A0_2.show_popup
      L8_2 = A1_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
    end
    return
  end
  A2_2.is_defender = true
  A2_2.zone_defender = true
  L5_2 = A0_2.zone_defenders
  L6_2 = A2_2.uid
  L5_2[L6_2] = true
  L5_2 = A0_2.division_delegate
  L5_2 = L5_2.container
  L6_2 = L5_2
  L5_2 = L5_2.updateData
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_btn
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_caption
  L5_2(L6_2)
end

L14_1.on_add_bnt_click = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.user_can_be_deleted
  L5_2 = A2_2
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  A2_2.is_defender = false
  A2_2.zone_defender = false
  L4_2 = A0_2.zone_defenders
  L5_2 = A2_2.uid
  L4_2[L5_2] = nil
  L4_2 = A0_2.division_delegate
  L4_2 = L4_2.container
  L5_2 = L4_2
  L4_2 = L4_2.updateData
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_btn
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_caption
  L4_2(L5_2)
end

L14_1.on_delete_bnt_click = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.can_edit
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.is_defender
  if L3_2 then
    L3_2 = false
    L4_2 = "defender_alert"
    return L3_2, L4_2
  end
  L3_2 = A1_2.ready
  if not L3_2 then
    L3_2 = false
    L4_2 = "no_ready_alert"
    return L3_2, L4_2
  end
  L3_2 = A0_2._zone
  L3_2 = L3_2.def
  L3_2 = L3_2.defense
  L4_2 = 0
  L5_2 = pairs
  L6_2 = A0_2.zone_defenders
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L4_2 = L4_2 + 1
  end
  if L3_2 <= L4_2 then
    L5_2 = false
    L6_2 = "max_defend"
    return L5_2, L6_2
  end
  L5_2 = true
  return L5_2
end

L14_1.user_can_be_added = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.can_edit
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.zone_defender
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L14_1.user_can_be_deleted = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.have_access_to_edit
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    if A1_2 then
      L4_2 = A0_2
      L3_2 = A0_2.show_popup
      L5_2 = A1_2
      L6_2 = TRSTR
      L6_2 = L6_2["clanwar.wnd.defender.role_alert"]
      L3_2(L4_2, L5_2, L6_2)
    end
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.action_update
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.state
  L4_2 = not L4_2
  if L4_2 then
    if A1_2 then
      L6_2 = A0_2
      L5_2 = A0_2.show_popup
      L7_2 = A1_2
      L8_2 = TRSTR
      L8_2 = L8_2["clanwar.wnd.defender.phase_alert"]
      L5_2(L6_2, L7_2, L8_2)
    end
    L5_2 = false
    return L5_2
  end
  L5_2 = L2_2.guild
  L5_2 = L5_2.model
  L5_2 = L5_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.clanwar_approved
  L8_2 = L2_2
  L7_2 = L2_2.server_time
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  if L5_2 then
    if A1_2 then
      if L6_2 then
        L8_2 = A0_2
        L7_2 = A0_2.show_popup
        L9_2 = A1_2
        L10_2 = TRSTR
        L10_2 = L10_2["clanwar.alert.wait_approved"]
        L7_2(L8_2, L9_2, L10_2)
      else
        L8_2 = A0_2
        L7_2 = A0_2.show_popup
        L9_2 = A1_2
        L10_2 = TRSTR
        L10_2 = L10_2["clanwar.wnd.approved_alert"]
        L7_2(L8_2, L9_2, L10_2)
      end
    end
    L7_2 = false
    return L7_2
  end
  L7_2 = true
  return L7_2
end

L14_1.can_edit = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2.division
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.uid
    if L7_2 == A1_2 then
      L6_2.is_choosen = true
    else
      L6_2.is_choosen = nil
    end
  end
  A0_2.choosen = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.show_user_team
  L2_2(L3_2)
end

L14_1.select_item = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = L2_1.instance
    L1_3 = L0_3.clanwar
    L2_3 = L0_3.guild
    L2_3 = L2_3.model
    L2_3 = L2_3.clanwar_divisions
    L3_3 = A0_2.choosen
    L5_3 = L2_3
    L4_3 = L2_3.squad_is_ready
    L6_3 = L3_3
    L7_3 = A0_2.season_id
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    if L4_3 then
      L6_3 = L2_3
      L5_3 = L2_3.squad_is_correct
      L7_3 = L3_3
      L8_3 = A0_2._is_titan
      L5_3 = L5_3(L6_3, L7_3, L8_3)
      if L5_3 then
        goto lbl_20
      end
    end
    L5_3 = false
    ::lbl_20::
    L6_3 = A0_2.root
    L7_3 = L6_3
    L6_3 = L6_3.findWidget
    L8_3 = "empty_message"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = TRSTR
    L7_3 = L7_3["clanwar.wnd.defender.no_ready_alert"]
    L6_3.caption = L7_3
    if not L4_3 or not L5_3 then
      L7_3 = A0_2.busy
      L8_3 = L7_3
      L7_3 = L7_3.hide
      L7_3(L8_3)
      L7_3 = A0_2.root
      L8_3 = L7_3
      L7_3 = L7_3.findWidget
      L9_3 = "team_list"
      L7_3 = L7_3(L8_3, L9_3)
      L7_3.visible = false
      if L4_3 and not L5_3 then
        L7_3 = TRSTR
        L7_3 = L7_3["clanwar.wnd.defender.no_correct_alert"]
        L6_3.caption = L7_3
      end
      L6_3.visible = true
      return
    end
    L7_3 = A0_2.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "team_list"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.visible = false
    L7_3 = A0_2.busy
    L8_3 = L7_3
    L7_3 = L7_3.show
    L7_3(L8_3)
    L8_3 = L1_3
    L7_3 = L1_3.get_player_teams
    L9_3 = L3_3
    L10_3 = A0_2._is_titan
    L7_3 = L7_3(L8_3, L9_3, L10_3)
    L8_3 = A0_2.choosen
    if L8_3 == L3_3 then
      L8_3 = A0_2.busy
      L9_3 = L8_3
      L8_3 = L8_3.hide
      L8_3(L9_3)
      L8_3 = A0_2
      L9_3 = L8_3
      L8_3 = L8_3.fill_team_panel
      L10_3 = L3_3
      L11_3 = L7_3
      L8_3(L9_3, L10_3, L11_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L14_1.show_user_team = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.choosen
  if A1_2 ~= L3_2 then
    return
  end
  L3_2 = A2_2[1]
  if not L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "team_list"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "empty_message"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
    return
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "team_list"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "empty_message"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = {}
  L4_2 = 1
  L5_2 = ipairs
  L6_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2[1]
    if L10_2 then
      L10_2 = {}
      L10_2.idx = L4_2
      L10_2.team = L9_2
      L10_2.t_id = L8_2
      L3_2[L4_2] = L10_2
      L4_2 = L4_2 + 1
    end
  end
  L5_2 = A0_2.team_delegate
  if not L5_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "team_list"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L13_1
    L7_2 = A0_2
    L8_2 = L3_2
    L9_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2.delegate = L6_2
    A0_2.team_delegate = L6_2
  else
    L5_2 = A0_2.team_delegate
    L5_2.teams = L3_2
    L5_2 = A0_2.team_delegate
    L5_2 = L5_2.container
    L6_2 = L5_2
    L5_2 = L5_2.updateData
    L5_2(L6_2)
  end
end

L14_1.fill_team_panel = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.clanwar_load_player_info
  if L2_2 then
    L2_2 = A0_2.division_delegate
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_division_data
      L2_2(L3_2)
  end
  else
    L2_2 = A1_2.guild_world_changed
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_division_status
      L2_2(L3_2)
    end
  end
end

L14_1.process_events = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.instance
  L2_2 = ipairs
  L3_2 = A0_2.division
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_2.clanwar
    L8_2 = L7_2
    L7_2 = L7_2.get_player_info
    L9_2 = L6_2.uid
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2.level
    L6_2.level = L8_2
    L8_2 = L7_2.vip_level
    L6_2.vip_level = L8_2
    L8_2 = L7_2.name
    L6_2.name = L8_2
    L8_2 = L7_2.avatar
    if not L8_2 then
      L8_2 = L7_2.icon
    end
    L6_2.avatar = L8_2
    L8_2 = L7_2.role
    L6_2.role = L8_2
  end
  L2_2 = A0_2.division_delegate
  L2_2 = L2_2.container
  L3_2 = L2_2
  L2_2 = L2_2.updateData
  L2_2(L3_2)
end

L14_1.update_division_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.season_id
  if not L1_2 then
    return
  end
  L1_2 = L2_1.instance
  L2_2 = L1_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar_divisions
  L3_2 = A0_2._zone
  L4_2 = L3_2
  L3_2 = L3_2.get_defenders
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L5_2(L6_2)
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L5_2 = false
  L6_2 = ipairs
  L7_2 = A0_2.division
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.ready
    L12_2 = L10_2.is_defender
    L13_2 = L10_2.zone_defender
    L15_2 = L2_2
    L14_2 = L2_2.squad_is_ready
    L16_2 = L10_2.uid
    L17_2 = A0_2.season_id
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L10_2.ready = L14_2
    L14_2 = L10_2.ready
    if L14_2 then
      L15_2 = L2_2
      L14_2 = L2_2.squad_is_correct
      L16_2 = L10_2.uid
      L17_2 = A0_2._is_titan
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      if L14_2 then
        goto lbl_40
      end
    end
    L14_2 = false
    ::lbl_40::
    L10_2.correct = L14_2
    L14_2 = L1_2.clanwar
    L15_2 = L14_2
    L14_2 = L14_2.is_defender
    L16_2 = L10_2.uid
    L17_2 = nil
    L18_2 = A0_2._is_titan
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L10_2.is_defender = L14_2
    L14_2 = L10_2.uid
    L14_2 = L4_2[L14_2]
    L10_2.zone_defender = L14_2
    L14_2 = L10_2.ready
    if L11_2 == L14_2 then
      L14_2 = L10_2.is_defender
      if L12_2 == L14_2 then
        L14_2 = L10_2.zone_defender
        if L13_2 == L14_2 then
          goto lbl_61
        end
      end
    end
    L5_2 = true
    ::lbl_61::
    L14_2 = L10_2.is_defender
    if L14_2 then
      L14_2 = L10_2.is_defender
      if L12_2 ~= L14_2 then
        L14_2 = L10_2.zone_defender
        if L14_2 then
          L14_2 = A0_2.zone_defenders
          L15_2 = L10_2.uid
          L14_2[L15_2] = true
        else
          L14_2 = A0_2.zone_defenders
          L15_2 = L10_2.uid
          L14_2[L15_2] = nil
        end
    end
    else
      L14_2 = L10_2.is_defender
      if not L14_2 then
        L14_2 = L10_2.is_defender
        if L12_2 ~= L14_2 and L13_2 then
          L14_2 = A0_2.zone_defenders
          L15_2 = L10_2.uid
          L14_2[L15_2] = nil
        end
      end
    end
  end
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.update_caption
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.update_btn
    L6_2(L7_2)
    L6_2 = A0_2.division_delegate
    L6_2 = L6_2.container
    L7_2 = L6_2
    L6_2 = L6_2.updateData
    L6_2(L7_2)
  end
end

L14_1.update_division_status = L16_1
return L14_1
