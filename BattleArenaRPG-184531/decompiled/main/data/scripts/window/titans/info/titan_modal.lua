local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.tab_bar"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.money_get"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.titans.info.equip_item_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.titans.inventory.modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "utils.animation"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "model.battle.titan"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.titans.info.info_panel_obj"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.titans.info.skill_class_obj"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.titans.info.rune_class_obj"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.anim.icon"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "utils.time"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.titans.info.patronage_heroes_modal"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "client.config"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "utils.unit_utils"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "ui.titan_cell"
L26_1 = L26_1(L27_1)
L27_1 = require
L28_1 = "model.attribs"
L27_1 = L27_1(L28_1)
L28_1 = require
L29_1 = "window.titans.info.info_atribs"
L28_1 = L28_1(L29_1)
L29_1 = require
L30_1 = "alerts.how_get_titan"
L29_1 = L29_1(L30_1)
L30_1 = require
L31_1 = "window.titans.rune.rune_popup"
L30_1 = L30_1(L31_1)
L31_1 = require
L32_1 = "window.titans.rune.rune_use_modal"
L31_1 = L31_1(L32_1)
L32_1 = require
L33_1 = "ui.scene_manager"
L32_1 = L32_1(L33_1)
L33_1 = require
L34_1 = "window.titans.info.skins_class_obj"
L33_1 = L33_1(L34_1)
L34_1 = require
L35_1 = "ui.relic_cell"
L34_1 = L34_1(L35_1)
L35_1 = require
L36_1 = "window.titans.info.unlock_action_titan_skin_modal"
L35_1 = L35_1(L36_1)
L36_1 = require
L37_1 = "window.titans.chests_modal"
L36_1 = L36_1(L37_1)
L37_1 = L0_1.class
L37_1 = L37_1()

function L38_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L37_1._init = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "skills"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L37_1.on_show = L38_1

function L38_1(A0_2)
  local L1_2
end

L37_1.on_hide = L38_1
L38_1 = L0_1.class
L38_1 = L38_1()

function L39_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L38_1._init = L39_1

function L39_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "info"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L38_1.on_show = L39_1

function L39_1(A0_2)
  local L1_2
end

L38_1.on_hide = L39_1
L39_1 = L0_1.class
L39_1 = L39_1()

function L40_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L39_1._init = L40_1

function L40_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "rune"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L39_1.on_show = L40_1

function L40_1(A0_2)
  local L1_2
end

L39_1.on_hide = L40_1
L40_1 = L0_1.class
L40_1 = L40_1()

function L41_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L40_1._init = L41_1

function L41_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "skins"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L40_1.on_show = L41_1

function L41_1(A0_2)
  local L1_2
end

L40_1.on_hide = L41_1
L41_1 = L0_1.class
L42_1 = L3_1
L41_1 = L41_1(L42_1)
L41_1.name = "titan_modal"
L42_1 = L0_1.class
L43_1 = L18_1
L42_1 = L42_1(L43_1)
L43_1 = L0_1.class
L44_1 = L19_1
L43_1 = L43_1(L44_1)
L44_1 = L0_1.class
L45_1 = L20_1
L44_1 = L44_1(L45_1)
L45_1 = L0_1.class
L46_1 = L33_1
L45_1 = L45_1(L46_1)
L41_1.titan_info_panel_class = L42_1
L41_1.titan_skill_panel_class = L43_1
L41_1.titan_rune_panel_class = L44_1
L41_1.titan_skin_panel_class = L45_1
L46_1 = "#969696"
L47_1 = "#91ff1c"
L48_1 = "#ffbc1c"

function L49_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L41_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/titans/window_titan_opened.layout"
  L3_2 = "ui/hero_info/common_hero_evo_info_opened.layout"
  L4_2 = L6_1.instance
  L4_2 = L4_2.available
  L5_2 = L4_2
  L4_2 = L4_2.titans_relics_unlocked
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L3_2 = "ui/titans/relic_evolution_panel_opened.layout"
  end
  L4_2 = {}
  L5_2 = {}
  L5_2.container = "_Main"
  L5_2.layout = "ui/titans/common_window_opened.layout"
  L6_2 = {}
  L6_2.container = "hero_place"
  L6_2.layout = "ui/titans/common_unit_opened.layout"
  L7_2 = {}
  L7_2.layout = L3_2
  L8_2 = {}
  L8_2.container = "panel_info"
  L8_2.layout = "ui/titans/open_panel_info.layout"
  L9_2 = {}
  L9_2.container = "panel_skills"
  L9_2.layout = "ui/titans/open_panel_skills.layout"
  L10_2 = {}
  L10_2.container = "panel_rune"
  L10_2.layout = "ui/titans/rune_tree.layout"
  L11_2 = {}
  L11_2.container = "panel_skins"
  L11_2.layout = "ui/titans/open_panel_skins.layout"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  L4_2[7] = L11_2
  A0_2.layout_subitems = L4_2
  A0_2.time = 0
  A0_2.state = "skills"
  L4_2 = {}
  L5_2 = L37_1
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L4_2.skills = L5_2
  L5_2 = L38_1
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L4_2.info = L5_2
  L5_2 = L39_1
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L4_2.rune = L5_2
  L5_2 = L40_1
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L4_2.skins = L5_2
  A0_2.tabs = L4_2
  A0_2.heroes_list = A1_2
  L5_2 = A0_2
  L4_2 = A0_2.find_choosen_unit
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.select_hero
  L7_2 = assert
  L8_2 = L4_2
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
end

L41_1._init = L49_1

function L49_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.ifind
  L3_2 = A0_2.heroes_list
  
  function L4_2(A0_3)
    local L1_3
    L1_3 = A1_2
    L1_3 = A0_3 == L1_3
    return L1_3
  end
  
  return L2_2(L3_2, L4_2)
end

L41_1.find_choosen_unit = L49_1

function L49_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.hero_index = A1_2
  L2_2 = L4_1.units
  L2_2 = L2_2.by_id
  L3_2 = assert
  L4_2 = A0_2.heroes_list
  L4_2 = L4_2[A1_2]
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  A0_2.hero_def = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.active_skin
  if not L3_2 then
    L3_2 = 0
  end
  A0_2.selected_skin = L3_2
  L3_2 = L2_2.active_skin
  if not L3_2 then
    L3_2 = 0
  end
  A0_2.active_skin = L3_2
end

L41_1.select_hero = L49_1

function L49_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L41_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.spheres_updater
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 <= 0 then
    L2_2 = A0_2.time
    L2_2 = L2_2 + 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_skill_points
    L2_2(L3_2)
  end
end

L41_1.update = L49_1

function L49_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.element_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.skill_points_popup
  if L1_2 then
    L1_2 = A0_2.skill_points_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.rune_popup
  if L1_2 then
    L1_2 = A0_2.rune_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.unit_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.rune_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.skin_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = L41_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L41_1.on_close = L49_1

function L49_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L41_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.error_msg_popup = L1_2
  L1_2 = L9_1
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
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "evo_progress"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L13_1.updater_boost
  L3_2 = L1_2
  L4_2 = "progressPosition"
  L5_2 = 10
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.spheres_updater = L2_2
  L2_2 = L1_1
  L3_2 = A0_2
  L4_2 = "tabs_panel"
  L5_2 = A0_2.tabs
  L6_2 = "skills"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.tab_bar = L2_2
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.set_notification
  L4_2 = "skills"
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.set_notification
  L4_2 = "info"
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.set_notification
  L4_2 = "rune"
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skill_points"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.skill_points = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_skill_points
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.build_equipment_hexes
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_info_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_skill_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_rune_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_skins_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L41_1.on_show = L49_1

function L49_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_skill_points
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L41_1.on_show_modal = L49_1

function L49_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_skills"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.state
  L2_2 = L2_2 == "skills"
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_info"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.state
  L2_2 = L2_2 == "info"
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_rune"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.state
  L2_2 = L2_2 == "rune"
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_skins"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.state
  L2_2 = L2_2 == "skins"
  L1_2.visible = L2_2
end

L41_1.show_current_state = L49_1

function L49_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  A0_2.equip_slots = L1_2
  L1_2 = 1
  L2_2 = 3
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "equip_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2.width
    if L6_2 == 44 then
      L6_2 = "ui/hero_info/equip_slot.layout"
      if L6_2 then
        goto lbl_20
      end
    end
    L6_2 = "ui/titans/equip_slot.layout"
    ::lbl_20::
    L7_2 = MyGUI
    L7_2 = L7_2.LayoutManager
    L7_2 = L7_2.getInstancePtr
    L7_2 = L7_2()
    L8_2 = L7_2
    L7_2 = L7_2.loadLayout
    L9_2 = L6_2
    L10_2 = ""
    L11_2 = L5_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L7_2 = A0_2.equip_slots
    L8_2 = {}
    L8_2.widget = L5_2
    L10_2 = L5_2
    L9_2 = L5_2.findWidget
    L11_2 = "plus"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.plus = L9_2
    L10_2 = L5_2
    L9_2 = L5_2.findWidget
    L11_2 = "text"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.text = L9_2
    L10_2 = L5_2
    L9_2 = L5_2.findWidget
    L11_2 = "search"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.search = L9_2
    
    function L9_2()
      local L0_3, L1_3
    end
    
    L8_2.on_click = L9_2
    L7_2[L4_2] = L8_2
    L8_2 = L5_2
    L7_2 = L5_2.eventMouseButtonClick
    
    function L9_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2.equip_slots
      L2_3 = L4_2
      L1_3 = L1_3[L2_3]
      L2_3 = L1_3
      L1_3 = L1_3.on_click
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L7_2(L8_2, L9_2)
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.updateChilds
  L1_2(L2_2)
end

L41_1.build_equipment_hexes = L49_1

function L49_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L41_1.on_window_close_pressed = L49_1

function L49_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  return L1_2(L2_2)
end

L41_1.get_hero_model = L49_1

function L49_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.max_level
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_max_exp
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.hero_data
  L4_2 = L4_2.exp
  L5_2 = L3_2 <= L4_2
  L6_2 = L5_2
  L7_2 = L4_2
  L8_2 = L3_2
  return L6_2, L7_2, L8_2
end

L41_1.is_max_exp = L49_1

function L49_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.start_panel_initial_pos
  if not L3_2 then
    L3_2 = A1_2.position
    A0_2.start_panel_initial_pos = L3_2
  else
    L3_2 = A0_2.start_panel_initial_pos
    A1_2.position = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_stars
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L41_1.create_stars = L49_1

function L49_1(A0_2)
  local L1_2
  L1_2 = L24_1.gui_show_stars
  L1_2 = L1_2.middle_stars
  if A0_2 > L1_2 then
    L1_2 = 1.15
    return L1_2
  else
    L1_2 = L24_1.gui_show_stars
    L1_2 = L1_2.small_stars
    if A0_2 > L1_2 then
      L1_2 = 1.05
      return L1_2
    else
      L1_2 = 1
      return L1_2
    end
  end
end

