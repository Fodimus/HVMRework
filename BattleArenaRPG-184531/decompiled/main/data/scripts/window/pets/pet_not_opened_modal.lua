local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.pets.pet_scene_class"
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
L9_1 = "window.pets.pet_info_panel_obj"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.pet"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.pets.pet_closed_skill_class_obj"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.tab_bar"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L2_1
L13_1 = L13_1(L14_1)
L13_1.name = "pet_not_opened_modal"
L13_1.parent_visible = true
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L13_1.pet_scene_class = L14_1
L15_1 = L0_1.class
L16_1 = L8_1
L15_1 = L15_1(L16_1)
L13_1.pet_info_panel_class = L15_1
L16_1 = L0_1.class
L17_1 = L10_1
L16_1 = L16_1(L17_1)
L13_1.pet_skill_list_class = L16_1
L17_1 = L0_1.class
L17_1 = L17_1()

function L18_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "skills"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L17_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2
end

L17_1.on_hide = L18_1
L18_1 = L0_1.class
L18_1 = L18_1()

function L19_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L18_1._init = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "info"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L18_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2
end

L18_1.on_hide = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/pets/window_pet_not_opened.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.container = "client_bg_left_top"
  L3_2.layout = "ui/pets/pet_no_open_anim_scene.layout"
  L4_2 = {}
  L4_2.container = "evolution_panel"
  L4_2.layout = "ui/not_opened_hero/evolution_panel.layout"
  L5_2 = {}
  L5_2.container = "right_panel"
  L5_2.layout = "ui/pets/not_open_panel_info.layout"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  A0_2.layout_subitems = L2_2
  A0_2.state = "skills"
  L2_2 = {}
  L3_2 = L17_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.skills = L3_2
  L3_2 = L18_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.info = L3_2
  A0_2.tabs = L2_2
  L2_2 = {}
  A0_2.skill_list = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.select_pet
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1._init = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.units
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  A0_2.pet_def = L2_2
  L2_2 = {}
  L2_2.id = A1_2
  L2_2.level = 1
  L2_2.exp = 0
  L2_2.rank = 0
  L2_2.stars = 0
  L3_2 = {}
  L4_2 = 1
  L3_2[1] = L4_2
  L2_2.skills = L3_2
  L3_2 = {}
  L2_2.equip = L3_2
  A0_2.pet_data = L2_2
end

L13_1.select_pet = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.skill_popup
  if L1_2 then
    L1_2 = A0_2.skill_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.pet_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.pet_scene
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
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
  L1_2 = L9_1
  L2_2 = A0_2.pet_data
  L1_2 = L1_2(L2_2)
  A0_2.pet = L1_2
  L1_2 = L11_1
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
  L2_2 = A0_2
  L1_2 = A0_2.load_skill_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_stars_info_panel
  L1_2(L2_2)
end

L13_1.on_show = L19_1

function L19_1(A0_2)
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
end

L13_1.show_current_state = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "stars_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "stars_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.pet_def
  L3_2 = L3_2.initial_stars
  L4_2 = L3_1.pets_evolve_levels
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L4_2 = L4_2.summon_fragments
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["pet.lock.info_star"]
  L6_2.amount = L3_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L2_2.caption = L5_2
end

L13_1.fill_stars_info_panel = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_evolution
  L1_2(L2_2)
end

L13_1.on_show_modal = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_window_close_pressed = L19_1

function L19_1()
  local L0_2, L1_2
  L0_2 = 1.05
  return L0_2
end

L13_1.pet_scale = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "client_bg_left_top"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.pet_scene_class
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.pet_scene = L2_2
  L3_2 = A0_2.pet_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_pet_def
  L5_2 = A0_2.pet_def
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.pet_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_scale
  L5_2 = A0_2.pet_scale
  L5_2 = L5_2()
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.pet_scene
  L4_2 = L3_2
  L3_2 = L3_2.load_pet
  L3_2(L4_2)
end

L13_1.load_pet_scene = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_info"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.pet_info_panel_class
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.pet_info_panel = L2_2
  L3_2 = A0_2.pet_info_panel
  L4_2 = L3_2
  L3_2 = L3_2.set_pet_def
  L5_2 = A0_2.pet_def
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.pet_info_panel
  L4_2 = L3_2
  L3_2 = L3_2.set_pet_data
  L5_2 = A0_2.pet_data
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.pet_info_panel
  L4_2 = L3_2
  L3_2 = L3_2.fill_stats
  L3_2(L4_2)
end

