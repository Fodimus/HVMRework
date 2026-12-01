local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.hero_scene_class"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.icon"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "alerts.how_get_hero"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "alerts.how_get_legend_hero"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "alerts.how_get_unic_hero"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.hero_info.hero_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.unit_utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.actions.hero_info_panel_class"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.actions.hero_skin_list_class"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.hero_info.hero_rune_list_class"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.tab_bar"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "utils.animation"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.actions.hero_closed_skill_list_class"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "ui.utils"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "model.constants"
L21_1 = L21_1(L22_1)
L22_1 = L0_1.class
L22_1 = L22_1()

function L23_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L22_1._init = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "skills"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L22_1.on_show = L23_1

function L23_1(A0_2)
  local L1_2
end

L22_1.on_hide = L23_1
L23_1 = L0_1.class
L23_1 = L23_1()

function L24_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L23_1._init = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "info"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L23_1.on_show = L24_1

function L24_1(A0_2)
  local L1_2
end

L23_1.on_hide = L24_1
L24_1 = L0_1.class
L24_1 = L24_1()

function L25_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L24_1._init = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "skins"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L24_1.on_show = L25_1

function L25_1(A0_2)
  local L1_2
end

L24_1.on_hide = L25_1
L25_1 = L0_1.class
L25_1 = L25_1()

function L26_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L25_1._init = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "rune"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L25_1.on_show = L26_1

function L26_1(A0_2)
  local L1_2
end

L25_1.on_hide = L26_1
L26_1 = L0_1.class
L27_1 = L2_1
L26_1 = L26_1(L27_1)
L26_1.name = "hero_not_opened_modal"
L26_1.parent_visible = true
L27_1 = L12_1.get_time_for_change_appearance
L26_1.get_time_for_change_appearance = L27_1
L27_1 = L12_1.update_time_change_appearance
L26_1.update_time_change_appearance = L27_1
L27_1 = L0_1.class
L28_1 = L1_1
L27_1 = L27_1(L28_1)
L26_1.hero_scene_class = L27_1
L28_1 = L0_1.class
L29_1 = L19_1
L28_1 = L28_1(L29_1)
L26_1.hero_skill_list_class = L28_1
L29_1 = L0_1.class
L30_1 = L14_1
L29_1 = L29_1(L30_1)
L26_1.hero_info_panel_class = L29_1
L30_1 = L0_1.class
L31_1 = L15_1
L30_1 = L30_1(L31_1)
L26_1.hero_skin_list_class = L30_1
L31_1 = L0_1.class
L32_1 = L16_1
L31_1 = L31_1(L32_1)
L26_1.hero_rune_list_class = L31_1

function L32_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L26_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/not_opened_hero/not_opened_dark_wnd.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.container = "client_bg_left_top"
  L3_2.layout = "ui/not_opened_hero/main_content_dark.layout"
  L4_2 = {}
  L4_2.container = "evolution_panel"
  L4_2.layout = "ui/not_opened_hero/evolution_panel_dark.layout"
  L5_2 = {}
  L5_2.container = "right_panel"
  L5_2.layout = "ui/not_opened_hero/panel_info_skills.layout"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  A0_2.layout_subitems = L2_2
  A0_2.state = "skills"
  L2_2 = {}
  L3_2 = L22_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.skills = L3_2
  L3_2 = L23_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.info = L3_2
  L3_2 = L24_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.skins = L3_2
  L3_2 = L25_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.rune = L3_2
  A0_2.tabs = L2_2
  L2_2 = {}
  A0_2.skill_list = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.select_hero
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L26_1._init = L32_1

function L32_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.selected_skin = 0
  L2_2 = L3_1.units
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  A0_2.hero_def = L2_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L2_2 = L2_2(L3_2)
  A0_2.hero_data = L2_2
end

L26_1.select_hero = L32_1

function L32_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.hero_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.hero_scene
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = L26_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L26_1.on_close = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L26_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_hero_panel
  L1_2(L2_2)
  L1_2 = L5_1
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
  L1_2 = L17_1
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
  L3_2 = "skins"
  L4_2 = false
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.set_notification
  L3_2 = "rune"
  L4_2 = false
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_time_for_change_appearance
  L1_2 = L1_2(L2_2)
  A0_2.time_to_change = L1_2
end

L26_1.on_show = L32_1

