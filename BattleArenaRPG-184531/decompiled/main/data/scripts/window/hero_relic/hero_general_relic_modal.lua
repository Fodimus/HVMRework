local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.relic_cell"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.parent_visible = true
L8_1.name = "hero_general_relic_wnd"
L9_1 = "#91fe1d"
L10_1 = "#fbc731"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/hero_relic/setup_relics_window.layout"
  L2_2 = A1_2.id
  A0_2._relic_id = L2_2
  L2_2 = A1_2.hero_id
  A0_2._hero_id = L2_2
  L2_2 = A1_2.tag
  A0_2._tag = L2_2
  A0_2.slot_id = 0
end

L8_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L8_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2._hero_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L8_1.get_hero_model = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "socket_cell"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "drop_relic_cell"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "unlock_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "coins_label"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "equip_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "deuse_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "core_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "title_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "info"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "descr_label"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.caption = ""
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "title_lb"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.caption = ""
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "descr_labe_bottoml"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.caption = ""
end

L8_1.hide_all_elements = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.hide_all_elements
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg_art"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/actions/relic_chain_general_slot.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.dump
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_equipped_state
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L8_1.setup_window = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "wnd_caption"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.get_relic_name
  L4_2 = A0_2._relic_id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "socket_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "drop_relic_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.changeWidgetSkin
  L8_2 = "nx_relic_51"
  L6_2(L7_2, L8_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = 51
  L8_2 = 51
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L4_2.left
  L7_2 = L7_2 + 1
  L8_2 = L4_2.top
  L8_2 = L8_2 + 1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L5_2.visible = true
  L6_2 = L7_1.fill_layout
  L7_2 = L5_2
  L8_2 = {}
  L9_2 = A0_2._relic_id
  L8_2.id = L9_2
  L9_2 = A0_2._tag
  L8_2.tag = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = L3_1.get_relic_descr
  L7_2 = A0_2._relic_id
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "descr_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = "#969696"
  L9_2 = TRSTR
  L9_2 = L9_2["guild.description"]
  L10_2 = "#ffffff"
  L11_2 = [[


]]
  L12_2 = L6_2
  L13_2 = [[


]]
  L14_2 = "#0fe7ff"
  L15_2 = L3_1.get_relic_effect_descr
  L16_2 = A0_2._relic_id
  L15_2 = L15_2(L16_2)
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "deuse_btn"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.changeWidgetSkin
  L10_2 = "nx_common_gold_button"
  L8_2(L9_2, L10_2)
  L7_2.visible = true
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "deuse_caption"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L9_2 = L9_2["inventory.relic.remove_caption"]
  L8_2.caption = L9_2
end

L8_1.fill_equipped_state = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L2_1.instance
  L3_2 = L6_1.use_relic
  L4_2 = {}
  L5_2 = A0_2.slot_id
  L4_2.slot_id = L5_2
  L5_2 = A0_2._hero_id
  L4_2.hero_id = L5_2
  L4_2.relic_id = nil
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L5_1.drop_rewards_widget
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "drop_relic_cell"
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2, L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = {}
    L5_2 = "unequip_hero"
    L6_2 = A0_2._hero_id
    L4_2.k1 = L6_2
    L6_2 = A0_2.slot_id
    L4_2.k2 = L6_2
    L4_2[1] = L5_2
    L5_2 = application
    L5_2 = L5_2.stat
    L6_2 = L5_2
    L5_2 = L5_2.receive
    L7_2 = {}
    L7_2.currency = "items"
    L7_2.amount = 1
    L7_2.mechanics = L4_2
    L8_2 = L2_2.model
    L8_2 = L8_2.inventory
    L9_2 = L8_2
    L8_2 = L8_2.get_relic_count
    L10_2 = A0_2._relic_id
    L11_2 = A0_2._tag
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L7_2.value = L8_2
    L8_2 = A0_2._relic_id
    L7_2.item_id = L8_2
    L7_2.currency_sub_type = "relic"
    L5_2(L6_2, L7_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.close
  L4_2(L5_2)
end

L8_1.on_deuse_btn_MouseButtonClick = L11_1
return L8_1
