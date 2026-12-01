local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.player_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.units_controller"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.battle"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "guild_zone_stat_modal"

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/guild/expedition_zone_stat_window.layout"
  A0_2.guild = A1_2
  A0_2.opponent_id = A2_2
  L3_2 = A1_2.model
  L3_2 = L3_2.expedition_map
  L4_2 = L3_2
  L3_2 = L3_2.check_state
  L5_2 = A2_2
  L6_2 = L7_1.hex_state
  L6_2 = L6_2.conquered
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.conquered = L3_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.scroll_list = L1_2
  L1_2 = A0_2.scroll_list
  L1_2 = L1_2.contentMargins
  L2_2 = {}
  L3_2 = {}
  L2_2.list = L3_2
  L2_2.window = A0_2
  L3_2 = pairs
  L4_2 = A0_2.guild
  L4_2 = L4_2.model
  L4_2 = L4_2.expedition_stat
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = string
    L8_2 = L8_2.match
    L9_2 = L6_2
    L10_2 = "^([%w]*)_(.*)"
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = tonumber
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L11_2 = A0_2.opponent_id
    if L10_2 == L11_2 then
      L10_2 = A0_2.guild
      L10_2 = L10_2.model
      L10_2 = L10_2.expedition_stat
      L11_2 = A0_2.opponent_id
      L12_2 = "_"
      L13_2 = L9_2
      L11_2 = L11_2 .. L12_2 .. L13_2
      L10_2 = L10_2[L11_2]
      L12_2 = L10_2
      L11_2 = L10_2.dump
      L11_2 = L11_2(L12_2)
      L12_2 = L11_2.level
      if 0 < L12_2 then
        L12_2 = 0
        L13_2 = pairs
        L14_2 = A0_2.guild
        L14_2 = L14_2.model
        L14_2 = L14_2.expedition_opponent
        L15_2 = A0_2.opponent_id
        L14_2 = L14_2[L15_2]
        L14_2 = L14_2.stat
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          if L16_2 == L9_2 then
            L12_2 = L17_2
            break
          end
        end
        L11_2.uid = L9_2
        L11_2.damage = L12_2
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L2_2.list
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2.list
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.damage
    L3_3 = A1_3.damage
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2.list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.damage
    L8_2 = L6_2 or L8_2
    if not (0 < L8_2) or not L6_2 then
      L8_2 = nil
    end
    L7_2.idx = L8_2
  end
  L3_2 = L1_2.top
  L4_2 = A0_2.conquered
  if L4_2 then
    L4_2 = A0_2.guild
    L4_2 = L4_2.model
    L4_2 = L4_2.expedition_opponent
    L5_2 = A0_2.opponent_id
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.info
    L4_2 = L4_2.defender
    L5_2 = L1_2.top
    L6_2 = A0_2.scroll_list
    L6_2 = L6_2.itemSize
    L5_2 = L5_2 + L6_2
    L5_2 = L5_2 + 64
    L1_2.top = L5_2
    L5_2 = A0_2.scroll_list
    L6_2 = L5_2
    L5_2 = L5_2.createWidget
    L7_2 = "TextBox"
    L8_2 = "nx_label_h1"
    L9_2 = MyGUI
    L9_2 = L9_2.IntCoord
    L10_2 = 50
    L11_2 = L3_2
    L12_2 = 346
    L13_2 = 16
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = MyGUI
    L10_2 = L10_2.Align
    L10_2 = L10_2()
    L11_2 = ""
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L6_2 = TRSTR
    L6_2 = L6_2["guild_expedition.zone_stat.defender_caption"]
    L5_2.caption = L6_2
    L3_2 = L3_2 + 32
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/guild/expedition_zone_stat_cell.layout"
    L9_2 = ""
    L10_2 = A0_2.scroll_list
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2 = L6_2[1]
    L6_2 = {}
    L7_2 = 0
    L8_2 = L3_2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.position = L6_2
    L6_2 = A0_2.guild
    L6_2 = L6_2.model
    L6_2 = L6_2.expedition_defender
    L7_2 = A0_2.opponent_id
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2
    L6_2 = L6_2.dump
    L6_2 = L6_2(L7_2)
    L6_2.uid = L4_2
    L7_2 = A0_2.guild
    L7_2 = L7_2.model
    L7_2 = L7_2.expedition_opponent
    L8_2 = A0_2.opponent_id
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.stat
    L7_2 = L7_2[L4_2]
    L6_2.damage = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.fill_cell
    L9_2 = L5_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = L3_1.setup_button_click
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "info"
    L8_2 = L8_2(L9_2, L10_2)
    
    function L9_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_info_click
      L2_3 = L6_2
      L0_3(L1_3, L2_3)
    end
    
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.scroll_list
    L7_2 = L7_2.itemSize
    L3_2 = L3_2 + L7_2
  else
    L4_2 = L1_2.top
    L4_2 = L4_2 + 32
    L1_2.top = L4_2
  end
  L4_2 = A0_2.scroll_list
  L5_2 = L4_2
  L4_2 = L4_2.createWidget
  L6_2 = "TextBox"
  L7_2 = "nx_label_h1"
  L8_2 = MyGUI
  L8_2 = L8_2.IntCoord
  L9_2 = 50
  L10_2 = L3_2
  L11_2 = 346
  L12_2 = 16
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = MyGUI
  L9_2 = L9_2.Align
  L9_2 = L9_2()
  L10_2 = ""
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["guild_expedition.zone_stat.top_caption"]
  L6_2.top_length = 3
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = A0_2.scroll_list
  L5_2.contentMargins = L1_2
  L5_2 = A0_2.scroll_list
  L2_2.scroll_list = L5_2
  
  function L5_2(A0_3)
    local L1_3
    L1_3 = A0_3.list
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L5_2
  
  function L5_2(A0_3, A1_3, A2_3)
  end
  
  L2_2.onItemClick = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/guild/expedition_zone_stat_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = L2_3[1]
    L5_3 = L3_3
    L4_3 = L3_3.findWidget
    L6_3 = "info"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L3_1.setup_button_click
    L6_3 = L4_3
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_info_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    return L3_3
  end
  
  L2_2.createWidget = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_3.scroll_list
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_3.list
    L4_3 = L2_3 + 1
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.on_info_click
      L6_3 = L3_3
      L4_3(L5_3, L6_3)
    end
  end
  
  L2_2.on_info_click = L5_2
  
  function L5_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "index"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = A2_3.idx
    if L5_3 then
      L5_3 = tostring
      L6_3 = A2_3.idx
      L5_3 = L5_3(L6_3)
      if L5_3 then
        goto lbl_17
      end
    end
    L5_3 = "-"
    ::lbl_17::
    L4_3.caption = L5_3
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.fill_cell
    L6_3 = A1_3
    L7_3 = A2_3
    L4_3(L5_3, L6_3, L7_3)
  end
  
  L2_2.updateWidget = L5_2
  L5_2 = A0_2.scroll_list
  L5_2.delegate = L2_2
