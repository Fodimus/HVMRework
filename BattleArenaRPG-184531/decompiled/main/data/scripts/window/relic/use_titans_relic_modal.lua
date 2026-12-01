local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.relic.use_relic_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.relic_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.inventory.modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.context"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "use_titans_relic_on_titan_modal"
L10_1 = L4_1.update_empty_not
L9_1.update_empty_not = L10_1
L10_1 = L4_1.update_items
L9_1.update_items = L10_1
L10_1 = L0_1.class
L11_1 = require
L12_1 = "window.inventory.titans_relics_page"
L11_1, L12_1 = L11_1(L12_1)
L10_1 = L10_1(L11_1, L12_1)
L10_1.line_layout = "ui/relic/use_relic_cell.layout"

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_item_count
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.fill_layout
  L5_2 = A1_2
  L6_2 = {}
  L7_2 = A2_2.id
  L6_2.id = L7_2
  L6_2.amount = L3_2
  L7_2 = A2_2.tag
  L6_2.tag = L7_2
  L7_2 = nil
  L8_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2)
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
    L7_2 = "tag_text"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L7_2 = "heroes_info.filter_element_"
    L8_2 = A2_2.tag
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L5_2.caption = L6_2
  end
end

L10_1.update_item_layout = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L8_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.get_titans_relics
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_1.can_use_relic
    L9_2 = A0_2.window
    L9_2 = L9_2._tags
    L10_2 = L7_2.tag
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.can_use = L8_2
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  L5_2 = L7_1.can_use_relic_comp
  L3_2(L4_2, L5_2)
  return L2_2
end

L10_1.get_inventory_relics = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = {}
  return L1_2, L2_2
end

L10_1.get_used_relics = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.on_item_selected
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_use"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.can_use
  L2_2.stateSelected = L3_2
end

L10_1.on_item_selected = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.do_use_item
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.do_use_item = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/relic/use_window.layout"
  A0_2._hero_id = A1_2
  L2_2 = {}
  A0_2._list_delagate = L2_2
  L2_2 = {}
  L2_2.type = "titans_relics"
  A0_2.category = L2_2
  L2_2 = L5_1.units
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.element
  A0_2._tags = L3_2
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L10_1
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
  L5_2 = L7_1.get_titan_name
  L6_2 = A0_2._hero_id
  L5_2 = L5_2(L6_2)
  L3_2.hero_name = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = L3_1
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
  A0_2.notification_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_empty_not
  L1_2(L2_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.can_use
  if not L2_2 then
    L2_2 = A0_2.notification_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "item_use"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L7_1.get_titans_relic_usage
    L6_2 = A1_2.tag
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    return
  end
  L2_2 = L8_1.instance
  L3_2 = L6_1.use_relic
  L4_2 = {}
  L5_2 = A0_2._hero_id
  L4_2.hero_id = L5_2
  L5_2 = A1_2.id
  L4_2.relic_id = L5_2
  L5_2 = A1_2.tag
  L4_2.relic_tag = L5_2
  L4_2.slot_id = 0
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L4_2 = {}
  L5_2 = "equip_titan"
  L6_2 = A0_2._hero_id
  L4_2.k1 = L6_2
  L4_2[1] = L5_2
  L5_2 = L7_1.spent_titans_relic_stat
  L6_2 = {}
  L7_2 = A1_2.id
  L6_2.id = L7_2
  L6_2.amount = 1
  L7_2 = L2_2.model
  L7_2 = L7_2.inventory
  L8_2 = L7_2
  L7_2 = L7_2.get_titans_relic_count
  L9_2 = A1_2.id
  L10_2 = A1_2.tag
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.value = L7_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.close
  L5_2(L6_2)
end

L9_1.do_use_item = L11_1
return L9_1
