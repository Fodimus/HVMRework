local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.titans.info.titan_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.tab_bar"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.titan_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.units_controller"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.titan"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.context"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.animation"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.titan"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "utils.rune_utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.relic_cell"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "titan_hire_modal"

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L16_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.layout = "ui/titans/hire_titan_window.layout"
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/titans/common_window_opened.layout"
  L5_2 = {}
  L5_2.container = "hero_place"
  L5_2.layout = "ui/titans/common_unit_opened.layout"
  L6_2 = {}
  L6_2.layout = "ui/titans/owner_panel.layout"
  L7_2 = {}
  L7_2.container = "panel_info"
  L7_2.layout = "ui/titans/open_panel_info.layout"
  L8_2 = {}
  L8_2.container = "panel_skills"
  L8_2.layout = "ui/titans/hire_panel_skills.layout"
  L9_2 = {}
  L9_2.container = "panel_rune"
  L9_2.layout = "ui/titans/rune_tree.layout"
  L10_2 = {}
  L10_2.container = "panel_skins"
  L10_2.layout = "ui/titans/hire_panel_skins.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L3_2[7] = L10_2
  A0_2.layout_subitems = L3_2
  L3_2 = ipairs
  L4_2 = A0_2.heroes_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_1.units
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = L6_1.get_model_class
    L10_2 = L8_2.unit_type
    L9_2, L10_2 = L9_2(L10_2)
    L11_2 = L9_2.normalize_equip
    L12_2 = L7_2.id
    L13_2 = L7_2
    L11_2 = L11_2(L12_2, L13_2)
    L7_2.equip = L11_2
    L11_2 = L9_2.normalize_skill_levels
    L12_2 = L7_2.id
    L13_2 = L7_2
    L11_2 = L11_2(L12_2, L13_2)
    L7_2.skills = L11_2
    L11_2 = L9_2.normalize_rune
    L12_2 = L7_2
    L11_2 = L11_2(L12_2)
    L7_2.runes = L11_2
    L11_2 = L9_2.normalize_skin_levels
    L12_2 = L7_2.id
    L13_2 = L7_2
    L11_2 = L11_2(L12_2, L13_2)
    L7_2.skins = L11_2
  end
end

L16_1._init = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.ifind
  L3_2 = A0_2.heroes_list
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.id
    L2_3 = A1_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  return L2_2(L3_2, L4_2)
end

L16_1.find_choosen_unit = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.hero_index = A1_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = assert
  L4_2 = A0_2.heroes_list
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  A0_2.hero_def = L2_2
end

L16_1.select_hero = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1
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
  A0_2.element_popup = L1_2
  L1_2 = L3_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = "skills"
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.set_notification
  L3_2 = "skills"
  L4_2 = false
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.set_notification
  L3_2 = "info"
  L4_2 = false
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.set_notification
  L3_2 = "rune"
  L4_2 = false
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.build_equipment_hexes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_info_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_skill_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_rune_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_skins_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_skins"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2.titan_skin_panel_class
    L3_2 = L1_2
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.skin_panel = L2_2
    L2_2 = A0_2.skin_panel
    L3_2 = L2_2
    L2_2 = L2_2.load_layout
    L2_2(L3_2)
    L2_2 = A0_2.skin_panel
    L3_2 = L2_2
    L2_2 = L2_2.create_skin_list
    L4_2 = A0_2.hero_def
    L2_2(L3_2, L4_2)
  end
end

L16_1.load_skins_panel = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skin_panel
  if L1_2 then
    L1_2 = A0_2.skin_panel
    L2_2 = L1_2
    L1_2 = L1_2.set_unit_def
    L3_2 = A0_2.hero_def
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.skin_panel
    L2_2 = L1_2
    L1_2 = L1_2.set_unit_data
    L3_2 = A0_2.hero_data
    L4_2 = A0_2.hero
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2.skin_panel
    L2_2 = L1_2
    L1_2 = L1_2.fill_skins
    L1_2(L2_2)
  end
end

L16_1.update_skin_panel = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_rune"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.titan_rune_panel_class
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.rune_panel = L2_2
  L3_2 = A0_2.rune_panel
  L4_2 = L3_2
  L3_2 = L3_2.load_layout
  L3_2(L4_2)
  L3_2 = A0_2.rune_panel
  L4_2 = L3_2
  L3_2 = L3_2.set_unit_def
  L5_2 = A0_2.hero_def
  L3_2(L4_2, L5_2)
end