end

L9_1.on_show = L10_1

function L10_1(A0_2, A1_2, A2_2)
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
  L6_2 = "info"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = 428
  L7_2 = L4_2.top
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
end

L9_1.resize_squad_panel = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.guild
  L4_2 = L3_2
  L3_2 = L3_2.get_member
  L5_2 = A2_2.uid
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "self_selected_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.setup_top_element_bg
  L6_2 = L4_2
  L7_2 = A2_2.uid
  L8_2 = L6_1.instance
  L8_2 = L8_2.user_id
  L7_2 = L7_2 == L8_2
  L5_2(L6_2, L7_2)
  L5_2 = L2_1.fill_player_cell
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "player_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = setmetatable
  L8_2 = {}
  L9_2 = A2_2.level
  L8_2.level = L9_2
  L9_2 = {}
  L9_2.__index = L3_2
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2, L9_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_name"
  L5_2 = L5_2(L6_2, L7_2)
  if L3_2 then
    L6_2 = L3_2.name
    if L6_2 then
      goto lbl_40
    end
  end
  L6_2 = TRSTR
  L6_2 = L6_2.default_user_name
  ::lbl_40::
  L5_2.caption = L6_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_power"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["improve_hero.power_lable"]
  L9_2 = A2_2.power
  L10_2 = "#ffffff"
  L11_2 = TRSTR
  L11_2 = L11_2.icon_power
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2.power = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = L3_1.setup_power_percent
  L6_2 = {}
  L7_2 = A2_2.power
  L6_2.gs = L7_2
  L7_2 = A2_2.max_power
  L6_2.max_gs = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "power_percent"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.label = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "power_progress"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.progress_w = L7_2
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.resize_squad_panel
  L7_2 = A1_2
  L8_2 = A2_2.heroes
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L8_1.sort_hero_list
  L6_2 = A2_2.heroes
  L5_2(L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "units_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.destroyAllChilds
  L6_2(L7_2)
  L6_2 = L5_1.setup_units_panel
  L7_2 = {}
  L7_2.container = L5_2
  L8_2 = A2_2.heroes
  L7_2.units = L8_2
  L7_2.hero_layout = "ui/hero_cell/nano.layout"
  L7_2.pet_layout = "ui/pets/nano.layout"
  L8_2 = {}
  L8_2.mirror = true
  L7_2.flags = L8_2
  L7_2.on_unit_click = nil
  L6_2(L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "damage_value"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_1.int_to_string
  L8_2 = A2_2.damage
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
end

L9_1.fill_cell = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.player_info_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.load_and_show
  L3_2 = A1_2.uid
  L4_2 = {}
  L2_2(L3_2, L4_2)
end

L9_1.on_info_click = L10_1
return L9_1
