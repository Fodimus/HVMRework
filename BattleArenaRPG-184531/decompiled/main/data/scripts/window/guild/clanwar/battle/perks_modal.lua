local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.clanwar.battle.items_helper"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.money_get"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.rewards_info_popup"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "clanwar_perks_apply_window"
L12_1.parent_visible = false

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/guild/clanwar/apply_perks_window.layout"
  L2_2 = {}
  A0_2.perks_widgets = L2_2
  A0_2.time = 0
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = 0
  end
  A0_2.end_time = L2_2
  L2_2 = {}
  A0_2.choosen = L2_2
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_list
  L1_2(L2_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "perks_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = 0
  L4_2 = 1
  L5_2 = L3_1.clanwar_max_perks
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = MyGUI
    L8_2 = L8_2.LayoutManager
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.loadLayout
    L10_2 = "ui/guild/clanwar/apply_perk_item_top.layout"
    L11_2 = ""
    L12_2 = L1_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = L8_2[1]
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L2_2
    L11_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.position = L9_2
    L8_2.inheritsPick = true
    L2_2 = L2_2 + 62
    L9_2 = A0_2.perks_widgets
    L9_2[L7_2] = L8_2
    L10_2 = A0_2
    L9_2 = A0_2.update_perk_item
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.findWidget
    L11_2 = "item"
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.findSkinWidget
    L12_2 = "perk_cell"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = false
    L11_2 = L9_2
    L10_2 = L9_2.eventMouseButtonClick
    
    function L12_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L1_3 = A0_2.choosen
      L2_3 = L7_2
      L1_3 = L1_3[L2_3]
      if L1_3 then
        L2_3 = L11_1.get_reward_info
        L3_3 = {}
        L4_3 = L1_3.id
        L3_3.id = L4_3
        L3_3.string_type = "clanwar_perk"
        L2_3 = L2_3(L3_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.show_popup
        L5_3 = A0_3
        L6_3 = L2_3.title
        L7_3 = "\n"
        L8_3 = L2_3.description
        L6_3 = L6_3 .. L7_3 .. L8_3
        L3_3(L4_3, L5_3, L6_3)
      end
    end
    
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.findSkinWidget
    L12_2 = "minus_button"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L10_2
    L11_2 = L10_2.eventMouseButtonClick
    
    function L13_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_minus_button_click
      L3_3 = L7_2
      L1_3(L2_3, L3_3)
    end
    
    L11_2(L12_2, L13_2)
  end
end

L12_1.create_panel = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.choosen
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = A0_2._tap_delegate
    L3_2 = L3_2.list_w
    L4_2 = L3_2
    L3_2 = L3_2.getWidgetByIndex
    L5_2 = L2_2.idx
    L5_2 = L5_2 - 1
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2._tap_delegate
    L5_2 = L4_2
    L4_2 = L4_2.stop_using
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L12_1.on_minus_button_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = {}
  A0_2.perks = L2_2
  L2_2 = ipairs
  L3_2 = L4_1.clanwar_buffs
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.perks
    L9_2 = {}
    L9_2.idx = L5_2
    L10_2 = L6_2.id
    L9_2.id = L10_2
    L11_2 = L1_2
    L10_2 = L1_2.get_clanwar_buff_count
    L12_2 = L6_2.id
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.amount = L10_2
    L9_2.def = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = ipairs
  L3_2 = A0_2.perks
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L6_2.idx = L5_2
    L7_2 = L4_1.clanwar_buffs
    L7_2 = L7_2.by_id
    L8_2 = L6_2.id
    L7_2 = L7_2[L8_2]
    L6_2.def = L7_2
  end
  L2_2 = A0_2._tap_delegate
  if L2_2 then
    L2_2 = A0_2._tap_delegate
    L3_2 = L2_2
    L2_2 = L2_2.update_data
    L4_2 = A0_2.perks
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "perks_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L9_1
  L4_2 = L2_2
  L5_2 = A0_2.perks
  L6_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2._tap_delegate = L3_2
  L3_2 = A0_2._tap_delegate
  L2_2.delegate = L3_2
end

L12_1.fill_list = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.choosen
  L1_2 = #L1_2
  L1_2 = L1_2 + 1
  L2_2 = A0_2.perks_widgets
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.perks_widgets
  L2_2 = L2_2[L1_2]
  return L2_2
end

L12_1.get_target_widget = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.perks_widgets
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "item"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.choosen
  L4_2 = L4_2[A1_2]
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "descr"
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 then
    L7_2 = L3_2
    L6_2 = L3_2.findSkinWidget
    L8_2 = "perk_cell"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L6_2 = L7_1.fill_clanwar_perk
    L7_2 = L3_2
    L8_2 = {}
    L9_2 = L4_2.id
    L8_2.id = L9_2
    L9_2 = {}
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = L3_2
    L6_2 = L3_2.findSkinWidget
    L8_2 = "minus"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L6_2 = L4_2.def
    L6_2 = L6_2.skill
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L10_2 = L6_2
    L11_2 = ".desc_short"
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L10_2 = L4_2.def
    L10_2 = L10_2.arg
    L8_2.arg = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = MyGUI
    L8_2 = L8_2.LanguageManager
    L8_2 = L8_2.getOnlyText
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    val = L8_2
    L8_2 = val
    L5_2.caption = L8_2
  else
    L7_2 = L3_2
    L6_2 = L3_2.findSkinWidget
    L8_2 = "perk_cell"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L6_2 = L7_1.fill_clanwar_perk
    L7_2 = L3_2
    L8_2 = {}
    L9_2 = {}
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = L3_2
    L6_2 = L3_2.findSkinWidget
    L8_2 = "minus"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L5_2.caption = ""
  end
end

L12_1.update_perk_item = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_target_widget
  L1_2 = L1_2(L2_2)
  L2_2 = not L1_2
  L2_2 = not L2_2
  return L2_2
end

L12_1.start_using_item = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_target_widget
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.choosen
  L4_2 = #L4_2
  L4_2 = L4_2 + 1
  L5_2 = A0_2.choosen
  L5_2[L4_2] = A2_2
  L5_2 = L5_1.absolute_center
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_1.absolute_center
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.start_fly_item
  L9_2 = {}
  L9_2.widget = A1_2
  L9_2.start_pos = L5_2
  L9_2.end_pos = L6_2
  L10_2 = A2_2.id
  L9_2.id = L10_2
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_perk_add
    L2_3 = L3_2
    L3_3 = A2_2
    L4_3 = L4_2
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  
  L9_2.on_end = L10_2
  L7_2(L8_2, L9_2)
end

L12_1.do_perk_add = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A0_2
  L4_2 = A0_2.update_perk_item
  L6_2 = A3_2
  L4_2(L5_2, L6_2)
end

L12_1.on_perk_add = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = nil
  L4_2 = A0_2.choosen
  L4_2 = #L4_2
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.choosen
    L9_2 = L9_2[L8_2]
    L10_2 = L9_2.id
    L11_2 = A2_2.id
    if L10_2 == L11_2 then
      L10_2 = A0_2.perks_widgets
      L3_2 = L10_2[L8_2]
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = A0_2.choosen
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      break
    end
  end
  L5_2 = 1
  L6_2 = L3_1.clanwar_max_perks
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A0_2
    L9_2 = A0_2.update_perk_item
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L5_2 = L5_1.absolute_center
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_1.absolute_center
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.start_fly_item
  L9_2 = {}
  L9_2.widget = A1_2
  L9_2.start_pos = L5_2
  L9_2.end_pos = L6_2
  L10_2 = A2_2.id
  L9_2.id = L10_2
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_perk_delete
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L9_2.on_end = L10_2
  L7_2(L8_2, L9_2)
end

L12_1.do_perk_delete = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._tap_delegate
  L3_2 = L3_2.list_w
  L4_2 = L3_2
  L3_2 = L3_2.redrawItemAt
  L5_2 = A2_2.idx
  L5_2 = L5_2 - 1
  L3_2(L4_2, L5_2)
end

L12_1.on_perk_delete = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 0.4
  L3_2 = 0.1
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = Sandbox
    L2_3 = L2_3.mygui
    L2_3 = L2_3.RenderManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.renderLayout
    L4_3 = A1_3
    L5_3 = A0_3
    return L2_3(L3_3, L4_3, L5_3)
  end
  
  L5_2 = nil
  L6_2 = L4_2
  L7_2 = "ui/guild/clanwar/perk_small.layout"
  L8_2 = {}
  L9_2 = 40
  L10_2 = 40
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2 = L6_2
  L6_2 = L7_1.fill_clanwar_perk
  L7_2 = L5_2
  L8_2 = {}
  L9_2 = A1_2.id
  L8_2.id = L9_2
  L9_2 = {}
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2
  L6_2 = L5_2.render
  L6_2(L7_2)
  L6_2 = L5_2.image
  L7_2 = {}
  L8_2 = L5_2.width
  L8_2 = L8_2 / 2
  L9_2 = L5_2.height
  L9_2 = L9_2 / 2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.Hotspot = L7_2
  L7_2 = L10_1.play
  L8_2 = {}
  L9_2 = A1_2.start_pos
  L8_2.start_pos = L9_2
  L9_2 = A1_2.end_pos
  L8_2.end_pos = L9_2
  L8_2.icon = L6_2
  L8_2.modal = A0_2
  L8_2.count = 1
  L8_2.time = L2_2
  L8_2.hide_time = L3_2
  L8_2.fade = false
  L9_2 = {}
  L10_2 = 0
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.delta = L9_2
  
  function L9_2()
    local L0_3, L1_3
    L0_3 = A1_2.on_end
    if L0_3 then
      L0_3 = A1_2.on_end
      L0_3()
    end
  end
  
  L8_2.on_end = L9_2
  L7_2(L8_2)
end

L12_1.start_fly_item = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  if L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - A1_2
    A0_2.time = L2_2
    L2_2 = A0_2.time
    if L2_2 <= 0 then
      L2_2 = A0_2.time
      L2_2 = L2_2 + 1
      A0_2.time = L2_2
      L3_2 = A0_2
      L2_2 = A0_2.update_timer
      L2_2(L3_2)
    end
  end
end

L12_1.update = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.end_time
  L4_2 = L4_2 - L3_2
  if L4_2 < 0 then
    L4_2 = 0
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
  end
  L5_2 = 10
  if L4_2 > L5_2 then
    L6_2 = "#ffffff"
    if L6_2 then
      goto lbl_22
    end
  end
  L6_2 = "#ff0000"
  ::lbl_22::
  L7_2 = L6_2
  L8_2 = L6_1.timediff_tostring
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 .. L8_2
  L1_2.caption = L7_2
end

L12_1.update_timer = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L8_1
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

L12_1.show_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = {}
  A0_2.approve_perks = L3_2
  L3_2 = ipairs
  L4_2 = A0_2.choosen
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L8_2 = L2_2[L8_2]
    if not L8_2 then
      L9_2 = {}
      L10_2 = L7_2.id
      L9_2.id = L10_2
      L9_2.l = 1
      L8_2 = L9_2
      L9_2 = L7_2.id
      L2_2[L9_2] = L8_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.approve_perks
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = L8_2.l
      L9_2 = L9_2 + 1
      L8_2.l = L9_2
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = A0_2.approve_perks
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L12_1.on_apply_MouseButtonClick = L13_1
return L12_1