L16_1.load_rune_panel = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L14_1.parse_titans_rune
  L4_2 = A1_2.hero_data
  L4_2 = L4_2.runes
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.slot_def
  L4_2 = L4_2.slot_id
  L4_2 = L3_2[L4_2]
  if L4_2 then
    L5_2 = A0_2.element_popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A2_2
    L8_2 = TRSTR
    L9_2 = "rune."
    L10_2 = L4_2.def
    L10_2 = L10_2.group_id
    L11_2 = ".name"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2 = L8_2[L9_2]
    L5_2(L6_2, L7_2, L8_2)
  end
end

L16_1.on_rune_slot_click = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.element_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.build_equipment_hexes
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.equip_slots
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.widget
    L7_2 = L6_2
    L6_2 = L6_2.setProperty
    L8_2 = "PressedScale"
    L9_2 = "-1"
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = L5_2.plus
    L6_2.visible = false
    L6_2 = L5_2.search
    L6_2.visible = false
    L6_2 = L5_2.text
    L6_2.visible = false
  end
end

L16_1.build_equipment_hexes = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = A0_2.heroes_list
  L3_2 = A0_2.hero_index
  L2_2 = L2_2[L3_2]
  return L1_2(L2_2)
end

L16_1.get_hero_info = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_info
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  A0_2.hero_data = L2_2
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L5_2 ~= "owner" then
      L7_2 = A0_2.hero_data
      L7_2[L5_2] = L6_2
    end
  end
  L2_2 = A0_2.hero_data
  L3_2 = L9_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.selected_at = L3_2
  L2_2 = A0_2.hero_data
  L3_2 = A0_2.hero_data
  L3_2 = L3_2.equip
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.equip = L3_2
  L2_2 = L1_2.owner
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "hero_owner"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["hero_info.mercenary_owner_format"]
    L6_2 = L1_2.owner
    L6_2 = L6_2.name
    L4_2.owner = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L2_2.caption = L3_2
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "hero_owner"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.caption = ""
  end
  L2_2 = L1_2.active_skin
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.selected_skin = L2_2
  L2_2 = L1_2.active_skin
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.active_skin = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_common_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_skin_panel
  L2_2(L3_2)
end

