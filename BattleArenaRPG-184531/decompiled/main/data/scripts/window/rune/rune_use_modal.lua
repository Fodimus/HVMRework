local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.inventory.modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rune_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.message_box"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "rune_use_modal"
L12_1 = L4_1.update_empty_not
L11_1.update_empty_not = L12_1
L12_1 = L4_1.update_items
L11_1.update_items = L12_1
L12_1 = L0_1.class
L13_1 = require
L14_1 = "window.inventory.runes_page"
L13_1, L14_1 = L13_1(L14_1)
L12_1 = L12_1(L13_1, L14_1)
L12_1.line_layout = "ui/rune/use_cell_runes.layout"

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2._slot_def
  A0_2._slot_def = L3_2
  L3_2 = A1_2._current_rune
  A0_2._current_rune = L3_2
  A0_2.layout = "ui/rune/use_rune_info_panel.layout"
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.get_runes
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.filter
  L4_2 = L2_2
  
  function L5_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.def
    L1_3 = L1_3.type
    L2_3 = A0_2._slot_def
    L2_3 = L2_3.rune_type
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = false
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._current_rune
    if L9_2 then
      L9_2 = A0_2._current_rune
      L9_2 = L9_2.id
      L10_2 = L8_2.id
      if L9_2 == L10_2 then
        L9_2 = A0_2._current_rune
        L9_2 = L9_2.level
        L10_2 = L8_2.level
        if L9_2 == L10_2 then
          L3_2 = true
          L8_2.priority = true
      end
    end
    else
      L8_2.can_use = true
    end
  end
  L4_2 = A0_2._current_rune
  if L4_2 and not L3_2 then
    L4_2 = A0_2._current_rune
    L4_2.priority = true
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L2_2
    L6_2 = A0_2._current_rune
    L4_2(L5_2, L6_2)
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L2_2
  L6_2 = L3_1.common_rune_comp
  L4_2(L5_2, L6_2)
  return L2_2
end

L12_1.get_inventory_runes = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = {}
  return L1_2
end

L12_1.get_used_runes = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_item_count
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L5_1.fill_layout
  L5_2 = A1_2
  L6_2 = {}
  L7_2 = A2_2.id
  L6_2.id = L7_2
  L6_2.amount = L3_2
  L7_2 = A2_2.level
  L6_2.level = L7_2
  L7_2 = {}
  L7_2.selected = true
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "reason_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.can_use
  L5_2 = not L5_2
  L4_2.visible = L5_2
  L5_2 = L4_2.visible
  if L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "used_text"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["hero_info.owner_tab.choosed"]
    L5_2.caption = L6_2
  end
end

L12_1.update_item_layout = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2._selected_item = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.get_rune_name
  L4_2 = A1_2.id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = L5_1.fill_layout
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rune"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.id = L5_2
  L5_2 = A1_2.level
  L4_2.level = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_rune_count
  L4_2 = A1_2.id
  L5_2 = A1_2.level
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.quality
  L4_2 = L9_1.runes_rank_up
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L4_2 = L4_2.max_level
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_count"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L7_1.int_to_string
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_level"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.level
  L7_2 = "/"
  L8_2 = L4_2
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "description_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1.get_rune_descr
  L7_2 = {}
  L8_2 = A1_2.id
  L7_2.id = L8_2
  L8_2 = A1_2.level
  L7_2.level = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_use"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_update"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = true
  L6_2.stateSelected = true
  L7_2 = L2_1.instance
  L7_2 = L7_2.available
  L8_2 = L7_2
  L7_2 = L7_2.reset_rune_new
  L9_2 = A1_2.id
  L10_2 = A1_2.level
  L7_2(L8_2, L9_2, L10_2)
  L5_2.visible = true
  L8_2 = L5_2
  L7_2 = L5_2.changeWidgetSkin
  L9_2 = A1_2.can_use
  if L9_2 then
    L9_2 = "nx_common_gray_green_button"
    if L9_2 then
      goto lbl_88
    end
  end
  L9_2 = "nx_common_gray_gold_button"
  ::lbl_88::
  L7_2(L8_2, L9_2)
  L5_2.stateSelected = true
  L7_2 = A1_2.can_use
  if L7_2 then
    L7_2 = TRSTR
    L7_2 = L7_2["rune.use"]
    if L7_2 then
      goto lbl_99
    end
  end
  L7_2 = TRSTR
  L7_2 = L7_2["rune.deuse"]
  ::lbl_99::
  L5_2.caption = L7_2
  L7_2 = A0_2.window
  L8_2 = L7_2
  L7_2 = L7_2.update_notifications
  L7_2(L8_2)
  L7_2 = A0_2.window
  L7_2 = L7_2.scene
  if L7_2 then
    L7_2 = A0_2.window
    L7_2 = L7_2.scene
    L7_2 = L7_2.update_new
    if L7_2 then
      L7_2 = A0_2.window
      L7_2 = L7_2.scene
      L8_2 = L7_2
      L7_2 = L7_2.update_new
      L7_2(L8_2)
    end
  end
