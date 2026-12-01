local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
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
L6_1 = "ui.resource_drop_label"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.relic_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.constants"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.hero_relic.rules"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.effects"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.parent_visible = true
L15_1.name = "setup_hero_relic_wnd"
L16_1 = {}
L17_1 = "improve_relic_socket"
L16_1[1] = L17_1
L17_1 = "#91fe1d"
L18_1 = "#fbc731"
L19_1 = "#969696"

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L15_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/hero_relic/setup_relics_window.layout"
  A0_2._slot_id = A2_2
  A0_2._hero_id = A1_2
  A0_2._sacrifice_item = nil
end

L15_1._init = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L5_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "coins_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._coins_label = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "effect_animation"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  A0_2.animation_container = L2_2
  L2_2 = A0_2.animation_container
  L1_2.object = L2_2
  L2_2 = L14_1.show_reward
  L3_2 = {}
  L4_2 = A0_2.animation_container
  L3_2.container = L4_2
  L4_2 = A0_2.thread
  L3_2.thread = L4_2
  L2_2 = L2_2(L3_2)
  A0_2.show_unlock_effect = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "socket_cell"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.inheritsPick = false
end

L15_1.on_show = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2._hero_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L15_1.get_hero_model = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.state = nil
  A0_2._slot_data = nil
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

L15_1.hide_all_elements = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L4_2 = "gamedata/art/actions/relic_chain_slot.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.relics_chain
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L3_2.relics_slots
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = A0_2._slot_id
  L6_2 = L5_2[L6_2]
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L6_2.quality
  if L7_2 then
    L7_2 = L6_2.quality
    if 0 < L7_2 then
      A0_2._slot_data = L6_2
      L7_2 = L0_1.ifind
      L8_2 = L4_2
      
      function L9_2(A0_3)
        local L1_3, L2_3
        L1_3 = A0_3.slot
        L2_3 = A0_2._slot_id
        L1_3 = L1_3 == L2_3
        return L1_3
      end
      
      L7_2, L8_2 = L7_2(L8_2, L9_2)
      if L8_2 then
        L10_2 = A0_2
        L9_2 = A0_2.fill_equipped_state
        L11_2 = L8_2
        L12_2 = L3_2
        L9_2(L10_2, L11_2, L12_2)
      else
        L10_2 = A0_2
        L9_2 = A0_2.fill_empty_state
        L9_2(L10_2)
      end
  end
  else
    L8_2 = A0_2
    L7_2 = A0_2.fill_broken_state
    L7_2(L8_2)
  end
end

L15_1.setup_window = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  A0_2.state = "equipped"
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "wnd_caption"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = ""
  L4_2 = A0_2._slot_data
  if not L4_2 then
    return
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "socket_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L5_2 = A0_2._slot_data
  L5_2 = L5_2.quality
  L6_2 = L9_1.fill_socket_slot_relic
  L7_2 = L4_2
  L8_2 = {}
  L9_2 = A1_2.id
  L8_2.id = L9_2
  L9_2 = A1_2.tag
  L8_2.tag = L9_2
  L8_2.quality = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L3_1.get_relic_name
  L7_2 = A1_2.id
  L6_2 = L6_2(L7_2)
  L3_2.caption = L6_2
  L7_2 = L3_1.get_relic_descr
  L8_2 = A1_2.id
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "descr_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = "#969696"
  L10_2 = TRSTR
  L10_2 = L10_2["guild.description"]
  L11_2 = "#ffffff"
  L12_2 = [[


]]
  L13_2 = L7_2
  L14_2 = [[


]]
  L15_2 = "#0fe7ff"
  L16_2 = L3_1.get_relic_effect_descr
  L17_2 = A1_2.id
  L16_2 = L16_2(L17_2)
  L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
  L8_2.caption = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "deuse_btn"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = true
end

