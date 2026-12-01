local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.hero_event.choose_battle_buffs_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.actions.hero_event.tag_units_popup"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "he_choose_tags_wnd"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._battle_buff_type = "tags"
  A0_2.layout = "ui/actions/hero_event/choose_tags_window.layout"
  A0_2._drop_sync = nil
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.setup_window
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L1_2 = L1_2.caption
  L2_2 = A0_2.root
  L3_2 = "#ffe21d"
  L4_2 = L1_2
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
end

L9_1.setup_window = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.get_tags_for_choose
  L2_2, L3_2 = L2_2(L3_2)
  return L2_2
end

L9_1.fill_battle_buffs = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_battle_tags
  L4_2 = L2_2
  L3_2 = L2_2.create_tags_for_choose
  L5_2 = L1_2.model
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.battle_buffs_info = L3_2
end

L9_1.fill_data = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "cell"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L9_1.fill_buff_layout
  L5_2 = L3_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "description"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "info_lb"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "name"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = TRSTR
  L8_2 = "hero.tags."
  L9_2 = A2_2.tag
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L6_2.caption = L7_2
  L6_2 = L5_1.hero_event_battle_tags
  L6_2 = L6_2.by_id
  L7_2 = A2_2.buff_id
  L6_2 = L6_2[L7_2]
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["hero_event.tags_buff.descr"]
  L10_2 = L4_1.colors
  L10_2 = L10_2.attrib
  L11_2 = L4_1.get_tag_name
  L12_2 = A2_2.tag
  L11_2 = L11_2(L12_2)
  L12_2 = "#ffffff"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2.tag = L10_2
  L10_2 = L4_1.colors
  L10_2 = L10_2.attrib
  L11_2 = L6_2.add_hp
  L12_2 = "#ffffff"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2.hp_proc = L10_2
  L10_2 = L4_1.colors
  L10_2 = L10_2.attrib
  L11_2 = L6_2.add_dmg
  L12_2 = "#ffffff"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2.mp_proc = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = L3_1.instance
  L8_2 = L8_2.hero_event
  L9_2 = L8_2
  L8_2 = L8_2.get_all_units_in_squad
  L8_2 = L8_2(L9_2)
  L9_2 = 0
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = L8_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L5_1.units
    L16_2 = L16_2.by_id
    L17_2 = L15_2.id
    L16_2 = L16_2[L17_2]
    L17_2 = L16_2.unit_type
    L18_2 = L6_1.unit_type
    L18_2 = L18_2.hero
    if L17_2 == L18_2 then
      L17_2 = L0_1.is_element_in_table
      L18_2 = L16_2.tags
      L19_2 = A2_2.tag
      L17_2 = L17_2(L18_2, L19_2)
      if L17_2 then
        L9_2 = L9_2 + 1
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L10_2
        L19_2 = L15_2
        L17_2(L18_2, L19_2)
      end
    end
  end
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["hero_event.units_with_tag"]
  L14_2 = L4_1.colors
  L14_2 = L14_2.attrib
  L15_2 = L9_2
  L14_2 = L14_2 .. L15_2
  L12_2.amount = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L5_2.caption = L11_2
  L4_2.caption = L7_2
  L11_2 = L9_1.baseclass
  L11_2 = L11_2.fill_buff
  L12_2 = A0_2
  L13_2 = A1_2
  L14_2 = A2_2
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "info"
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L12_2 = 0 < L9_2
    L11_2.visible = L12_2
    L12_2 = L7_1.setup_button_click
    L13_2 = L11_2
    
    function L14_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_units_popup
      L3_3 = A0_3
      L4_3 = A2_2.tag
      L5_3 = L10_2
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    
    L12_2(L13_2, L14_2)
  end
end

L9_1.fill_buff = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.hero_event_choose_buff
  L3_2 = {}
  L4_2 = A0_2._battle_buff_type
  L3_2.type = L4_2
  L4_2 = A1_2.buff_id
  L3_2.buff_id = L4_2
  L4_2 = A1_2.tag
  L3_2.buff_str = L4_2
  return L2_2(L3_2)
end

L9_1.create_choose_cmd = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "normal_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = images
  L4_2 = L4_2.icons
  L4_2 = L4_2.tags
  L5_2 = A1_2.tag
  L4_2 = L4_2[L5_2]
  L3_2.image = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "normal_frame"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.quality_to_color
  L6_2 = A1_2.quality
  L5_2 = L5_2(L6_2)
  L4_2.colour = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.setUserString
  L7_2 = "drop_to"
  L8_2 = "he_items"
  L5_2(L6_2, L7_2, L8_2)
end

L9_1.fill_buff_layout = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.actions.hero_event.inventory_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = "tags"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L9_1.on_inventory_MouseButtonClick = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A0_2.tag_units_popup
  if not L4_2 then
    L4_2 = L8_1
    L5_2 = A0_2.root
    L6_2 = A0_2
    L4_2 = L4_2(L5_2, L6_2)
    A0_2.tag_units_popup = L4_2
  end
  L4_2 = A0_2.tag_units_popup
  L5_2 = L4_2
  L4_2 = L4_2.update_info
  L6_2 = {}
  L6_2.tag = A2_2
  L6_2.units = A3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.tag_units_popup
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L9_1.show_units_popup = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tag_units_popup
  if L1_2 then
    L1_2 = A0_2.tag_units_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.hero_event_enemy_map
  L6_2 = L4_2
  L5_2 = L4_2.find_last_win_point
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2[L5_2]
  L7_2 = L6_2
  L6_2 = L6_2.dump
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L9_2 = L4_2
  L8_2 = L4_2.get_current_level
  L8_2 = L8_2(L9_2)
  L7_2.k1 = L8_2
  L7_2.mechanics = "hero_event"
  L7_2.type = "tag"
  L8_2 = A2_2.tag
  L7_2.sub_type = L8_2
  L8_2 = L6_2.type
  L7_2.k2 = L8_2
  L8_2 = L6_2.def
  L8_2 = L8_2.line
  L7_2.k3 = L8_2
  L8_2 = application
  L8_2 = L8_2.stat
  L9_2 = L8_2
  L8_2 = L8_2.send_event
  L10_2 = "buff_choice"
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
end

L9_1.send_stat_mechanics = L10_1
return L9_1