L16_1.fill_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.hero_data
  L2_2 = L8_1
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  A0_2.hero = L2_2
  L3_2 = L0_1.copy
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  A0_2.info_hero_data = L3_2
  L3_2 = A0_2.info_hero_data
  L4_2 = {}
  L3_2.equip = L4_2
  L3_2 = L8_1
  L4_2 = A0_2.info_hero_data
  L3_2 = L3_2(L4_2)
  A0_2.info_hero = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "titan_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L7_1.get_titan_name
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.id
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.set_hero_bg
  L3_2(L4_2)
  L3_2 = L7_1.titan_rank_to_color
  L4_2 = L1_2.rank
  L3_2 = L3_2(L4_2)
  A0_2.color = L3_2
  L3_2 = L7_1.titan_rank_to_frame
  L4_2 = L1_2.rank
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "upgrade_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "upgrade_frame"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.color
  L5_2.colour = L6_2
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "upgrade_frame"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.multistate = L3_2
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "upgrade_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.color
  L7_2 = L7_1.titan_rank_to_name
  L8_2 = L1_2.rank
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 .. L7_2
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "level"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = tostring
  L7_2 = L1_2.level
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.setup_elements_panel
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_level_panel
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_power
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_stars
  L5_2(L6_2)
  L5_2 = L2_1.titan_evolution
  L5_2 = L5_2.by_id
  L6_2 = L1_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2.equipment_slots
  L6_2 = L6_2.ranks
  L7_2 = L1_2.rank
  L6_2 = L6_2[L7_2]
  if L6_2 then
    L7_2 = 1
    L8_2 = 3
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = A0_2
      L11_2 = A0_2.fill_equip_slot
      L13_2 = L10_2
      L14_2 = L6_2
      L11_2(L12_2, L13_2, L14_2)
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.setup_info_panel
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_skill_panel
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_rune_panel
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.fill_unique_equipment
  L7_2(L8_2)
  L7_2 = nil
  L9_2 = A0_2
  L8_2 = A0_2.get_active_skin
  L8_2 = L8_2(L9_2)
  if L8_2 ~= 0 then
    L9_2 = L2_1.titans_skins
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L7_2 = L9_2.skelet
    end
  end
  L9_2 = L2_1
  L10_2 = L9_2
  L9_2 = L9_2.find_default_skin
  L11_2 = A0_2.hero_def
  L11_2 = L11_2.id
  L9_2 = L9_2(L10_2, L11_2)
  if not L7_2 then
    L10_2 = L2_1
    L11_2 = L10_2
    L10_2 = L10_2.get_titan_skelet
    L12_2 = A0_2.hero_def
    L12_2 = L12_2.id
    L13_2 = L9_2 or L13_2
    if L9_2 then
      L13_2 = L9_2.id
    end
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L7_2 = L10_2
  end
  L10_2 = A0_2._hero_skelet
  if L10_2 ~= L7_2 then
    L10_2 = A0_2.skeleton
    if L10_2 then
      L10_2 = A0_2.thread
      L11_2 = L10_2
      L10_2 = L10_2.RemoveThread
      L12_2 = A0_2.skeleton
      L12_2 = L12_2.controller
      L10_2(L11_2, L12_2)
    end
    L10_2 = L10_1.create_delayed_container
    L11_2 = {}
    L12_2 = {}
    L13_2 = 0
    L14_2 = -50
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.pos = L12_2
    L10_2 = L10_2(L11_2)
    L12_2 = L10_2
    L11_2 = L10_2.GetTransformModificator
    L11_2 = L11_2(L12_2)
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "hero_scene"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L12_2.width
    L14_2 = L12_2.height
    L15_2 = Sandbox
    L15_2 = L15_2.Vector2f
    L16_2 = L13_2 * 0.5
    L17_2 = L14_2 * 0.85
    L15_2 = L15_2(L16_2, L17_2)
    L11_2.Translate = L15_2
    A0_2._hero_skelet = L7_2
    L15_2 = L11_1.load_skeleton_animation
    L16_2 = {}
    L17_2 = A0_2._hero_skelet
    L16_2.skelet = L17_2
    L16_2.shared = true
    L18_2 = L2_2
    L17_2 = L2_2.get_skelet_scale
    L17_2 = L17_2(L18_2)
    L19_2 = L2_2
    L18_2 = L2_2.get_unit_scale
    L18_2 = L18_2(L19_2)
    L17_2 = L17_2 * L18_2
    L17_2 = L17_2 * 0.8
    L16_2.scale = L17_2
    L15_2 = L15_2(L16_2)
    L16_2 = A0_2.thread
    L17_2 = L16_2
    L16_2 = L16_2.AddThread
    L18_2 = L15_2.controller
    L16_2(L17_2, L18_2)
    A0_2.skeleton = L15_2
    L16_2 = A0_2.skeleton
    L16_2 = L16_2.controller
    L17_2 = L16_2
    L16_2 = L16_2.StartAnimation
    L18_2 = "Idle"
    L19_2 = true
    L16_2(L17_2, L18_2, L19_2)
    L12_2.object = L10_2
    L17_2 = L10_2
    L16_2 = L10_2.AddObject
    L18_2 = L15_2.container
    L16_2(L17_2, L18_2)
  end
end

L16_1.fill_common_data = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.equip_slots
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.widget
  L5_2 = nil
  L6_2 = A0_2.hero_data
  L6_2 = L6_2.equip
  L6_2 = L6_2[A1_2]
  if L6_2 then
    L7_2 = L6_2.id
    if L7_2 then
      goto lbl_18
    end
  end
  L7_2 = {}
  L7_2.id = 0
  L7_2.level = 0
  L7_2.star = 0
  L6_2 = L7_2
  ::lbl_18::
  L7_2 = L6_2.id
  if L7_2 ~= 0 then
    L5_2 = L6_2.id
  else
    L7_2 = "equip"
    L8_2 = A1_2
    L9_2 = "_id"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L5_2 = A2_2[L7_2]
  end
  L7_2 = A0_2
  L8_2 = {}
  L8_2.id = L5_2
  L8_2.idx = A1_2
  L9_2 = L6_2.level
  L8_2.level = L9_2
  L9_2 = L6_2.star
  L8_2.star = L9_2
  L9_2 = L8_2.level
  L9_2 = 0 < L9_2
  L8_2.equiped = L9_2
  if L5_2 and L5_2 ~= 0 then
    L9_2 = L2_1.titans_items
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L5_2]
    L10_2 = L9_2.level
    L8_2.required_level = L10_2
    L10_2 = L8_2.equiped
    if L10_2 then
      L10_2 = L2_1.titans_items
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L5_2]
      if L10_2 then
        L11_2 = L10_2.quality
        L12_2 = L2_1.titans_items_quality
        L12_2 = L12_2.by_id
        L12_2 = L12_2[L11_2]
        L13_2 = L12_2.max_star
        L8_2.max_stars = L13_2
      end
    end
    L10_2 = L5_1.fill_item_slot
    L11_2 = L4_2
    L12_2 = {}
    L12_2.id = L5_2
    L13_2 = L6_2.level
    L12_2.level = L13_2
    L13_2 = L6_2.star
    L12_2.star = L13_2
    L13_2 = L8_2.max_stars
    L12_2.max_stars = L13_2
    L10_2(L11_2, L12_2)
    L11_2 = L4_2
    L10_2 = L4_2.findSkinWidget
    L12_2 = "item_stars"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = L4_2.width
    L13_2 = L10_2.width
    L12_2 = L12_2 - L13_2
    L12_2 = L12_2 / 2
    L13_2 = L4_2.height
    L14_2 = L10_2.height
    L13_2 = L13_2 - L14_2
    L13_2 = L13_2 - 3
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.position = L11_2
    
    function L11_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3
      L2_3 = L7_2
      L3_3 = L2_3
      L2_3 = L2_3.click_equip_item
      L4_3 = A1_3
      L5_3 = L8_2
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L3_2.on_click = L11_2
  end