L15_1.fill_equipped_state = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.state = "empty"
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "wnd_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.caption = ""
  L2_2 = A0_2._slot_data
  if not L2_2 then
    return
  end
  L2_2 = TRSTR
  L2_2 = L2_2["relic_slot.empty_caption"]
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "socket_cell"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = A0_2._slot_data
  L3_2 = L3_2.quality
  L4_2 = L9_1.empty_socket_slot
  L5_2 = L2_2
  L6_2 = {}
  L6_2.unlocked = true
  L6_2.quality = L3_2
  L7_2 = L2_1.instance
  L7_2 = L7_2.available
  L8_2 = L7_2
  L7_2 = L7_2.has_relic_for_socket
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.has_relic = L7_2
  L6_2.show_plus = true
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "descr_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "#969696"
  L6_2 = TRSTR
  L6_2 = L6_2["inventory.relic.empty"]
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "descr_labe_bottoml"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "#ffe21d"
  L6_2 = TRSTR
  L6_2 = L6_2["relic_socket.equip_descr_text"]
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "equip_btn"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
end

L15_1.fill_empty_state = L20_1
L20_1 = {}
L20_1[1] = 5
L20_1[2] = 6
L20_1[3] = 7

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  A0_2.state = "broken"
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "wnd_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["relic_slot.broken_caption"]
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "coins_label"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L2_2 = L2_1.instance
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "socket_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "unlock_btn"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "core_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "title_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "title_lb"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.visible = false
  L3_2.visible = true
  L9_2 = L4_2
  L8_2 = L4_2.changeWidgetSkin
  L10_2 = "nx_common_gray_gold_button"
  L8_2(L9_2, L10_2)
  L4_2.visible = true
  L4_2.stateSelected = false
  L8_2 = TRSTR
  L8_2 = L8_2["relic_socket.unlock_slot"]
  L4_2.caption = L8_2
  L5_2.visible = true
  L7_2.caption = ""
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "descr_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L9_2 = L9_2["unlock_relic_slot.choose_core"]
  L8_2.caption = L9_2
  L8_2 = L4_1
  L9_2 = L8_2
  L8_2 = L8_2.get_items_by_category
  L10_2 = L12_1.item_category_types
  L10_2 = L10_2.relic_core
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L10_2 = ipairs
  L11_2 = L20_1
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = ipairs
    L16_2 = L8_2 or L16_2
    if not L8_2 then
      L16_2 = {}
    end
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L19_2.quality
      if L20_2 == L14_2 then
        L9_2[L14_2] = L19_2
      end
    end
  end
  L10_2 = 1
  L11_2 = 3
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L15_2 = L5_2
    L14_2 = L5_2.findWidget
    L16_2 = "cell_"
    L17_2 = L13_2
    L16_2 = L16_2 .. L17_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L20_1[L13_2]
    if not L15_2 then
      L15_2 = L20_1[1]
    end
    L16_2 = L9_2[L15_2]
    if L14_2 and L16_2 then
      L18_2 = L14_2
      L17_2 = L14_2.findWidget
      L19_2 = "cell_bg"
      L17_2 = L17_2(L18_2, L19_2)
      L19_2 = L14_2
      L18_2 = L14_2.findWidget
      L20_2 = "core_title"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = TRSTR
      L20_2 = "core_"
      L21_2 = L15_2
      L22_2 = ".name"
      L20_2 = L20_2 .. L21_2 .. L22_2
      L19_2 = L19_2[L20_2]
      L18_2.caption = L19_2
      L20_2 = L14_2
      L19_2 = L14_2.findWidget
      L21_2 = "core_icon"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = application
      L20_2 = L20_2.resources
      L21_2 = L20_2
      L20_2 = L20_2.GetDelayedImage
      L22_2 = "gamedata/art/common/hero_relic/core_"
      L23_2 = L15_2
      L24_2 = ".nxi"
      L22_2 = L22_2 .. L23_2 .. L24_2
      L20_2 = L20_2(L21_2, L22_2)
      L19_2.image = L20_2
      L21_2 = L14_2
      L20_2 = L14_2.findWidget
      L22_2 = "core_counter"
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = 1
      L22_2 = L2_2.model
      L22_2 = L22_2.inventory
      L23_2 = L22_2
      L22_2 = L22_2.get_items_count
      L24_2 = L16_2.id
      L22_2 = L22_2(L23_2, L24_2)
      if L21_2 > L22_2 then
        L23_2 = L3_1.colors
        L23_2 = L23_2.insufficient
        if L23_2 then
          goto lbl_136
        end
      end
      L23_2 = ""
      ::lbl_136::
      L24_2 = L23_2
      L25_2 = L22_2
      L26_2 = "/"
      L27_2 = L21_2
      L24_2 = L24_2 .. L25_2 .. L26_2 .. L27_2
      L20_2.caption = L24_2
      if L21_2 > L22_2 then
        L24_2 = 3
        if L24_2 then
          goto lbl_148
        end
      end
      L24_2 = 1
      ::lbl_148::
      L25_2 = A0_2._sacrifice_item
      if L25_2 then
        L25_2 = A0_2._sacrifice_item
        L25_2 = L25_2.quality
        if L25_2 == L15_2 then
          L24_2 = 2
        end
      end
      L17_2.multistate = L24_2
      L26_2 = L14_2
      L25_2 = L14_2.findWidget
      L27_2 = "core_plus"
      L25_2 = L25_2(L26_2, L27_2)
      L26_2 = L24_2 == 3
      L25_2.visible = L26_2
      L26_2 = L17_1
      L25_2.colour = L26_2
    end
  end
  L10_2 = A0_2._sacrifice_item
  if L10_2 then
    L10_2 = A0_2._sacrifice_item
    L10_2 = L10_2.quality
    L11_2 = L9_1.empty_socket_slot
    L12_2 = L3_2
    L13_2 = {}
    L13_2.unlocked = false
    L13_2.frame = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = L4_1.relic_chain_slots
    L11_2 = L11_2.by_id
    L12_2 = A0_2._slot_id
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2.slot
    L12_2 = L12_2.by_quality
    L12_2 = L12_2[L10_2]
    if not L12_2 then
      L12_2 = {}
    end
    L13_2 = L12_2.unlock_price
    if L13_2 then
      L14_2 = L2_2.model
      L14_2 = L14_2.user
      L14_2 = L14_2.resources
      L14_2 = L14_2.relic_socket_coins
      if L13_2 > L14_2 then
        L15_2 = L3_1.colors
        L15_2 = L15_2.insufficient
        if L15_2 then
          goto lbl_203
        end
      end
      L15_2 = "#ffffff"
      ::lbl_203::
      if L13_2 < L14_2 then
        L17_2 = L4_2
        L16_2 = L4_2.changeWidgetSkin
        L18_2 = "nx_common_animated_gold_button"
        L16_2(L17_2, L18_2)
      else
        L16_2 = L13_2 <= L14_2
        L4_2.stateSelected = L16_2
      end
      L16_2 = L0_1.format
      L17_2 = {}
      L18_2 = TRSTR
      L18_2 = L18_2["relic_socket.unlock_slot_price"]
      L19_2 = L15_2
      L20_2 = L10_1.int_to_string
      L21_2 = L13_2
      L20_2 = L20_2(L21_2)
      L21_2 = "#ffffff "
      L22_2 = TRSTR
      L22_2 = L22_2.icon_relic_socket_coins
      L19_2 = L19_2 .. L20_2 .. L21_2 .. L22_2
      L17_2.price = L19_2
      L17_2[1] = L18_2
      L16_2 = L16_2(L17_2)
      L4_2.caption = L16_2
    end
    L6_2.visible = true
    L14_2 = L3_1.quality_to_color
    L15_2 = L10_2
    L14_2 = L14_2(L15_2)
    L15_2 = L3_1.quality_to_name
    L16_2 = L10_2
    L15_2 = L15_2(L16_2)
    L14_2 = L14_2 .. L15_2
    L7_2.caption = L14_2
  else
    L10_2 = L9_1.empty_socket_slot
    L11_2 = L3_2
    L12_2 = {}
    L12_2.unlocked = false
    L10_2(L11_2, L12_2)
  end
  L11_2 = L3_2
  L10_2 = L3_2.findSkinWidget
  L12_2 = "lock"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.visible = true
