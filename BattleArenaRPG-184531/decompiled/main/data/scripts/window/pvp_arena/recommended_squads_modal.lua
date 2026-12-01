local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.player_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.busy_indicator"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.unit_utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.battle.battle"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.units_controller"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.notification_popup"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "recommended_squads_modal"

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/arena/recommended_squads_window.layout"
  A0_2.cell_layout = "ui/arena/squad_cell.layout"
end

L16_1._init = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  L3_2 = A1_2.name
  L2_2.name = L3_2
  L3_2 = A1_2.level
  L2_2.level = L3_2
  L3_2 = A1_2.fame
  L2_2.rating = L3_2
  L3_2 = A1_2.avatar
  L2_2.avatar = L3_2
  L3_2 = A1_2.vip_level
  L2_2.vip = L3_2
  L3_2 = A1_2.uid
  L2_2.uid = L3_2
  L3_2 = json
  L3_2 = L3_2.decode
  L4_2 = A1_2.team
  L3_2 = L3_2(L4_2)
  L2_2.team = L3_2
  return L2_2
end

L16_1.fill_squad_info = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = L6_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_name
  L2_2 = L2_2(L3_2)
  L1_2.name = L2_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L1_2.level = L2_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L2_2 = L2_2.rating
  L1_2.rating = L2_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.avatar
  L1_2.avatar = L2_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_level_settings
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.level
  L1_2.vip = L2_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.user_id
  L1_2.uid = L2_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.squad
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = L14_1.dump_team
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L1_2.team = L3_2
  L4_2 = L12_1.get_team_power
  L5_2 = L1_2.team
  L4_2 = L4_2(L5_2)
  L1_2.power = L4_2
  L4_2 = L14_1.calc_my_squad_max_gs
  L5_2 = L1_2.team
  L4_2 = L4_2(L5_2)
  L1_2.max_gs = L4_2
  return L1_2
end

L16_1.self_info = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L1_2.cmd = "get_recommended_teams"
  L2_2 = {}
  L3_2 = L6_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L2_2.level = L3_2
  L1_2.params = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L6_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.at = L2_2
  return L1_2
end

L16_1.get_command = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.recommended_teams
  L3_2 = A1_2.recommended_teams_filtered
  return L2_2, L3_2
end

L16_1.response_squad_field = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.fill_squad_info
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L12_1.get_team_power
    L10_2 = L8_2.team
    L9_2 = L9_2(L10_2)
    L8_2.power = L9_2
    L9_2 = L14_1.calc_squad_max_gs
    L10_2 = L8_2.team
    L11_2 = L8_2.level
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.max_gs = L9_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
  return L2_2
end

