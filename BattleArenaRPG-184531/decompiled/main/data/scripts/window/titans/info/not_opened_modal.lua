local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.titans.info.scene_class"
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
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.titans.info.info_panel_obj"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.titans.info.skins_class_obj"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.battle.titan"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.unit_utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.tab_bar"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.animation"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.titans.info.skill_class_obj"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.titans.info.rune_class_obj"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L2_1
L16_1 = L16_1(L17_1)
L16_1.name = "titan_not_opened_modal"
L16_1.parent_visible = true
L17_1 = L0_1.class
L18_1 = L1_1
L17_1 = L17_1(L18_1)
L16_1.unit_scene_class = L17_1
L18_1 = L0_1.class
L19_1 = L8_1
L18_1 = L18_1(L19_1)
L16_1.unit_info_panel_class = L18_1
L19_1 = L0_1.class
L20_1 = L9_1
L19_1 = L19_1(L20_1)
L16_1.titan_skin_panel_class = L19_1
L20_1 = L0_1.class
L21_1 = L14_1
L20_1 = L20_1(L21_1)
L16_1.titan_skill_panel_class = L20_1
L21_1 = L0_1.class
L22_1 = L15_1
L21_1 = L21_1(L22_1)
L21_1.not_opened = true
L16_1.titan_rune_panel_class = L21_1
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
  L1_2.state = "rune"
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
  L1_2.state = "info"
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
  L1_2.state = "skins"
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

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/titans/window_titan_not_opened.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.container = "client_bg_left_top"
  L3_2.layout = "ui/titans/titan_no_open_anim_scene.layout"
  L4_2 = {}
  L4_2.container = "evolution_panel"
  L4_2.layout = "ui/not_opened_hero/evolution_panel_dark.layout"
  L5_2 = {}
  L5_2.container = "panel_info"
  L5_2.layout = "ui/titans/open_panel_info.layout"
  L6_2 = {}
  L6_2.container = "panel_skins"
  L6_2.layout = "ui/titans/not_open_panel_skins.layout"
  L7_2 = {}
  L7_2.container = "panel_skills"
  L7_2.layout = "ui/titans/not_open_panel_skills.layout"
  L8_2 = {}
  L8_2.container = "panel_rune"
  L8_2.layout = "ui/titans/rune_tree.layout"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  A0_2.layout_subitems = L2_2
  A0_2.state = "skills"
  L2_2 = {}
  L3_2 = L22_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.skills = L3_2
  L3_2 = L24_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.info = L3_2
  L3_2 = L25_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.skins = L3_2
  L3_2 = L23_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.rune = L3_2
  A0_2.tabs = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.select_unit
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L16_1._init = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L3_1.units
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  A0_2.unit_def = L2_2
  L2_2 = {}
  L2_2.id = A1_2
  L2_2.level = 1
  L2_2.exp = 0
  L2_2.rank = 0
  L2_2.stars = 0
  L3_2 = {}
  L2_2.skills = L3_2
  L3_2 = {}
  L2_2.equip = L3_2
  L3_2 = {}
  L2_2.runes = L3_2
  A0_2.unit_data = L2_2
  L2_2 = ipairs
  L3_2 = L3_1.skill_slots
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L3_2 = L3_2.groups
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.unit_data
    L7_2 = L7_2.skills
    L8_2 = L6_2.skill_id
    L9_2 = A0_2.unit_def
    L9_2 = L9_2.basic_skill_id
    if L8_2 == L9_2 then
      L8_2 = 1
      if L8_2 then
        goto lbl_36
      end
    end
    L8_2 = 0
    ::lbl_36::
    L7_2[L5_2] = L8_2
  end
  A0_2.selected_skin = 0
end

L16_1.select_unit = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.rune_panel
  if L1_2 then
    L1_2 = A0_2.rune_panel
    L2_2 = L1_2
    L1_2 = L1_2.on_window_close
    L1_2(L2_2)
  end
  L1_2 = A0_2.skin_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.equip_popup
  if L1_2 then
    L1_2 = A0_2.equip_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.unit_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.unit_scene
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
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
  L1_2 = L12_1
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
  L1_2 = L10_1
  L2_2 = A0_2.unit_data
  L1_2 = L1_2(L2_2)
  A0_2.titan = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_stars_info_panel
  L1_2(L2_2)
end

L16_1.on_show = L26_1

function L26_1(A0_2)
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
  L3_2 = "panel_rune"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.state
  L2_2 = L2_2 == "rune"
  L1_2.visible = L2_2
end

L16_1.show_current_state = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "stars_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "stars_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.unit_def
  L3_2 = L3_2.initial_stars
  L4_2 = L3_1.titans_evolve_levels
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L4_2 = L4_2.summon_fragments
  L5_2 = "titan.lock.info_need"
  L6_2 = L11_1.is_premium
  L7_2 = A0_2.unit_def
  L7_2 = L7_2.id
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L5_2 = "legend_titan.lock.info_need"
  end
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["titan.lock.info_star"]
  L7_2.amount = L3_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L2_2.caption = L6_2