end

L15_1.fill_broken_state = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L7_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.show_popup = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._coins_label
  if L1_2 then
    L1_2 = A0_2._coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L15_1.on_close = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.state
  if L2_2 then
    L2_2 = A0_2.state
    if L2_2 == "empty" then
      L3_2 = A0_2
      L2_2 = A0_2.do_choose_equip_relic
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    else
      L2_2 = A0_2.state
      if L2_2 == "broken" then
        L2_2 = A0_2._sacrifice_item
        if L2_2 then
          L2_2 = A0_2._sacrifice_item
          L2_2 = L2_2.quality
          if L2_2 then
            goto lbl_22
          end
        end
        L2_2 = nil
        ::lbl_22::
        if L2_2 then
          L3_2 = L3_1.quality_to_color
          L4_2 = L2_2
          L3_2 = L3_2(L4_2)
          L4_2 = L3_1.quality_to_name
          L5_2 = L2_2
          L4_2 = L4_2(L5_2)
          L3_2 = L3_2 .. L4_2
          L4_2 = L0_1.format
          L5_2 = {}
          L6_2 = TRSTR
          L6_2 = L6_2.relic_socket_quality_descr
          L7_2 = L3_2
          L8_2 = "#ffffff"
          L7_2 = L7_2 .. L8_2
          L5_2.quality = L7_2
          L5_2[1] = L6_2
          L4_2 = L4_2(L5_2)
          L6_2 = A0_2
          L5_2 = A0_2.show_popup
          L7_2 = A1_2
          L8_2 = L4_2
          L5_2(L6_2, L7_2, L8_2)
        else
          L4_2 = A0_2
          L3_2 = A0_2.show_popup
          L5_2 = A1_2
          L6_2 = TRSTR
          L6_2 = L6_2["unlock_relic_slot.need_choose_core"]
          L3_2(L4_2, L5_2, L6_2)
        end
      end
    end
  end
