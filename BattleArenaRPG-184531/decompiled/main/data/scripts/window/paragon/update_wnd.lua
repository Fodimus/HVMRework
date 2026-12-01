local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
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
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.resource_drop_label"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.attribs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.string"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.actions"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.scene_manager"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.commands"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.anim.counter"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.message_box"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.paragon.convert_paragon_mana_modal"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L1_1
L18_1 = L18_1(L19_1)
L18_1.name = "paragon.update_wnd.hero"
L19_1 = {}
L20_1 = {}
L20_1.n = 1
L20_1.from = 0
L20_1.to = 30
L21_1 = {}
L21_1.n = 2
L21_1.from = 30
L21_1.to = 60
L22_1 = {}
L22_1.n = 3
L22_1.from = 60
L22_1.to = 90
L23_1 = {}
L23_1.n = 4
L23_1.from = 90
L23_1.to = 120
L24_1 = {}
L24_1.n = 5
L24_1.from = 120
L24_1.to = 150
L25_1 = {}
L25_1.n = 6
L25_1.from = 150
L25_1.to = 180
L26_1 = {}
L26_1.n = 7
L26_1.from = 180
L26_1.to = 210
L26_1.is_big = true
L27_1 = {}
L27_1.n = 8
L27_1.from = 210
L27_1.to = 240
L27_1.is_big = true
L28_1 = {}
L28_1.n = 9
L28_1.from = 240
L28_1.to = 270
L28_1.is_big = true
L19_1[1] = L20_1
L19_1[2] = L21_1
L19_1[3] = L22_1
L19_1[4] = L23_1
L19_1[5] = L24_1
L19_1[6] = L25_1
L19_1[7] = L26_1
L19_1[8] = L27_1
L19_1[9] = L28_1
L20_1 = 6

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L18_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/paragon/update_wnd.layout"
  A0_2.heroes_list = A2_2
  L4_2 = A0_2
  L3_2 = A0_2.select_hero
  L5_2 = assert
  L6_2 = L0_1.ifind
  L7_2 = A0_2.heroes_list
  
  function L8_2(A0_3)
    local L1_3
    L1_3 = A1_2
    L1_3 = A0_3 == L1_3
    return L1_3
  end
  
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L18_1._init = L21_1

function L21_1(A0_2, A1_2)
  local L2_2
  A0_2.hero_index = A1_2
  L2_2 = A0_2.heroes_list
  L2_2 = L2_2[A1_2]
  A0_2.unit_id = L2_2
end

L18_1.select_hero = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "coins_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.paragon_mana_label = L1_2
  L1_2 = L8_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "coins_panel_rare"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.paragon_mana2_label = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_price
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_anim
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_unit
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_add_mana
  L1_2(L2_2)
end

L18_1.on_show = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_price
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_add_mana
  L1_2(L2_2)
end