end

L12_1.on_item_selected = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._locked
  if L1_2 then
    return
  end
  L1_2 = A0_2._selected_item
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.do_use_item
    L3_2 = A0_2._selected_item
    L1_2(L2_2, L3_2)
  end
end

L12_1.on_item_use_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.can_use
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      A0_2._locked = true
      L0_3 = "ok"
      L1_3 = A1_2.level
      if L1_3 == 1 then
        L1_3 = L10_1.show_and_wait
        L2_3 = {}
        L3_3 = TRSTR
        L3_3 = L3_3["rune.alert.text"]
        L2_3.text = L3_3
        L3_3 = {}
        L4_3 = TRSTR
        L4_3 = L4_3["rune.alert.aply"]
        L3_3.text = L4_3
        L2_3.ok = L3_3
        L3_3 = {}
        L4_3 = TRSTR
        L4_3 = L4_3.cancel
        L3_3.caption = L4_3
        L3_3.red = true
        L2_3.cancel = L3_3
        L1_3 = L1_3(L2_3)
        L0_3 = L1_3
      end
      if L0_3 == "ok" then
        L1_3 = A0_2.window
        L2_3 = L1_3
        L1_3 = L1_3.do_use_item
        L3_3 = A1_2
        L1_3(L2_3, L3_3)
      end
      A0_2._locked = nil
    end
    
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.do_use_item
    L4_2 = {}
    L2_2(L3_2, L4_2)
  end
end

L12_1.do_use_item = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/rune/rune_use_window.layout"
  L2_2 = A1_2.hero_def
  L2_2 = L2_2.id
  A0_2._hero_id = L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2._hero_id
  L2_2 = L2_2[L3_2]
  A0_2._hero_model = L2_2
  L2_2 = A1_2.slot_def
  A0_2._slot_def = L2_2
  L2_2 = A0_2._hero_model
  L3_2 = L2_2
  L2_2 = L2_2.get_runes
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._slot_def
  L3_2 = L3_2.slot_id
  L3_2 = L2_2[L3_2]
  A0_2._current_rune = L3_2
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L12_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2._page = L1_2
  L1_2 = A0_2._page
  L2_2 = L1_2
  L1_2 = L1_2.on_show
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["relic.use_for_hero"]
  L5_2 = L3_1.get_hero_name
  L6_2 = A0_2._hero_id
  L5_2 = L5_2(L6_2)
  L3_2.hero_name = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_empty_not
  L1_2(L2_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_items
  L1_2(L2_2)
end

L11_1.on_show_modal = L13_1

function L13_1(A0_2)
  local L1_2
end

L11_1.update_notifications = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2._page
  return L1_2
end

L11_1.get_active_page = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L6_1.use_rune
  L3_2 = {}
  L4_2 = A0_2._hero_id
  L3_2.hero_id = L4_2
  L4_2 = A1_2.id
  L3_2.id = L4_2
  L4_2 = A1_2.level
  L3_2.level = L4_2
  L4_2 = A0_2._slot_def
  L4_2 = L4_2.slot_id
  L3_2.slot = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_2.drop_rune
  if L3_2 then
    A0_2.drop_rune = true
    L3_2 = L3_1.stat_rewards
    L4_2 = {}
    L5_2 = {}
    L6_2 = L2_2.drop_rune
    L5_2.id = L6_2
    L5_2.amount = 1
    L6_2 = L8_1.reward_type
    L6_2 = L6_2.rune
    L5_2.type = L6_2
    L4_2[1] = L5_2
    L5_2 = {}
    L6_2 = "unequip_hero"
    L7_2 = A0_2._hero_id
    L5_2.k1 = L7_2
    L5_2[1] = L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = L2_2.equip_rune
  if L3_2 then
    A0_2.equip_rune = true
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.send_event
    L5_2 = "spent"
    L6_2 = {}
    L6_2.mechanics = "equip_hero"
    L7_2 = A0_2._hero_id
    L6_2.k1 = L7_2
    L6_2.type = "items"
    L6_2.sub_type = "rune"
    L7_2 = L2_2.equip_rune
    L6_2.item = L7_2
    L6_2.count = 1
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = ui_event_sound
  L4_2 = "use_relic"
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L11_1.do_use_item = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L13_1
return L11_1