end

L16_1.fill_stars_info_panel = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_evolution
  L1_2(L2_2)
end

L16_1.on_show_modal = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L16_1.on_window_close_pressed = L26_1

function L26_1()
  local L0_2, L1_2
  L0_2 = 0.8
  return L0_2
end

L16_1.unit_scale = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit_scene
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "client_bg_left_top"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.unit_scene_class
    L3_2 = L1_2
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.unit_scene = L2_2
  end
  L1_2 = A0_2.unit_scene
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_def
  L3_2 = A0_2.unit_def
  L4_2 = A0_2.selected_skin
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.unit_scene
  L2_2 = L1_2
  L1_2 = L1_2.set_scale
  L3_2 = A0_2.unit_scale
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.unit_scene
  L2_2 = L1_2
  L1_2 = L1_2.load_unit
  L1_2(L2_2)
end

L16_1.load_unit_scene = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit_info_panel
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "panel_info"
    L1_2 = L1_2(L2_2, L3_2)
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "params_back"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    L2_2 = A0_2.unit_info_panel_class
    L3_2 = L1_2
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.unit_info_panel = L2_2
  end
  L1_2 = A0_2.unit_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_def
  L3_2 = A0_2.unit_def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.unit_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_data
  L3_2 = A0_2.unit_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.unit_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_stats
  L1_2(L2_2)
end

L16_1.load_info_panel = L26_1

function L26_1(A0_2)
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
      L5_2 = false
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      A0_2.skin_panel = L2_2
      L2_2 = A0_2.skin_panel
      L3_2 = L2_2
      L2_2 = L2_2.set_unit_def
      L4_2 = A0_2.unit_def
      L2_2(L3_2, L4_2)
      L2_2 = A0_2.skin_panel
      L3_2 = L2_2
      L2_2 = L2_2.set_unit_data
      L4_2 = A0_2.unit_data
      L2_2(L3_2, L4_2)
      L2_2 = A0_2.skin_panel
      L3_2 = L2_2
      L2_2 = L2_2.load_layout
      L2_2(L3_2)
      L2_2 = A0_2.skin_panel
      L3_2 = L2_2
      L2_2 = L2_2.create_skin_list
      L2_2(L3_2)
    end
    L2_2 = A0_2.skin_panel
    L3_2 = L2_2
    L2_2 = L2_2.fill_skins
    L2_2(L3_2)
  end
end

L16_1.load_skins_panel = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "titan_name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L7_1.get_titan_name
  L3_2 = A0_2.unit_def
  L3_2 = L3_2.id
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.set_hero_bg
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_unit_scene
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_info_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_evolution
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_skins_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_skill_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_rune_panel
  L1_2(L2_2)
end

L16_1.fill_data = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_stones
  L3_2 = A0_2.unit_def
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.have
  if L1_2 ~= L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_evolution
    L2_2(L3_2)
  end
end

L16_1.check_evolution = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans
  L2_2 = A0_2.unit_def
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
  L4_2 = L7_1.updater_boost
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
  L7_2 = L3_1.titans_evolve_levels
  L7_2 = L7_2.by_id
  L7_2 = L7_2[1]
  if L7_2 then
    L8_2 = L4_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.inventory
    L9_2 = L8_2
    L8_2 = L8_2.get_hero_stones
    L10_2 = A0_2.unit_def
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
  end
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "sphere_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L11_1.is_premium
  L10_2 = A0_2.unit_def
  L10_2 = L10_2.id
  L9_2 = L9_2(L10_2)
  if L9_2 then
    L10_2 = "icon_legend_titan_sphere"
    if L10_2 then
      goto lbl_93
    end
  end
  L10_2 = "icon_titan_sphere"
  ::lbl_93::
  L11_2 = images
  L11_2 = L11_2.icons
  L11_2 = L11_2.loot
  L11_2 = L11_2[L10_2]
  L8_2.image = L11_2
end

L16_1.fill_evolution = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.error_msg_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["titans.soul_stone.evolution.info"]
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_evolution_line_MouseButtonPressed = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "alerts.how_get_titan"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A0_2.unit_def
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L16_1.show_how_get = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_how_get
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L16_1.on_get_herostone_MouseButtonClick = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_how_get
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L16_1.on_special_label_btn_MouseButtonClick = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.skill_panel
  L4_2 = L3_2
  L3_2 = L3_2.show_skill_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.show_skill_popup = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L16_1.hide_popup = L26_1

function L26_1(A0_2)
  local L1_2
  L1_2 = "ui/titans/lock_skin_item.layout"
  return L1_2
end

L16_1.get_skin_item_layout = L26_1

function L26_1(A0_2, A1_2)
end