end

L16_1.fill_equip_slot = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = "ui/mercenary/skill_item.layout"
  return L1_2
end

L16_1.get_skill_item_layout = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_skill_item_layout
  return L1_2(L2_2)
end

L16_1.get_connection_item_layout = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_info
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.level
  L3_2 = L1_2.owner
  if L3_2 then
    L3_2 = L1_2.downgraded
    if not L3_2 then
      L3_2 = L1_2.owner
      L3_2 = L3_2.level
      L2_2 = L3_2 or L2_2
      if not L3_2 then
        L3_2 = L1_2.owner
        L2_2 = L3_2.team_level
      end
    end
  end
  L3_2 = L13_1.get_max_level
  L4_2 = L1_2.stars
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end

L16_1.get_max_lv = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_info
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.level
  L3_2 = L2_1.titans_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.exp
  return L4_2
end

L16_1.get_max_exp = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_info
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_max_lv
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_max_exp
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.hero_data
  L4_2 = L4_2.exp
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2 <= L4_2
  L6_2 = L5_2
  L7_2 = L4_2
  L8_2 = L3_2
  return L6_2, L7_2, L8_2
end

L16_1.is_max_exp = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L16_1.update = L17_1

function L17_1(A0_2)
  local L1_2
end

L16_1.on_show_modal = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L7_1.get_titan_item_name
  L4_2 = A2_2.id
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.element_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L16_1.click_equip_item = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_info
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.max_gs
  L4_2 = A0_2
  L3_2 = A0_2.get_max_lv
  L3_2 = L3_2(L4_2)
  if not L2_2 then
    L4_2 = require
    L5_2 = "model.titan"
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2.get_ideal
    L5_2 = L1_2.id
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = require
    L6_2 = "model.battle.titan"
    L5_2 = L5_2(L6_2)
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    L2_2 = L5_2.gs
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "power"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L12_1.int_to_string
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = A0_2.hero
  L7_2 = L7_2.gs
  L6_2, L7_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "power_percent"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L10_1.get_power_percent_label
  L6_2 = {}
  L7_2 = A0_2.hero
  L7_2 = L7_2.gs
  L6_2.gs = L7_2
  L6_2.max_gs = L2_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
end

L16_1.update_power = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.hero_data
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_stars"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.create_stars
  L5_2 = L2_2
  L6_2 = L1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = 1
  L4_2 = L7_1.titan_stars_count_in_level
  L5_2 = L1_2.stars
  L4_2 = L4_2(L5_2)
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "star_"
    L10_2 = tostring
    L11_2 = L6_2
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "star_"
      L10_2 = tostring
      L11_2 = L6_2
      L10_2 = L10_2(L11_2)
      L9_2 = L9_2 .. L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L7_1.hero_stars_in_level
      L9_2 = L1_2.stars
      L8_2 = L8_2(L9_2)
      if not L8_2 then
        L8_2 = 1
      end
      L8_2 = L6_2 <= L8_2
      L7_2.enabled = L8_2
    end
  end
end

L16_1.setup_stars = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
end

L16_1.show_error_popup = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2)
end

L16_1.on_power_line_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_def
  L3_2 = A0_2.hero_def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_model
  L3_2 = A0_2.hero
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_skills
  L1_2(L2_2)
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.update_layouts
  L1_2(L2_2)
end