L13_1.load_info_panel = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pet_name"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L7_1.get_pet_name
    L3_2 = A0_2.pet_def
    L3_2 = L3_2.id
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  else
    L2_2 = A0_2.root
    L3_2 = L7_1.get_pet_name
    L4_2 = A0_2.pet_def
    L4_2 = L4_2.id
    L3_2 = L3_2(L4_2)
    L2_2.caption = L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.set_hero_bg
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_pet_scene
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_info_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_evolution
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_skill_panel
  L2_2(L3_2)
end

L13_1.fill_data = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_stones
  L3_2 = A0_2.pet_def
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.have
  if L1_2 ~= L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_evolution
    L2_2(L3_2)
  end
end

L13_1.check_evolution = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.pets
  L2_2 = A0_2.pet_def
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
  L7_2 = L3_1.pets_evolve_levels
  L7_2 = L7_2.by_id
  L7_2 = L7_2[1]
  if L7_2 then
    L8_2 = L4_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.inventory
    L9_2 = L8_2
    L8_2 = L8_2.get_hero_stones
    L10_2 = A0_2.pet_def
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
  L9_2 = images
  L9_2 = L9_2.icons
  L9_2 = L9_2.loot
  L9_2 = L9_2.icon_pet_sphere
  L8_2.image = L9_2
end

L13_1.fill_evolution = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.error_msg_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["pets.soul_stone.evolution.info"]
  L2_2(L3_2, L4_2, L5_2)
end

L13_1.on_evolution_line_MouseButtonPressed = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "alerts.how_get_pet"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A0_2.pet_def
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L13_1.show_how_get = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_how_get
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.on_get_herostone_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_how_get
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.on_special_label_btn_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L13_1.hide_popup = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.pet_def
  L1_2 = L1_2.bg_name
  if not L1_2 then
    L1_2 = "gothic"
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg_gradient"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "client_bg_left_top"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.isTypeOf
    L5_2 = "BattleBackgroundWidget"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = "gamedata/art/back_heroes/hero_bg_"
      L4_2 = L1_2
      L5_2 = ".jpg"
      L3_2 = L3_2 .. L4_2 .. L5_2
      L5_2 = L2_2
      L4_2 = L2_2.setBackgroundImage
      L6_2 = L3_2
      L7_2 = {}
      L8_2 = L2_2.width
      L8_2 = L8_2 * 3
      L8_2 = 1280 - L8_2
      L8_2 = L8_2 * 0.5
      L9_2 = L2_2.height
      L9_2 = L9_2 * 3
      L9_2 = 720 - L9_2
      L9_2 = L9_2 * 0.5
      L10_2 = L2_2.width
      L10_2 = L10_2 * 3
      L11_2 = L2_2.height
      L11_2 = L11_2 * 3
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L7_2[3] = L10_2
      L7_2[4] = L11_2
      L8_2 = false
      L4_2(L5_2, L6_2, L7_2, L8_2)
      L2_2.visible = true
    else
      L2_2.visible = false
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_stand"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "hero_stand"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = "gamedata/art/common/heroes_stands/hero_stand_"
    L6_2 = L1_2
    L7_2 = ".nxi"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.image = L3_2
  end
end

L13_1.set_hero_bg = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.pet_skill_list
  L5_2 = L4_2
  L4_2 = L4_2.skill_list_update_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L7_1.rank_to_color
  L5_2 = A2_2.group_def
  L5_2 = L5_2.unlock
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.findSkinWidget
  L7_2 = "frame"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.colour = L4_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "cost"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "add"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "lock"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
end

L13_1.skill_list_update_widget = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_info/skill_item.layout"
  return L1_2
end

L13_1.get_item_layout = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = "ui/pets/connection_skill_item.layout"
  return L1_2
end

L13_1.get_connection_item_layout = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_skills"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.pet_skill_list_class
  L3_2 = L1_2
  L4_2 = A0_2
  L5_2 = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.pet_skill_list = L2_2
  L3_2 = A0_2.pet_skill_list
  L4_2 = L3_2
  L3_2 = L3_2.create_skill_list
  L3_2(L4_2)
end

L13_1.load_skill_list = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_def
  L3_2 = A0_2.pet_def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_data
  L3_2 = A0_2.pet_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_model
  L3_2 = A0_2.pet
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.fill_skills
  L1_2(L2_2)
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.update_layouts
  L1_2(L2_2)
end

L13_1.setup_skill_panel = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_data
  L3_2 = A0_2.pet_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_model
  L3_2 = A0_2.pet
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.fill_skills
  L1_2(L2_2)
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.update_layouts
  L1_2(L2_2)
end

L13_1.update_skill_panel = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.pet_skill_list
  L4_2 = L3_2
  L3_2 = L3_2.show_skill_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.show_skill_popup = L19_1
return L13_1