function L32_1(A0_2)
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
  L3_2 = "panel_skins"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.state
  L2_2 = L2_2 == "skins"
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "cont_runes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.state
  L2_2 = L2_2 == "rune"
  L1_2.visible = L2_2
end

L26_1.show_current_state = L32_1

function L32_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_evolution
  L1_2(L2_2)
end

L26_1.on_show_modal = L32_1

function L32_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L26_1.on_window_close_pressed = L32_1

function L32_1()
  local L0_2, L1_2
  L0_2 = 1.05
  return L0_2
end

L26_1.hero_scale = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "client_bg_left_top"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.hero_scene_class
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.hero_scene = L2_2
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_hero_def
  L5_2 = A0_2.hero_def
  L6_2 = A0_2.selected_skin
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_scale
  L5_2 = A0_2.hero_scale
  L5_2, L6_2 = L5_2()
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.load_hero
  L3_2(L4_2)
end

L26_1.load_hero_scene = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "right_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.hero_info_panel_class
  L3_2 = L1_2
  L4_2 = A0_2
  L5_2 = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.hero_info_panel = L2_2
  L3_2 = A0_2.hero_info_panel
  L4_2 = L3_2
  L3_2 = L3_2.set_hero_def
  L5_2 = A0_2.hero_def
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.hero_info_panel
  L4_2 = L3_2
  L3_2 = L3_2.set_hero_data
  L5_2 = A0_2.hero_data
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.hero_info_panel
  L4_2 = L3_2
  L3_2 = L3_2.fill_stats
  L3_2(L4_2)
end

L26_1.load_hero_info_panel = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_name"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L8_1.get_hero_name
    L3_2 = A0_2.hero_def
    L3_2 = L3_2.id
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  else
    L2_2 = A0_2.root
    L3_2 = L8_1.get_hero_name
    L4_2 = A0_2.hero_def
    L4_2 = L4_2.id
    L3_2 = L3_2(L4_2)
    L2_2.caption = L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.set_hero_bg
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_hero_scene
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_hero_skill_list
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_hero_info_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_hero_skin_list
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_hero_runes_list
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.hero_check_all_tags
  L2_2 = L2_2(L3_2)
  L3_2 = L20_1.setup_tags_panel
  L4_2 = L2_2
  L5_2 = nil
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_evolution
  L3_2(L4_2)
end

L26_1.fill_data = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_stones
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.have
  if L1_2 ~= L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_evolution
    L2_2(L3_2)
  end
end

L26_1.check_evolution = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.get_stones_for_open
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "evo_progress"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L8_1.updater_boost
  L5_2 = L3_2
  L6_2 = "progressPosition"
  L7_2 = 10
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2.spheres_updater = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "evolution_line"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "evo_progress"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "evo_progress_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.evolve_levels
  L7_2 = L7_2.by_id
  L7_2 = L7_2[1]
  if L7_2 then
    L8_2 = L4_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.inventory
    L9_2 = L8_2
    L8_2 = L8_2.get_hero_stones
    L10_2 = A0_2.hero_def
    L10_2 = L10_2.id
    L8_2 = L8_2(L9_2, L10_2)
    A0_2.have = L8_2
    L5_2.progressRange = L2_2
    L9_2 = A0_2.spheres_updater
    L10_2 = L9_2
    L9_2 = L9_2.set_value
    L11_2 = math
    L11_2 = L11_2.min
    L12_2 = L8_2
    L13_2 = L2_2
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = A0_2.spheres_updater
    L10_2 = L9_2
    L9_2 = L9_2.force
    L9_2(L10_2)
    L9_2 = L6_1.int_to_string
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L10_2 = "/"
    L11_2 = L6_1.int_to_string
    L12_2 = L2_2
    L11_2 = L11_2(L12_2)
    L9_2 = L9_2 .. L10_2 .. L11_2
    L6_2.caption = L9_2
    if L2_2 > L8_2 then
      L9_2 = L4_2.size
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "get_herostone"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2 = L10_2.position
      L10_2 = L10_2.left
      L11_2 = L4_2.position
      L11_2 = L11_2.left
      L10_2 = L10_2 - L11_2
      L9_2.width = L10_2
      L4_2.size = L9_2
    end
    L9_2 = L12_1.is_in_shop
    L10_2 = A0_2.hero_def
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      L9_2 = L12_1.is_in_actions
      L10_2 = A0_2.hero_def
      L9_2 = L9_2(L10_2)
    end
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "special_label_btn"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = L9_2
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "special_label"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = L9_2
  end
  L8_2 = L4_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.tutorial
  L8_2 = L8_2.intro
  if L8_2 < 100 then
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
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "get_herostone"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
end