L16_1.fill_squads_list = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  A0_2.all_squads = L1_2
  L1_2 = {}
  A0_2.filtred_squads = L1_2
  L1_2 = A0_2.busy
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_command
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.exec_server_command
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2.busy
  L5_2 = L4_2
  L4_2 = L4_2.hide
  L4_2(L5_2)
  if L2_2 and L3_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "load_recommended_squads: "
    L6_2 = L0_1.tostringf
    L7_2 = L3_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = A0_2.closed
    if L4_2 then
      return
    end
    L5_2 = A0_2
    L4_2 = A0_2.response_squad_field
    L6_2 = L3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L7_2 = A0_2
    L6_2 = A0_2.fill_squads_list
    L8_2 = L4_2 or L8_2
    if not L4_2 then
      L8_2 = {}
    end
    L6_2 = L6_2(L7_2, L8_2)
    A0_2.all_squads = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.fill_squads_list
    L8_2 = L5_2 or L8_2
    if not L5_2 then
      L8_2 = {}
    end
    L6_2 = L6_2(L7_2, L8_2)
    A0_2.filtred_squads = L6_2
  else
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_squads
  L4_2(L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "best_message"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.all_squads
  L5_2 = #L5_2
  L5_2 = L5_2 == 0
  L4_2.visible = L5_2
end

L16_1.request_squads = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.available_heroes_checked = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "available_heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "selector"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.available_heroes_checked
  L1_2.visible = L2_2
  L1_2 = L11_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2.busy = L1_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.average_rating
  if not L1_2 then
    L1_2 = L6_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.user
    L1_2 = L1_2.pvp_arena
    L1_2 = L1_2.rating
  end
  A0_2.avg_rating = L1_2
  L1_2 = L15_1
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
  A0_2.popup = L1_2
  L1_2 = MyGUI
  L1_2 = L1_2.LayoutManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.loadLayout
  L3_2 = A0_2.cell_layout
  L4_2 = ""
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "my_container"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2 = L1_2[1]
  L3_2 = A0_2
  L2_2 = A0_2.fill_cell
  L4_2 = L1_2
  L6_2 = A0_2
  L5_2 = A0_2.self_info
  L5_2 = L5_2(L6_2)
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "rating_panel"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.eventMouseButtonPressed
    
    function L5_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_rating_panel_click
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L3_2(L4_2, L5_2)
  end
  L3_2 = L6_1.instance
  L3_2 = L3_2.average_rating
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.start_thread
    
    function L5_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.request_squads
      L0_3(L1_3)
    end
    
    L3_2(L4_2, L5_2)
  else
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "empty_message"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
  end
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "squads_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.squads_list = L1_2
  L1_2 = {}
  L2_2 = A0_2.available_heroes_checked
  if L2_2 then
    L2_2 = A0_2.filtred_squads
    if L2_2 then
      goto lbl_14
    end
  end
  L2_2 = A0_2.all_squads
  ::lbl_14::
  L1_2.squads = L2_2
  L1_2.window = A0_2
  L2_2 = A0_2.cell_layout
  L1_2.cell_layout = L2_2
  
  function L2_2(A0_3)
    local L1_3
    L1_3 = A0_3.squads
    L1_3 = #L1_3
    return L1_3
  end
  
  L1_2.getItemsCount = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.squads
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L1_2.getItemData = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = A0_3.cell_layout
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    L5_3 = L3_3
    L4_3 = L3_3.findWidget
    L6_3 = "copy"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L9_1.setup_button_click
    L6_3 = L4_3
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_copy_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = L3_3
    L5_3 = L3_3.findWidget
    L7_3 = "rating_panel"
    L5_3 = L5_3(L6_3, L7_3)
    if L5_3 then
      L7_3 = L5_3
      L6_3 = L5_3.eventMouseButtonPressed
      
      function L8_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = A0_3.window
        L2_4 = L1_4
        L1_4 = L1_4.on_rating_panel_click
        L3_4 = A0_4
        L1_4(L2_4, L3_4)
      end
      
      L6_3(L7_3, L8_3)
    end
    return L3_3
  end
  
  L1_2.createWidget = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = A0_3.window
    L2_3 = L2_3.squads_list
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_3.squads
    L4_3 = L2_3 + 1
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L5_3 = A1_3
      L4_3 = A1_3.findWidget
      L6_3 = "copy"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = A0_3.window
      L6_3 = L5_3
      L5_3 = L5_3.on_copy_click
      L7_3 = L3_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
  end
  
  L1_2.on_copy_click = L2_2
  
  function L2_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.fill_cell
      L6_3 = A1_3
      L7_3 = A2_3
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L1_2.updateWidget = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
  end
  
  L1_2.onItemClick = L2_2
  A0_2.delegate = L1_2
  L2_2 = A0_2.squads_list
  L3_2 = A0_2.delegate
  L2_2.delegate = L3_2
end

L16_1.fill_squads = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.instance
  L3_2 = L4_1.units
  L3_2 = L3_2.by_id
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.unit_type
  L5_2 = L5_1.unit_type
  L5_2 = L5_2.hero
  if L4_2 == L5_2 then
    L4_2 = L2_2.model
    L4_2 = L4_2.heroes
    L5_2 = A1_2.id
    L4_2 = L4_2[L5_2]
    L5_2 = L5_1.unit_type
    L5_2 = L5_2.hero
    return L4_2, L5_2
  else
    L4_2 = L3_2.unit_type
    L5_2 = L5_1.unit_type
    L5_2 = L5_2.pet
    if L4_2 == L5_2 then
      L4_2 = L2_2.model
      L4_2 = L4_2.pets
      L5_2 = A1_2.id
      L4_2 = L4_2[L5_2]
      L5_2 = L5_1.unit_type
      L5_2 = L5_2.pet
      return L4_2, L5_2
    end
  end
end

L16_1.get_unit_model = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_unit_model
    L10_2 = L7_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L11_2 = L8_2
      L10_2 = L8_2.is_unlocked
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L2_2
        L12_2 = {}
        L13_2 = L7_2.id
        L12_2.id = L13_2
        L12_2.type = L9_2
        L10_2(L11_2, L12_2)
    end
    else
      L10_2 = false
      L11_2 = L2_2
      L12_2 = TRSTR
      L12_2 = L12_2["recommended_squads.dont_have_req_heroes"]
      return L10_2, L11_2, L12_2
    end
  end
  L3_2 = true
  L4_2 = L2_2
  return L3_2, L4_2
end

L16_1.copy_available = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L6_1.instance
  L5_2 = A0_2
  L4_2 = A0_2.copy_available
  L6_2 = A1_2.team
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L7_2 = A0_2.popup
    L8_2 = L7_2
    L7_2 = L7_2.show_on_widget
    L9_2 = A2_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    return
  end
  L7_2 = L7_1.show
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2.want_to_copy_squad
  L8_2.text = L9_2
  L9_2 = {}
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.execute
    L2_3 = L3_1.set_squad
    L3_3 = {}
    L4_3 = L5_2
    L3_3.heroes = L4_3
    L3_3.type = "pvp_arena"
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if not L0_3 then
      L0_3 = log
      L0_3 = L0_3.error
      L1_3 = "failed set pvp heroes"
      L0_3(L1_3)
    end
    L0_3 = A0_2.popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget
    L2_3 = A2_2
    L3_3 = TRSTR
    L3_3 = L3_3["recommended_squads.team_copied"]
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L9_2.on = L10_2
  L8_2.ok = L9_2
  L9_2 = {}
  L9_2.red = true
  L8_2.cancel = L9_2
  L7_2(L8_2)
end

L16_1.on_copy_click = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = #A2_2
  if L3_2 < 6 then
    return
  end
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "units_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = 214
  L6_2 = L3_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "copy"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = 415
  L7_2 = L4_2.top
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
end

L16_1.resize_squad_panel = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L16_1.setup_rating_panel
  L5_2 = {}
  L6_2 = A2_2.rating
  L5_2.rating = L6_2
  L6_2 = A0_2.avg_rating
  L5_2.avg_rating = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rating_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.panel = L6_2
  L4_2(L5_2)
end

L16_1.setup_sp_panel = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L10_1.fill_player_cell
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "user_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.name
  L4_2.caption = L5_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "user_power"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["improve_hero.power_lable"]
  L8_2 = A2_2.power
  L9_2 = "#ffffff"
  L10_2 = TRSTR
  L10_2 = L10_2.icon_power
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2.power = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L9_1.setup_power_percent
  L5_2 = {}
  L6_2 = A2_2.power
  L5_2.gs = L6_2
  L6_2 = A2_2.max_gs
  L5_2.max_gs = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "power_percent"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.label = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "power_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.progress_w = L6_2
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_sp_panel
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L13_1.sort_hero_list
  L5_2 = A2_2.team
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.resize_squad_panel
  L6_2 = A1_2
  L7_2 = A2_2.team
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "units_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.destroyAllChilds
  L5_2(L6_2)
  L5_2 = L14_1.setup_units_panel
  L6_2 = {}
  L6_2.container = L4_2
  L7_2 = A2_2.team
  L6_2.units = L7_2
  L6_2.hero_layout = "ui/hero_cell/nano.layout"
  L6_2.pet_layout = "ui/pets/nano.layout"
  L7_2 = {}
  L7_2.mirror = true
  L6_2.flags = L7_2
  L6_2.on_unit_click = nil
  
  function L7_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.setup_unit
    L5_3 = A0_3
    L6_3 = A1_3
    L7_3 = A2_3
    L3_3(L4_3, L5_3, L6_3, L7_3)
  end
  
  L6_2.setup_item = L7_2
  L5_2(L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "copy"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.copy_available
  L8_2 = A2_2.team
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.stateSelected = L6_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "copy"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = not A3_2
  L5_2.visible = L6_2
end

L16_1.fill_cell = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = L4_1.units
  L4_2 = L4_2.by_id
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L6_1.instance
  L6_2 = L5_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_current_league
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_unit_model
  L9_2 = A2_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2.get_level
  L10_2 = L7_2
  L9_2 = L7_2.is_unlocked
  L9_2 = L9_2(L10_2)
  L9_2 = L6_2 < L9_2 and L9_2
  L10_2 = L14_1.fill_layout
  L11_2 = A1_2
  L12_2 = A2_2
  L13_2 = L0_1.merge
  L14_2 = A3_2
  L15_2 = {}
  L15_2.disabled = L9_2
  L13_2 = L13_2(L14_2, L15_2)
  
  function L14_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A1_3.unit_type
    L3_3 = L5_1.unit_type
    L3_3 = L3_3.pet
    if L2_3 == L3_3 then
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.on_pet_click
      L4_3 = A0_3
      L5_3 = A1_3
      L2_3(L3_3, L4_3, L5_3)
    else
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.on_hero_click
      L4_3 = A0_3
      L5_3 = A1_3
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  
  L10_2(L11_2, L12_2, L13_2, L14_2)
end

L16_1.setup_unit = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["recommended_squads.popup.hero_league"]
  L9_2 = L2_1.get_hero_name
  L10_2 = A2_2.id
  L9_2 = L9_2(L10_2)
  L7_2.hero_name = L9_2
  L9_2 = A2_2.get_level
  L7_2.level = L9_2
  L7_2[1] = L8_2
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
end

L16_1.on_hero_click = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["recommended_squads.popup.hero_league"]
  L9_2 = L2_1.get_pet_name
  L10_2 = A2_2.id
  L9_2 = L9_2(L10_2)
  L7_2.hero_name = L9_2
  L9_2 = A2_2.get_level
  L7_2.level = L9_2
  L7_2[1] = L8_2
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
end

L16_1.on_pet_click = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.rating
  L2_2 = A0_2.avg_rating
  L3_2 = A0_2.panel
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "rating_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findSkinWidget
  L6_2 = "progress_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "rating_diff"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L2_2 * 0.25
  L6_2 = L6_2(L7_2)
  L7_2 = L2_2 - L6_2
  L8_2 = L2_2 + L6_2
  L9_2 = L8_2 - L7_2
  L10_2 = 0
  if 0 < L9_2 then
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = L1_2 - L7_2
    L12_2 = L12_2 / L9_2
    L12_2 = L12_2 * 100
    L11_2 = L11_2(L12_2)
    L10_2 = L11_2
  end
  if L10_2 < 0 then
    L10_2 = 0
  elseif 100 < L10_2 then
    L10_2 = 100
  end
  L11_2 = L9_1.red_green_percent_color
  L12_2 = L10_2
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.short
  if L12_2 then
    L12_2 = L11_2
    L13_2 = L8_1.int_to_string_plus
    L14_2 = L1_2 - L2_2
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2 .. L13_2
    L5_2.caption = L12_2
  else
    L12_2 = L1_2
    L13_2 = " ("
    L14_2 = L11_2
    L15_2 = L8_1.int_to_string_plus
    L16_2 = L1_2 - L2_2
    L15_2 = L15_2(L16_2)
    L16_2 = "#ffffff)"
    L17_2 = TRSTR
    L17_2 = L17_2.icon_sword
    L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
    L5_2.caption = L12_2
  end
  L13_2 = L4_2
  L12_2 = L4_2.findSkinWidget
  L14_2 = "progress_left"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L4_2
  L13_2 = L4_2.findSkinWidget
  L15_2 = "progress_right"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L4_2.size
  L15_2 = {}
  L16_2 = 0
  L17_2 = 0
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L12_2.position = L15_2
  L15_2 = {}
  L16_2 = L14_2.width
  L16_2 = L16_2 / 2
  L17_2 = L14_2.height
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L12_2.size = L15_2
  L15_2 = {}
  L16_2 = L14_2.width
  L16_2 = L16_2 / 2
  L17_2 = 0
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L13_2.position = L15_2
  L15_2 = {}
  L16_2 = L14_2.width
  L16_2 = L16_2 / 2
  L17_2 = L14_2.height
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L13_2.size = L15_2
  if L10_2 < 50 then
    L12_2.visible = true
    L13_2.visible = false
    L15_2 = 50 - L10_2
    L12_2.progressPosition = L15_2
    L12_2.colour = L11_2
  elseif 50 < L10_2 then
    L12_2.visible = false
    L13_2.visible = true
    L15_2 = L10_2 - 50
    L13_2.progressPosition = L15_2
    L13_2.colour = L11_2
  else
    L12_2.visible = false
    L13_2.visible = false
  end
end

L16_1.setup_rating_panel = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["recommended_squads.rating_diff_hint"]
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_rating_panel_click = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "available_heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "selector"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.visible
  L2_2 = not L2_2
  A0_2.available_heroes_checked = L2_2
  L2_2 = A0_2.available_heroes_checked
  L1_2.visible = L2_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = A0_2.available_heroes_checked
    if L3_2 then
      L3_2 = A0_2.filtred_squads
      if L3_2 then
        goto lbl_24
      end
    end
    L3_2 = A0_2.all_squads
    ::lbl_24::
    L2_2.squads = L3_2
    L2_2 = A0_2.squads_list
    L3_2 = L2_2
    L2_2 = L2_2.updateData
    L2_2(L3_2)
  end
end

L16_1.on_available_heroes_MouseButtonClick = L17_1
return L16_1