L18_1.on_show_modal = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "add_mana_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_mana_rare_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = "offer_shop_paragon_pack"
  L4_2 = L2_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = L3_2
  L9_2 = L4_2
  L8_2 = L4_2.server_time
  L8_2, L9_2 = L8_2(L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L5_2.active
  L1_2.visible = L6_2
  L6_2 = L5_2.active
  L2_2.visible = L6_2
end

L18_1.fill_add_mana = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.get_unit_model
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L3_2 = A0_2.unit_id
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.unit_model = L1_2
  L1_2 = L5_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.unit_id
  L1_2 = L1_2[L2_2]
  A0_2.unit_def = L1_2
  L1_2 = A0_2.unit_def
  L1_2 = L1_2.paragon_def
  A0_2.paragon_def = L1_2
  L1_2 = A0_2.unit_model
  L1_2 = L1_2.paragon
  L2_2 = A0_2.paragon_def
  L2_2 = L2_2.levels
  L2_2 = L2_2[L1_2]
  A0_2.p_level = L2_2
  L2_2 = A0_2.paragon_def
  L2_2 = L2_2.levels
  L3_2 = L1_2 + 1
  L2_2 = L2_2[L3_2]
  A0_2.p_level_next = L2_2
end

L18_1.fill_data = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = 0
  L4_2 = A0_2.paragon_def
  L4_2 = L4_2.levels
  L4_2 = L4_2[A2_2]
  if L4_2 then
    L5_2 = A1_2
    L6_2 = "_INC"
    L5_2 = L5_2 .. L6_2
    L5_2 = L4_2[L5_2]
    if not L5_2 then
      L5_2 = 0
    end
    L3_2 = L3_2 + L5_2
  end
  return L3_2
end

L18_1.calc_add = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = L10_1.base_attrib_names
  return L1_2
end

L18_1.get_attribs = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "unit_name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L9_1.get_unit_name
  L3_2 = A0_2.unit_id
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = {}
  A0_2.widgets = L2_2
  L2_2 = {}
  A0_2.counters = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_attribs
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = A0_2.widgets
      L10_2 = {}
      L10_2.root = L8_2
      L12_2 = L8_2
      L11_2 = L8_2.findWidget
      L13_2 = "add"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.add = L11_2
      L12_2 = L8_2
      L11_2 = L8_2.findWidget
      L13_2 = "next_add"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.next_add = L11_2
      L12_2 = L8_2
      L11_2 = L8_2.findWidget
      L13_2 = "arrow"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.arrow = L11_2
      L9_2[L7_2] = L10_2
      L9_2 = A0_2.counters
      L10_2 = {}
      L11_2 = L15_1
      L12_2 = {}
      L14_2 = L8_2
      L13_2 = L8_2.findWidget
      L15_2 = "add"
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.object = L13_2
      L12_2.window = A0_2
      
      function L13_2(A0_3)
        local L1_3, L2_3, L3_3
        L1_3 = "+"
        L2_3 = L11_1.int_to_string
        L3_3 = A0_3
        L2_3 = L2_3(L3_3)
        L1_3 = L1_3 .. L2_3
        return L1_3
      end
      
      L12_2.format = L13_2
      L11_2 = L11_2(L12_2)
      L10_2.old = L11_2
      L11_2 = L15_1
      L12_2 = {}
      L14_2 = L8_2
      L13_2 = L8_2.findWidget
      L15_2 = "next_add"
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.object = L13_2
      L12_2.window = A0_2
      
      function L13_2(A0_3)
        local L1_3, L2_3, L3_3
        L1_3 = "+"
        L2_3 = L11_1.int_to_string
        L3_3 = A0_3
        L2_3 = L2_3(L3_3)
        L1_3 = L1_3 .. L2_3
        return L1_3
      end
      
      L12_2.format = L13_2
      L11_2 = L11_2(L12_2)
      L10_2.new = L11_2
      L9_2[L7_2] = L10_2
    end
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.widgets
    L8_2 = L8_2[L7_2]
    if L8_2 then
      L9_2 = A0_2.counters
      L9_2 = L9_2[L7_2]
      L10_2 = A0_2.p_level
      if L10_2 then
        L10_2 = L9_2.old
        L11_2 = L10_2
        L10_2 = L10_2.set_value
        L13_2 = A0_2
        L12_2 = A0_2.calc_add
        L14_2 = L7_2
        L15_2 = A0_2.p_level
        L15_2 = L15_2.id
        L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2, L15_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      else
        L10_2 = L9_2.old
        L11_2 = L10_2
        L10_2 = L10_2.set_value
        L12_2 = 0
        L10_2(L11_2, L12_2)
      end
      L10_2 = A0_2.p_level_next
      if L10_2 then
        L10_2 = L9_2.new
        L11_2 = L10_2
        L10_2 = L10_2.set_value
        L13_2 = A0_2
        L12_2 = A0_2.calc_add
        L14_2 = L7_2
        L15_2 = A0_2.p_level_next
        L15_2 = L15_2.id
        L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2, L15_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        L10_2 = L8_2.next_add
        L10_2.visible = true
        L10_2 = L8_2.arrow
        L10_2.visible = true
      else
        L10_2 = L8_2.next_add
        L10_2.visible = false
        L10_2 = L8_2.arrow
        L10_2.visible = false
      end
    end
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "level_info"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["paragon_wnd.level"]
  L7_2 = A0_2.unit_model
  L7_2 = L7_2.paragon
  L5_2.level = L7_2
  L7_2 = A0_2.paragon_def
  L7_2 = L7_2.levels
  L7_2 = L7_2.by_id_sorted
  L7_2 = #L7_2
  L5_2.max_level = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "separator_1"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/offer_packs/bonus_separator.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "separator_2"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/offer_packs/bonus_separator.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
end

L18_1.setup_window = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "mana_price"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "gold_price"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rare_mana"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "rare_mana_price"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "update"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.p_level_next
  if L6_2 then
    L6_2 = A0_2.p_level_next
    L6_2 = L6_2.id
    if L6_2 then
      goto lbl_28
    end
  end
  L6_2 = nil
  ::lbl_28::
  if L6_2 then
    L7_2 = L5_1.paragon_upgrade
    L7_2 = L7_2.by_level
    L7_2 = L7_2[L6_2]
    L8_2 = L2_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.resources
    L8_2 = L8_2.paragon_mana
    L9_2 = L2_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.user
    L9_2 = L9_2.resources
    L9_2 = L9_2.gold
    L10_2 = L7_2.paragon_mana
    if L8_2 < L10_2 then
      L10_2 = L9_1.colors
      L10_2 = L10_2.insufficient
      if L10_2 then
        goto lbl_51
      end
    end
    L10_2 = ""
    ::lbl_51::
    L11_2 = L7_2.gold
    if not L11_2 then
      L11_2 = 0
    end
    if L9_2 < L11_2 then
      L11_2 = L9_1.colors
      L11_2 = L11_2.insufficient
      if L11_2 then
        goto lbl_62
      end
    end
    L11_2 = ""
    ::lbl_62::
    L12_2 = L10_2
    L13_2 = L11_1.int_to_string
    L14_2 = L7_2.paragon_mana
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2 .. L13_2
    L1_2.caption = L12_2
    L12_2 = L11_2
    L13_2 = L11_1.int_to_string
    L14_2 = L7_2.gold
    if not L14_2 then
      L14_2 = 0
    end
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2 .. L13_2
    L2_2.caption = L12_2
    L12_2 = L7_2.rank
    L13_2 = A0_2.unit_model
    L13_2 = L13_2.rank
    L13_2 = A0_2
    L12_2 = A0_2.is_locked
    L12_2 = L12_2(L13_2)
    L12_2 = L12_2 <= L13_2 and L12_2
    L5_2.stateSelected = L12_2
    L12_2 = L7_2.paragon_mana2
    if L12_2 then
      L3_2.visible = true
      L12_2 = L2_1.instance
      L12_2 = L12_2.model
      L12_2 = L12_2.user
      L12_2 = L12_2.resources
      L12_2 = L12_2.paragon_mana2
      L13_2 = L7_2.paragon_mana2
      if L12_2 < L13_2 then
        L13_2 = L9_1.colors
        L13_2 = L13_2.insufficient
        if L13_2 then
          goto lbl_106
        end
      end
      L13_2 = ""
      ::lbl_106::
      L14_2 = L13_2
      L15_2 = L11_1.int_to_string
      L16_2 = L7_2.paragon_mana2
      L15_2 = L15_2(L16_2)
      L14_2 = L14_2 .. L15_2
      L4_2.caption = L14_2
      L14_2 = {}
      L15_2 = 306
      L16_2 = L5_2.position
      L16_2 = L16_2.top
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L5_2.position = L14_2
    else
      L3_2.visible = false
      L12_2 = {}
      L13_2 = 256
      L14_2 = L5_2.position
      L14_2 = L14_2.top
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L5_2.position = L12_2
    end
  else
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.MAXIMUM"]
    L1_2.caption = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.MAXIMUM"]
    L2_2.caption = L7_2
    L3_2.visible = true
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.MAXIMUM"]
    L4_2.caption = L7_2
    L7_2 = {}
    L8_2 = 306
    L9_2 = L5_2.position
    L9_2 = L9_2.top
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2.position = L7_2
    L5_2.stateSelected = false
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "convert_mana_button"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L2_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.check_area_unlock
  L10_2 = "paragon"
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L7_2.stateSelected = false
    L5_2.stateSelected = false
  end
end

L18_1.update_price = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1.get_unit_model
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L3_2 = A0_2.unit_id
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.unit_model = L1_2
  L1_2 = A0_2.unit_model
  L1_2 = L1_2.paragon
  L2_2 = A0_2.paragon_def
  L2_2 = L2_2.levels
  L2_2 = L2_2[L1_2]
  A0_2.p_level = L2_2
  L2_2 = A0_2.paragon_def
  L2_2 = L2_2.levels
  L3_2 = L1_2 + 1
  L2_2 = L2_2[L3_2]
  A0_2.p_level_next = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "level_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["paragon_wnd.level"]
  L4_2.level = L1_2
  L6_2 = A0_2.paragon_def
  L6_2 = L6_2.levels
  L6_2 = L6_2.by_id_sorted
  L6_2 = #L6_2
  L4_2.max_level = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    while true do
      L0_3 = A0_2._animate_scroll_thread
      if not L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = Sandbox
    L0_3 = L0_3.LuaThread
    
    function L1_3()
      local L0_4, L1_4
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.lock
      L0_4(L1_4)
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.ring_animation
      L0_4(L1_4)
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.unlock
      L0_4(L1_4)
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.is_locked
      L0_4 = L0_4(L1_4)
      if not L0_4 then
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.update_price
        L0_4(L1_4)
      end
      A0_2._animate_scroll_thread = nil
    end
    
    L0_3 = L0_3(L1_3)
    A0_2._animate_scroll_thread = L0_3
    L0_3 = A0_2.thread
    L1_3 = L0_3
    L0_3 = L0_3.AddThread
    L2_3 = A0_2._animate_scroll_thread
    L0_3(L1_3, L2_3)
    L0_3 = pairs
    L1_3 = A0_2.counters
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L5_3 = L4_3.old
      L6_3 = L5_3
      L5_3 = L5_3.force
      L5_3(L6_3)
      L5_3 = L4_3.new
      L6_3 = L5_3
      L5_3 = L5_3.force
      L5_3(L6_3)
    end
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_attribs
    L0_3 = L0_3(L1_3)
    L1_3 = ipairs
    L2_3 = L0_3
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = A0_2.counters
      L6_3 = L6_3[L5_3]
      L7_3 = A0_2.p_level
      if L7_3 then
        L7_3 = A0_2
        L8_3 = L7_3
        L7_3 = L7_3.calc_add
        L9_3 = L5_3
        L10_3 = A0_2.p_level
        L10_3 = L10_3.id
        L7_3 = L7_3(L8_3, L9_3, L10_3)
        L8_3 = L6_3.old
        L9_3 = L8_3
        L8_3 = L8_3.set_target
        L10_3 = L7_3
        L8_3(L9_3, L10_3)
      else
        L7_3 = A0_2.widgets
        L7_3 = L7_3[L5_3]
        L7_3 = L7_3.add
        L7_3.visible = false
      end
      L7_3 = A0_2.p_level_next
      if L7_3 then
        L7_3 = A0_2
        L8_3 = L7_3
        L7_3 = L7_3.calc_add
        L9_3 = L5_3
        L10_3 = A0_2.p_level_next
        L10_3 = L10_3.id
        L7_3 = L7_3(L8_3, L9_3, L10_3)
        L8_3 = L6_3.new
        L9_3 = L8_3
        L8_3 = L8_3.set_target
        L10_3 = L7_3
        L8_3(L9_3, L10_3)
      else
        L7_3 = A0_2.widgets
        L7_3 = L7_3[L5_3]
        L7_3 = L7_3.next_add
        L7_3.visible = false
        L7_3 = A0_2.widgets
        L7_3 = L7_3[L5_3]
        L7_3 = L7_3.arrow
        L7_3.visible = false
      end
    end
    L1_3 = pairs
    L2_3 = A0_2.counters
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.old
      L7_3 = L6_3
      L6_3 = L6_3.wait
      L6_3(L7_3)
      L6_3 = L5_3.new
      L7_3 = L6_3
      L6_3 = L6_3.wait
      L6_3(L7_3)
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.is_locked
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_price
      L1_3(L2_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L18_1.update_window = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.ring_data
  L1_2 = L1_2.r
  L2_2 = A0_2.ring_data
  L2_2 = L2_2.c
  L3_2 = L2_2 + 1
  if L3_2 == 30 then
    L4_2 = L1_2 + 1
    L3_2 = 0
    L5_2 = L19_1[L4_2]
    if L5_2 then
      L5_2 = L19_1[L4_2]
      L5_2 = L5_2.is_big
      if L5_2 then
        goto lbl_23
      end
    end
    L5_2 = L19_1
    L5_2 = #L5_2
    L5_2 = L4_2 > L5_2
    ::lbl_23::
    L6_2 = L19_1
    L6_2 = #L6_2
    if L4_2 > L6_2 then
      if L5_2 then
        L6_2 = 60
        if L6_2 then
          goto lbl_33
        end
      end
      L6_2 = 30
      ::lbl_33::
      L7_2 = A0_2.cristals
      L7_2 = L7_2[L6_2]
      L7_2 = L7_2.controller
      L8_2 = L7_2
      L7_2 = L7_2.StartAnimation
      L9_2 = L1_2
      L10_2 = "_crystal_idle"
      L9_2 = L9_2 .. L10_2
      L10_2 = 0
      L7_2(L8_2, L9_2, L10_2)
      return
    end
    L6_2 = L19_1[L1_2]
    L6_2 = L6_2.is_big
    if not L6_2 and L5_2 then
      L6_2 = A0_2.cristals
      L6_2 = L6_2[30]
      L6_2 = L6_2.controller
      L7_2 = L6_2
      L6_2 = L6_2.StartAnimation
      L8_2 = L1_2
      L9_2 = "_crystal_idle"
      L8_2 = L8_2 .. L9_2
      L9_2 = 0
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = L0_1.pause
      L7_2 = 0.3
      L6_2(L7_2)
      L6_2 = A0_2.ring_skeleton
      L6_2 = L6_2.controller
      L7_2 = L6_2
      L6_2 = L6_2.StartAnimation
      L8_2 = "start_transition"
      L9_2 = 1
      L6_2(L7_2, L8_2, L9_2)
    else
      if L5_2 then
        L6_2 = 60
        if L6_2 then
          goto lbl_74
        end
      end
      L6_2 = 30
      ::lbl_74::
      L7_2 = A0_2.cristals
      L7_2 = L7_2[L6_2]
      L7_2 = L7_2.controller
      L8_2 = L7_2
      L7_2 = L7_2.StartAnimation
      L9_2 = L1_2
      L10_2 = "_crystal_idle"
      L9_2 = L9_2 .. L10_2
      L10_2 = 0
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = L0_1.pause
      L8_2 = 0.3
      L7_2(L8_2)
      L7_2 = A0_2.ring_skeleton
      L7_2 = L7_2.controller
      L8_2 = L7_2
      L7_2 = L7_2.StartAnimation
      L9_2 = "start_"
      L10_2 = L1_2
      L9_2 = L9_2 .. L10_2
      L10_2 = 1
      L7_2(L8_2, L9_2, L10_2)
    end
    L6_2 = A0_2.ring_skeleton
    L6_2 = L6_2.controller
    L7_2 = L6_2
    L6_2 = L6_2.AddAnimation
    L8_2 = "idle_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L9_2 = 0
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = L19_1[L1_2]
    L6_2 = L6_2.is_big
    if not L6_2 and L5_2 then
    else
      L6_2 = 30
      L7_2 = 1
      L8_2 = -1
      for L9_2 = L6_2, L7_2, L8_2 do
        if L5_2 then
          L10_2 = L9_2 + 30
          if L10_2 then
            goto lbl_119
          end
        end
        L10_2 = L9_2
        ::lbl_119::
        L11_2 = A0_2.cristals
        L11_2 = L11_2[L10_2]
        L11_2 = L11_2.controller
        L12_2 = L11_2
        L11_2 = L11_2.StartAnimation
        L13_2 = L1_2
        L14_2 = "_crystal_start"
        L13_2 = L13_2 .. L14_2
        L14_2 = 1
        L11_2(L12_2, L13_2, L14_2)
      end
    end
    L6_2 = A0_2.ring_data
    L6_2.r = L4_2
    L6_2 = A0_2.ring_data
    L6_2.c = L3_2
  else
    L4_2 = L1_2
    L5_2 = A0_2.ring_data
    L5_2.c = L3_2
    L5_2 = L19_1[L4_2]
    if L5_2 then
      L5_2 = L19_1[L4_2]
      L5_2 = L5_2.is_big
      if L5_2 then
        L3_2 = L3_2 + 30
      end
    end
    L5_2 = A0_2.cristals
    L5_2 = L5_2[L3_2]
    L5_2 = L5_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.StartAnimation
    L7_2 = L4_2
    L8_2 = "_crystal_idle"
    L7_2 = L7_2 .. L8_2
    L8_2 = 0
    L5_2(L6_2, L7_2, L8_2)
  end
end

L18_1.ring_animation = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.ring_skeleton
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "ring_animation"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = Sandbox
    L2_2 = L2_2.Container
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.GetTransformModificator
    L3_2 = L3_2(L4_2)
    L4_2 = Sandbox
    L4_2 = L4_2.Vector2f
    L5_2 = -14
    L6_2 = -40
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.Translate = L4_2
    L4_2 = L6_1.load_skeleton_animation
    L5_2 = {}
    L5_2.skelet = "/images/animations/paragon_ring.nxa"
    L5_2.scale = 0.5
    L4_2 = L4_2(L5_2)
    L5_2 = L1_2.Thread
    L6_2 = L5_2
    L5_2 = L5_2.AddThread
    L7_2 = L4_2.controller
    L5_2(L6_2, L7_2)
    L6_2 = L2_2
    L5_2 = L2_2.AddObject
    L7_2 = L4_2.container
    L5_2(L6_2, L7_2)
    L1_2.object = L2_2
    A0_2.ring_skeleton = L4_2
    L5_2 = {}
    A0_2.cristals = L5_2
    L5_2 = 1
    L6_2 = 60
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = Sandbox
      L9_2 = L9_2.ContainerShader
      L9_2 = L9_2()
      L10_2 = L6_1.load_skeleton_animation
      L11_2 = {}
      L11_2.skelet = "/images/animations/paragon_cristal.nxa"
      L11_2.scale = 0.8
      L10_2 = L10_2(L11_2)
      L12_2 = L9_2
      L11_2 = L9_2.AddObject
      L13_2 = L10_2.container
      L11_2(L12_2, L13_2)
      L11_2 = A0_2.thread
      L12_2 = L11_2
      L11_2 = L11_2.AddThread
      L13_2 = L10_2.controller
      L11_2(L12_2, L13_2)
      L11_2 = L10_2.controller
      L12_2 = L11_2
      L11_2 = L11_2.StartAnimation
      L13_2 = "1_crystal_empty"
      L14_2 = 1
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = A0_2.cristals
      L11_2[L8_2] = L10_2
      L11_2 = "crystal_slot_"
      L12_2 = L8_2
      L11_2 = L11_2 .. L12_2
      L12_2 = A0_2.ring_skeleton
      L12_2 = L12_2.object
      L13_2 = L12_2
      L12_2 = L12_2.RemoveAttachement
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
      L12_2 = A0_2.ring_skeleton
      L12_2 = L12_2.object
      L13_2 = L12_2
      L12_2 = L12_2.SetAttachement
      L14_2 = L11_2
      L15_2 = L9_2
      L12_2(L13_2, L14_2, L15_2)
    end
  else
    L1_2 = 1
    L2_2 = 60
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = A0_2.cristals
      L5_2 = L5_2[L4_2]
      L5_2 = L5_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.StartAnimation
      L7_2 = "1_crystal_empty"
      L8_2 = 1
      L5_2(L6_2, L7_2, L8_2)
    end
  end
  L1_2 = A0_2.unit_model
  L1_2 = L1_2.paragon
  L2_2 = math
  L2_2 = L2_2.fmod
  L3_2 = L1_2
  L4_2 = 30
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = nil
  L4_2 = L19_1
  L4_2 = #L4_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L19_1[L7_2]
    L9_2 = L8_2.from
    if L1_2 >= L9_2 then
      L9_2 = L8_2.to
      if L1_2 <= L9_2 then
        L3_2 = L7_2
        L9_2 = L19_1
        L9_2 = #L9_2
        if L7_2 == L9_2 then
          L9_2 = L8_2.to
          if L1_2 == L9_2 then
            L2_2 = 30
          end
        end
        break
      end
    end
  end
  L4_2 = {}
  L4_2.r = L3_2
  L4_2.c = L2_2
  A0_2.ring_data = L4_2
  L4_2 = L19_1[L3_2]
  if L4_2 then
    L4_2 = L19_1[L3_2]
    L4_2 = L4_2.is_big
    if L4_2 then
      goto lbl_137
    end
  end
  L4_2 = L19_1
  L4_2 = #L4_2
  L4_2 = L3_2 > L4_2
  ::lbl_137::
  L5_2 = A0_2.ring_skeleton
  L5_2 = L5_2.controller
  L6_2 = L5_2
  L5_2 = L5_2.StartAnimation
  L7_2 = "idle_"
  L8_2 = L3_2
  L7_2 = L7_2 .. L8_2
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = 1
  L6_2 = L2_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    if L4_2 then
      L9_2 = L8_2 + 30
      if L9_2 then
        goto lbl_155
      end
    end
    L9_2 = L8_2
    ::lbl_155::
    L10_2 = A0_2.cristals
    L10_2 = L10_2[L9_2]
    L10_2 = L10_2.controller
    L11_2 = L10_2
    L10_2 = L10_2.StartAnimation
    L12_2 = L3_2
    L13_2 = "_crystal_idle"
    L12_2 = L12_2 .. L13_2
    L13_2 = 0
    L10_2(L11_2, L12_2, L13_2)
  end
  L5_2 = L20_1
  if L3_2 > L5_2 then
    L5_2 = 1
    L6_2 = 30
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = A0_2.cristals
      L9_2 = L9_2[L8_2]
      L9_2 = L9_2.controller
      L10_2 = L9_2
      L9_2 = L9_2.StartAnimation
      L11_2 = L20_1
      L12_2 = "_crystal_idle"
      L11_2 = L11_2 .. L12_2
      L12_2 = 0
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

L18_1.setup_anim = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "unit_animation"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.unit_skeleton
  if L2_2 then
    L2_2 = L1_2.Thread
    L3_2 = L2_2
    L2_2 = L2_2.RemoveThread
    L4_2 = A0_2.unit_skeleton
    L4_2 = L4_2.controller
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.unit_skeleton
    L2_2 = L2_2.object
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2.unit_model
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.unit_def
  L3_2 = L3_2.skelet
  L4_2 = L2_2.active_skin
  if L4_2 then
    L4_2 = L2_2.active_skin
    if L4_2 ~= 0 then
      L4_2 = L5_1.skins
      L4_2 = L4_2.by_id
      L5_2 = L2_2.active_skin
      L4_2 = L4_2[L5_2]
      if L4_2 then
        L3_2 = L4_2.skelet
      end
    end
  end
  L4_2 = L5_1
  L5_2 = L4_2
  L4_2 = L4_2.get_animations_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L9_1.get_skelet_fly_tr
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2 * 90
    L7_2 = L4_1.create_delayed_container
    L8_2 = {}
    L9_2 = {}
    L10_2 = 0
    L11_2 = -50
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.pos = L9_2
    L7_2 = L7_2(L8_2)
    L9_2 = L7_2
    L8_2 = L7_2.GetTransformModificator
    L8_2 = L8_2(L9_2)
    L9_2 = Sandbox
    L9_2 = L9_2.Vector2f
    L10_2 = L1_2.width
    L10_2 = L10_2 * 0.5
    L11_2 = L1_2.height
    L11_2 = L11_2 * 0.85
    L11_2 = L11_2 + L6_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.Translate = L9_2
    L9_2 = L6_1.load_skeleton_animation
    L10_2 = {}
    L10_2.skelet = L3_2
    L10_2.shared = true
    L11_2 = L4_2.scale
    L11_2 = L11_2 * 1.1
    L10_2.scale = L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = L1_2.Thread
    L11_2 = L10_2
    L10_2 = L10_2.AddThread
    L12_2 = L9_2.controller
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.controller
    L11_2 = L10_2
    L10_2 = L10_2.StartAnimation
    L12_2 = "Idle"
    L13_2 = 0
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L7_2
    L10_2 = L7_2.AddObject
    L12_2 = L9_2.container
    L10_2(L11_2, L12_2)
    L1_2.object = L7_2
    A0_2.unit_skeleton = L9_2
  end
end

L18_1.setup_unit = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L18_1.on_window_close_pressed = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.paragon_mana_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2.paragon_mana2_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.on_close = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = A0_2
  L2_2 = A0_2.is_locked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "paragon"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["paragon_wnd.mechanic_is_lock"]
    L7_2.level = L5_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = A0_2
    L7_2 = A0_2.show_poppup
    L9_2 = A1_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    return
  end
  L6_2 = A0_2.p_level_next
  if L6_2 then
    L6_2 = A0_2.p_level_next
    L6_2 = L6_2.id
    if L6_2 then
      goto lbl_34
    end
  end
  L6_2 = nil
  ::lbl_34::
  if L6_2 then
    L7_2 = L5_1.paragon_upgrade
    L7_2 = L7_2.by_level
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.paragon_mana
    L9_2 = L2_2.model
    L9_2 = L9_2.user
    L9_2 = L9_2.resources
    L9_2 = L9_2.paragon_mana
    L10_2 = L7_2.paragon_mana2
    if not L10_2 then
      L10_2 = 0
    end
    L11_2 = L2_2.model
    L11_2 = L11_2.user
    L11_2 = L11_2.resources
    L11_2 = L11_2.paragon_mana2
    L12_2 = L7_2.gold
    if not L12_2 then
      L12_2 = 0
    end
    L13_2 = L2_2.model
    L13_2 = L13_2.user
    L13_2 = L13_2.resources
    L13_2 = L13_2.gold
    L14_2 = L7_2.rank
    L15_2 = A0_2.unit_model
    L15_2 = L15_2.rank
    if L14_2 > L15_2 then
      L14_2 = L9_1.rank_to_color
      L15_2 = L7_2.rank
      L14_2 = L14_2(L15_2)
      L15_2 = L14_2
      L16_2 = "["
      L17_2 = L9_1.rank_to_name
      L18_2 = L7_2.rank
      L17_2 = L17_2(L18_2)
      L18_2 = "]#ffffff"
      L15_2 = L15_2 .. L16_2 .. L17_2 .. L18_2
      L16_2 = L0_1.format
      L17_2 = {}
      L18_2 = TRSTR
      L18_2 = L18_2["paragon_wnd.need_rank"]
      L17_2.rank = L15_2
      L17_2[1] = L18_2
      L16_2 = L16_2(L17_2)
      L18_2 = A0_2
      L17_2 = A0_2.show_poppup
      L19_2 = A1_2
      L20_2 = L16_2
      L17_2(L18_2, L19_2, L20_2)
    elseif L8_2 > L9_2 then
      L14_2 = L8_2 - L9_2
      L15_2 = L5_1.paragon_settings
      L15_2 = L15_2.mana_convert_ratio
      L16_2 = math
      L16_2 = L16_2.ceil
      L17_2 = L14_2 / L15_2
      L16_2 = L16_2(L17_2)
      L17_2 = L11_2 - L16_2
      if L12_2 <= L13_2 and L10_2 <= L17_2 then
        L18_2 = L0_1.format
        L19_2 = {}
        L20_2 = TRSTR
        L20_2 = L20_2["paragon_wnd.need_convert_mana"]
        L19_2.count1 = L16_2
        L21_2 = TRSTR
        L21_2 = L21_2.icon_paragon_mana2
        L19_2.icon_paragon_mana2 = L21_2
        L21_2 = L5_1.paragon_settings
        L21_2 = L21_2.mana_convert_ratio
        L21_2 = L16_2 * L21_2
        L19_2.count2 = L21_2
        L21_2 = TRSTR
        L21_2 = L21_2.icon_paragon_mana
        L19_2.icon_paragon_mana = L21_2
        L19_2[1] = L20_2
        L18_2 = L18_2(L19_2)
        
        function L19_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.lock
          L0_3(L1_3)
          A1_2.stateSelected = false
          L0_3 = L14_1.convert_paragon_mana
          L1_3 = {}
          L2_3 = L16_2
          L1_3.amount = L2_3
          L0_3 = L0_3(L1_3)
          L1_3 = L2_2
          L2_3 = L1_3
          L1_3 = L1_3.execute
          L3_3 = L0_3
          L1_3 = L1_3(L2_3, L3_3)
          if L1_3 then
            L1_3 = L14_1.update_unit_paragon
            L2_3 = {}
            L3_3 = A0_2.unit_id
            L2_3.unit_id = L3_3
            L1_3 = L1_3(L2_3)
            L2_3 = L2_2
            L3_3 = L2_3
            L2_3 = L2_3.execute
            L4_3 = L1_3
            L2_3 = L2_3(L3_3, L4_3)
            if L2_3 then
              L2_3 = A0_2
              L3_3 = L2_3
              L2_3 = L2_3.update_window
              L2_3(L3_3)
            else
              L2_3 = A0_2
              L3_3 = L2_3
              L2_3 = L2_3.unlock
              L2_3(L3_3)
              L2_3 = A0_2
              L3_3 = L2_3
              L2_3 = L2_3.update_price
              L2_3(L3_3)
            end
          end
        end
        
        L20_2 = L0_1.format
        L21_2 = {}
        L22_2 = TRSTR
        L22_2 = L22_2["paragon_wnd.need_paragon_mana"]
        L21_2.count = L8_2
        L23_2 = TRSTR
        L23_2 = L23_2.icon_paragon_mana
        L21_2.icon_paragon_mana = L23_2
        L21_2[1] = L22_2
        L20_2 = L20_2(L21_2)
        L21_2 = L16_1.show
        L22_2 = {}
        L23_2 = L20_2
        L24_2 = "\n"
        L25_2 = L18_2
        L23_2 = L23_2 .. L24_2 .. L25_2
        L22_2.text = L23_2
        L23_2 = {}
        L24_2 = TRSTR
        L24_2 = L24_2["subscribe.upgrade"]
        L23_2.text = L24_2
        L23_2.on = L19_2
        L23_2.gold = true
        L22_2.ok = L23_2
        L23_2 = {}
        L23_2.red = true
        L22_2.cancel = L23_2
        L21_2(L22_2)
      else
        L18_2 = L12_1.need_more_paragon_mana
        L19_2 = {}
        L19_2.cost = L8_2
        
        function L20_2()
          local L0_3, L1_3, L2_3
          L0_3 = L13_1.current_scene
          if L0_3 then
            L0_3 = L13_1.current_scene
            L1_3 = L0_3
            L0_3 = L0_3.drop_modals
            L0_3(L1_3)
          end
          L0_3 = L13_1
          L1_3 = L0_3
          L0_3 = L0_3.present
          L2_3 = "ParagonScene"
          L0_3(L1_3, L2_3)
        end
        
        L19_2.wait_callback = L20_2
        L18_2(L19_2)
      end
    elseif L10_2 > L11_2 then
      L14_2 = L12_1.need_more_paragon_mana2
      L15_2 = {}
      L15_2.cost = L10_2
      
      function L16_2()
        local L0_3, L1_3, L2_3
        L0_3 = L13_1.current_scene
        if L0_3 then
          L0_3 = L13_1.current_scene
          L1_3 = L0_3
          L0_3 = L0_3.drop_modals
          L0_3(L1_3)
        end
        L0_3 = L13_1
        L1_3 = L0_3
        L0_3 = L0_3.present
        L2_3 = "ParagonScene"
        L0_3(L1_3, L2_3)
      end
      
      L15_2.wait_callback = L16_2
      L14_2(L15_2)
    elseif L12_2 > L13_2 then
      L14_2 = L12_1.need_more_gold
      L15_2 = {}
      L15_2.cost = L12_2
      L14_2(L15_2)
    else
      L15_2 = A0_2
      L14_2 = A0_2.lock
      L14_2(L15_2)
      A1_2.stateSelected = false
      L14_2 = L14_1.update_unit_paragon
      L15_2 = {}
      L16_2 = A0_2.unit_id
      L15_2.unit_id = L16_2
      L14_2 = L14_2(L15_2)
      L16_2 = L2_2
      L15_2 = L2_2.execute
      L17_2 = L14_2
      L15_2 = L15_2(L16_2, L17_2)
      if L15_2 then
        L16_2 = A0_2
        L15_2 = A0_2.update_window
        L15_2(L16_2)
      else
        L16_2 = A0_2
        L15_2 = A0_2.unlock
        L15_2(L16_2)
        L16_2 = A0_2
        L15_2 = A0_2.update_price
        L15_2(L16_2)
      end
    end
  else
    L8_2 = A0_2
    L7_2 = A0_2.show_poppup
    L9_2 = A1_2
    L10_2 = TRSTR
    L10_2 = L10_2["paragon_wnd.max_paragon"]
    L7_2(L8_2, L9_2, L10_2)
  end
end

L18_1.on_update_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L3_1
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
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L18_1.show_poppup = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = "offer_shop_paragon_pack"
  L4_2 = L2_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = L3_2
  L9_2 = L4_2
  L8_2 = L4_2.server_time
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = L5_2.active
  if L6_2 then
    L6_2 = require
    L7_2 = "window.offers_shop.offers_shop_modal"
    L6_2 = L6_2(L7_2)
    L7_2 = "packs_collection"
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
  elseif not A2_2 then
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["alert.mechanics_closed.unlock_when_lvl_format"]
    L9_2 = L5_2.def
    L9_2 = L9_2.level
    L7_2.level = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = A0_2
    L7_2 = A0_2.show_poppup
    L9_2 = A1_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L18_1.show_shop_pack = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_shop_pack
  L4_2 = A1_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
end

L18_1.on_coins_panel_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_shop_pack
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.on_add_mana_button_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_shop_pack
  L4_2 = A1_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
end

L18_1.on_coins_panel_rare_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_shop_pack
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.on_add_mana_rare_button_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_data
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.setup_window
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_price
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.setup_anim
    L2_2(L3_2)
  end
end

L18_1.process_events = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2._lock
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 + 1
  A0_2._lock = L1_2
end

L18_1.lock = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2._lock
  if L1_2 then
    L1_2 = A0_2._lock
    L1_2 = L1_2 - 1
    A0_2._lock = L1_2
  end
  L1_2 = A0_2._lock
  if L1_2 then
    L1_2 = A0_2._lock
    if L1_2 < 0 then
      A0_2._lock = 0
    end
  end
end

L18_1.unlock = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2._lock
  if L1_2 then
    L1_2 = A0_2._lock
    L1_2 = 0 < L1_2
  end
  return L1_2
end

L18_1.is_locked = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.is_locked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "paragon"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["paragon_wnd.mechanic_is_lock"]
    L7_2.level = L5_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = A0_2
    L7_2 = A0_2.show_poppup
    L9_2 = A1_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    return
  end
  L6_2 = L2_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.paragon_mana2
  if L6_2 == 0 then
    L7_2 = L12_1.need_more_paragon_mana2
    L8_2 = {}
    L8_2.cost = 1
    
    function L9_2()
      local L0_3, L1_3, L2_3
      L0_3 = L13_1.current_scene
      if L0_3 then
        L0_3 = L13_1.current_scene
        L1_3 = L0_3
        L0_3 = L0_3.drop_modals
        L0_3(L1_3)
      end
      L0_3 = L13_1
      L1_3 = L0_3
      L0_3 = L0_3.present
      L2_3 = "ParagonScene"
      L0_3(L1_3, L2_3)
    end
    
    L8_2.wait_callback = L9_2
    L7_2(L8_2)
  else
    L7_2 = L17_1
    L7_2 = L7_2()
    L9_2 = L7_2
    L8_2 = L7_2.show
    L8_2(L9_2)
  end
end

L18_1.on_convert_mana_button_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
  L1_2 = A0_2.hero_index
  L1_2 = L1_2 - 1
  if L1_2 < 1 then
    L2_2 = A0_2.heroes_list
    L1_2 = #L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.select_hero
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_price
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_anim
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_unit
  L2_2(L3_2)
end

L18_1.on_window_prev_pressed = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
  L1_2 = A0_2.hero_index
  L1_2 = L1_2 + 1
  L2_2 = A0_2.heroes_list
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  L3_2 = A0_2
  L2_2 = A0_2.select_hero
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_price
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_anim
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_unit
  L2_2(L3_2)
end

L18_1.on_window_next_pressed = L21_1
return L18_1