function L50_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "hero_stars"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L26_1.choose_stars_skin
  L5_2 = A2_2.stars
  L6_2 = false
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.setUserString
  L7_2 = "StarsSkin"
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L49_1
  L6_2 = A2_2.stars
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.getUserString
  L8_2 = "StarsSize"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = string
  L7_2 = L7_2.match
  L8_2 = L6_2
  L9_2 = "(%d+) (%d+)"
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = tonumber
  L11_2 = L7_2
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 * L5_2
  L9_2 = L9_2(L10_2)
  L7_2 = L9_2
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = tonumber
  L11_2 = L8_2
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 * L5_2
  L9_2 = L9_2(L10_2)
  L8_2 = L9_2
  L9_2 = L13_1.titan_stars_count_in_level
  L10_2 = A2_2.stars
  L9_2, L10_2 = L9_2(L10_2)
  L11_2 = L9_2 + L10_2
  L12_2 = 1
  L13_2 = L24_1.gui_show_stars
  L13_2 = L13_2.pet_max
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = L3_2
    L16_2 = L3_2.findWidget
    L18_2 = "star_"
    L19_2 = L15_2
    L18_2 = L18_2 .. L19_2
    L16_2 = L16_2(L17_2, L18_2)
    if L16_2 then
      L17_2 = MyGUI
      L17_2 = L17_2.Gui
      L17_2 = L17_2.getInstancePtr
      L17_2 = L17_2()
      L18_2 = L17_2
      L17_2 = L17_2.destroyWidget
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    end
  end
  L12_2 = 1
  L13_2 = L11_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = L3_2
    L16_2 = L3_2.createWidget
    L18_2 = "Widget"
    L19_2 = L4_2
    L20_2 = MyGUI
    L20_2 = L20_2.IntCoord
    L21_2 = 0
    L22_2 = L3_2.height
    L22_2 = L22_2 - L8_2
    L23_2 = L7_2
    L24_2 = L8_2
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L21_2 = MyGUI
    L21_2 = L21_2.Align
    L21_2 = L21_2()
    L22_2 = "star_"
    L23_2 = L15_2
    L22_2 = L22_2 .. L23_2
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L16_2.inheritsPick = true
    L16_2.inheritsState = true
  end
  L12_2 = assert
  L14_2 = L3_2
  L13_2 = L3_2.findWidget
  L15_2 = "star_1"
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L13_2(L14_2, L15_2)
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L13_2 = math
  L13_2 = L13_2.floor
  L14_2 = tonumber
  L16_2 = L3_2
  L15_2 = L3_2.getUserString
  L17_2 = "StarsStep"
  L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L15_2(L16_2, L17_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L14_2 = L5_2 * L14_2
  L13_2 = L13_2(L14_2)
  L14_2 = math
  L14_2 = L14_2.floor
  L15_2 = L3_2.width
  L16_2 = L12_2.width
  L17_2 = L11_2 - 1
  L17_2 = L17_2 * L13_2
  L16_2 = L16_2 + L17_2
  L15_2 = L15_2 - L16_2
  L15_2 = L15_2 / 2
  L14_2 = L14_2(L15_2)
  L15_2 = 1
  L16_2 = L11_2
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L20_2 = L3_2
    L19_2 = L3_2.findWidget
    L21_2 = "star_"
    L22_2 = L18_2
    L21_2 = L21_2 .. L22_2
    L19_2 = L19_2(L20_2, L21_2)
    L20_2 = L19_2.position
    L20_2.left = L14_2
    L19_2.position = L20_2
    L19_2.visible = true
    L19_2.enabled = false
    L14_2 = L14_2 + L13_2
  end
end

L41_1.fill_stars = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.is_max_exp
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "getexp"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "exp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.progressRange = L3_2
  L5_2.progressPosition = L2_2
  if not L1_2 then
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "exp_progress_label"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L10_1.int_to_string
    L8_2 = L2_2
    L7_2 = L7_2(L8_2)
    L8_2 = "/"
    L9_2 = L10_1.int_to_string
    L10_2 = L3_2
    L9_2 = L9_2(L10_2)
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2.caption = L7_2
    if L4_2 then
      L7_2 = L4_2
      L6_2 = L4_2.changeWidgetSkin
      L8_2 = "nx_common_green_button_add"
      L6_2(L7_2, L8_2)
    end
  else
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "exp_progress_label"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.MAXIMUM"]
    L6_2.caption = L7_2
    if L4_2 then
      L7_2 = L4_2
      L6_2 = L4_2.changeWidgetSkin
      L8_2 = "nx_common_gray_button_add"
      L6_2(L7_2, L8_2)
    end
  end
end

L41_1.fill_level_panel = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = L6_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_model
  L2_2 = L2_2(L3_2)
  L3_2 = assert
  L4_2 = L2_2
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.dump
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2 = L4_2(L5_2)
  L3_2.selected_at = L4_2
  A0_2.hero_data = L3_2
  L4_2 = L17_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  A0_2.hero = L4_2
  L5_2 = L0_1.copy
  L6_2 = A0_2.hero_data
  L5_2 = L5_2(L6_2)
  A0_2.info_hero_data = L5_2
  L5_2 = A0_2.info_hero_data
  L6_2 = {}
  L5_2.equip = L6_2
  L5_2 = L17_1
  L6_2 = A0_2.info_hero_data
  L5_2 = L5_2(L6_2)
  A0_2.info_hero = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "titan_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L13_1.get_titan_name
  L7_2 = A0_2.hero_def
  L7_2 = L7_2.id
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.set_hero_bg
  L5_2(L6_2)
  L5_2 = L13_1.titan_rank_to_color
  L6_2 = L3_2.rank
  L5_2 = L5_2(L6_2)
  A0_2.color = L5_2
  L5_2 = L13_1.titan_rank_to_frame
  L6_2 = L3_2.rank
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "upgrade_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findSkinWidget
  L9_2 = "upgrade_frame"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.color
  L7_2.colour = L8_2
  L8_2 = L6_2
  L7_2 = L6_2.findSkinWidget
  L9_2 = "upgrade_frame"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.multistate = L5_2
  L8_2 = L6_2
  L7_2 = L6_2.findSkinWidget
  L9_2 = "upgrade_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.color
  L9_2 = L13_1.titan_rank_to_name
  L10_2 = L3_2.rank
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "level"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = tostring
  L9_2 = L3_2.level
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.setup_elements_panel
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.fill_level_panel
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.update_power
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_stars
  L7_2(L8_2)
  L7_2 = L3_2.rank
  if not L7_2 then
    L7_2 = 1
  end
  L9_2 = L2_2
  L8_2 = L2_2.get_equip_info
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = 1
    L10_2 = 3
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = A0_2
      L13_2 = A0_2.fill_equip_slot
      L15_2 = L12_2
      L16_2 = L8_2
      L13_2(L14_2, L15_2, L16_2)
    end
  else
    L9_2 = log
    L9_2 = L9_2.error
    L10_2 = "not found quip slots for"
    L11_2 = A0_2.hero_def
    L11_2 = L11_2.id
    L12_2 = L7_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L10_2 = A0_2
  L9_2 = A0_2.setup_info_panel
  L9_2(L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.setup_skill_panel
  L9_2(L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.setup_rune_panel
  L9_2(L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.update_skin_panel
  L9_2(L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.fill_unique_equipment
  L9_2(L10_2)
  L9_2 = nil
  L11_2 = A0_2
  L10_2 = A0_2.get_active_skin
  L10_2 = L10_2(L11_2)
  if L10_2 ~= 0 then
    L12_2 = L2_2
    L11_2 = L2_2.get_skin_skelet
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L9_2 = L11_2
  end
  L11_2 = L4_1
  L12_2 = L11_2
  L11_2 = L11_2.find_default_skin
  L13_2 = A0_2.hero_def
  L13_2 = L13_2.id
  L11_2 = L11_2(L12_2, L13_2)
  if not L9_2 then
    L12_2 = L4_1
    L13_2 = L12_2
    L12_2 = L12_2.get_titan_skelet
    L14_2 = A0_2.hero_def
    L14_2 = L14_2.id
    L15_2 = L11_2.id
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L9_2 = L12_2
  end
  L12_2 = A0_2._hero_skelet
  if L12_2 ~= L9_2 then
    L12_2 = A0_2.skeleton
    if L12_2 then
      L12_2 = A0_2.thread
      L13_2 = L12_2
      L12_2 = L12_2.RemoveThread
      L14_2 = A0_2.skeleton
      L14_2 = L14_2.controller
      L12_2(L13_2, L14_2)
    end
    L12_2 = L11_1.create_delayed_container
    L13_2 = {}
    L14_2 = {}
    L15_2 = 0
    L16_2 = -50
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.pos = L14_2
    L12_2 = L12_2(L13_2)
    L14_2 = L12_2
    L13_2 = L12_2.GetTransformModificator
    L13_2 = L13_2(L14_2)
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "hero_scene"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L14_2.width
    L16_2 = L14_2.height
    L17_2 = Sandbox
    L17_2 = L17_2.Vector2f
    L18_2 = L15_2 * 0.5
    L19_2 = L16_2 * 0.85
    L17_2 = L17_2(L18_2, L19_2)
    L13_2.Translate = L17_2
    A0_2._hero_skelet = L9_2
    L17_2 = L16_1.load_skeleton_animation
    L18_2 = {}
    L19_2 = A0_2._hero_skelet
    L18_2.skelet = L19_2
    L18_2.shared = true
    L20_2 = L4_2
    L19_2 = L4_2.get_skelet_scale
    L19_2 = L19_2(L20_2)
    L21_2 = L4_2
    L20_2 = L4_2.get_unit_scale
    L20_2 = L20_2(L21_2)
    L19_2 = L19_2 * L20_2
    L19_2 = L19_2 * 0.8
    L18_2.scale = L19_2
    L17_2 = L17_2(L18_2)
    L18_2 = A0_2.thread
    L19_2 = L18_2
    L18_2 = L18_2.AddThread
    L20_2 = L17_2.controller
    L18_2(L19_2, L20_2)
    A0_2.skeleton = L17_2
    L18_2 = A0_2.skeleton
    L18_2 = L18_2.controller
    L19_2 = L18_2
    L18_2 = L18_2.StartAnimation
    L20_2 = "Idle"
    L21_2 = true
    L18_2(L19_2, L20_2, L21_2)
    L14_2.object = L12_2
    L19_2 = L12_2
    L18_2 = L12_2.AddObject
    L20_2 = L17_2.container
    L18_2(L19_2, L20_2)
  end
  L13_2 = A0_2
  L12_2 = A0_2.fill_evolution
  L14_2 = L2_2
  L12_2(L13_2, L14_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "upgrade"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L2_2.rank
  L14_2 = L2_1.max_titan_rank
  if L13_2 >= L14_2 then
    L12_2.enabled = false
    L13_2 = TRSTR
    L13_2 = L13_2["inventory.MAXIMUM"]
    L12_2.caption = L13_2
  else
    L14_2 = L2_2
    L13_2 = L2_2.all_slots_upgraded
    L13_2 = L13_2(L14_2)
    L12_2.enabled = true
    L14_2 = "nx_common_gray_button"
    if L13_2 then
      L14_2 = "nx_common_animated_green_button"
    end
    L16_2 = L12_2
    L15_2 = L12_2.changeWidgetSkin
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = TRSTR
    L15_2 = L15_2["hero_info.upgrade"]
    L12_2.caption = L15_2
  end
end

L41_1.fill_data = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L6_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.titans
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L29_1.get_action_info
  L5_2 = "titan_packs"
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_stone_item_id
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.active
  if L6_2 then
    L6_2 = nil
    L7_2 = ipairs
    L8_2 = L4_2.sale_def
    if not L8_2 then
      L8_2 = {}
    end
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.item_id
      if L12_2 == L5_2 then
        L12_2 = true
        return L12_2
      end
    end
  end
  L6_2 = L1_2.model
  L6_2 = L6_2.titans_arena
  L8_2 = L6_2
  L7_2 = L6_2.is_active
  L10_2 = L1_2
  L9_2 = L1_2.server_time
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  if L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.get_season_units
    L7_2 = L7_2(L8_2)
    L8_2 = L0_1.is_element_in_table
    L9_2 = L7_2
    L10_2 = A0_2.hero_def
    L10_2 = L10_2.id
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = true
      return L8_2
    end
  end
  L7_2 = false
  return L7_2
end

L41_1.is_in_actions = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sphere_icon"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L25_1.is_premium
    L4_2 = A1_2.id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = "icon_legend_titan_sphere"
      if L4_2 then
        goto lbl_16
      end
    end
    L4_2 = "icon_titan_sphere"
    ::lbl_16::
    L5_2 = images
    L5_2 = L5_2.icons
    L5_2 = L5_2.loot
    L5_2 = L5_2[L4_2]
    L2_2.image = L5_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "evolution_line"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "evo_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "evo_progress_label"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = true
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "evolution_label"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2.visible = false
  end
  L7_2 = L4_1.titans_evolve_levels
  L7_2 = L7_2.by_id
  L8_2 = A0_2.hero_data
  L8_2 = L8_2.stars
  L8_2 = L8_2 + 1
  L7_2 = L7_2[L8_2]
  if not L7_2 then
    L4_2.progressRange = 1
    L8_2 = A0_2.spheres_updater
    L9_2 = L8_2
    L8_2 = L8_2.set_value
    L10_2 = 1
    L8_2(L9_2, L10_2)
    L8_2 = A0_2.spheres_updater
    L9_2 = L8_2
    L8_2 = L8_2.force
    L8_2(L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["inventory.MAXIMUM"]
    L5_2.caption = L8_2
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "evolution"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "get_herostone"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L8_2 = {}
    L9_2 = 173
    L10_2 = L3_2.size
    L10_2 = L10_2.height
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L3_2.size = L8_2
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "special_label_btn"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "special_label"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  else
    L8_2 = L6_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.inventory
    L9_2 = L8_2
    L8_2 = L8_2.get_hero_stones
    L10_2 = A0_2.hero_def
    L10_2 = L10_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A1_2
    L9_2 = A1_2.get_stones_for_evolve
    L9_2 = L9_2(L10_2)
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "evolution"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = true
    L4_2.progressRange = L9_2
    L10_2 = A0_2.spheres_updater
    L11_2 = L10_2
    L10_2 = L10_2.set_value
    L12_2 = math
    L12_2 = L12_2.min
    L13_2 = L8_2
    L14_2 = L9_2
    L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2)
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = A0_2.spheres_updater
    L11_2 = L10_2
    L10_2 = L10_2.force
    L10_2(L11_2)
    L4_2.visible = true
    L10_2 = L10_1.int_to_string
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L11_2 = "/"
    L12_2 = L10_1.int_to_string
    L13_2 = L9_2
    L12_2 = L12_2(L13_2)
    L10_2 = L10_2 .. L11_2 .. L12_2
    L5_2.caption = L10_2
    if L8_2 >= L9_2 then
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "evolution"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = true
      if L6_2 then
        L6_2.visible = true
      end
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "get_herostone"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = false
      L10_2 = L3_2.size
      L11_2 = A0_2.root
      L12_2 = L11_2
      L11_2 = L11_2.findWidget
      L13_2 = "evolution"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2 = L11_2.position
      L11_2 = L11_2.left
      L11_2 = L11_2 - 3
      L12_2 = L3_2.position
      L12_2 = L12_2.left
      L11_2 = L11_2 - L12_2
      L10_2.width = L11_2
      L3_2.size = L10_2
      L12_2 = A1_2
      L11_2 = A1_2.get_evolve_cost
      L11_2 = L11_2(L12_2)
      L12_2 = L13_1.configure_purchase_button
      L13_2 = A0_2.root
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "evolution"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L11_2
      L15_2 = L2_1.currency
      L15_2 = L15_2.gold
      L12_2(L13_2, L14_2, L15_2)
      L12_2 = A0_2.root
      L13_2 = L12_2
      L12_2 = L12_2.findWidget
      L14_2 = "special_label_btn"
      L12_2 = L12_2(L13_2, L14_2)
      L12_2.visible = false
      L12_2 = A0_2.root
      L13_2 = L12_2
      L12_2 = L12_2.findWidget
      L14_2 = "special_label"
      L12_2 = L12_2(L13_2, L14_2)
      L12_2.visible = false
    else
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "evolution"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = false
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "get_herostone"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = true
      L10_2 = L3_2.size
      L11_2 = A0_2.root
      L12_2 = L11_2
      L11_2 = L11_2.findWidget
      L13_2 = "get_herostone"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2 = L11_2.position
      L11_2 = L11_2.left
      L11_2 = L11_2 - 3
      L12_2 = L3_2.position
      L12_2 = L12_2.left
      L11_2 = L11_2 - L12_2
      L10_2.width = L11_2
      L3_2.size = L10_2
      L12_2 = A0_2
      L11_2 = A0_2.is_in_actions
      L11_2 = L11_2(L12_2)
      L12_2 = A0_2.root
      L13_2 = L12_2
      L12_2 = L12_2.findWidget
      L14_2 = "special_label_btn"
      L12_2 = L12_2(L13_2, L14_2)
      L12_2.visible = L11_2
      L12_2 = A0_2.root
      L13_2 = L12_2
      L12_2 = L12_2.findWidget
      L14_2 = "special_label"
      L12_2 = L12_2(L13_2, L14_2)
      L12_2.visible = L11_2
    end
  end
end

L41_1.fill_evolution = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_info"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.titan_info_panel_class
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.unit_info_panel = L2_2
end

L41_1.load_info_panel = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_skills"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.titan_skill_panel_class
  L3_2 = L1_2
  L4_2 = A0_2
  L5_2 = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.skill_panel = L2_2
  L3_2 = A0_2.skill_panel
  L4_2 = L3_2
  L3_2 = L3_2.create_skill_list
  L3_2(L4_2)
end

L41_1.load_skill_panel = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_skins"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2.skin_panel
    if not L2_2 then
      L2_2 = A0_2.titan_skin_panel_class
      L3_2 = L1_2
      L4_2 = A0_2
      L5_2 = true
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      A0_2.skin_panel = L2_2
      L2_2 = A0_2.skin_panel
      L3_2 = L2_2
      L2_2 = L2_2.load_layout
      L2_2(L3_2)
      L2_2 = A0_2.skin_panel
      L3_2 = L2_2
      L2_2 = L2_2.create_skin_list
      L2_2(L3_2)
    end
  end
end

L41_1.load_skins_panel = L50_1

function L50_1(A0_2)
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

L41_1.load_rune_panel = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.unit_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_def
  L3_2 = A0_2.hero_def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.unit_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.unit_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_stats
  L1_2(L2_2)
end

L41_1.setup_info_panel = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_ressources
  L1_2(L2_2)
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

L41_1.setup_skill_panel = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.rune_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_def
  L3_2 = A0_2.hero_def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.rune_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.rune_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_rune_data
  L1_2(L2_2)
end

L41_1.setup_rune_panel = L50_1

function L50_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_model
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.inventory
  L7_2 = L6_2
  L6_2 = L6_2.get_hero_stones
  L8_2 = A0_2.hero_def
  L8_2 = L8_2.id
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_stones_for_evolve
  L7_2 = L7_2(L8_2)
  if L6_2 < L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.show_error_popup
    L10_2 = A1_2
    L11_2 = TRSTR
    L11_2 = L11_2["titan_info.not_enough_stones"]
    L12_2 = {}
    L13_2 = A2_2
    L14_2 = A3_2
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L41_1.on_evolution_MouseButtonPressed = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._lock_evolution
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.evoluate_hero
  L2_2(L3_2)
end

L41_1.on_evolution_MouseButtonClick = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_model
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_stones
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_stones_for_evolve
  L4_2 = L4_2(L5_2)
  if L3_2 < L4_2 then
    return
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_evolve_cost
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gold
  if L5_2 > L6_2 then
    L6_2 = A1_2.check_gold
    if L6_2 then
      return
    end
    A1_2.check_gold = true
    L6_2 = L7_1.need_more_gold
    L7_2 = {}
    L7_2.cost = L5_2
    L6_2(L7_2)
    return
  end
  L6_2 = A0_2.hero_def
  L6_2 = L6_2.id
  L7_2 = A0_2.hero_data
  L8_2 = L12_1.evolve_hero
  L9_2 = {}
  L9_2.hero_id = L6_2
  L8_2 = L8_2(L9_2)
  L9_2 = L6_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.execute
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  if not L9_2 then
    return
  end
  L10_2 = A0_2
  L9_2 = A0_2.fill_level_panel
  L9_2(L10_2)
  L9_2 = L11_1.absolute_center
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "sphere_icon"
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L10_2(L11_2, L12_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L10_2 = L11_1.absolute_center
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "star_"
  L14_2 = L7_2.stars
  L14_2 = L14_2 + 1
  L13_2 = L13_2 .. L14_2
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L11_2(L12_2, L13_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L11_2 = L25_1.is_premium
  L12_2 = L6_2
  L11_2 = L11_2(L12_2)
  if L11_2 then
    L12_2 = "icon_legend_titan_sphere"
    if L12_2 then
      goto lbl_78
    end
  end
  L12_2 = "icon_titan_sphere"
  ::lbl_78::
  L13_2 = L8_1.create_fireworks
  L14_2 = {}
  L14_2.start_pos = L9_2
  L15_2 = images
  L15_2 = L15_2.icons
  L15_2 = L15_2.loot
  L15_2 = L15_2[L12_2]
  L14_2.icon = L15_2
  L14_2.modal = A0_2
  L14_2.end_pos = L10_2
  L14_2.skip_sound = true
  L13_2(L14_2)
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "evo_progress"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "evo_progress_label"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.visible = false
  L14_2 = L4_1.titans_evolve_levels
  L14_2 = L14_2.by_id
  L15_2 = L7_2.stars
  L15_2 = L15_2 + 2
  L14_2 = L14_2[L15_2]
  if not L14_2 then
    L15_2 = A0_2.spheres_updater
    L16_2 = L15_2
    L15_2 = L15_2.set_value
    L17_2 = 0
    L15_2(L16_2, L17_2)
  else
    L15_2 = L6_1.instance
    L15_2 = L15_2.model
    L15_2 = L15_2.inventory
    L16_2 = L15_2
    L15_2 = L15_2.get_hero_stones
    L17_2 = A0_2.hero_def
    L17_2 = L17_2.id
    L15_2 = L15_2(L16_2, L17_2)
    L17_2 = L2_2
    L16_2 = L2_2.get_stones_for_evolve
    L16_2 = L16_2(L17_2)
    L13_2.progressRange = L16_2
    L17_2 = A0_2.spheres_updater
    L18_2 = L17_2
    L17_2 = L17_2.set_value
    L19_2 = L16_2
    L17_2(L18_2, L19_2)
    L17_2 = A0_2.spheres_updater
    L18_2 = L17_2
    L17_2 = L17_2.force
    L17_2(L18_2)
    L17_2 = A0_2.spheres_updater
    L18_2 = L17_2
    L17_2 = L17_2.set_value
    L19_2 = math
    L19_2 = L19_2.min
    L20_2 = L15_2
    L21_2 = L16_2
    L19_2, L20_2, L21_2 = L19_2(L20_2, L21_2)
    L17_2(L18_2, L19_2, L20_2, L21_2)
  end
  L15_2 = {}
  L16_2 = "improve_titan_stars"
  L17_2 = tostring
  L18_2 = L6_2
  L17_2 = L17_2(L18_2)
  L15_2.k1 = L17_2
  L17_2 = L2_2.stars
  L15_2.k3 = L17_2
  L15_2[1] = L16_2
  L16_2 = L13_1.spent_items_stat
  L17_2 = {}
  L18_2 = {}
  L19_2 = A0_2.hero_def
  L19_2 = L19_2.soul_stone_id
  L18_2.id = L19_2
  L18_2.amount = L4_2
  L17_2[1] = L18_2
  L18_2 = L15_2
  L16_2(L17_2, L18_2)
  if 0 < L5_2 then
    L16_2 = application
    L16_2 = L16_2.stat
    L17_2 = L16_2
    L16_2 = L16_2.spent
    L18_2 = {}
    L18_2.currency = "gold"
    L18_2.amount = L5_2
    L18_2.mechanics = L15_2
    L19_2 = L6_1.instance
    L19_2 = L19_2.model
    L19_2 = L19_2.user
    L19_2 = L19_2.resources
    L19_2 = L19_2.gold
    L18_2.value = L19_2
    L16_2(L17_2, L18_2)
  end
  L16_2 = {}
  L17_2 = "improve_titan_stars"
  L18_2 = tostring
  L19_2 = L6_2
  L18_2 = L18_2(L19_2)
  L16_2.item = L18_2
  L18_2 = L2_2.level
  L16_2.count = L18_2
  L18_2 = tonumber
  L19_2 = L2_2.rank
  L18_2 = L18_2(L19_2)
  L16_2.value = L18_2
  L18_2 = L2_2.stars
  L16_2.k3 = L18_2
  L16_2[1] = L17_2
  L17_2 = application
  L17_2 = L17_2.stat
  L18_2 = L17_2
  L17_2 = L17_2.send_event
  L19_2 = "titan_upgrade"
  L20_2 = L16_2
  L17_2(L18_2, L19_2, L20_2)
  L18_2 = A0_2
  L17_2 = A0_2.start_thread
  
  function L19_2()
    local L0_3, L1_3, L2_3, L3_3
    A0_2._lock_evolution = true
    L0_3 = ui_event_sound
    L1_3 = "evolution"
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_data
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_power
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_stars
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_evolution
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.get_hero_model
    L2_3, L3_3 = L2_3(L3_3)
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2.skeleton
    L0_3 = L0_3.controller
    L1_3 = L0_3
    L0_3 = L0_3.StartAnimation
    L2_3 = "atk"
    L3_3 = 1
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2.skeleton
    L0_3 = L0_3.controller
    L1_3 = L0_3
    L0_3 = L0_3.AddAnimation
    L2_3 = "Idle"
    L3_3 = 0
    L0_3(L1_3, L2_3, L3_3)
    A0_2._lock_evolution = false
  end
  
  L17_2(L18_2, L19_2)
end

L41_1.evoluate_hero = L50_1

function L50_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_model
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.rank
  L7_2 = L2_1.max_titan_rank
  if L6_2 >= L7_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_error_popup
    L8_2 = A1_2
    L9_2 = TRSTR
    L9_2 = L9_2["titan_info.upgrade_not_available.max_rank"]
    L6_2(L7_2, L8_2, L9_2)
  else
    L7_2 = L5_2
    L6_2 = L5_2.all_slots_upgraded
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.show_error_popup
      L8_2 = A1_2
      L9_2 = TRSTR
      L9_2 = L9_2["titan_info.upgrade_not_available.items"]
      L6_2(L7_2, L8_2, L9_2)
    else
      L7_2 = A0_2
      L6_2 = A0_2.do_upgrade_hero
      L6_2(L7_2)
    end
  end
end

L41_1.on_upgrade_MouseButtonClick = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.all_slots_upgraded
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = A0_2.name
    L4_2 = " can not upgrade pet - need all slots"
    L3_2 = L3_2 .. L4_2
    L2_2(L3_2)
  else
    L2_2 = L5_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["titan_info.alert.are_you_sure_to_upgrade"]
    L3_2.text = L4_2
    L4_2 = {}
    
    function L5_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.upgrade_hero
      L0_3(L1_3)
    end
    
    L4_2.on = L5_2
    L3_2.ok = L4_2
    L4_2 = {}
    L4_2.red = true
    L3_2.cancel = L4_2
    L2_2(L3_2)
  end
end

L41_1.do_upgrade_hero = L50_1

function L50_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = require
  L6_2 = "window.titans.info.improve_modal"
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = A0_2.hero_def
  L7_2 = L7_2.id
  L6_2.hero_id = L7_2
  L7_2 = true
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.start_thread
  
  function L8_2()
    local L0_3, L1_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L5_2.pointer
    if L0_3 then
      L0_3 = L5_2.pointer
      A0_2.need_pointer = L0_3
      L0_3 = {}
      A0_2.pointer_data = L0_3
      L0_3 = A0_2.pointer_data
      L1_3 = L5_2._can_equip_slot
      L0_3.equip = L1_3
      L0_3 = A0_2.pointer_data
      L1_3 = L5_2.skills_for_upgrade
      L0_3.skills = L1_3
      L0_3 = A0_2.pointer_data
      L1_3 = L5_2.can_evolve_equip
      L0_3.evolve_equip = L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_pointer
      L0_3(L1_3)
    end
  end
  
  L6_2(L7_2, L8_2)
end

L41_1.on_power_line_MouseButtonClick = L50_1

function L50_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L6_2 = A0_2
  L5_2 = A0_2.on_power_line_MouseButtonClick
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L41_1.on_name_space_MouseButtonClick = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_error_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["titan_info.soul_stone.evolution"]
  L2_2(L3_2, L4_2, L5_2)
end

L41_1.on_evolution_line_MouseButtonPressed = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_error_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["hero_info.exp_description"]
  L2_2(L3_2, L4_2, L5_2)
end

L41_1.on_level_line_MouseButtonPressed = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.hero_def
  L1_2 = L1_2.id
  L2_2 = L12_1.upgrade_titan_rank
  L3_2 = {}
  L3_2.unit_id = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.skill_panel
  L4_2 = L3_2
  L3_2 = L3_2.reset_cache
  L3_2(L4_2)
  L3_2 = 0.8
  L4_2 = 0
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_model
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = "improve_titan_rank"
  L8_2 = L5_2.stars
  L6_2.k3 = L8_2
  L6_2.item = L1_2
  L8_2 = tonumber
  L9_2 = L5_2.rank
  L8_2 = L8_2(L9_2)
  L6_2.value = L8_2
  L8_2 = L5_2.level
  L6_2.count = L8_2
  L6_2[1] = L7_2
  L7_2 = application
  L7_2 = L7_2.stat
  L8_2 = L7_2
  L7_2 = L7_2.send_event
  L9_2 = "titan_upgrade"
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "upgrade"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.enabled = false
    L0_3 = ui_event_sound
    L1_3 = "merge"
    L0_3(L1_3)
    L0_3 = L0_1.pause
    L1_3 = L4_2
    L0_3(L1_3)
    L0_3 = 1
    L1_3 = 3
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = A0_2.equip_slots
      L4_3 = L4_3[L3_3]
      L4_3 = L4_3.widget
      L5_3 = L11_1.absolute_center
      L6_3 = L4_3
      L5_3 = L5_3(L6_3)
      L6_3 = L11_1.widget_to_sprite
      L7_3 = L4_3
      L6_3 = L6_3(L7_3)
      L7_3 = L11_1.absolute_center
      L8_3 = A0_2.root
      L9_3 = L8_3
      L8_3 = L8_3.findWidget
      L10_3 = "hero_scene"
      L8_3, L9_3, L10_3, L11_3, L12_3 = L8_3(L9_3, L10_3)
      L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3, L12_3)
      L8_3 = L8_1.play
      L9_3 = {}
      L10_3 = A0_2
      L9_3.modal = L10_3
      L9_3.icon = L6_3
      L9_3.start_pos = L5_3
      L10_3 = {}
      L11_3 = L7_3[1]
      L12_3 = L7_3[2]
      L12_3 = L12_3 + 40
      L10_3[1] = L11_3
      L10_3[2] = L12_3
      L9_3.end_pos = L10_3
      L10_3 = L3_2
      L9_3.time = L10_3
      L9_3.hide_time = 0.05
      L9_3.end_scale = 0.1
      L10_3 = {}
      L11_3 = 0
      L12_3 = -50
      L10_3[1] = L11_3
      L10_3[2] = L12_3
      L9_3.delta = L10_3
      L8_3(L9_3)
    end
    L0_3 = L0_1.pause
    L1_3 = L3_2
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_data
    L0_3(L1_3)
    L0_3 = A0_2.skeleton
    L0_3 = L0_3.controller
    L1_3 = L0_3
    L0_3 = L0_3.StartAnimation
    L2_3 = "Cheer"
    L3_3 = 1
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2.skeleton
    L0_3 = L0_3.controller
    L1_3 = L0_3
    L0_3 = L0_3.AddAnimation
    L2_3 = "Idle"
    L3_3 = 0
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
end

L41_1.upgrade_hero = L50_1

function L50_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2.required_level
  if L3_2 then
    L3_2 = A2_2.required_level
    L4_2 = A0_2.hero_data
    L4_2 = L4_2.level
    if L3_2 > L4_2 then
      L3_2 = L0_1.format
      L4_2 = {}
      L5_2 = TRSTR
      L5_2 = L5_2["titan_equip_upgrade.level_required"]
      L6_2 = A2_2.required_level
      L4_2.level = L6_2
      L4_2[1] = L5_2
      L3_2 = L3_2(L4_2)
      L4_2 = A0_2.error_msg_popup
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
      return
    end
  end
  L3_2 = A2_2.idx
  L4_2 = A0_2.hero_data
  L4_2 = L4_2.equip
  L4_2 = L4_2[L3_2]
  L5_2 = L14_1
  L6_2 = A0_2.hero_data
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
    A0_2._lock_evolution = true
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L5_2._upgraded
    if L0_3 then
      L0_3 = A0_2.hero_data
      L0_3 = L0_3.equip
      L1_3 = L3_2
      L0_3 = L0_3[L1_3]
      L1_3 = L0_3.level
      if L1_3 == 0 then
        A0_2._lock_evolution = nil
        return
      end
      L1_3 = L4_1.titans_items
      L1_3 = L1_3.by_id
      L2_3 = L0_3.id
      L1_3 = L1_3[L2_3]
      L2_3 = {}
      L3_3 = L0_3.level
      L4_3 = L4_2.level
      L3_3 = L3_3 - L4_3
      L4_3 = L0_3.star
      L5_3 = L4_2.star
      L4_3 = L4_3 - L5_3
      L5_3 = ipairs
      L6_3 = L27_1.attrib_names
      L5_3, L6_3, L7_3 = L5_3(L6_3)
      for L8_3, L9_3 in L5_3, L6_3, L7_3 do
        L10_3 = "INC_"
        L11_3 = L9_3
        L10_3 = L10_3 .. L11_3
        L10_3 = L1_3[L10_3]
        if not L10_3 then
          L10_3 = 0
        end
        L11_3 = L9_3
        L12_3 = "_S"
        L11_3 = L11_3 .. L12_3
        L11_3 = L1_3[L11_3]
        if not L11_3 then
          L11_3 = 0
        end
        L12_3 = L1_3[L9_3]
        if not L12_3 then
          L12_3 = 0
        end
        L13_3 = L4_2.level
        if L13_3 == 0 and 0 < L12_3 then
          L13_3 = L2_3[L9_3]
          if not L13_3 then
            L2_3[L9_3] = L12_3
          end
        else
          if 0 < L10_3 and 0 < L3_3 then
            L13_3 = L2_3[L9_3]
            if not L13_3 then
              L2_3[L9_3] = 0
            end
            L13_3 = L2_3[L9_3]
            L14_3 = L10_3 * L3_3
            L13_3 = L13_3 + L14_3
            L2_3[L9_3] = L13_3
          end
          if 0 < L11_3 and 0 < L4_3 then
            L13_3 = L2_3[L9_3]
            if not L13_3 then
              L2_3[L9_3] = 0
            end
            L13_3 = L2_3[L9_3]
            L14_3 = L11_3 * L4_3
            L13_3 = L13_3 + L14_3
            L2_3[L9_3] = L13_3
          end
        end
      end
      L5_3 = ui_event_sound
      L6_3 = "get_item"
      L5_3(L6_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.show_upgrade_fly_popups
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.get_diff_attribs
      L9_3 = L2_3
      L7_3 = L7_3(L8_3, L9_3)
      L8_3 = A0_2.root
      L9_3 = L8_3
      L8_3 = L8_3.findWidget
      L10_3 = "equip_"
      L11_3 = L3_2
      L10_3 = L10_3 .. L11_3
      L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L8_3(L9_3, L10_3)
      L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
      L5_3 = L21_1.animate_widget
      L6_3 = A0_2.root
      L7_3 = L6_3
      L6_3 = L6_3.findWidget
      L8_3 = "a_equip_"
      L9_3 = L3_2
      L8_3 = L8_3 .. L9_3
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = nil
      L8_3 = 1.2
      L5_3(L6_3, L7_3, L8_3)
    end
    A0_2._lock_evolution = nil
  end
  
  L6_2(L7_2, L8_2)
end

L41_1.click_equip_item = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_titan_equip_info
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L41_1.get_equip_info = L50_1

function L50_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A0_2.equip_slots
  L3_2 = L3_2[A1_2]
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "equip_"
  L7_2 = A1_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "a_equip_"
    L8_2 = A1_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2.width
    if L6_2 == 44 then
      L6_2 = "titan_item_button_44"
      if L6_2 then
        goto lbl_24
      end
    end
    L6_2 = "titan_item_button"
    ::lbl_24::
    L8_2 = L5_2
    L7_2 = L5_2.createWidgetS
    L9_2 = MyGUI
    L9_2 = L9_2.WidgetStyle
    L9_2 = L9_2.Overlapped
    L10_2 = "XButton"
    L11_2 = L6_2
    L12_2 = MyGUI
    L12_2 = L12_2.IntCoord
    L13_2 = 0
    L14_2 = 0
    L15_2 = L5_2.width
    L16_2 = L5_2.height
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = MyGUI
    L13_2 = L13_2.Align
    L13_2 = L13_2()
    L14_2 = ""
    L15_2 = "equip_"
    L16_2 = A1_2
    L15_2 = L15_2 .. L16_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L4_2 = L7_2
    L7_2 = L4_2.width
    if L7_2 == 44 then
      L7_2 = "ui/hero_info/equip_slot.layout"
      if L7_2 then
        goto lbl_53
      end
    end
    L7_2 = "ui/titans/equip_slot.layout"
    ::lbl_53::
    L8_2 = MyGUI
    L8_2 = L8_2.LayoutManager
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.loadLayout
    L10_2 = L7_2
    L11_2 = ""
    L12_2 = L4_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L3_2.widget = L4_2
    L9_2 = L4_2
    L8_2 = L4_2.findWidget
    L10_2 = "plus"
    L8_2 = L8_2(L9_2, L10_2)
    L3_2.plus = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.findWidget
    L10_2 = "text"
    L8_2 = L8_2(L9_2, L10_2)
    L3_2.text = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.findWidget
    L10_2 = "search"
    L8_2 = L8_2(L9_2, L10_2)
    L3_2.search = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.eventMouseButtonClick
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = L3_2
      L2_3 = L1_3
      L1_3 = L1_3.on_click
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L8_2(L9_2, L10_2)
  end
  L5_2 = nil
  L6_2 = A0_2.hero_data
  L6_2 = L6_2.equip
  L6_2 = L6_2[A1_2]
  L7_2 = L6_2.id
  if L7_2 ~= 0 then
    L5_2 = L6_2.id
  end
  L7_2 = A0_2.hero_data
  L7_2 = L7_2.level
  L8_2 = L6_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.titans
  L9_2 = A0_2.hero_data
  L9_2 = L9_2.id
  L8_2 = L8_2[L9_2]
  L9_2 = A0_2
  L10_2 = {}
  L10_2.id = L5_2
  L10_2.idx = A1_2
  L10_2.hero_level = L7_2
  L11_2 = A0_2.hero_def
  L11_2 = L11_2.id
  L10_2.hero_id = L11_2
  L11_2 = L6_2.level
  L10_2.level = L11_2
  L11_2 = L6_2.star
  L10_2.star = L11_2
  L11_2 = L10_2.level
  L11_2 = 0 < L11_2
  L10_2.equiped = L11_2
  L10_2.required = 1
  L10_2.curr = L6_2
  if L5_2 and L5_2 ~= 0 then
    L11_2 = L4_1.titans_items
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L5_2]
    L12_2 = L11_2.level
    L10_2.required_level = L12_2
    L12_2 = {}
    L12_2.id = L5_2
    L12_2.def = L11_2
    L13_2 = L10_2.equiped
    if L13_2 then
      L13_2 = L6_2.level
      L12_2.level = L13_2
      L13_2 = L6_2.star
      L12_2.star = L13_2
      L14_2 = L8_2
      L13_2 = L8_2.get_equip_star_exp_info
      L15_2 = A1_2
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = #L13_2
      L10_2.max_stars = L14_2
    end
    L13_2 = L26_1.fill_item_slot
    L14_2 = L4_2
    L15_2 = {}
    L15_2.id = L5_2
    L16_2 = L6_2.level
    L15_2.level = L16_2
    L16_2 = L6_2.star
    L15_2.star = L16_2
    L16_2 = L10_2.max_stars
    L15_2.max_stars = L16_2
    L13_2(L14_2, L15_2)
    L14_2 = L4_2
    L13_2 = L4_2.findSkinWidget
    L15_2 = "item_stars"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = MyGUI
    L14_2 = L14_2.IntPoint
    L15_2 = L4_2.width
    L16_2 = L13_2.width
    L15_2 = L15_2 - L16_2
    L15_2 = L15_2 / 2
    L16_2 = L4_2.height
    L17_2 = L13_2.height
    L16_2 = L16_2 - L17_2
    L16_2 = L16_2 - 3
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.position = L14_2
    
    function L14_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3
      L2_3 = L9_2
      L3_3 = L2_3
      L2_3 = L2_3.click_equip_item
      L4_3 = A1_3
      L5_3 = L10_2
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L3_2.on_click = L14_2
    L14_2 = L10_2.equiped
    if not L14_2 then
      L14_2 = L3_2.text
      L15_2 = L46_1
      L14_2.textColour = L15_2
      L14_2 = L6_1.instance
      L14_2 = L14_2.available
      L15_2 = L14_2
      L14_2 = L14_2.get_titan_equip_info
      L16_2 = L5_2
      L14_2, L15_2 = L14_2(L15_2, L16_2)
      L16_2 = L12_2.def
      L16_2 = L16_2.level
      L16_2 = L7_2 >= L16_2
      L17_2 = L48_1
      if L14_2 or L15_2 then
        if (L14_2 or L15_2) and L16_2 then
          L17_2 = L47_1
        elseif L14_2 or L15_2 then
          L17_2 = L48_1
        else
          L17_2 = L47_1
        end
        L18_2 = L3_2.plus
        L18_2.colour = L17_2
        L18_2 = L3_2.plus
        L18_2.visible = true
        L18_2 = L3_2.search
        L18_2.visible = false
        L18_2 = L3_2.search
        L18_2.multistate = 0
      else
        L17_2 = L46_1
        L18_2 = L3_2.plus
        L18_2.visible = false
        L18_2 = L3_2.search
        L18_2.visible = false
        L18_2 = L3_2.search
        L18_2.multistate = 0
      end
      L18_2 = L3_2.text
      L19_2 = TRSTR
      L19_2 = L19_2["hero_info.equip_slot.equip"]
      L18_2.caption = L19_2
      L18_2 = L3_2.text
      L18_2.textColour = L17_2
    else
      L14_2 = L3_2.search
      L14_2.visible = false
      L14_2 = L3_2.plus
      L14_2.visible = false
      L14_2 = L3_2.text
      L14_2.caption = ""
    end
  else
    L11_2 = log
    L11_2 = L11_2.error
    L12_2 = "invalid equip id"
    L13_2 = A1_2
    L14_2 = L5_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

L41_1.fill_equip_slot = L50_1

function L50_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2.error_msg_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L41_1.show_error_popup = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L10_1.int_to_string_plus
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L9_2 = TRSTR
    L10_2 = "ATTR_"
    L11_2 = L6_2
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L10_2 = " "
    L11_2 = L8_2
    L9_2 = L9_2 .. L10_2 .. L11_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  return L2_2
end

L41_1.get_diff_attribs = L50_1

function L50_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = 0.5
  L5_2 = A0_2
  L4_2 = A0_2.get_effects_scene
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = A2_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = A2_2.size
  L7_2 = L7_2.width
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L7_2 = A2_2.absolutePosition
  L7_2 = L7_2.top
  L8_2 = A2_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = ipairs
    L1_3 = A1_2
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L5_3 = L8_1.number_effect
      L6_3 = A0_2.thread
      L7_3 = L4_2
      L8_3 = nil
      L9_3 = L4_3
      L10_3 = L5_2
      L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      L5_3 = L0_1.pause
      L6_3 = L3_2
      L5_3(L6_3)
    end
  end
  
  L6_2(L7_2, L8_2)
end

L41_1.show_upgrade_fly_popups = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L29_1
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L41_1.show_how_get_hero = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_how_get_hero
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L41_1.on_get_herostone_MouseButtonClick = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_how_get_hero
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L41_1.on_special_label_btn_MouseButtonClick = L50_1

function L50_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2
  L5_2 = A0_2.is_max_exp
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_error_popup
    L8_2 = A1_2
    L9_2 = TRSTR
    L9_2 = L9_2["titan_info.max_level_info"]
    L10_2 = {}
    L11_2 = A2_2
    L12_2 = A3_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L41_1.on_getexp_MouseButtonPressed = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.is_max_exp
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = L15_1
    L3_2 = "thing"
    L4_2 = A0_2.hero_data
    L4_2 = L4_2.id
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  end
end

L41_1.on_getexp_MouseButtonClick = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = "atk"
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tap_preview_anim
  if L2_2 then
    L2_2 = A0_2.hero_def
    L2_2 = L2_2.tap_preview_anim
    if L2_2 ~= "" then
      L2_2 = A0_2.hero_def
      L1_2 = L2_2.tap_preview_anim
    end
  end
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.StartAnimation
  L4_2 = L1_2
  L5_2 = 1
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.AddAnimation
  L4_2 = "Idle"
  L5_2 = 0
  L2_2(L3_2, L4_2, L5_2)
end

L41_1.on_hero_scene_click_MouseButtonClick = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._lock_update
  if L1_2 then
    return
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
end

L41_1.on_window_prev_pressed = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._lock_update
  if L1_2 then
    return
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
end

L41_1.on_window_next_pressed = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.need_pointer
  if L1_2 == "exp" then
    L1_2 = L6_1.instance
    L1_2 = L1_2.advisor
    L2_2 = L1_2
    L1_2 = L1_2.show_btn_advise
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "getexp"
    L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  else
    L1_2 = A0_2.need_pointer
    if L1_2 == "evolve" then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "evolution"
      L1_2 = L1_2(L2_2, L3_2)
      L2_2 = L1_2.visible
      if not L2_2 then
        L2_2 = A0_2.root
        L3_2 = L2_2
        L2_2 = L2_2.findWidget
        L4_2 = "get_herostone"
        L2_2 = L2_2(L3_2, L4_2)
        L1_2 = L2_2
      end
      L2_2 = L6_1.instance
      L2_2 = L2_2.advisor
      L3_2 = L2_2
      L2_2 = L2_2.show_btn_advise
      L4_2 = L1_2
      L2_2(L3_2, L4_2)
    else
      L1_2 = A0_2.need_pointer
      if L1_2 == "equip" then
        L1_2 = A0_2.pointer_data
        L1_2 = L1_2.equip
        if L1_2 then
          L1_2 = A0_2.pointer_data
          L1_2 = L1_2.equip
          L2_2 = "equip_"
          L3_2 = L1_2
          L2_2 = L2_2 .. L3_2
          L3_2 = A0_2.root
          L4_2 = L3_2
          L3_2 = L3_2.findWidget
          L5_2 = L2_2
          L3_2 = L3_2(L4_2, L5_2)
          if L3_2 then
            L4_2 = L6_1.instance
            L4_2 = L4_2.advisor
            L5_2 = L4_2
            L4_2 = L4_2.show_btn_advise
            L6_2 = L3_2
            L4_2(L5_2, L6_2)
          end
      end
      else
        L1_2 = A0_2.need_pointer
        if L1_2 == "skill" then
          L1_2 = A0_2.pointer_data
          L1_2 = L1_2.skills
          if L1_2 then
            L1_2 = A0_2.pointer_data
            L1_2 = L1_2.skills
            L1_2 = L1_2[1]
            if not L1_2 then
              L1_2 = {}
            end
            L2_2 = L1_2.skill_id
            if L2_2 then
              L4_2 = A0_2
              L3_2 = A0_2.get_skill_widget
              L5_2 = L2_2
              L3_2 = L3_2(L4_2, L5_2)
              if L3_2 then
                L5_2 = L3_2
                L4_2 = L3_2.findWidget
                L6_2 = "add"
                L4_2 = L4_2(L5_2, L6_2)
                if L4_2 then
                  L5_2 = L4_2.visible
                  if L5_2 then
                    L5_2 = L6_1.instance
                    L5_2 = L5_2.advisor
                    L6_2 = L5_2
                    L5_2 = L5_2.show_btn_advise
                    L7_2 = L4_2
                    L5_2(L6_2, L7_2)
                  end
                end
              end
            end
        end
        else
          L1_2 = A0_2.need_pointer
          if L1_2 == "evolve_equip" then
            L1_2 = A0_2.pointer_data
            L1_2 = L1_2.evolve_equip
            if L1_2 then
              L1_2 = A0_2.pointer_data
              L1_2 = L1_2.evolve_equip
              L2_2 = "equip_"
              L3_2 = L1_2
              L2_2 = L2_2 .. L3_2
              L3_2 = A0_2.root
              L4_2 = L3_2
              L3_2 = L3_2.findWidget
              L5_2 = L2_2
              L3_2 = L3_2(L4_2, L5_2)
              if L3_2 then
                L4_2 = L6_1.instance
                L4_2 = L4_2.advisor
                L5_2 = L4_2
                L4_2 = L4_2.show_btn_advise
                L6_2 = L3_2
                L4_2(L5_2, L6_2)
              end
            end
          end
        end
      end
    end
  end
end

L41_1.show_pointer = L50_1

function L50_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_info/skill_item.layout"
  return L1_2
end

L41_1.get_skill_item_layout = L50_1

function L50_1(A0_2)
  local L1_2
  L1_2 = "ui/titans/connection_skill_item.layout"
  return L1_2
end

L41_1.get_connection_item_layout = L50_1

function L50_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.skill_panel
  L4_2 = L3_2
  L3_2 = L3_2.show_skill_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L41_1.show_skill_popup = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L11_1.setup_elements_panel
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.element
  L3_2 = A0_2.root
  L4_2 = true
  L1_2(L2_2, L3_2, L4_2)
end

L41_1.setup_elements_panel = L50_1

function L50_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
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
  if L3_2 then
    L4_2 = A2_2.unlocked
    if L4_2 then
      L4_2 = "#ffffff"
      if L4_2 then
        goto lbl_18
      end
    end
    L4_2 = "#b0aeae"
    ::lbl_18::
    L3_2.colour = L4_2
    L5_2 = A1_2
    L4_2 = A1_2.findSkinWidget
    L6_2 = "frame"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L13_1.titan_rank_to_color
    L6_2 = A2_2.group_def
    L6_2 = L6_2.unlock
    L5_2 = L5_2(L6_2)
    L4_2.colour = L5_2
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "cost"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "add"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "lock"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A2_2.unlocked
  if L7_2 then
    L6_2.visible = false
  else
    L4_2.visible = false
    L5_2.visible = false
    L6_2.visible = true
    return
  end
  L4_2.visible = true
  L7_2 = L4_1.titans_skills_levelups
  L7_2 = L7_2.by_level
  L8_2 = A2_2.level
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.price
  L8_2 = L4_1.titans_levels
  L8_2 = L8_2.by_level
  L9_2 = A0_2.hero_data
  L9_2 = L9_2.level
  L8_2 = L8_2[L9_2]
  L8_2 = L8_2.skill_max_lv
  L10_2 = A0_2
  L9_2 = A0_2.get_hero_model
  L9_2 = L9_2(L10_2)
  L10_2 = L9_2
  L9_2 = L9_2.get_elemental_stone
  L9_2 = L9_2(L10_2)
  L10_2 = L6_1.instance
  L12_2 = L10_2
  L11_2 = L10_2.server_time
  L11_2 = L11_2(L12_2)
  L12_2 = L10_2.model
  L12_2 = L12_2.user
  L13_2 = L12_2
  L12_2 = L12_2.get_resource_value
  L14_2 = L9_2
  L15_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = A2_2.level
  if L8_2 > L13_2 then
    L5_2.visible = true
    if L7_2 <= L12_2 then
      L13_2 = "#0fe7ff"
      if L13_2 then
        goto lbl_81
      end
    end
    L13_2 = L13_1.colors
    L13_2 = L13_2.insufficient_dark
    ::lbl_81::
    L14_2 = L13_2
    L15_2 = L10_1.int_to_string
    L16_2 = L7_2
    L15_2 = L15_2(L16_2)
    L16_2 = "#ffffff"
    L17_2 = TRSTR
    L18_2 = "icon_"
    L19_2 = L9_2
    L18_2 = L18_2 .. L19_2
    L17_2 = L17_2[L18_2]
    L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2
    L4_2.caption = L14_2
  else
    L5_2.visible = false
    L13_2 = "#0fe7ff"
    L14_2 = TRSTR
    L14_2 = L14_2["hero_info.maximum"]
    L13_2 = L13_2 .. L14_2
    L4_2.caption = L13_2
  end
  L13_2 = L10_2.model
  L13_2 = L13_2.user
  L14_2 = L13_2
  L13_2 = L13_2.get_skillpoints
  L15_2 = L11_2
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2 == 0
  L15_2 = A0_2
  L14_2 = A0_2.get_hero_model
  L14_2 = L14_2(L15_2)
  L15_2 = L14_2
  L14_2 = L14_2.can_improve
  L16_2 = A2_2.id
  L14_2 = L14_2(L15_2, L16_2)
  L14_2 = L14_2 and L7_2 <= L12_2
  L16_2 = L5_2
  L15_2 = L5_2.findWidget
  L17_2 = "button_arrow_up"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L13_2 or L16_2
  if not L13_2 then
    L16_2 = not L14_2
  end
  L18_2 = L15_2
  L17_2 = L15_2.changeWidgetSkin
  if L16_2 then
    L19_2 = "nx_common_gray_button_arrow_up"
    if L19_2 then
      goto lbl_133
    end
  end
  L19_2 = "nx_common_green_button_arrow_up"
  ::lbl_133::
  L17_2(L18_2, L19_2)
end

L41_1.skill_list_update_widget = L50_1

function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L6_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_skillpoints_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.purchase_max
  if 0 < L4_2 then
    L4_2 = L7_1.add_skillpoints
    L4_2()
  else
    L4_2 = L0_1.ifind
    L5_2 = L4_1.vip_levels
    L5_2 = L5_2.by_level_sorted
    
    function L6_2(A0_3)
      local L1_3
      L1_3 = A0_3.buy_skillpoints_cd_reset
      L1_3 = 0 < L1_3
      return L1_3
    end
    
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L6_2 = L5_2.level
    L7_2 = L7_1.need_vip_level
    L8_2 = {}
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["hero_info.alert.purchase_skill_need_vip_level_format"]
    L10_2.level = L6_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.text = L9_2
    L7_2(L8_2)
  end
end

L41_1.on_get_skill_MouseButtonClick = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L6_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "get_skill"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_skillpoints_info
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.changeWidgetSkin
  L7_2 = L4_2.purchase_max
  if 0 < L7_2 then
    L7_2 = "nx_common_green_button_add"
    if L7_2 then
      goto lbl_21
    end
  end
  L7_2 = "nx_common_gray_button_add"
  ::lbl_21::
  L5_2(L6_2, L7_2)
  L5_2 = "#ffffff"
  L6_2 = L4_2.current
  if L6_2 == 0 then
    L6_2 = L13_1.colors
    L6_2 = L6_2.insufficient
    L7_2 = " "
    L5_2 = L6_2 .. L7_2
  else
    L6_2 = L4_2.current
    L7_2 = L4_2.max
    if L6_2 > L7_2 then
      L6_2 = L13_1.colors
      L6_2 = L6_2.overfill
      L7_2 = " "
      L5_2 = L6_2 .. L7_2
    end
  end
  L6_2 = L5_2
  L7_2 = L10_1.int_to_string
  L8_2 = L4_2.current
  L7_2 = L7_2(L8_2)
  L8_2 = "#ffffff"
  L9_2 = "/"
  L10_2 = L10_1.int_to_string
  L11_2 = L4_2.max
  L10_2 = L10_2(L11_2)
  L11_2 = TRSTR
  L11_2 = L11_2.icon_skillpoints
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  L7_2 = L4_2.current
  L8_2 = L4_2.max
  if L7_2 < L8_2 then
    L7_2 = "#0fe7ff"
    L8_2 = L22_1.format_time
    L9_2 = L4_2.next_get_time
    L8_2 = L8_2(L9_2)
    L9_2 = "  "
    L10_2 = L6_2
    L6_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
  end
  L7_2 = A0_2.skill_points
  L7_2.caption = L6_2
end

L41_1.update_skill_points = L50_1

function L50_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 10000
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L1_2 * A0_2
  L3_2 = L3_2 + 0.5
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 / L1_2
  L3_2 = L0_1.iif
  L4_2 = 0 < A0_2
  L5_2 = " +"
  L6_2 = L2_2
  L5_2 = L5_2 .. L6_2
  L6_2 = " "
  L7_2 = L2_2
  L6_2 = L6_2 .. L7_2
  return L3_2(L4_2, L5_2, L6_2)
end

function L51_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = L6_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.user
  L7_2 = L4_2
  L6_2 = L4_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.hero_data
  L7_2 = L7_2.level
  L8_2 = L4_1.titans_levels
  L8_2 = L8_2.by_level
  L8_2 = L8_2[L7_2]
  L8_2 = L8_2.skill_max_lv
  L9_2 = A1_2.level
  if L8_2 <= L9_2 then
    return
  end
  L10_2 = A0_2
  L9_2 = A0_2.get_hero_model
  L9_2 = L9_2(L10_2)
  L10_2 = L9_2
  L9_2 = L9_2.can_improve
  L11_2 = A1_2.id
  L9_2 = L9_2(L10_2, L11_2)
  if not L9_2 then
    L9_2 = A0_2.error_msg_popup
    L10_2 = L9_2
    L9_2 = L9_2.show_on_widget
    L12_2 = A2_2
    L11_2 = A2_2.findWidget
    L13_2 = "add"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = TRSTR
    L12_2 = L12_2["titan_info.patronage.not_can_improve"]
    L9_2(L10_2, L11_2, L12_2)
    return
  end
  L9_2 = L4_1.titans_skills_levelups
  L9_2 = L9_2.by_level
  L10_2 = A1_2.level
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.price
  L11_2 = A0_2
  L10_2 = A0_2.get_hero_model
  L10_2 = L10_2(L11_2)
  L11_2 = L10_2
  L10_2 = L10_2.get_elemental_stone
  L10_2 = L10_2(L11_2)
  L11_2 = L4_2.model
  L11_2 = L11_2.user
  L12_2 = L11_2
  L11_2 = L11_2.get_resource_value
  L13_2 = L10_2
  L14_2 = L6_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  if L9_2 > L11_2 then
    L12_2 = require
    L13_2 = "window.titans.need_more_elemental_stone"
    L12_2 = L12_2(L13_2)
    L13_2 = L10_2
    L12_2 = L12_2(L13_2)
    L14_2 = L12_2
    L13_2 = L12_2.show
    L13_2(L14_2)
    return
  end
  L13_2 = L5_2
  L12_2 = L5_2.get_skillpoints
  L14_2 = L6_2
  L12_2 = L12_2(L13_2, L14_2)
  if L12_2 == 0 then
    L13_2 = L5_2
    L12_2 = L5_2.get_vip_level_settings
    L12_2 = L12_2(L13_2)
    L13_2 = L12_2.buy_skillpoints_cd_reset
    if 0 < L13_2 then
      L13_2 = L7_1.add_skillpoints
      L13_2()
    else
      L13_2 = L0_1.ifind
      L14_2 = L4_1.vip_levels
      L14_2 = L14_2.by_level_sorted
      
      function L15_2(A0_3)
        local L1_3
        L1_3 = A0_3.buy_skillpoints_cd_reset
        L1_3 = 0 < L1_3
        return L1_3
      end
      
      L13_2, L14_2 = L13_2(L14_2, L15_2)
      L15_2 = L14_2.level
      L16_2 = L7_1.need_vip_level
      L17_2 = {}
      L18_2 = L0_1.format
      L19_2 = {}
      L20_2 = TRSTR
      L20_2 = L20_2["hero_info.alert.purchase_skill_need_vip_level_format"]
      L19_2.level = L15_2
      L19_2[1] = L20_2
      L18_2 = L18_2(L19_2)
      L17_2.text = L18_2
      L16_2(L17_2)
    end
    return
  end
  L13_2 = L4_2
  L12_2 = L4_2.execute
  L14_2 = L12_1.improve_skill
  L15_2 = {}
  L16_2 = A0_2.hero_data
  L16_2 = L16_2.id
  L15_2.hero_id = L16_2
  L16_2 = A1_2.def
  L16_2 = L16_2.id
  L15_2.skill_id = L16_2
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L14_2(L15_2)
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
  if not L12_2 then
    return
  end
  L12_2 = A0_2.skill_panel
  L13_2 = L12_2
  L12_2 = L12_2.reset_cache
  L12_2(L13_2)
  L12_2 = L4_2.model
  L12_2 = L12_2.titans
  L13_2 = A0_2.hero_data
  L13_2 = L13_2.id
  L12_2 = L12_2[L13_2]
  L13_2 = L12_2
  L12_2 = L12_2.dump
  L12_2 = L12_2(L13_2)
  L13_2 = {}
  L14_2 = "improve_titan_skill"
  L15_2 = A0_2.hero_data
  L15_2 = L15_2.id
  L13_2.k1 = L15_2
  L15_2 = A0_2.hero_data
  L15_2 = L15_2.level
  L13_2.k2 = L15_2
  L15_2 = A0_2.hero_data
  L15_2 = L15_2.rank
  L13_2.k3 = L15_2
  L15_2 = A1_2.def
  L15_2 = L15_2.id
  L13_2.item = L15_2
  L13_2[1] = L14_2
  L14_2 = application
  L14_2 = L14_2.stat
  L15_2 = L14_2
  L14_2 = L14_2.spent
  L16_2 = {}
  L16_2.amount = L9_2
  L16_2.currency = L10_2
  L16_2.mechanics = L13_2
  L17_2 = L4_2.model
  L17_2 = L17_2.user
  L18_2 = L17_2
  L17_2 = L17_2.get_resource_value
  L19_2 = L10_2
  L20_2 = L6_2
  L17_2 = L17_2(L18_2, L19_2, L20_2)
  L16_2.value = L17_2
  L14_2(L15_2, L16_2)
  L14_2 = ui_event_sound
  L15_2 = "tap_gui"
  L14_2(L15_2)
  L15_2 = A0_2
  L14_2 = A0_2.update_data
  L14_2(L15_2)
  L15_2 = A0_2
  L14_2 = A0_2.update_power
  L14_2(L15_2)
  L14_2 = {}
  L15_2 = ipairs
  L16_2 = A1_2.group_def
  L16_2 = L16_2.growths
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = L19_2.field
    L21_2 = L19_2.descr_type
    L22_2 = L19_2.value
    L23_2 = L19_2.mul
    if L20_2 and L20_2 ~= "" and L21_2 and L21_2 ~= "" and L23_2 and L23_2 ~= 0 and L22_2 and L22_2 ~= 0 then
      L24_2 = table
      L24_2 = L24_2.insert
      L25_2 = L14_2
      L26_2 = L0_1.format
      L27_2 = {}
      L28_2 = TRSTR
      L29_2 = "skill_add."
      L30_2 = L21_2
      L29_2 = L29_2 .. L30_2
      L28_2 = L28_2[L29_2]
      L29_2 = L50_1
      L30_2 = L22_2 * L23_2
      L29_2 = L29_2(L30_2)
      L27_2.add = L29_2
      L27_2[1] = L28_2
      L26_2, L27_2, L28_2, L29_2, L30_2 = L26_2(L27_2)
      L24_2(L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
    end
  end
  L16_2 = A0_2
  L15_2 = A0_2.get_skill_widget
  L17_2 = A1_2.def
  L17_2 = L17_2.id
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = A0_2
  L16_2 = A0_2.show_upgrade_fly_popups
  L18_2 = L14_2
  L19_2 = L15_2
  L16_2(L17_2, L18_2, L19_2)
  L16_2 = L21_1.animate_widget
  L18_2 = L15_2
  L17_2 = L15_2.findWidget
  L19_2 = "icon"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = nil
  L19_2 = 1.2
  L16_2(L17_2, L18_2, L19_2)
end

L41_1.on_skill_add_click = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.skill_panel
  L2_2 = L2_2._items_list
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.data
    L8_2 = L8_2.def
    L8_2 = L8_2.id
    if L8_2 == A1_2 then
      L8_2 = L7_2.root
      return L8_2
    end
  end
end

L41_1.get_skill_widget = L51_1

function L51_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A0_2
  L4_2 = A0_2.get_hero_model
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.get_max_linked_heroes
  L5_2 = L5_2(L6_2)
  if A1_2 > L5_2 then
    L6_2 = 1
    L7_2 = ipairs
    L8_2 = L4_1.titans_connection_skill
    L8_2 = L8_2.by_rank_sorted
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.count
      if A1_2 >= L12_2 then
        L6_2 = L11_2.rank
        L12_2 = L11_2.count
        if L12_2 == A1_2 then
          break
        end
      end
    end
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["hero_info.skill_requirement_format"]
    L10_2 = L13_1.titan_rank_to_color
    L11_2 = L6_2
    L10_2 = L10_2(L11_2)
    L11_2 = "["
    L12_2 = L13_1.titan_rank_to_name
    L13_2 = L6_2
    L12_2 = L12_2(L13_2)
    L13_2 = "]"
    L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
    L8_2.quality = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = A0_2.element_popup
    L9_2 = L8_2
    L8_2 = L8_2.show_on_widget
    L10_2 = A2_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  L7_2 = L4_2
  L6_2 = L4_2.get_patronage_units
  L6_2 = L6_2(L7_2)
  L7_2 = L23_1
  L8_2 = L4_2
  L9_2 = L6_2
  L10_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.show
  L8_2(L9_2)
end

L41_1.on_patronage_connect_MouseButtonClick = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.hero
  L2_2 = L6_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_titan_max_gs
  L4_2 = A0_2.hero_def
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "power"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L10_1.int_to_string
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L1_2.gs
  L5_2, L6_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "power_percent"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L11_1.get_power_percent_label
  L5_2 = {}
  L6_2 = L1_2.gs
  L5_2.gs = L6_2
  L5_2.max_gs = L2_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
end

L41_1.update_power = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.selected_at = L3_2
  A0_2.hero_data = L2_2
  L3_2 = L17_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2.hero = L3_2
  L4_2 = L0_1.copy
  L5_2 = A0_2.hero_data
  L4_2 = L4_2(L5_2)
  A0_2.info_hero_data = L4_2
  L4_2 = A0_2.info_hero_data
  L5_2 = {}
  L4_2.equip = L5_2
  L4_2 = L17_1
  L5_2 = A0_2.info_hero_data
  L4_2 = L4_2(L5_2)
  A0_2.info_hero = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.update_info_panel
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_skill_panel
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_rune_panel
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_skin_panel
  L4_2(L5_2)
end

L41_1.update_data = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.unit_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.unit_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_stats
  L1_2(L2_2)
end

L41_1.update_info_panel = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2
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

L41_1.update_skill_panel = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.rune_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.rune_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_rune_data
  L1_2(L2_2)
end

L41_1.update_rune_panel = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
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
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.skin_panel
    L2_2 = L1_2
    L1_2 = L1_2.fill_skins
    L1_2(L2_2)
    L1_2 = A0_2.skin_panel
    L2_2 = L1_2
    L1_2 = L1_2.fill_ressources
    L1_2(L2_2)
    L1_2 = L6_1.instance
    L1_2 = L1_2.available
    L2_2 = L1_2
    L1_2 = L1_2.has_new_skin_for_titan
    L3_2 = A0_2.hero_def
    L3_2 = L3_2.id
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findSkinWidget
    L4_2 = "goto_skins"
    L2_2 = L2_2(L3_2, L4_2)
    if L1_2 then
      L4_2 = L2_2
      L3_2 = L2_2.findSkinWidget
      L5_2 = "red_dot"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = true
    else
      L4_2 = L2_2
      L3_2 = L2_2.findSkinWidget
      L5_2 = "red_dot"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = false
    end
  end
end

L41_1.update_skin_panel = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_model
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.hero_data
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_stars"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_stars
  L6_2 = L3_2
  L7_2 = L1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = 1
  L5_2 = L13_1.titan_stars_count_in_level
  L6_2 = L2_2.stars
  L5_2 = L5_2(L6_2)
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "star_"
    L11_2 = tostring
    L12_2 = L7_2
    L11_2 = L11_2(L12_2)
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = A0_2.root
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "star_"
      L11_2 = tostring
      L12_2 = L7_2
      L11_2 = L11_2(L12_2)
      L10_2 = L10_2 .. L11_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L13_1.hero_stars_in_level
      L10_2 = L2_2.stars
      L9_2 = L9_2(L10_2)
      if not L9_2 then
        L9_2 = 1
      end
      L9_2 = L7_2 <= L9_2
      L8_2.enabled = L9_2
    end
  end
end

L41_1.setup_stars = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.paragon_def
  if L2_2 then
    A1_2.visible = true
    L3_2 = A1_2
    L2_2 = A1_2.findWidget
    L4_2 = "hero_paragon_lv"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.hero_data
    L3_2 = L3_2.paragon
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L13_1.titan_rank_to_color
    L5_2 = A0_2.hero_data
    L5_2 = L5_2.rank
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["paragon.level_lb"]
    L7_2.level = L3_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 .. L6_2
    L2_2.caption = L5_2
  else
    A1_2.visible = false
  end
end

L41_1.fill_paragon_info = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = require
    L1_3 = "window.paragon.titan_update_wnd"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L2_3 = A0_2.hero_def
    L2_3 = L2_3.id
    L3_3 = A0_2.heroes_list
    L1_3 = L1_3(L2_3, L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = A0_2.unit_info_panel
    L3_3 = L2_3
    L2_3 = L2_3.fill_paragon_info
    L2_3(L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L41_1.open_paragon_wnd = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.open_paragon_wnd
  L2_2(L3_2)
end

L41_1.on_do_paragon_MouseButtonClick = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L28_1
  L3_2 = {}
  L4_2 = A0_2.hero
  L3_2.hero = L4_2
  L4_2 = A0_2.unit_info_panel
  L4_2 = L4_2.attribs_info
  L3_2.attribs = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L41_1.on_hero_descr_info_MouseButtonClick = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.skill_points_popup
  if not L2_2 then
    L2_2 = L9_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/notification_popup.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.skill_points_popup = L2_2
  end
  L2_2 = A0_2.skill_points_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["skillpoints.description"]
  L2_2(L3_2, L4_2, L5_2)
end

L41_1.on_skillpoints_panel_MouseButtonClick = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L36_1
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L41_1.on_get_elemental_MouseButtonClick = L51_1

function L51_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_hero_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_runes
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.slot_def
  L5_2 = L5_2.slot_id
  L5_2 = L4_2[L5_2]
  if L5_2 then
    L6_2 = A0_2.rune_popup
    if not L6_2 then
      L6_2 = L30_1
      L7_2 = A0_2.root
      L8_2 = A0_2
      L6_2 = L6_2(L7_2, L8_2)
      A0_2.rune_popup = L6_2
    end
    L6_2 = A0_2.rune_popup
    L7_2 = L6_2
    L6_2 = L6_2.show
    L8_2 = A2_2
    L9_2 = {}
    L9_2.rune = L5_2
    L10_2 = A0_2.hero
    L9_2.battle_hero = L10_2
    L10_2 = A1_2.slot_def
    L10_2 = L10_2.slot_id
    L9_2.slot_id = L10_2
    L6_2(L7_2, L8_2, L9_2)
  else
    L6_2 = A0_2.thread
    L7_2 = L6_2
    L6_2 = L6_2.AddThread
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = A0_2.hero
      L0_3 = L0_3.runes_attribs
      L1_3 = L6_1.instance
      L1_3 = L1_3.model
      L1_3 = L1_3.inventory
      L3_3 = L1_3
      L2_3 = L1_3.get_titans_runes_by_type
      L4_3 = A1_2.slot_def
      L4_3 = L4_3.rune_type
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = next
      L4_3 = L2_3
      L3_3 = L3_3(L4_3)
      if not L3_3 then
        L3_3 = require
        L4_3 = "window.titans.rune.rune_have_not"
        L3_3 = L3_3(L4_3)
        L4_3 = A1_2
        L3_3 = L3_3(L4_3)
        L5_3 = L3_3
        L4_3 = L3_3.show
        L4_3(L5_3)
        L5_3 = L3_3
        L4_3 = L3_3.wait_close
        L4_3(L5_3)
        L4_3 = L3_3.accepted
        if L4_3 then
          L4_3 = L6_1.instance
          L4_3 = L4_3.model
          L4_3 = L4_3.actions
          L5_3 = L4_3
          L4_3 = L4_3.get
          L6_3 = "titans_rune_pack"
          L7_3 = L6_1.instance
          L8_3 = L7_3
          L7_3 = L7_3.server_time
          L7_3, L8_3 = L7_3(L8_3)
          L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
          L5_3 = L4_3.active
          if L5_3 then
            L5_3 = require
            L6_3 = "window.actions.titans_rune_pack_wnd"
            L5_3 = L5_3(L6_3)
            L5_3 = L5_3()
            L7_3 = L5_3
            L6_3 = L5_3.show
            L6_3(L7_3)
            L7_3 = L5_3
            L6_3 = L5_3.wait_close
            L6_3(L7_3)
            L2_3 = nil
          end
        end
      end
      if not L2_3 then
        L4_3 = L1_3
        L3_3 = L1_3.get_titans_runes_by_type
        L5_3 = A1_2.slot_def
        L5_3 = L5_3.rune_type
        L3_3 = L3_3(L4_3, L5_3)
        L2_3 = L3_3
      end
      L3_3 = next
      L4_3 = L2_3
      L3_3 = L3_3(L4_3)
      if L3_3 then
        L3_3 = L31_1
        L4_3 = A1_2
        L3_3 = L3_3(L4_3)
        L5_3 = L3_3
        L4_3 = L3_3.show
        L4_3(L5_3)
        L5_3 = L3_3
        L4_3 = L3_3.wait_close
        L4_3(L5_3)
        L4_3 = L3_3.drop_rune
        if not L4_3 then
          L4_3 = L3_3.equip_rune
          if not L4_3 then
            goto lbl_79
          end
        end
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.on_rune_change
        L6_3 = L3_3.equip_rune
        L7_3 = A2_2
        L8_3 = L0_3
        L4_3(L5_3, L6_3, L7_3, L8_3)
      end
      ::lbl_79::
    end
    
    L6_2(L7_2, L8_2)
  end
end

L41_1.on_rune_slot_click = L51_1

function L51_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L4_2(L5_2)
  L4_2 = A0_2.hero
  L4_2 = L4_2.runes_attribs
  if A1_2 then
    L5_2 = {}
    L6_2 = pairs
    L7_2 = L4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A3_2[L9_2]
      if L11_2 then
        L12_2 = L10_2.value
        L13_2 = L11_2.value
        if not (L12_2 > L13_2) then
          goto lbl_41
        end
      end
      L12_2 = L10_2.value
      if L11_2 then
        L13_2 = L11_2.value
        if L13_2 then
          goto lbl_26
        end
      end
      L13_2 = 0
      ::lbl_26::
      L12_2 = L12_2 - L13_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = TRSTR
      L16_2 = "ATTR_"
      L17_2 = L9_2
      L16_2 = L16_2 .. L17_2
      L15_2 = L15_2[L16_2]
      L16_2 = " +"
      L17_2 = L10_1.float_to_string
      L18_2 = L12_2
      L17_2 = L17_2(L18_2)
      L15_2 = L15_2 .. L16_2 .. L17_2
      L13_2(L14_2, L15_2)
      ::lbl_41::
    end
    L6_2 = L21_1.animate_widget
    L7_2 = A2_2
    L8_2 = nil
    L9_2 = 1.2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A0_2
    L6_2 = A0_2.show_upgrade_fly_popups
    L8_2 = L5_2
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "hero_scene"
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L9_2(L10_2, L11_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.fill_data
  L5_2(L6_2)
end

L41_1.on_rune_change = L51_1

function L51_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L12_1.use_rune
  L4_2 = {}
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.id
  L4_2.hero_id = L5_2
  L4_2.id = nil
  L4_2.level = nil
  L4_2.slot = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L6_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L4_2 = L13_1.stat_rewards
  L5_2 = {}
  L6_2 = {}
  L7_2 = L3_2.drop_rune
  L6_2.id = L7_2
  L6_2.amount = 1
  L7_2 = L2_1.reward_type
  L7_2 = L7_2.titans_rune
  L6_2.type = L7_2
  L5_2[1] = L6_2
  L6_2 = {}
  L7_2 = "unequip_titan"
  L8_2 = A0_2.hero_def
  L8_2 = L8_2.id
  L6_2.k1 = L8_2
  L6_2[1] = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = L11_1.drop_widget
  L5_2 = A2_2
  L6_2 = L32_1.current_scene
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L4_2(L5_2)
end

L41_1.deuse_rune = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.titans_relics_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "relic_place"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.equip_widget
  if not L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/hero_info/relic_slot.layout"
    L5_2 = ""
    L6_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    A0_2.equip_widget = L2_2
  end
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.level
  L3_2 = A0_2.hero
  if not L3_2 then
    return
  end
  L4_2 = A0_2.equip_widget
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "plus"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.hero_data
  L5_2 = L5_2.relics_chain
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = A0_2.hero_data
  L6_2 = L6_2.relics_slots
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L5_2[1]
  if L7_2 then
    L8_2 = L7_2.id
    if L8_2 then
      goto lbl_53
    end
  end
  L8_2 = nil
  ::lbl_53::
  if L7_2 then
    L9_2 = L7_2.tag
    if L9_2 then
      goto lbl_59
    end
  end
  L9_2 = nil
  ::lbl_59::
  L10_2 = L8_2 or L10_2
  if L8_2 then
    L10_2 = L4_1.titans_relics
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L8_2]
  end
  L11_2 = not L10_2
  L11_2 = not L11_2
  L12_2 = not L11_2
  L4_2.visible = L12_2
  L12_2 = A0_2.equip_widget
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "relic_empty"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = not L11_2
  L12_2.visible = L13_2
  L12_2 = A0_2.equip_widget
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "relic_name"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.visible = L11_2
  if L11_2 then
    L12_2 = L34_1.fill_layout
    L13_2 = A0_2.equip_widget
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "item_cell"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = {}
    L14_2.id = L8_2
    L14_2.tag = L9_2
    L15_2 = nil
    L16_2 = true
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = A0_2.equip_widget
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "relic_name"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L13_1.get_titans_relic_name
    L14_2 = L8_2
    L13_2 = L13_2(L14_2)
    L12_2.caption = L13_2
  else
    L12_2 = L34_1.empty_slot
    L13_2 = A0_2.equip_widget
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "item_cell"
    L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2)
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L6_1.instance
    L12_2 = L12_2.available
    L13_2 = L12_2
    L12_2 = L12_2.has_titans_relic_for_tags
    L14_2 = A0_2.hero_def
    L14_2 = L14_2.tags
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L12_2 = L47_1
      L4_2.colour = L12_2
    else
      L12_2 = L48_1
      L4_2.colour = L12_2
    end
  end
end

L41_1.fill_unique_equipment = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.hero_data
  if not L1_2 then
    return
  end
  L1_2 = A0_2.hero_data
  L1_2 = L1_2.relics_chain
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.relics_slots
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L1_2[1]
  if L3_2 then
    L4_2 = L3_2.id
    if L4_2 then
      goto lbl_22
    end
  end
  L4_2 = nil
  ::lbl_22::
  if L3_2 then
    L5_2 = L3_2.tag
    if L5_2 then
      goto lbl_28
    end
  end
  L5_2 = nil
  ::lbl_28::
  L6_2 = L4_2 or L6_2
  if L4_2 then
    L6_2 = L4_1.titans_relics
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L4_2]
  end
  if L6_2 then
    L7_2 = require
    L8_2 = "window.hero_relic.titan_relic_modal"
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L9_2 = {}
    L10_2 = L6_2.id
    L9_2.id = L10_2
    L10_2 = A0_2.hero_data
    L10_2 = L10_2.id
    L9_2.hero_id = L10_2
    L9_2.tag = L5_2
    L8_2 = L8_2(L9_2)
    L10_2 = L8_2
    L9_2 = L8_2.show
    L9_2(L10_2)
  else
    L7_2 = require
    L8_2 = "window.relic.use_titans_relic_modal"
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L9_2 = A0_2.hero_data
    L9_2 = L9_2.id
    L8_2 = L8_2(L9_2)
    L10_2 = L8_2
    L9_2 = L8_2.show
    L9_2(L10_2)
  end
end

L41_1.on_relic_click = L51_1

function L51_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_relic_click
  L1_2(L2_2)
end

L41_1.on_relic_place_MouseButtonClick = L51_1

function L51_1(A0_2)
  local L1_2
  L1_2 = "ui/titans/skin_item.layout"
  return L1_2
end

L41_1.get_skin_item_layout = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skin_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L11_1.setup_button_click
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "upgrade"
  L4_2 = L4_2(L5_2, L6_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.getIndexByWidget
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.skin_list
    L2_3 = L0_3 + 1
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.on_skin_upgrade_click
    L4_3 = L1_3
    L5_3 = A1_2
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L11_1.setup_button_click
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "unlock"
  L4_2 = L4_2(L5_2, L6_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.getIndexByWidget
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.skin_list
    L2_3 = L0_3 + 1
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.on_skin_unlock_click
    L4_3 = L1_3
    L5_3 = A1_2
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L11_1.setup_button_click
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "get_in_action"
  L4_2 = L4_2(L5_2, L6_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.getIndexByWidget
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.skin_list
    L2_3 = L0_3 + 1
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.on_skin_unlock_click
    L4_3 = L1_3
    L5_3 = A1_2
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
end

L41_1.skin_list_create_widget = L51_1

function L51_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A0_2.skin_panel
  L5_2 = L4_2
  L4_2 = L4_2.skin_list_update_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L6_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "upgrade"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "unlock"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "max_upgrade"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "locked_text"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "get_in_action"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L5_2 = A2_2.unlocked
  if L5_2 then
    L5_2 = A2_2.level
    L6_2 = A2_2.max_level
    if L5_2 ~= L6_2 then
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "upgrade"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = true
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "cost"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = true
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "cost_header"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = true
      L5_2 = ""
      L6_2 = A2_2.def
      L6_2 = L6_2.skin_price_template_def
      L6_2 = L6_2.levels
      L6_2 = L6_2.by_id
      L7_2 = A2_2.level
      L7_2 = L7_2 + 1
      L6_2 = L6_2[L7_2]
      L7_2 = true
      L8_2 = ipairs
      L9_2 = L2_1.titans_skin_currency
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = "#ffffff"
        L14_2 = L6_2[L12_2]
        if not L14_2 then
          L14_2 = 0
        end
        L16_2 = L4_2
        L15_2 = L4_2.get_resource
        L17_2 = L2_1.currency
        L17_2 = L17_2[L12_2]
        L15_2 = L15_2(L16_2, L17_2)
        if L14_2 > L15_2 then
          L7_2 = false
          L16_2 = L13_1.colors
          L13_2 = L16_2.insufficient
        end
        if 0 < L14_2 then
          L16_2 = L5_2
          L17_2 = "#ffffff"
          L18_2 = TRSTR
          L19_2 = "icon_"
          L20_2 = L12_2
          L19_2 = L19_2 .. L20_2
          L18_2 = L18_2[L19_2]
          L19_2 = L13_2
          L20_2 = L10_1.int_to_string
          L21_2 = L14_2
          L20_2 = L20_2(L21_2)
          L5_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2
        end
      end
      L9_2 = A1_2
      L8_2 = A1_2.findWidget
      L10_2 = "cost"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.caption = L5_2
      L9_2 = A1_2
      L8_2 = A1_2.findWidget
      L10_2 = "upgrade"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L8_2
      L8_2 = L8_2.changeWidgetSkin
      if L7_2 then
        L10_2 = "nx_common_green_button"
        if L10_2 then
          goto lbl_106
        end
      end
      L10_2 = "nx_common_gray_button"
      ::lbl_106::
      L8_2(L9_2, L10_2)
      L9_2 = A1_2
      L8_2 = A1_2.findWidget
      L10_2 = "upgrade"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = TRSTR
      L9_2 = L9_2["hero_skin.upgrade_skin"]
      L8_2.caption = L9_2
    else
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "cost"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = false
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "cost_header"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = false
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "max_upgrade"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = true
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "max_upgrade"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = "#0fe7ff"
      L7_2 = TRSTR
      L7_2 = L7_2["hero_info.maximum"]
      L6_2 = L6_2 .. L7_2
      L5_2.caption = L6_2
    end
  else
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "cost"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "cost_header"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "unlock"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L5_2 = A2_2.def
    L5_2 = L5_2.type
    L6_2 = L2_1.skin_types
    L6_2 = L6_2.common
    if L5_2 ~= L6_2 then
      L5_2 = L6_1.instance
      L6_2 = L5_2
      L5_2 = L5_2.server_time
      L5_2 = L5_2(L6_2)
      L7_2 = A0_2
      L6_2 = A0_2.is_in_skin_action
      L8_2 = A2_2.id
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "unlock"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.visible = false
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "get_in_action"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.visible = true
      else
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "unlock"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.visible = false
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "get_in_action"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.visible = false
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "locked_text"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.visible = true
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "locked_text"
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = TRSTR
        L8_2 = L8_2["hero_skin.unlock_later"]
        L7_2.caption = L8_2
      end
    end
  end
  L5_2 = A0_2.selected_skin
  L6_2 = A2_2.id
  L5_2 = A0_2.selected_skin
  L5_2 = A2_2.def
  L5_2 = L5_2 == L6_2 or L5_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "bg"
  L6_2 = L6_2(L7_2, L8_2)
  if L5_2 then
    L7_2 = "#969696"
    if L7_2 then
      goto lbl_209
    end
  end
  L7_2 = "#ffffff"
  ::lbl_209::
  L6_2.colour = L7_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "bg_frame"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = L5_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "tick"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.active_skin
  L8_2 = A2_2.id
  L7_2 = A0_2.active_skin
  L7_2 = A2_2.def
  L7_2 = L7_2 == L8_2 or L7_2
  L6_2.visible = L7_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "notification"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_1.instance
  L7_2 = L7_2.available
  L8_2 = L7_2
  L7_2 = L7_2.is_new_titan_skin
  L9_2 = A2_2.id
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.visible = L7_2
end

L41_1.skin_list_update_widget = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L6_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.instance
  L3_2 = L3_2.available
  L4_2 = L3_2
  L3_2 = L3_2.is_titan_skin_in_action_available
  L5_2 = L2_2
  L6_2 = A1_2
  return L3_2(L4_2, L5_2, L6_2)
end

L41_1.is_in_skin_action = L51_1

function L51_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L6_1.instance
  L3_2 = L3_2.available
  L4_2 = L3_2
  L3_2 = L3_2.set_new_skin_for_titan
  L5_2 = A2_2.def
  L5_2 = L5_2.id
  L6_2 = nil
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.selected_skin
  L4_2 = A2_2.id
  L3_2 = A0_2.selected_skin
  L3_2 = A2_2.def
  L3_2 = L3_2 == L4_2 or L3_2
  if L3_2 then
    return
  end
  L4_2 = A2_2.id
  A0_2.selected_skin = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.set_active_skin
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L4_2(L5_2)
  L4_2 = A0_2.skin_anim
  if L4_2 then
    L4_2 = A0_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.RemoveThread
    L6_2 = A0_2.skin_anim
    L6_2 = L6_2.controller
    L4_2(L5_2, L6_2)
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "skin_anim"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = "casting.nxa"
      L6_2 = Sandbox
      L6_2 = L6_2.Container
      L6_2 = L6_2()
      L8_2 = L6_2
      L7_2 = L6_2.GetTransformModificator
      L7_2 = L7_2(L8_2)
      L8_2 = Sandbox
      L8_2 = L8_2.Vector2f
      L9_2 = L4_2.width
      L9_2 = L9_2 * 0.5
      L10_2 = L4_2.height
      L10_2 = L10_2 * 0.5
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.Translate = L8_2
      L8_2 = L16_1.load_skeleton_animation
      L9_2 = {}
      L9_2.scale = 0.1
      L9_2.shared = true
      L10_2 = "/images/animations/"
      L11_2 = L5_2
      L10_2 = L10_2 .. L11_2
      L9_2.skelet = L10_2
      L8_2 = L8_2(L9_2)
      L4_2.object = L6_2
      L10_2 = L6_2
      L9_2 = L6_2.AddObject
      L11_2 = L8_2.container
      L9_2(L10_2, L11_2)
      A0_2.skin_anim = L8_2
    end
  end
  L4_2 = A0_2.skin_anim
  if L4_2 then
    L4_2 = A0_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    L6_2 = A0_2.skin_anim
    L6_2 = L6_2.controller
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.skin_anim
    L4_2 = L4_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.StartAnimation
    L6_2 = "Start"
    L7_2 = 1
    L4_2(L5_2, L6_2, L7_2)
  end
end

L41_1.select_skin = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.set_new_skin_for_titan
  L4_2 = A1_2.def
  L4_2 = L4_2.id
  L5_2 = nil
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.unlocked
  if L2_2 then
    L2_2 = A0_2.hero_data
    L2_2 = L2_2.active_skin
    if L2_2 then
      L2_2 = A0_2.hero_data
      L2_2 = L2_2.active_skin
      L3_2 = A1_2.def
      L3_2 = L3_2.id
      if L2_2 == L3_2 then
        return
      end
    end
    L2_2 = {}
    L3_2 = A0_2.hero_data
    L3_2 = L3_2.id
    L2_2.hero_id = L3_2
    L3_2 = A1_2.def
    L3_2 = L3_2.id
    L2_2.skin_id = L3_2
    L3_2 = L2_1.unit_type
    L3_2 = L3_2.titan
    L2_2.unit_type = L3_2
    L3_2 = L6_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.execute
    L5_2 = L12_1.skin_apply
    L6_2 = L2_2
    L5_2, L6_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      L3_2 = A1_2.def
      L3_2 = L3_2.id
      A0_2.active_skin = L3_2
    end
  end
end

L41_1.set_active_skin = L51_1

function L51_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unlocked
  if L3_2 then
    return
  end
  L3_2 = L6_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.is_in_skin_action
  L7_2 = A1_2.id
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L35_1
    L7_2 = L3_2.model
    L7_2 = L7_2.titans
    L8_2 = A0_2.hero_data
    L8_2 = L8_2.id
    L7_2 = L7_2[L8_2]
    L8_2 = L7_2
    L7_2 = L7_2.dump
    L7_2 = L7_2(L8_2)
    L8_2 = A1_2.id
    L9_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
  end
end

L41_1.on_skin_unlock_click = L51_1

function L51_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L4_2 = A1_2.unlocked
  if not L4_2 then
    return
  end
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = L6_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.user
  L7_2 = L4_2
  L6_2 = L4_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.def
  L7_2 = L7_2.skin_price_template_def
  L7_2 = L7_2.levels
  L7_2 = L7_2.by_id
  L8_2 = A1_2.level
  L8_2 = L8_2 + 1
  L7_2 = L7_2[L8_2]
  if not L7_2 then
    return
  end
  L8_2 = ipairs
  L9_2 = L2_1.titans_skin_currency
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L7_2[L12_2]
    if not L13_2 then
      L13_2 = 0
    end
    L15_2 = L5_2
    L14_2 = L5_2.get_resource
    L16_2 = L2_1.currency
    L16_2 = L16_2[L12_2]
    L14_2 = L14_2(L15_2, L16_2)
    if L13_2 > L14_2 then
      L15_2 = L5_1.show
      L16_2 = {}
      L17_2 = TRSTR
      L17_2 = L17_2["hero_skin.insufficient_sign"]
      L16_2.text = L17_2
      L17_2 = {}
      
      function L18_2()
        local L0_3, L1_3
        L0_3 = L36_1
        L0_3 = L0_3()
        L1_3 = L0_3
        L0_3 = L0_3.show
        L0_3(L1_3)
      end
      
      L17_2.on = L18_2
      L16_2.ok = L17_2
      L17_2 = {}
      L17_2.red = true
      L16_2.cancel = L17_2
      L15_2(L16_2)
      return
    end
  end
  L8_2 = {}
  L9_2 = A0_2.hero_data
  L9_2 = L9_2.id
  L8_2.hero_id = L9_2
  L9_2 = A1_2.def
  L9_2 = L9_2.id
  L8_2.skin_id = L9_2
  L9_2 = L2_1.unit_type
  L9_2 = L9_2.titan
  L8_2.unit_type = L9_2
  L9_2 = L12_1.skin_upgrade
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L11_2 = L4_2
  L10_2 = L4_2.execute
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    return
  end
  L10_2 = L9_2.spent_resources
  if L10_2 then
    L10_2 = pairs
    L11_2 = L9_2.spent_resources
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = application
      L15_2 = L15_2.stat
      L16_2 = L15_2
      L15_2 = L15_2.send_event
      L17_2 = "spent"
      L18_2 = {}
      L19_2 = "skins"
      L18_2.k1 = "upgrade"
      L18_2.type = "items"
      L18_2.sub_type = "sign"
      L18_2.item = L13_2
      L18_2.count = L14_2
      L21_2 = L5_2
      L20_2 = L5_2.get_resource
      L22_2 = L2_1.currency
      L22_2 = L22_2[L13_2]
      L20_2 = L20_2(L21_2, L22_2)
      L18_2.value = L20_2
      L18_2[1] = L19_2
      L15_2(L16_2, L17_2, L18_2)
    end
  end
  L10_2 = application
  L10_2 = L10_2.stat
  L11_2 = L10_2
  L10_2 = L10_2.send_event
  L12_2 = "upgrade_skin"
  L13_2 = {}
  L14_2 = "skins"
  L15_2 = A0_2.hero_data
  L15_2 = L15_2.id
  L13_2.k1 = L15_2
  L15_2 = A1_2.def
  L15_2 = L15_2.id
  L13_2.k2 = L15_2
  L15_2 = A1_2.level
  L15_2 = L15_2 + 1
  L13_2.count = L15_2
  L13_2[1] = L14_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = {}
  L11_2 = L27_1.attrib_names
  L12_2 = A1_2.def
  L12_2 = L12_2.skin_template_def
  L12_2 = L12_2.levels
  L12_2 = L12_2.by_id
  L13_2 = A1_2.level
  L12_2 = L12_2[L13_2]
  L13_2 = A1_2.def
  L13_2 = L13_2.skin_template_def
  L13_2 = L13_2.levels
  L13_2 = L13_2.by_id
  L14_2 = A1_2.level
  L14_2 = L14_2 + 1
  L13_2 = L13_2[L14_2]
  L14_2 = ipairs
  L15_2 = L11_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    if L12_2 then
      L19_2 = L18_2
      L20_2 = "_INC"
      L19_2 = L19_2 .. L20_2
      L19_2 = L12_2[L19_2]
      if L19_2 then
        goto lbl_148
      end
      L19_2 = 0
      if L19_2 then
        goto lbl_148
      end
    end
    L19_2 = 0
    ::lbl_148::
    if L13_2 then
      L20_2 = L18_2
      L21_2 = "_INC"
      L20_2 = L20_2 .. L21_2
      L20_2 = L13_2[L20_2]
      if L20_2 then
        goto lbl_160
      end
      L20_2 = 0
      if L20_2 then
        goto lbl_160
      end
    end
    L20_2 = 0
    ::lbl_160::
    if 0 < L19_2 or 0 < L20_2 then
      L21_2 = A0_2.hero
      L21_2 = L21_2.orig_attribs
      L21_2 = L21_2[L18_2]
      L21_2 = L21_2 * L19_2
      L21_2 = L21_2 / 100
      L22_2 = A0_2.hero
      L22_2 = L22_2.orig_attribs
      L22_2 = L22_2[L18_2]
      L22_2 = L22_2 * L20_2
      L22_2 = L22_2 / 100
      L22_2 = L22_2 - L21_2
      L23_2 = table
      L23_2 = L23_2.insert
      L24_2 = L10_2
      L25_2 = TRSTR
      L26_2 = "ATTR_"
      L27_2 = L18_2
      L26_2 = L26_2 .. L27_2
      L25_2 = L25_2[L26_2]
      L26_2 = " +"
      L27_2 = L10_1.float_to_string
      L28_2 = L22_2
      L27_2 = L27_2(L28_2)
      L25_2 = L25_2 .. L26_2 .. L27_2
      L23_2(L24_2, L25_2)
    end
  end
  L14_2 = L21_1.animate_widget
  L16_2 = A2_2
  L15_2 = A2_2.findWidget
  L17_2 = "icon"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = nil
  L17_2 = 1.2
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = A0_2
  L14_2 = A0_2.show_upgrade_fly_popups
  L16_2 = L10_2
  L17_2 = A0_2.root
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "hero_scene"
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2 = L17_2(L18_2, L19_2)
  L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
  L14_2 = ui_event_sound
  L15_2 = "tap_gui"
  L14_2(L15_2)
  L15_2 = A0_2
  L14_2 = A0_2.fill_data
  L14_2(L15_2)
end

L41_1.on_skin_upgrade_click = L51_1

function L51_1(A0_2)
  local L1_2
  L1_2 = A0_2.selected_skin
  if not L1_2 then
    L1_2 = 0
  end
  return L1_2
end

L41_1.get_active_skin = L51_1

function L51_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L4_1.titans_skins
  L1_2 = L1_2.by_id
  L3_2 = A0_2
  L2_2 = A0_2.get_active_skin
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = L4_1
    L2_2 = L1_2
    L1_2 = L1_2.find_default_skin
    L3_2 = A0_2.hero_def
    L3_2 = L3_2.id
    L1_2 = L1_2(L2_2, L3_2)
  end
  if L1_2 then
    L2_2 = L1_2.bg_name
    if L2_2 then
      goto lbl_23
    end
  end
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.bg_name
  if not L2_2 then
    L2_2 = "gothic"
  end
  ::lbl_23::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "client_bg_left_top"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.isTypeOf
    L6_2 = "BattleBackgroundWidget"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = "gamedata/art/back_heroes/hero_bg_"
      L5_2 = L2_2
      L6_2 = ".jpg"
      L4_2 = L4_2 .. L5_2 .. L6_2
      L6_2 = L3_2
      L5_2 = L3_2.setBackgroundImage
      L7_2 = L4_2
      L8_2 = {}
      L9_2 = L3_2.width
      L9_2 = L9_2 * 3
      L9_2 = 1280 - L9_2
      L9_2 = L9_2 * 0.5
      L10_2 = L3_2.height
      L10_2 = L10_2 * 3
      L10_2 = 720 - L10_2
      L10_2 = L10_2 * 0.5
      L11_2 = L3_2.width
      L11_2 = L11_2 * 3
      L12_2 = L3_2.height
      L12_2 = L12_2 * 3
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L8_2[3] = L11_2
      L8_2[4] = L12_2
      L9_2 = false
      L5_2(L6_2, L7_2, L8_2, L9_2)
      L3_2.visible = true
  end
  else
    L3_2.visible = false
  end
  L4_2 = L25_1.is_premium
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = "leg"
    if L4_2 then
      goto lbl_69
    end
  end
  L4_2 = L2_2
  ::lbl_69::
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_stand"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/common/heroes_stands/hero_stand_"
  L9_2 = L4_2
  L10_2 = ".nxi"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
end

L41_1.set_hero_bg = L51_1
return L41_1