L26_1.fill_evolution = L32_1

function L32_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2.error_msg_popup
  L6_2 = L5_2
  L5_2 = L5_2.show_on_widget
  L7_2 = A1_2
  L8_2 = TRSTR
  L8_2 = L8_2["hero_info.stone_description"]
  L5_2(L6_2, L7_2, L8_2)
end

L26_1.on_evolution_line_MouseButtonPressed = L32_1

function L32_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L7_1.animate_widget
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "a_equip_"
    L4_3 = A1_2.idx
    L3_3 = L3_3 .. L4_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = nil
    L3_3 = 1.2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L26_1.click_equip_item = L32_1

function L32_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.tutorial
  L1_2 = L1_2.intro
  if L1_2 < 100 then
    return
  end
  L1_2 = L13_1.is_legend
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.id
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L10_1
    L2_2 = A0_2.hero_def
    L2_2 = L2_2.id
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  else
    L1_2 = L13_1.is_unic
    L2_2 = A0_2.hero_def
    L2_2 = L2_2.id
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = L11_1
      L2_2 = A0_2.hero_def
      L2_2 = L2_2.id
      L1_2 = L1_2(L2_2)
      L2_2 = L1_2
      L1_2 = L1_2.show
      L1_2(L2_2)
    else
      L1_2 = L9_1
      L2_2 = A0_2.hero_def
      L2_2 = L2_2.id
      L1_2 = L1_2(L2_2)
      L2_2 = L1_2
      L1_2 = L1_2.show
      L1_2(L2_2)
    end
  end
end

L26_1.show_how_get_hero = L32_1

function L32_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_how_get_hero
  L1_2(L2_2)
end

L26_1.on_get_herostone_MouseButtonClick = L32_1

function L32_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_how_get_hero
  L1_2(L2_2)
end

L26_1.on_special_label_btn_MouseButtonClick = L32_1

function L32_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L26_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_time_change_appearance
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L26_1.update = L32_1

function L32_1(A0_2)
  local L1_2
  L1_2 = "ui/mercenary/skin_item.layout"
  return L1_2
end

L26_1.get_skin_item_layout = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.hero_skin_list
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "panel_info"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.hero_skin_list_class
    L3_2 = L1_2
    L4_2 = A0_2
    L5_2 = true
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    A0_2.hero_skin_list = L2_2
    L3_2 = A0_2.hero_skin_list
    L4_2 = L3_2
    L3_2 = L3_2.set_hero_def
    L5_2 = A0_2.hero_def
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.hero_skin_list
    L4_2 = L3_2
    L3_2 = L3_2.create_skin_list
    L3_2(L4_2)
  end
  L1_2 = A0_2.hero_skin_list
  L1_2 = L1_2.hero_def
  L2_2 = A0_2.hero_def
  if L1_2 ~= L2_2 then
    L1_2 = A0_2.hero_skin_list
    L2_2 = L1_2
    L1_2 = L1_2.set_hero_def
    L3_2 = A0_2.hero_def
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.hero_skin_list
  L2_2 = L1_2
  L1_2 = L1_2.set_hero_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.hero_skin_list
  L2_2 = L1_2
  L1_2 = L1_2.fill_skins
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skin_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "panel_skins"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "right_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L4_2 = {}
  L5_2 = L2_2.width
  L6_2 = L3_2 - 12
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2.size = L4_2
  L4_2 = {}
  L5_2 = L1_2.width
  L6_2 = L2_2.size
  L6_2 = L6_2.height
  L6_2 = L6_2 - 12
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L1_2.size = L4_2
end

L26_1.load_hero_skin_list = L32_1

function L32_1(A0_2, A1_2)
end

L26_1.skin_list_create_widget = L32_1

function L32_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.hero_skin_list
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
  L4_2.visible = false
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "tick"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L4_2 = A0_2.selected_skin
  L5_2 = A2_2.id
  L4_2 = A0_2.selected_skin
  L4_2 = A2_2.def
  L4_2 = L4_2 == L5_2 or L4_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "bg"
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 then
    L6_2 = "#969696"
    if L6_2 then
      goto lbl_36
    end
  end
  L6_2 = "#ffffff"
  ::lbl_36::
  L5_2.colour = L6_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "bg_frame"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L4_2