L16_1.skin_list_create_widget = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.skin_panel
  L5_2 = L4_2
  L4_2 = L4_2.skin_list_update_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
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
      goto lbl_28
    end
  end
  L6_2 = "#ffffff"
  ::lbl_28::
  L5_2.colour = L6_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "bg_frame"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L4_2
end

L16_1.skin_list_update_widget = L26_1

function L26_1(A0_2, A1_2, A2_2)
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
    L8_2 = L13_1.load_skeleton_animation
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

L16_1.select_skin = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skill_panel
  if not L1_2 then
    L1_2 = A0_2.titan_skill_panel_class
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "panel_skills"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.skill_panel = L1_2
    L1_2 = A0_2.skill_panel
    L2_2 = L1_2
    L1_2 = L1_2.create_skill_list
    L1_2(L2_2)
  end
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_def
  L3_2 = A0_2.unit_def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_data
  L3_2 = A0_2.unit_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_unit_model
  L3_2 = A0_2.titan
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

L16_1.load_skill_panel = L26_1

function L26_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_info/skill_item.layout"
  return L1_2
end

L16_1.get_skill_item_layout = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_skill_item_layout
  return L1_2(L2_2)
end

L16_1.get_connection_item_layout = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.skill_panel
  L4_2 = L3_2
  L3_2 = L3_2.skill_list_update_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.colour = "#ffffff"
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
  L5_2 = "level"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "cost"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "lock"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "add"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
  end
  L4_2 = 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "connect_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2.visible = false
    end
  end
end

L16_1.skill_list_update_widget = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.unit_def
  L1_2 = L1_2.rune_tree_def
  L1_2 = L1_2 ~= nil
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "goto_rune"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = L1_2
  if not L1_2 then
    L2_2 = A0_2.state
    if L2_2 == "rune" then
      L2_2 = A0_2.tab_bar
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L4_2 = A0_2.tab_bar
      L4_2 = L4_2._tabs
      L4_2 = L4_2.skills
      L2_2(L3_2, L4_2)
    end
    return
  end
  L2_2 = A0_2.rune_panel
  if not L2_2 then
    L2_2 = A0_2.titan_rune_panel_class
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "panel_rune"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.rune_panel = L2_2
    L2_2 = A0_2.rune_panel
    L3_2 = L2_2
    L2_2 = L2_2.load_layout
    L2_2(L3_2)
  end
  L2_2 = A0_2.rune_panel
  L3_2 = L2_2
  L2_2 = L2_2.set_unit_def
  L4_2 = A0_2.unit_def
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.rune_panel
  L3_2 = L2_2
  L2_2 = L2_2.set_unit_data
  L4_2 = A0_2.unit_data
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.rune_panel
  L3_2 = L2_2
  L2_2 = L2_2.fill_rune_data
  L2_2(L3_2)
  L2_2 = A0_2.rune_panel
  L3_2 = L2_2
  L2_2 = L2_2.hide_info
  L2_2(L3_2)
end

L16_1.load_rune_panel = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L3_1._titans_runes_by_type
  L4_2 = A1_2.slot_def
  L4_2 = L4_2.rune_type
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L3_2[1]
  end
  if L4_2 then
    L5_2 = A0_2.error_msg_popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A2_2
    L8_2 = TRSTR
    L9_2 = "rune."
    L10_2 = L4_2.group_id
    L11_2 = ".name"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2 = L8_2[L9_2]
    L5_2(L6_2, L7_2, L8_2)
  end
end

L16_1.on_rune_slot_click = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "window.titans.info.info_atribs"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = {}
  L5_2 = A0_2.titan
  L4_2.hero = L5_2
  L5_2 = A0_2.unit_info_panel
  L5_2 = L5_2.attribs_info
  L4_2.attribs = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L16_1.on_hero_descr_info_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L3_1.titans_skins
  L1_2 = L1_2.by_id
  L2_2 = A0_2.selected_skin
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = L3_1
    L2_2 = L1_2
    L1_2 = L1_2.find_default_skin
    L3_2 = A0_2.unit_def
    L3_2 = L3_2.id
    L1_2 = L1_2(L2_2, L3_2)
  end
  if L1_2 then
    L2_2 = L1_2.bg_name
    if L2_2 then
      goto lbl_22
    end
  end
  L2_2 = A0_2.unit_def
  L2_2 = L2_2.bg_name
  if not L2_2 then
    L2_2 = "gothic"
  end
  ::lbl_22::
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
  L4_2 = L11_1.is_premium
  L5_2 = A0_2.unit_def
  L5_2 = L5_2.id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = "leg"
    if L4_2 then
      goto lbl_68
    end
  end
  L4_2 = L2_2
  ::lbl_68::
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

L16_1.set_hero_bg = L26_1

function L26_1(A0_2)
  local L1_2
  L1_2 = nil
  return L1_2
end

L16_1.get_hero_model = L26_1
return L16_1
