local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.hire_hero.hire_hero_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.mercenary"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.donated_hero"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.busy_indicator"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.heroes_tag_filter_modal"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L13_1
L14_1 = L14_1(L15_1)
L14_1.name = "mercenary_camp"

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/mercenary/mercenary_camp_window.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/enchantment_choose_hero/tabs_panel.layout"
  L1_2[1] = L2_2
  A0_2.layout_subitems = L1_2
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = L10_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.busy = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.create_filter_tabs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.prepare_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_content
  L1_2(L2_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.setup_gui_low_level
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["mercenary.mercenaries_of_your_guild"]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "content"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = 8
  L4_2 = 41
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = {}
  L3_2 = L1_2.size
  L3_2 = L3_2.width
  L4_2 = 253
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.size = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg_w"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = 8
  L5_2 = 39
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L3_2 = {}
  L4_2 = L2_2.size
  L4_2 = L4_2.width
  L5_2 = 254
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.size = L3_2
end

L14_1.setup_gui_low_level = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L14_1.prepare_window = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.active_filter = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.rebuild_and_update
  L2_2(L3_2)
  L2_2 = A0_2.container
  L2_2.scroll = 0
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "filter_tag_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "heroes_info."
  L5_2 = A1_2.name
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "content"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.name
  if L3_2 == "filter_tag_all" then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "filter_tag_name"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = MyGUI
    L3_2 = L3_2.IntPoint
    L4_2 = 8
    L5_2 = 68
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.position = L3_2
    L3_2 = {}
    L4_2 = L2_2.size
    L4_2 = L4_2.width
    L5_2 = 226
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.size = L3_2
  else
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "filter_tag_name"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
    L3_2 = {}
    L4_2 = L2_2.size
    L4_2 = L4_2.width
    L5_2 = 206
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.size = L3_2
    L3_2 = MyGUI
    L3_2 = L3_2.IntPoint
    L4_2 = 8
    L5_2 = 88
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.position = L3_2
  end
  L3_2 = true
  return L3_2
end

L14_1.on_tab_change = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.all_mercenaries
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_hero_fillter
    L3_2 = A0_2.all_mercenaries
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.mercenaries = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.setup_window
    L1_2(L2_2)
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "empty_message"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
  end
end

L14_1.rebuild_and_update = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.active_filter
    L8_2 = L8_2.filter
    L9_2 = nil
    L10_2 = L7_2.def
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

L14_1.get_hero_fillter = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.busy
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
  A0_2.loading = true
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_mercenaries
    
    function L2_3()
      local L0_4, L1_4
      L0_4 = A0_2.closed
      return L0_4
    end
    
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.busy
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = A0_2.closed
    if not L1_3 then
      if L0_3 then
        A0_2.all_mercenaries = L0_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.get_hero_fillter
        L3_3 = L0_3
        L1_3 = L1_3(L2_3, L3_3)
        A0_2.mercenaries = L1_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.setup_window
        L1_3(L2_3)
      else
        L1_3 = L2_1.show
        L2_3 = {}
        L3_3 = TRSTR
        L3_3 = L3_3["mercenary.alert.failed_load_mercenaries"]
        L2_3.text = L3_3
        L2_3.fade_top = true
        L3_3 = {}
        
        function L4_3()
          local L0_4, L1_4
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.close
          L0_4(L1_4)
        end
        
        L3_3.on = L4_3
        L2_3.ok = L3_3
        L1_3 = L1_3(L2_3)
      end
    end
    A0_2.loading = false
  end
  
  L1_2(L2_2, L3_2)
end

L14_1.load_content = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L2_2.cmd = "squad_get_donated_heroes"
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L2_2.at = L3_2
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.exec_server_command
  L5_2 = L2_2
  L6_2 = false
  L7_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if not L3_2 then
    L5_2 = type
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 == "string" and L4_2 == "canceled" then
      L5_2 = false
      L6_2 = L4_2
      return L5_2, L6_2
    end
  end
  if L3_2 then
    L5_2 = L4_2.donated_heroes
    if L5_2 then
      L5_2 = log
      L5_2 = L5_2.debug
      L6_2 = L0_1.tostringf
      L7_2 = L4_2.donated_heroes
      L6_2, L7_2 = L6_2(L7_2)
      L5_2(L6_2, L7_2)
      L5_2 = L14_1.parse_mercenaries
      L6_2 = L4_2.donated_heroes
      return L5_2(L6_2)
    end
  end
end

L14_1.get_mercenaries = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = {}
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L3_1.instance
    L8_2 = L8_2.guild
    L9_2 = L8_2
    L8_2 = L8_2.get_member
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = pairs
    L10_2 = L7_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      if L8_2 then
        L14_2 = L0_1.copy
        L15_2 = L13_2
        L14_2 = L14_2(L15_2)
        L15_2 = tonumber
        L16_2 = L12_2
        L15_2 = L15_2(L16_2)
        L14_2.id = L15_2
        L15_2 = L8_1.downgrade
        L16_2 = L14_2
        L17_2 = L3_1.instance
        L17_2 = L17_2.model
        L17_2 = L17_2.user
        L17_2 = L17_2.team
        L17_2 = L17_2.level
        L18_2 = L8_2.level
        if not L18_2 then
          L18_2 = L8_2.team_level
        end
        L15_2 = L15_2(L16_2, L17_2, L18_2)
        L16_2 = L0_1.merge
        L17_2 = L14_2
        L18_2 = L15_2
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = setmetatable
        L18_2 = L16_2
        L19_2 = {}
        L20_2 = L8_1
        L19_2.__index = L20_2
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = L17_2.exp
        if not L18_2 then
          L17_2.exp = 0
        end
        L17_2.owner = L8_2
        L18_2 = L8_1.price
        L19_2 = L17_2
        L18_2 = L18_2(L19_2)
        L17_2.price = L18_2
        L18_2 = L1_1.units
        L18_2 = L18_2.by_id
        L19_2 = tonumber
        L20_2 = L12_2
        L19_2 = L19_2(L20_2)
        L18_2 = L18_2[L19_2]
        L17_2.def = L18_2
        L18_2 = L17_2.power
        if not L18_2 then
          L17_2.power = 0
        end
        L18_2 = L17_2.owner
        if L18_2 then
          L18_2 = L17_2.def
          if L18_2 then
            L18_2 = L1_1
            L19_2 = L18_2
            L18_2 = L18_2.is_hero_disabled
            L20_2 = L17_2.def
            L18_2 = L18_2(L19_2, L20_2)
            if not L18_2 then
              L18_2 = L9_1.is_active
              L19_2 = L17_2
              L20_2 = L2_2
              L18_2 = L18_2(L19_2, L20_2)
              if L18_2 then
                L18_2 = table
                L18_2 = L18_2.insert
                L19_2 = L1_2
                L20_2 = L17_2
                L18_2(L19_2, L20_2)
              end
            end
          end
        end
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L1_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    if L2_3 == L3_3 then
      L2_3 = A0_3.power
      L3_3 = A1_3.power
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  return L1_2
end

L14_1.parse_mercenaries = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L2_2 = L0_1.nil_if_empty
  L4_2 = L1_2
  L3_2 = L1_2.getUserString
  L5_2 = "ClickSound"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.click_sound = L2_2
  L2_2 = {}
  L2_2.tab = A0_2
  L3_2 = A0_2.mercenaries
  L2_2.items = L3_2
  L2_2.window = A0_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "empty_message"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = next
  L5_2 = A0_2.mercenaries
  L4_2 = L4_2(L5_2)
  L4_2 = not L4_2
  L3_2.visible = L4_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.items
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
    L4_3 = "ui/mercenary/hero_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = L2_3[1]
    return L2_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = L6_1.fill_layout
    L6_3 = A1_3
    L5_3 = A1_3.findSkinWidget
    L7_3 = "hero_cell"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = A2_3
    L7_3 = {}
    L8_3 = A2_3.locked
    L7_3.disabled = L8_3
    L4_3(L5_3, L6_3, L7_3)
    L4_3 = L4_1.set_shrinked_name
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "hero_owner"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = A2_3.owner
    L6_3 = L6_3.name
    L4_3(L5_3, L6_3)
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "hero_power"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L5_1.int_to_string
    L6_3 = math
    L6_3 = L6_3.floor
    L7_3 = A2_3.power
    L7_3 = L7_3 + 0.5
    L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L6_3(L7_3)
    L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L4_3.caption = L5_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "hero_price"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L5_1.int_to_string
    L6_3 = math
    L6_3 = L6_3.floor
    L7_3 = A2_3.price
    L7_3 = L7_3 + 0.5
    L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L6_3(L7_3)
    L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L6_3 = "#ffffff"
    L7_3 = TRSTR
    L7_3 = L7_3.icon_gold
    L5_3 = L5_3 .. L6_3 .. L7_3
    L4_3.caption = L5_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "relic_cell"
    L4_3 = L4_3(L5_3, L6_3)
    L4_3.visible = false
    L5_3 = L12_1.get_hero_name
    L6_3 = A2_3.id
    L5_3 = L5_3(L6_3)
    L6_3 = A2_3.downgraded
    if L6_3 then
      L7_3 = A1_3
      L6_3 = A1_3.findWidget
      L8_3 = "hero_name"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L5_3
      L8_3 = TRSTR
      L8_3 = L8_3.icon_arrow_down
      L7_3 = L7_3 .. L8_3
      L6_3.caption = L7_3
    else
      L7_3 = A1_3
      L6_3 = A1_3.findWidget
      L8_3 = "hero_name"
      L6_3 = L6_3(L7_3, L8_3)
      L6_3.caption = L5_3
    end
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "hero_info_btn"
    L6_3 = L6_3(L7_3, L8_3)
    if L6_3 then
      L8_3 = L6_3
      L7_3 = L6_3.eventMouseButtonClick
      
      function L9_3()
        local L0_4, L1_4, L2_4, L3_4
        L0_4 = A0_3.tab
        L1_4 = L0_4
        L0_4 = L0_4.on_hero_info_click
        L2_4 = A2_3
        L3_4 = A3_3.index
        L0_4(L1_4, L2_4, L3_4)
      end
      
      L7_3(L8_3, L9_3)
    end
    L7_3 = A0_3.tab
    L8_3 = L7_3
    L7_3 = L7_3.on_update_hero_widget
    L9_3 = A1_3
    L10_3 = A2_3
    L11_3 = A3_3.index
    L7_3(L8_3, L9_3, L10_3, L11_3)
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = A0_3.tab
    L4_3 = L3_3
    L3_3 = L3_3.on_mercenary_click
    L5_3 = A1_3
    L6_3 = A2_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L2_2.onItemClick = L3_2
  L1_2.delegate = L2_2
end

L14_1.setup_window = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = ui_event_sound
  L4_2 = A0_2.click_sound
  L3_2(L4_2)
  L3_2 = L7_1
  L4_2 = A0_2.mercenaries
  L5_2 = A1_2.id
  L6_2 = A2_2 + 1
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = {}
  L5_2.mute = true
  L3_2(L4_2, L5_2)
end

L14_1.on_hero_info_click = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
end

L14_1.on_update_hero_widget = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.on_hero_info_click
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.on_mercenary_click = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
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
return L14_1