end

L26_1.skin_list_update_widget = L32_1

function L32_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
    L10_2 = L10_2 * 0.6
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.Translate = L8_2
    L8_2 = L18_1.load_skeleton_animation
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

L26_1.select_skin = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "goto_rune"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.rune_tree_def
  L2_2 = not L2_2
  L2_2 = not L2_2
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "cont_runes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "VScroll"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.state
  if L1_2 == "rune" then
    L1_2 = A0_2.hero_def
    L1_2 = L1_2.rune_tree_def
    if not L1_2 then
      L1_2 = A0_2.tab_bar
      L2_2 = L1_2
      L1_2 = L1_2.activate
      L3_2 = A0_2.tab_bar
      L3_2 = L3_2._tabs
      L3_2 = L3_2.skills
      L1_2(L2_2, L3_2)
    end
  end
  L1_2 = A0_2.hero_runes_list
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "panel_runes"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.hero_rune_list_class
    L3_2 = L1_2
    L4_2 = A0_2
    L5_2 = true
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    A0_2.hero_runes_list = L2_2
    L3_2 = A0_2.hero_runes_list
    L4_2 = L3_2
    L3_2 = L3_2.load_layout
    L3_2(L4_2)
  end
  L1_2 = A0_2.hero_runes_list
  L2_2 = L1_2
  L1_2 = L1_2.set_hero_def
  L3_2 = A0_2.hero_def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.hero_runes_list
  L2_2 = L1_2
  L1_2 = L1_2.set_hero_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.hero_runes_list
  L2_2 = L1_2
  L1_2 = L1_2.fill_data
  L1_2(L2_2)
  L1_2 = A0_2.hero_runes_list
  L2_2 = L1_2
  L1_2 = L1_2.hide_info
  L1_2(L2_2)
end

L26_1.load_hero_runes_list = L32_1

function L32_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.slot_def
  L3_2 = L3_2.rune_type
  L4_2 = L3_1._runes_by_type
  L4_2 = L4_2[L3_2]
  L5_2 = L4_2[1]
  if L5_2 then
    L6_2 = A0_2.error_msg_popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = A2_2
    L9_2 = TRSTR
    L10_2 = "rune."
    L11_2 = L5_2.group_id
    L12_2 = ".name"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2 = L9_2[L10_2]
    L6_2(L7_2, L8_2, L9_2)
  end
end

L26_1.on_rune_slot_click = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "hero_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.initial_stars
  L4_2 = L3_1.evolve_levels
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L4_2 = L4_2.summon_fragments
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["legend_hero.lock.info_star"]
  L6_2.amount = L3_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L2_2.caption = L5_2
end

L26_1.fill_hero_panel = L32_1

function L32_1(A0_2)
  local L1_2
  L1_2 = A0_2.selected_skin
  if not L1_2 then
    L1_2 = 0
  end
  return L1_2
end

L26_1.get_active_skin = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_skin
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.skins
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L2_2 = L3_1
    L3_2 = L2_2
    L2_2 = L2_2.find_default_skin
    L4_2 = A0_2.hero_def
    L4_2 = L4_2.id
    L2_2 = L2_2(L3_2, L4_2)
  end
  L3_2 = L2_2.bg_name
  if not L3_2 then
    L3_2 = "gothic"
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bg_gradient"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "client_bg_left_top"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.isTypeOf
    L7_2 = "BattleBackgroundWidget"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = "gamedata/art/back_heroes/hero_bg_"
      L6_2 = L3_2
      L7_2 = ".jpg"
      L5_2 = L5_2 .. L6_2 .. L7_2
      L7_2 = L4_2
      L6_2 = L4_2.setBackgroundImage
      L8_2 = L5_2
      L9_2 = {}
      L10_2 = L4_2.width
      L10_2 = L10_2 * 3
      L10_2 = 1280 - L10_2
      L10_2 = L10_2 * 0.5
      L11_2 = L4_2.height
      L11_2 = L11_2 * 3
      L11_2 = 720 - L11_2
      L11_2 = L11_2 * 0.5
      L12_2 = L4_2.width
      L12_2 = L12_2 * 3
      L13_2 = L4_2.height
      L13_2 = L13_2 * 3
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L9_2[3] = L12_2
      L9_2[4] = L13_2
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
      L4_2.visible = true
    else
      L4_2.visible = false
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_stand"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L13_1.is_premium
    L5_2 = A0_2.hero_def
    L5_2 = L5_2.id
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "hero_stand"
    L5_2 = L5_2(L6_2, L7_2)
    if L4_2 then
      L6_2 = application
      L6_2 = L6_2.resources
      L7_2 = L6_2
      L6_2 = L6_2.GetDelayedImage
      L8_2 = "gamedata/art/common/heroes_stands/hero_stand_leg.nxi"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        goto lbl_88
      end
    end
    L6_2 = application
    L6_2 = L6_2.resources
    L7_2 = L6_2
    L6_2 = L6_2.GetDelayedImage
    L8_2 = "gamedata/art/common/heroes_stands/hero_stand_"
    L9_2 = L3_2
    L10_2 = ".nxi"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2 = L6_2(L7_2, L8_2)
    ::lbl_88::
    L5_2.image = L6_2
  end