end

L15_1.on_socket_cell_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2._sacrifice_item
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["unlock_relic_slot.need_choose_core"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = L2_1.instance
  L3_2 = L4_1.relic_chain_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2._slot_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.slot
  L4_2 = L4_2.by_quality
  L5_2 = A0_2._sacrifice_item
  L5_2 = L5_2.quality
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L4_2.unlock_price
  if not L5_2 then
    return
  end
  L6_2 = L2_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.relic_socket_coins
  if L5_2 > L6_2 then
    L7_2 = L11_1.need_more_relic_socket_coins
    L8_2 = {}
    L8_2.cost = L5_2
    L7_2(L8_2)
    return
  end
  L7_2 = L8_1.unlock_relic_slot
  L8_2 = {}
  L9_2 = A0_2._hero_id
  L8_2.hero_id = L9_2
  L9_2 = A0_2._slot_id
  L8_2.slot_id = L9_2
  L9_2 = A0_2._sacrifice_item
  L9_2 = L9_2.id
  L8_2.core_id = L9_2
  L7_2 = L7_2(L8_2)
  L9_2 = L2_2
  L8_2 = L2_2.execute
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = application
  L8_2 = L8_2.stat
  L9_2 = L8_2
  L8_2 = L8_2.spent
  L10_2 = {}
  L11_2 = L0_1.merge
  L12_2 = L16_1
  L13_2 = {}
  L14_2 = A0_2._slot_id
  L13_2.k1 = L14_2
  L14_2 = A0_2._sacrifice_item
  L14_2 = L14_2.quality
  L13_2.k2 = L14_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.mechanics = L11_2
  L10_2.currency = "relic_socket_coins"
  L10_2.amount = L5_2
  L11_2 = L2_2.model
  L11_2 = L11_2.user
  L11_2 = L11_2.resources
  L11_2 = L11_2.relic_socket_coins
  L10_2.value = L11_2
  L8_2(L9_2, L10_2)
  L8_2 = application
  L8_2 = L8_2.stat
  L9_2 = L8_2
  L8_2 = L8_2.spent
  L10_2 = {}
  L11_2 = L0_1.merge
  L12_2 = L16_1
  L13_2 = {}
  L14_2 = A0_2._slot_id
  L13_2.k1 = L14_2
  L14_2 = A0_2._sacrifice_item
  L14_2 = L14_2.quality
  L13_2.k2 = L14_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.mechanics = L11_2
  L10_2.currency = "item"
  L10_2.currency_sub_type = "relic_core"
  L10_2.amount = 1
  L11_2 = A0_2._sacrifice_item
  L11_2 = L11_2.id
  L10_2.item = L11_2
  L11_2 = L2_1.instance
  L11_2 = L11_2.model
  L11_2 = L11_2.inventory
  L12_2 = L11_2
  L11_2 = L11_2.get_items_count
  L13_2 = A0_2._sacrifice_item
  L13_2 = L13_2.id
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.value = L11_2
  L8_2(L9_2, L10_2)
  L8_2 = application
  L8_2 = L8_2.stat
  L9_2 = L8_2
  L8_2 = L8_2.send_event
  L10_2 = "new_relic_slot"
  L11_2 = {}
  L11_2.mechanics = "improve_relic_socket"
  L12_2 = A0_2._slot_id
  L11_2.k1 = L12_2
  L12_2 = A0_2._hero_id
  L11_2.item = L12_2
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = A0_2
  L8_2 = A0_2.setup_window
  L8_2(L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "socket_cell"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L10_2 = L8_2.width
  L10_2 = L10_2 * 0.5
  L11_2 = L8_2.height
  L11_2 = L11_2 * 0.5
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = A0_2.show_unlock_effect
  L11_2 = L10_2
  L10_2 = L10_2.show
  L12_2 = L9_2
  L13_2 = {}
  L13_2.scale = 0.5
  L10_2(L11_2, L12_2, L13_2)
end

L15_1.on_unlock_btn_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.do_choose_equip_relic
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L15_1.on_equip_btn_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = require
    L1_3 = "window.hero_relic.equip_socket_relic_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L2_3 = A0_2._hero_id
    L3_3 = A0_2._slot_id
    L4_3 = A0_2._choose_item
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = L1_3._accepted_item
    if L2_3 then
      L2_3 = L1_3._accepted_item
      L3_3 = L2_1.instance
      L4_3 = L8_1.use_relic
      L5_3 = {}
      L6_3 = A0_2._hero_id
      L5_3.hero_id = L6_3
      L6_3 = L2_3.id
      L5_3.relic_id = L6_3
      L6_3 = L2_3.tag
      L5_3.relic_tag = L6_3
      L6_3 = A0_2._slot_id
      L5_3.slot_id = L6_3
      L4_3 = L4_3(L5_3)
      L6_3 = L3_3
      L5_3 = L3_3.execute
      L7_3 = L4_3
      L5_3 = L5_3(L6_3, L7_3)
      if not L5_3 then
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.setup_window
        L5_3(L6_3)
        return
      end
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.setup_window
      L5_3(L6_3)
      L5_3 = {}
      L6_3 = "equip_hero"
      L7_3 = A0_2._hero_id
      L5_3.k1 = L7_3
      L7_3 = A0_2._slot_id
      L5_3.k2 = L7_3
      L5_3[1] = L6_3
      L6_3 = L3_1.spent_relic_stat
      L7_3 = {}
      L8_3 = L2_3.id
      L7_3.id = L8_3
      L7_3.amount = 1
      L8_3 = L3_3.model
      L8_3 = L8_3.inventory
      L9_3 = L8_3
      L8_3 = L8_3.get_relic_count
      L10_3 = L2_3.id
      L11_3 = L2_3.tag
      L8_3 = L8_3(L9_3, L10_3, L11_3)
      L7_3.value = L8_3
      L8_3 = L5_3
      L6_3(L7_3, L8_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.do_choose_equip_relic = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.relics_chain
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L3_2.relics_slots
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L0_1.ifind
  L7_2 = L4_2
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.slot
    L2_3 = A0_2._slot_id
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  if not L7_2 then
    return
  end
  L9_2 = A0_2
  L8_2 = A0_2.start_thread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = require
    L1_3 = "window.hero_relic.alert_deuse_relic_socket"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L1_3 = L1_3()
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = L1_3.accepted
    if L2_3 then
      L2_3 = L2_1.instance
      L3_3 = L8_1.use_relic
      L4_3 = {}
      L5_3 = A0_2._slot_id
      L4_3.slot_id = L5_3
      L5_3 = A0_2._hero_id
      L4_3.hero_id = L5_3
      L4_3.relic_id = nil
      L3_3 = L3_3(L4_3)
      L5_3 = L2_3
      L4_3 = L2_3.execute
      L6_3 = L3_3
      L4_3 = L4_3(L5_3, L6_3)
      if L4_3 then
        L4_3 = A0_2.root
        L5_3 = L4_3
        L4_3 = L4_3.findWidget
        L6_3 = "drop_relic_cell"
        L4_3 = L4_3(L5_3, L6_3)
        L5_3 = L9_1.fill_layout
        L6_3 = L4_3
        L7_3 = {}
        L8_3 = L7_2.id
        L7_3.id = L8_3
        L8_3 = L7_2.tag
        L7_3.tag = L8_3
        L5_3(L6_3, L7_3)
        L4_3.visible = true
        L5_3 = L6_1.drop_rewards_widget
        L6_3 = L4_3
        L5_3(L6_3)
        L4_3.visible = false
        L5_3 = {}
        L6_3 = "unequip_hero"
        L7_3 = A0_2._hero_id
        L5_3.k1 = L7_3
        L7_3 = A0_2._slot_id
        L5_3.k2 = L7_3
        L5_3[1] = L6_3
        L6_3 = application
        L6_3 = L6_3.stat
        L7_3 = L6_3
        L6_3 = L6_3.receive
        L8_3 = {}
        L8_3.currency = "items"
        L8_3.amount = 1
        L8_3.mechanics = L5_3
        L9_3 = L2_3.model
        L9_3 = L9_3.inventory
        L10_3 = L9_3
        L9_3 = L9_3.get_relic_count
        L11_3 = L7_2.id
        L12_3 = L7_2.tag
        L9_3 = L9_3(L10_3, L11_3, L12_3)
        L8_3.value = L9_3
        L9_3 = L7_2.id
        L8_3.item_id = L9_3
        L8_3.currency_sub_type = "relic"
        L6_3(L7_3, L8_3)
      end
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.setup_window
      L4_3(L5_3)
    end
  end
  
  L8_2(L9_2, L10_2)
end

L15_1.on_deuse_btn_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L15_1.on_info_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_core_click
  L4_2 = 1
  L2_2(L3_2, L4_2)
end

L15_1.on_cell_1_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_core_click
  L4_2 = 2
  L2_2(L3_2, L4_2)
end

L15_1.on_cell_2_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_core_click
  L4_2 = 3
  L2_2(L3_2, L4_2)
end

L15_1.on_cell_3_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.state
  if L2_2 ~= "broken" then
    return
  end
  L2_2 = L20_1[A1_2]
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "core_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "cell_"
  L7_2 = A1_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 and L2_2 then
    L5_2 = L4_1
    L6_2 = L5_2
    L5_2 = L5_2.get_items_by_category
    L7_2 = L12_1.item_category_types
    L7_2 = L7_2.relic_core
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = nil
    L7_2 = ipairs
    L8_2 = L5_2 or L8_2
    if not L5_2 then
      L8_2 = {}
    end
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.quality
      if L12_2 == L2_2 then
        L6_2 = L11_2
        break
      end
    end
    if L6_2 then
      L7_2 = L2_1.instance
      L8_2 = L7_2.model
      L8_2 = L8_2.inventory
      L9_2 = L8_2
      L8_2 = L8_2.get_items_count
      L10_2 = L6_2.id
      L8_2 = L8_2(L9_2, L10_2)
      if 1 <= L8_2 then
        A0_2._sacrifice_item = L6_2
        L10_2 = A0_2
        L9_2 = A0_2.fill_broken_state
        L9_2(L10_2)
      else
        L9_2 = L3_1.quality_to_color
        L10_2 = L2_2
        L9_2 = L9_2(L10_2)
        L10_2 = L3_1.quality_to_name
        L11_2 = L2_2
        L10_2 = L10_2(L11_2)
        L11_2 = "#ffffff"
        L9_2 = L9_2 .. L10_2 .. L11_2
        L10_2 = L0_1.format
        L11_2 = {}
        L12_2 = TRSTR
        L12_2 = L12_2["unlock_relic_slot.find_core"]
        L13_2 = TRSTR
        L14_2 = "core_"
        L15_2 = L2_2
        L16_2 = ".name"
        L14_2 = L14_2 .. L15_2 .. L16_2
        L13_2 = L13_2[L14_2]
        L11_2.core = L13_2
        L13_2 = L9_2
        L14_2 = "#ffffff"
        L13_2 = L13_2 .. L14_2
        L11_2.quality = L13_2
        L11_2[1] = L12_2
        L10_2 = L10_2(L11_2)
        L12_2 = A0_2
        L11_2 = A0_2.show_popup
        L13_2 = L4_2
        L14_2 = L10_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

L15_1.on_core_click = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = TRSTR
  L2_2 = L2_2["relic_socket_coins.name"]
  L3_2 = "\n"
  L4_2 = TRSTR
  L4_2 = L4_2["relic_socket_coins.lable_descr"]
  L2_2 = L2_2 .. L3_2 .. L4_2
  L4_2 = A0_2
  L3_2 = A0_2.show_popup
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.on_coins_label_MouseButtonClick = L21_1
return L15_1