L16_1.setup_skill_panel = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.skill_panel
  L4_2 = L3_2
  L3_2 = L3_2.skill_list_update_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "item_bg"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.unlocked
  if L4_2 then
    L4_2 = "#ffffff"
    if L4_2 then
      goto lbl_16
    end
  end
  L4_2 = "#b0aeae"
  ::lbl_16::
  L3_2.colour = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.findSkinWidget
  L5_2 = "frame"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L7_1.titan_rank_to_color
  L5_2 = A2_2.group_def
  L5_2 = L5_2.unlock
  L4_2 = L4_2(L5_2)
  L3_2.colour = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "lock"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.unlocked
  if L4_2 then
    L3_2.visible = false
  else
    L3_2.visible = true
    return
  end
end

L16_1.skill_list_update_widget = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
end

L16_1.on_patronage_connect_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "connect_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2.visible = false
    end
  end
end

L16_1.fill_connection_skill = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.hero_data
  L1_2 = L1_2.relics_chain
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L1_2[1]
  L3_2 = 38
  L4_2 = A0_2.relic_layout
  if not L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "relic_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.createWidgetS
    L6_2 = MyGUI
    L6_2 = L6_2.WidgetStyle
    L6_2 = L6_2.Overlapped
    L7_2 = "ItemWidget"
    L8_2 = "nx_relic_38"
    L9_2 = MyGUI
    L9_2 = L9_2.IntCoord
    L10_2 = 0
    L11_2 = 0
    L12_2 = L3_2
    L13_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = MyGUI
    L10_2 = L10_2.Align
    L10_2 = L10_2()
    L11_2 = ""
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    A0_2.relic_layout = L4_2
    L4_2 = A0_2.relic_layout
    L4_2.needMouse = true
    L4_2 = A0_2.relic_layout
    L4_2.inheritsPick = false
  end
  L4_2 = A0_2.relic_layout
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = L2_2
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_item_popup
      L3_3 = A0_3
      L4_3 = L2_2.id
      L5_3 = A0_2.hero_data
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.relic_layout
  L4_2.visible = true
  if not L2_2 then
    L4_2 = L15_1.empty_slot
    L5_2 = A0_2.relic_layout
    L4_2(L5_2)
    L4_2 = A0_2.relic_layout
    L5_2 = L4_2
    L4_2 = L4_2.findSkinWidget
    L6_2 = "plus"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2.visible = false
    end
    return
  end
  L4_2 = L15_1.fill_layout
  L5_2 = A0_2.relic_layout
  L6_2 = {}
  L7_2 = L2_2.id
  L6_2.id = L7_2
  L7_2 = L2_2.tag
  L6_2.tag = L7_2
  L7_2 = nil
  L8_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L16_1.fill_unique_equipment = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.element_popup
  if not L4_2 then
    L4_2 = L4_1
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/common/baloon_title.layout"
    L8_2 = ""
    L9_2 = A0_2.root
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L4_2 = L4_2(L5_2)
    A0_2.element_popup = L4_2
  end
  L4_2 = L7_1.get_titans_relic_name
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  L5_2 = "\n"
  L6_2 = L7_1.get_titans_relic_descr
  L7_2 = A2_2
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2 = L4_2 .. L5_2 .. L6_2
  L5_2 = A0_2.element_popup
  L6_2 = L5_2
  L5_2 = L5_2.show_on_widget
  L7_2 = A1_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L16_1.show_item_popup = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = "ui/titans/lock_skin_item.layout"
  return L1_2
end

L16_1.get_skin_item_layout = L17_1

function L17_1(A0_2, A1_2)
end

L16_1.skin_list_create_widget = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.skin_panel
  L5_2 = L4_2
  L4_2 = L4_2.skin_list_update_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "lock"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.unlocked
  L5_2 = not L5_2
  L4_2.visible = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_skin
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "tick"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2.id
  L6_2 = A2_2.def
  L6_2 = L4_2 == L6_2 or L4_2 == 0 and L6_2
  L5_2.visible = L6_2
end

L16_1.skin_list_update_widget = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = 0
  L2_2 = A0_2.hero_data
  if L2_2 then
    L2_2 = A0_2.hero_data
    L2_2 = L2_2.active_skin
    if L2_2 then
      L2_2 = A0_2.hero_data
      L1_2 = L2_2.active_skin
    end
  end
  return L1_2
end

L16_1.get_active_skin = L17_1

function L17_1(A0_2, A1_2, A2_2)
end

L16_1.select_skin = L17_1
return L16_1