end

L26_1.set_hero_bg = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.hero_skill_list
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "panel_skills"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.hero_skill_list_class
    L3_2 = L1_2
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.hero_skill_list = L2_2
    L3_2 = A0_2.hero_skill_list
    L4_2 = L3_2
    L3_2 = L3_2.set_hero_def
    L5_2 = A0_2.hero_def
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.hero_skill_list
    L4_2 = L3_2
    L3_2 = L3_2.create_skill_list
    L3_2(L4_2)
  end
  L1_2 = A0_2.hero_skill_list
  L1_2 = L1_2.hero_def
  L2_2 = A0_2.hero_def
  if L1_2 ~= L2_2 then
    L1_2 = A0_2.hero_skill_list
    L2_2 = L1_2
    L1_2 = L1_2.set_hero_def
    L3_2 = A0_2.hero_def
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.hero_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.set_hero_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.hero_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.fill_skills
  L1_2(L2_2)
end

L26_1.load_hero_skill_list = L32_1

function L32_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A2_2.is_resonance
  if L4_2 then
    L4_2 = L12_1.baseclass
    L4_2 = L4_2.fill_resonance_skill_widget
    L5_2 = A0_2
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "lock"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "item_bg"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.colour = "#ffffff"
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "icon"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.colour = "#ffffff"
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "requirement"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["resonance.required_socket_coin"]
    L8_2 = L6_1.int_to_string
    L9_2 = L3_1.resonance_levels
    L9_2 = L9_2.by_level
    L9_2 = L9_2[1]
    L9_2 = L9_2.catalyst_cost
    L8_2 = L8_2(L9_2)
    L6_2.price = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
    L5_2 = A0_2.hero_data
    L5_2 = L5_2.resonance_level
    if not L5_2 then
      L5_2 = 0
    end
    L5_2 = L5_2 == 0
    L4_2.visible = L5_2
    return
  end
  L4_2 = A0_2.hero_skill_list
  L5_2 = L4_2
  L4_2 = L4_2.skill_list_update_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L26_1.skill_list_update_widget = L32_1

function L32_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L20_1.setup_button_click
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "add"
  L3_2 = L3_2(L4_2, L5_2)
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2.hero_skill_list
    L1_3 = L0_3
    L0_3 = L0_3.get_item_data
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    if L0_3 then
      L1_3 = L0_3.is_resonance
      if not L1_3 then
        goto lbl_11
      end
    end
    do return end
    ::lbl_11::
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_skill_add_click
    L3_3 = L0_3
    L4_3 = A1_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L2_2(L3_2, L4_2)
end

L26_1.skill_list_create_widget = L32_1

function L32_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L26_1.can_edit_resonance = L32_1

function L32_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_info/skill_item.layout"
  return L1_2
end

L26_1.get_item_layout = L32_1

function L32_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2.show_skill_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L26_1.show_skill_popup = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L0_1.copy_list
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    if L6_2 == "doctor" then
      L6_2 = table
      L6_2 = L6_2.remove
      L7_2 = L1_2
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  return L1_2
end

L26_1.hero_check_all_tags = L32_1

function L32_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "get_herostone"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2.visible = false
  end
end

L26_1.hide_find_stones_btn = L32_1
return L26_1
