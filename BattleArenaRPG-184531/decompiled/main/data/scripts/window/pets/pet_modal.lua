local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1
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
L15_1 = "window.pets.pet_slot_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.inventory.modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "utils.animation"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "model.battle.pet"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.pet_cell"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.pets.pet_info_panel_obj"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.pets.pet_skill_class_obj"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.anim.icon"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "utils.time"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.pets.choose_owner_modal"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "ui.resource_drop_label"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "client.config"
L25_1 = L25_1(L26_1)
L26_1 = L0_1.class
L26_1 = L26_1()

function L27_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L26_1._init = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "skills"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L26_1.on_show = L27_1

function L27_1(A0_2)
  local L1_2
end

L26_1.on_hide = L27_1
L27_1 = L0_1.class
L27_1 = L27_1()

function L28_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L27_1._init = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "info"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L27_1.on_show = L28_1

function L28_1(A0_2)
  local L1_2
end

L27_1.on_hide = L28_1
L28_1 = L0_1.class
L28_1 = L28_1()

function L29_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L28_1._init = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "owner"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L28_1.on_show = L29_1

function L29_1(A0_2)
  local L1_2
end

L28_1.on_hide = L29_1
L29_1 = L0_1.class
L30_1 = L3_1
L29_1 = L29_1(L30_1)
L29_1.name = "pet_modal"
L30_1 = L0_1.class
L31_1 = L19_1
L30_1 = L30_1(L31_1)
L31_1 = L0_1.class
L32_1 = L20_1
L31_1 = L31_1(L32_1)
L29_1.pet_info_panel_class = L30_1
L29_1.pet_skill_panel_class = L31_1
L32_1 = "#969696"
L33_1 = "#91fe1d"

function L34_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L29_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/pets/window_pet_opened.layout"
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/pets/common_window.layout"
  L5_2 = {}
  L5_2.container = "hero_place"
  L5_2.layout = "ui/hero_info/common_opend_hero.layout"
  L6_2 = {}
  L6_2.layout = "ui/hero_info/common_hero_evo_info_opened.layout"
  L7_2 = {}
  L7_2.container = "panel_info"
  L7_2.layout = "ui/pets/open_panel_info.layout"
  L8_2 = {}
  L8_2.container = "panel_skills"
  L8_2.layout = "ui/pets/open_panel_skills.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  A0_2.layout_subitems = L3_2
  A0_2.time = 0
  A0_2.state = "skills"
  L3_2 = {}
  L4_2 = L26_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L3_2.skills = L4_2
  L4_2 = L27_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L3_2.info = L4_2
  A0_2.tabs = L3_2
  A0_2.heroes_list = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.select_hero
  L5_2 = assert
  L6_2 = L0_1.ifind
  L7_2 = A0_2.heroes_list
  
  function L8_2(A0_3)
    local L1_3
    L1_3 = A2_2
    L1_3 = A0_3 == L1_3
    return L1_3
  end
  
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L29_1._init = L34_1

function L34_1(A0_2, A1_2)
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
end

L29_1.select_hero = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L29_1.baseclass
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

L29_1.update = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.tags_popup
  if L1_2 then
    L1_2 = A0_2.tags_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.pet_fragments_label
  if L1_2 then
    L1_2 = A0_2.pet_fragments_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.pet_skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.pet_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = L29_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L29_1.on_close = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L29_1.baseclass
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
  A0_2.tags_popup = L1_2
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
  L2_2 = L24_1
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pet_fragments"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.pet_fragments_label = L2_2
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
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L29_1.on_show = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_skill_points
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L29_1.on_show_modal = L34_1

function L34_1(A0_2)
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

L29_1.show_current_state = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.equip_slots = L1_2
  L1_2 = 1
  L2_2 = 6
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "equip_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/pets/pet_slot.layout"
    L9_2 = ""
    L10_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = A0_2.equip_slots
    L7_2 = {}
    L7_2.widget = L5_2
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "plus"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.plus = L8_2
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "text"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.text = L8_2
    
    function L8_2()
      local L0_3, L1_3
    end
    
    L7_2.on_click = L8_2
    L6_2[L4_2] = L7_2
    L7_2 = L5_2
    L6_2 = L5_2.eventMouseButtonClick
    
    function L8_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2.equip_slots
      L2_3 = L4_2
      L1_3 = L1_3[L2_3]
      L2_3 = L1_3
      L1_3 = L1_3.on_click
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L6_2(L7_2, L8_2)
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.updateChilds
  L1_2(L2_2)
end

L29_1.build_equipment_hexes = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L29_1.on_window_close_pressed = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.pets
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  return L1_2(L2_2)
end

L29_1.get_hero_model = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_level_limit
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

L29_1.is_max_exp = L34_1

function L34_1(A0_2, A1_2, A2_2)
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

L29_1.create_stars = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = L25_1.gui_show_stars
  L1_2 = L1_2.middle_stars
  if A0_2 > L1_2 then
    L1_2 = 1.15
    return L1_2
  else
    L1_2 = L25_1.gui_show_stars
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

function L35_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "hero_stars"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L18_1.choose_stars_skin
  L5_2 = A2_2.stars
  L6_2 = false
  L7_2 = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.setUserString
  L7_2 = "StarsSkin"
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L34_1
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
  L9_2 = L13_1.hero_stars_count_in_level
  L10_2 = A2_2.stars
  L9_2, L10_2 = L9_2(L10_2)
  L11_2 = L9_2 + L10_2
  L12_2 = L13_1.pet_stars_in_level
  L13_2 = A2_2.stars
  L12_2 = L12_2(L13_2)
  L13_2 = 1
  L14_2 = L25_1.gui_show_stars
  L14_2 = L14_2.pet_max
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L18_2 = L3_2
    L17_2 = L3_2.findWidget
    L19_2 = "star_"
    L20_2 = L16_2
    L19_2 = L19_2 .. L20_2
    L17_2 = L17_2(L18_2, L19_2)
    if L17_2 then
      L18_2 = MyGUI
      L18_2 = L18_2.Gui
      L18_2 = L18_2.getInstancePtr
      L18_2 = L18_2()
      L19_2 = L18_2
      L18_2 = L18_2.destroyWidget
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
  L13_2 = 1
  L14_2 = L11_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L18_2 = L3_2
    L17_2 = L3_2.createWidget
    L19_2 = "Widget"
    L20_2 = L4_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntCoord
    L22_2 = 0
    L23_2 = L3_2.height
    L23_2 = L23_2 - L8_2
    L24_2 = L7_2
    L25_2 = L8_2
    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
    L22_2 = MyGUI
    L22_2 = L22_2.Align
    L22_2 = L22_2()
    L23_2 = "star_"
    L24_2 = L16_2
    L23_2 = L23_2 .. L24_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    L17_2.inheritsPick = true
    L17_2.inheritsState = true
  end
  L13_2 = assert
  L15_2 = L3_2
  L14_2 = L3_2.findWidget
  L16_2 = "star_1"
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L14_2(L15_2, L16_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L14_2 = math
  L14_2 = L14_2.floor
  L15_2 = tonumber
  L17_2 = L3_2
  L16_2 = L3_2.getUserString
  L18_2 = "StarsStep"
  L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L16_2(L17_2, L18_2)
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L15_2 = L5_2 * L15_2
  L14_2 = L14_2(L15_2)
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L3_2.width
  L17_2 = L13_2.width
  L18_2 = L11_2 - 1
  L18_2 = L18_2 * L14_2
  L17_2 = L17_2 + L18_2
  L16_2 = L16_2 - L17_2
  L16_2 = L16_2 / 2
  L15_2 = L15_2(L16_2)
  L16_2 = 1
  L17_2 = L11_2
  L18_2 = 1
  for L19_2 = L16_2, L17_2, L18_2 do
    L21_2 = L3_2
    L20_2 = L3_2.findWidget
    L22_2 = "star_"
    L23_2 = L19_2
    L22_2 = L22_2 .. L23_2
    L20_2 = L20_2(L21_2, L22_2)
    L21_2 = L20_2.position
    L21_2.left = L15_2
    L20_2.position = L21_2
    L20_2.visible = true
    L22_2 = L12_2 >= L19_2
    L20_2.enabled = L22_2
    L15_2 = L15_2 + L14_2
  end
end

L29_1.fill_stars = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_model
  L1_2 = L1_2(L2_2)
  L2_2 = assert
  L3_2 = L1_2
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_hero_bg
  L2_2(L3_2)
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
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "pet_name"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L13_1.get_pet_name
    L6_2 = A0_2.hero_def
    L6_2 = L6_2.id
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  else
    L5_2 = A0_2.root
    L6_2 = L13_1.get_pet_name
    L7_2 = A0_2.hero_def
    L7_2 = L7_2.id
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  end
  L5_2 = L13_1.rank_to_color
  L6_2 = L2_2.rank
  L5_2 = L5_2(L6_2)
  A0_2.color = L5_2
  L5_2 = L13_1.rank_to_frame
  L6_2 = L2_2.rank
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
  L9_2 = L13_1.rank_to_name
  L10_2 = L2_2.rank
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "level"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = tostring
  L9_2 = L2_2.level
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.setup_tags_panel
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.is_max_exp
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "getexp"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "exp_progress"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.progressRange = L9_2
  L11_2.progressPosition = L8_2
  if not L7_2 then
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "exp_progress_label"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L10_1.int_to_string
    L14_2 = L8_2
    L13_2 = L13_2(L14_2)
    L14_2 = "/"
    L15_2 = L10_1.int_to_string
    L16_2 = L9_2
    L15_2 = L15_2(L16_2)
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2.caption = L13_2
    if L10_2 then
      L13_2 = L10_2
      L12_2 = L10_2.changeWidgetSkin
      L14_2 = "nx_common_green_button_add"
      L12_2(L13_2, L14_2)
    end
  else
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "exp_progress_label"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = TRSTR
    L13_2 = L13_2["inventory.MAXIMUM"]
    L12_2.caption = L13_2
    if L10_2 then
      L13_2 = L10_2
      L12_2 = L10_2.changeWidgetSkin
      L14_2 = "nx_common_gray_button_add"
      L12_2(L13_2, L14_2)
    end
  end
  L13_2 = A0_2
  L12_2 = A0_2.update_power
  L12_2(L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.setup_stars
  L12_2(L13_2)
  L12_2 = L2_2.rank
  if not L12_2 then
    L12_2 = 1
  end
  L13_2 = L4_1.pet_equipment_slots
  L13_2 = L13_2.by_id
  L14_2 = A0_2.hero_def
  L14_2 = L14_2.id
  L13_2 = L13_2[L14_2]
  L13_2 = L13_2.ranks
  L13_2 = L13_2[L12_2]
  if L13_2 then
    L14_2 = 1
    L15_2 = 6
    L16_2 = 1
    for L17_2 = L14_2, L15_2, L16_2 do
      L19_2 = A0_2
      L18_2 = A0_2.fill_equip_slot
      L20_2 = L17_2
      L21_2 = L13_2
      L18_2(L19_2, L20_2, L21_2)
    end
  else
    L14_2 = log
    L14_2 = L14_2.error
    L15_2 = "not found quip slots for"
    L16_2 = A0_2.hero_def
    L16_2 = L16_2.id
    L17_2 = L12_2
    L14_2(L15_2, L16_2, L17_2)
  end
  L15_2 = A0_2
  L14_2 = A0_2.setup_info_panel
  L14_2(L15_2)
  L15_2 = A0_2
  L14_2 = A0_2.setup_skill_panel
  L14_2(L15_2)
  L14_2 = A0_2.hero_def
  L14_2 = L14_2.skelet
  L15_2 = A0_2._hero_skelet
  if L15_2 ~= L14_2 then
    L15_2 = A0_2.skeleton
    if L15_2 then
      L15_2 = A0_2.thread
      L16_2 = L15_2
      L15_2 = L15_2.RemoveThread
      L17_2 = A0_2.skeleton
      L17_2 = L17_2.controller
      L15_2(L16_2, L17_2)
    end
    L15_2 = L11_1.create_delayed_container
    L16_2 = {}
    L17_2 = {}
    L18_2 = 0
    L19_2 = -50
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L16_2.pos = L17_2
    L15_2 = L15_2(L16_2)
    L17_2 = L15_2
    L16_2 = L15_2.GetTransformModificator
    L16_2 = L16_2(L17_2)
    L17_2 = A0_2.root
    L18_2 = L17_2
    L17_2 = L17_2.findWidget
    L19_2 = "hero_scene"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L17_2.position
    L18_2.top = -60
    L17_2.position = L18_2
    L19_2 = L17_2.width
    L20_2 = L17_2.height
    L21_2 = Sandbox
    L21_2 = L21_2.Vector2f
    L22_2 = L19_2 * 0.5
    L23_2 = L20_2 * 0.85
    L21_2 = L21_2(L22_2, L23_2)
    L16_2.Translate = L21_2
    A0_2._hero_skelet = L14_2
    L21_2 = L16_1.load_skeleton_animation
    L22_2 = {}
    L23_2 = A0_2._hero_skelet
    L22_2.skelet = L23_2
    L22_2.shared = true
    L24_2 = L3_2
    L23_2 = L3_2.get_skelet_scale
    L23_2 = L23_2(L24_2)
    L25_2 = L3_2
    L24_2 = L3_2.get_unit_scale
    L24_2 = L24_2(L25_2)
    L23_2 = L23_2 * L24_2
    L23_2 = L23_2 * 0.8
    L22_2.scale = L23_2
    L21_2 = L21_2(L22_2)
    L22_2 = A0_2.thread
    L23_2 = L22_2
    L22_2 = L22_2.AddThread
    L24_2 = L21_2.controller
    L22_2(L23_2, L24_2)
    A0_2.skeleton = L21_2
    L22_2 = A0_2.skeleton
    L22_2 = L22_2.controller
    L23_2 = L22_2
    L22_2 = L22_2.StartAnimation
    L24_2 = "Idle"
    L25_2 = true
    L22_2(L23_2, L24_2, L25_2)
    L17_2.object = L15_2
    L23_2 = L15_2
    L22_2 = L15_2.AddObject
    L24_2 = L21_2.container
    L22_2(L23_2, L24_2)
  end
  L16_2 = A0_2
  L15_2 = A0_2.fill_evolution
  L17_2 = L1_2
  L15_2(L16_2, L17_2)
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "upgrade"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L1_2.rank
  L17_2 = L2_1.max_pet_rank
  if L16_2 >= L17_2 then
    L15_2.enabled = false
    L16_2 = TRSTR
    L16_2 = L16_2["inventory.MAXIMUM"]
    L15_2.caption = L16_2
  else
    L17_2 = L1_2
    L16_2 = L1_2.all_slots_upgraded
    L16_2 = L16_2(L17_2)
    L15_2.enabled = true
    L17_2 = "nx_common_gray_button"
    if L16_2 then
      L17_2 = "nx_common_animated_green_button"
    end
    L19_2 = L15_2
    L18_2 = L15_2.changeWidgetSkin
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
    L18_2 = TRSTR
    L18_2 = L18_2["hero_info.upgrade"]
    L15_2.caption = L18_2
  end
end

L29_1.fill_data = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L6_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "choice_pet"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.hero_def
  L4_2 = L4_2.soul_stone_id
  L5_2 = L3_2.active
  if L5_2 then
    L5_2 = L1_2.model
    L5_2 = L5_2.actions
    L5_2 = L5_2.choice_pet
    L6_2 = L5_2
    L5_2 = L5_2.get_reward_by_stone
    L7_2 = L4_2
    L8_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L5_2 = true
      return L5_2
    end
  end
  L5_2 = false
  return L5_2
end

L29_1.is_in_actions = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sphere_icon"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = "icon_pet_sphere"
    L4_2 = images
    L4_2 = L4_2.icons
    L4_2 = L4_2.loot
    L4_2 = L4_2[L3_2]
    L2_2.image = L4_2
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
  L7_2 = L4_1.pets_evolve_levels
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

L29_1.fill_evolution = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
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
end

L29_1.load_info_panel = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "panel_skills"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.pet_skill_panel_class
  L3_2 = L1_2
  L4_2 = A0_2
  L5_2 = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.pet_skill_panel = L2_2
  L3_2 = A0_2.pet_skill_panel
  L4_2 = L3_2
  L3_2 = L3_2.create_skill_list
  L3_2(L4_2)
end

L29_1.load_skill_panel = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.pet_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_def
  L3_2 = A0_2.hero_def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_stats
  L1_2(L2_2)
end

L29_1.setup_info_panel = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.pet_skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_def
  L3_2 = A0_2.hero_def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_model
  L3_2 = A0_2.hero
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_skills
  L1_2(L2_2)
  L1_2 = A0_2.pet_skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.update_layouts
  L1_2(L2_2)
end

L29_1.setup_skill_panel = L35_1

function L35_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = L6_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.heroes
  L6_2 = A0_2.hero_def
  L6_2 = L6_2.id
  L5_2 = L5_2[L6_2]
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
    L11_2 = L11_2["hero_info.not_enough_stones"]
    L12_2 = {}
    L13_2 = A2_2
    L14_2 = A3_2
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L29_1.on_evolution_MouseButtonPressed = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._lock_evolution
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.evoluate_hero
  L2_2(L3_2)
end

L29_1.on_evolution_MouseButtonClick = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.pets
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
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
  L9_2 = L11_1.absolute_center
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "sphere_icon"
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2, L12_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L10_2 = L11_1.absolute_center
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "star_"
  L14_2 = L7_2.stars
  L14_2 = L14_2 + 1
  L13_2 = L13_2 .. L14_2
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L11_2(L12_2, L13_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L11_2 = L8_1.create_fireworks
  L12_2 = {}
  L12_2.start_pos = L9_2
  L13_2 = images
  L13_2 = L13_2.icons
  L13_2 = L13_2.loot
  L13_2 = L13_2.icon_pet_stone
  L12_2.icon = L13_2
  L12_2.modal = A0_2
  L12_2.end_pos = L10_2
  L12_2.skip_sound = true
  L11_2(L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "evo_progress"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "evo_progress_label"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.visible = false
  L12_2 = L4_1.pets_evolve_levels
  L12_2 = L12_2.by_id
  L13_2 = L7_2.stars
  L13_2 = L13_2 + 2
  L12_2 = L12_2[L13_2]
  if not L12_2 then
    L13_2 = A0_2.spheres_updater
    L14_2 = L13_2
    L13_2 = L13_2.set_value
    L15_2 = 0
    L13_2(L14_2, L15_2)
  else
    L13_2 = L6_1.instance
    L13_2 = L13_2.model
    L13_2 = L13_2.inventory
    L14_2 = L13_2
    L13_2 = L13_2.get_hero_stones
    L15_2 = A0_2.hero_def
    L15_2 = L15_2.id
    L13_2 = L13_2(L14_2, L15_2)
    L15_2 = L2_2
    L14_2 = L2_2.get_stones_for_evolve
    L14_2 = L14_2(L15_2)
    L11_2.progressRange = L14_2
    L15_2 = A0_2.spheres_updater
    L16_2 = L15_2
    L15_2 = L15_2.set_value
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = A0_2.spheres_updater
    L16_2 = L15_2
    L15_2 = L15_2.force
    L15_2(L16_2)
    L15_2 = A0_2.spheres_updater
    L16_2 = L15_2
    L15_2 = L15_2.set_value
    L17_2 = math
    L17_2 = L17_2.min
    L18_2 = L13_2
    L19_2 = L14_2
    L17_2, L18_2, L19_2 = L17_2(L18_2, L19_2)
    L15_2(L16_2, L17_2, L18_2, L19_2)
  end
  L13_2 = {}
  L14_2 = "improve_pet_stars"
  L15_2 = tostring
  L16_2 = L6_2
  L15_2 = L15_2(L16_2)
  L13_2.k1 = L15_2
  L15_2 = L2_2.stars
  L13_2.k3 = L15_2
  L13_2[1] = L14_2
  L14_2 = L13_1.spent_items_stat
  L15_2 = {}
  L16_2 = {}
  L17_2 = A0_2.hero_def
  L17_2 = L17_2.soul_stone_id
  L16_2.id = L17_2
  L16_2.amount = L4_2
  L15_2[1] = L16_2
  L16_2 = L13_2
  L14_2(L15_2, L16_2)
  if 0 < L5_2 then
    L14_2 = application
    L14_2 = L14_2.stat
    L15_2 = L14_2
    L14_2 = L14_2.spent
    L16_2 = {}
    L16_2.currency = "gold"
    L16_2.amount = L5_2
    L16_2.mechanics = L13_2
    L17_2 = L6_1.instance
    L17_2 = L17_2.model
    L17_2 = L17_2.user
    L17_2 = L17_2.resources
    L17_2 = L17_2.gold
    L16_2.value = L17_2
    L14_2(L15_2, L16_2)
  end
  L14_2 = {}
  L15_2 = "improve_pet_stars"
  L16_2 = tostring
  L17_2 = L6_2
  L16_2 = L16_2(L17_2)
  L14_2.item = L16_2
  L16_2 = L2_2.level
  L14_2.count = L16_2
  L16_2 = tonumber
  L17_2 = L2_2.rank
  L16_2 = L16_2(L17_2)
  L14_2.value = L16_2
  L16_2 = L2_2.stars
  L14_2.k3 = L16_2
  L14_2[1] = L15_2
  L15_2 = application
  L15_2 = L15_2.stat
  L16_2 = L15_2
  L15_2 = L15_2.send_event
  L17_2 = "pet_upgrade"
  L18_2 = L14_2
  L15_2(L16_2, L17_2, L18_2)
  L16_2 = A0_2
  L15_2 = A0_2.start_thread
  
  function L17_2()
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
  
  L15_2(L16_2, L17_2)
end

L29_1.evoluate_hero = L35_1

function L35_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.all_slots_upgraded
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = L13_1.check_pet_equip
    L7_2 = A0_2.hero_data
    L7_2 = L7_2.id
    L8_2 = L6_1.instance
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = L5_2.rank
      L9_2 = L2_1.max_pet_rank
      if L8_2 < L9_2 then
        L8_2 = log
        L8_2 = L8_2.debug
        L9_2 = A0_2.name
        L10_2 = " upgrade hero"
        L9_2 = L9_2 .. L10_2
        L8_2(L9_2)
        L9_2 = A0_2
        L8_2 = A0_2.do_upgrade_hero
        L8_2(L9_2)
    end
    else
      L9_2 = A0_2
      L8_2 = A0_2.show_error_popup
      L10_2 = A1_2
      L11_2 = TRSTR
      L12_2 = "pet_info.upgrade_not_available."
      L13_2 = L7_2
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L8_2(L9_2, L10_2, L11_2)
    end
  else
    L6_2 = log
    L6_2 = L6_2.debug
    L7_2 = A0_2.name
    L8_2 = " upgrade hero all equip"
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.do_upgrade_hero
    L6_2(L7_2)
  end
end

L29_1.on_upgrade_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.pets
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
    L4_2 = L4_2["pet_info.alert.are_you_sure_to_upgrade_hero"]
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

L29_1.do_upgrade_hero = L35_1

function L35_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = require
  L6_2 = "window.hero_info.hero_improve_modal"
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
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_pointer
      L0_3(L1_3)
    end
  end
  
  L6_2(L7_2, L8_2)
end

L29_1.on_power_line_MouseButtonClick = L35_1

function L35_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L6_2 = A0_2
  L5_2 = A0_2.on_power_line_MouseButtonClick
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L29_1.on_name_space_MouseButtonClick = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_error_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["pets.soul_stone.evolution.info"]
  L2_2(L3_2, L4_2, L5_2)
end

L29_1.on_evolution_line_MouseButtonPressed = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_error_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["hero_info.exp_description"]
  L2_2(L3_2, L4_2, L5_2)
end

L29_1.on_level_line_MouseButtonPressed = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.hero_def
  L1_2 = L1_2.id
  L2_2 = L12_1.upgrade_pet_rank
  L3_2 = {}
  L3_2.pet_id = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = 0.8
  L4_2 = 0
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_model
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = "improve_pet_rank"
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
  L9_2 = "pet_upgrade"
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
    L1_3 = 6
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

L29_1.upgrade_hero = L35_1

function L35_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.required_level
  if L3_2 then
    L3_2 = A2_2.required_level
    L4_2 = A0_2.hero_data
    L4_2 = L4_2.level
    if L3_2 > L4_2 then
      L3_2 = L0_1.format
      L4_2 = {}
      L5_2 = TRSTR
      L5_2 = L5_2["pet_slots_upgrade.level_required"]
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
  L3_2 = L14_1
  L4_2 = A0_2.hero_data
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L3_2._upgraded
    if L0_3 then
      L0_3 = ipairs
      L1_3 = L3_2._upgraded
      L0_3, L1_3, L2_3 = L0_3(L1_3)
      for L3_3, L4_3 in L0_3, L1_3, L2_3 do
        L5_3 = A0_2.hero_data
        L5_3 = L5_3.equip
        L6_3 = L4_3.idx
        L5_3 = L5_3[L6_3]
        if not L5_3 then
          L5_3 = {}
          L5_3.id = 0
          L5_3.level = 0
        end
        L6_3 = L5_3.level
        if L6_3 == 0 then
          return
        end
        L6_3 = ui_event_sound
        L7_3 = "get_item"
        L6_3(L7_3)
        L6_3 = A0_2
        L7_3 = L6_3
        L6_3 = L6_3.show_upgrade_fly_popups
        L8_3 = A0_2
        L9_3 = L8_3
        L8_3 = L8_3.get_diff_attribs
        L10_3 = L4_3
        L8_3 = L8_3(L9_3, L10_3)
        L9_3 = A0_2.root
        L10_3 = L9_3
        L9_3 = L9_3.findWidget
        L11_3 = "equip_"
        L12_3 = L4_3.idx
        L11_3 = L11_3 .. L12_3
        L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3, L11_3)
        L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
        L6_3 = L21_1.animate_widget
        L7_3 = A0_2.root
        L8_3 = L7_3
        L7_3 = L7_3.findWidget
        L9_3 = "a_equip_"
        L10_3 = L4_3.idx
        L9_3 = L9_3 .. L10_3
        L7_3 = L7_3(L8_3, L9_3)
        L8_3 = nil
        L9_3 = 1.2
        L6_3(L7_3, L8_3, L9_3)
      end
    end
  end
  
  L4_2(L5_2, L6_2)
end

L29_1.click_equip_item = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_equip_info
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L29_1.get_equip_info = L35_1

function L35_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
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
    L6_2 = L5_2
    L5_2 = L5_2.createWidgetS
    L7_2 = MyGUI
    L7_2 = L7_2.WidgetStyle
    L7_2 = L7_2.Overlapped
    L8_2 = "XButton"
    L9_2 = "nx_item_button_44"
    L10_2 = MyGUI
    L10_2 = L10_2.IntCoord
    L11_2 = 0
    L12_2 = 0
    L13_2 = 44
    L14_2 = 39
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = MyGUI
    L11_2 = L11_2.Align
    L11_2 = L11_2()
    L12_2 = ""
    L13_2 = "equip_"
    L14_2 = A1_2
    L13_2 = L13_2 .. L14_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L4_2 = L5_2
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/pets/pet_slot.layout"
    L8_2 = ""
    L9_2 = L4_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L3_2.widget = L4_2
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "plus"
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.plus = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "text"
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.text = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.eventMouseButtonClick
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = L3_2
      L2_3 = L1_3
      L1_3 = L1_3.on_click
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L5_2(L6_2, L7_2)
  end
  L5_2 = nil
  L6_2 = A0_2.hero_data
  L6_2 = L6_2.equip
  L6_2 = L6_2[A1_2]
  if not L6_2 then
    L6_2 = {}
    L6_2.id = 0
    L6_2.level = 0
  end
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
  L7_2 = A0_2.hero_data
  L7_2 = L7_2.level
  L8_2 = A0_2
  L9_2 = {}
  L9_2.id = L5_2
  L9_2.idx = A1_2
  L9_2.hero_level = L7_2
  L10_2 = A0_2.hero_def
  L10_2 = L10_2.id
  L9_2.hero_id = L10_2
  L10_2 = L6_2.level
  L10_2 = 0 < L10_2
  L9_2.equiped = L10_2
  L9_2.required = 1
  if L5_2 and L5_2 ~= 0 then
    L10_2 = L4_1.pets_slots
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L5_2]
    L11_2 = L10_2.level
    L9_2.required_level = L11_2
    L11_2 = {}
    L11_2.id = L5_2
    L11_2.def = L10_2
    L12_2 = L9_2.equiped
    if L12_2 then
      L12_2 = L6_2.level
      L11_2.level = L12_2
      L12_2 = L11_2.level
      L9_2.level = L12_2
    end
    L12_2 = L18_1.fill_pet_slot
    L13_2 = L4_2
    L14_2 = {}
    L14_2.id = L5_2
    L15_2 = L6_2.level
    L14_2.level = L15_2
    L12_2(L13_2, L14_2)
    
    function L12_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3
      L2_3 = L8_2
      L3_3 = L2_3
      L2_3 = L2_3.click_equip_item
      L4_3 = A1_3
      L5_3 = L9_2
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L3_2.on_click = L12_2
    L12_2 = L9_2.equiped
    if not L12_2 then
      L12_2 = L3_2.text
      L13_2 = L32_1
      L12_2.textColour = L13_2
      L12_2 = L6_1.instance
      L12_2 = L12_2.available
      L13_2 = L12_2
      L12_2 = L12_2.get_all_pets_stones
      L12_2 = L12_2(L13_2)
      L13_2 = L6_1.instance
      L13_2 = L13_2.model
      L13_2 = L13_2.user
      L13_2 = L13_2.resources
      L13_2 = L13_2.pet_fragments
      L14_2 = ipairs
      L15_2 = L12_2
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      for L17_2, L18_2 in L14_2, L15_2, L16_2 do
        L19_2 = L18_2.stone_id
        L20_2 = A0_2.hero_def
        L20_2 = L20_2.soul_stone_id
        if L19_2 ~= L20_2 then
          L19_2 = L18_2.amount
          L13_2 = L13_2 + L19_2
        end
      end
      L14_2 = L11_2.def
      L14_2 = L14_2.need_value
      L15_2 = L11_2.def
      L15_2 = L15_2.level
      L15_2 = L7_2 >= L15_2
      L16_2 = L15_2 or L16_2
      L16_2 = L15_2 and L13_2 >= L14_2
      if L16_2 then
        L17_2 = L33_1
        if L17_2 then
          goto lbl_172
        end
      end
      L17_2 = L32_1
      ::lbl_172::
      L18_2 = L3_2.text
      L19_2 = TRSTR
      L19_2 = L19_2["hero_info.equip_slot.equip"]
      L18_2.caption = L19_2
      L18_2 = L3_2.plus
      L18_2.colour = L17_2
      L18_2 = L3_2.text
      L18_2.textColour = L17_2
      L18_2 = L3_2.plus
      L18_2.visible = true
    else
      L12_2 = L3_2.plus
      L12_2.visible = false
      L12_2 = L3_2.text
      L12_2.caption = ""
    end
  else
    L10_2 = log
    L10_2 = L10_2.error
    L11_2 = "invalid equip id"
    L12_2 = A1_2
    L13_2 = L5_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L29_1.fill_equip_slot = L35_1

function L35_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2.error_msg_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L29_1.show_error_popup = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.attribs
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.attr_name
    L10_2 = "+"
    L11_2 = L8_2.add
    L10_2 = L10_2 .. L11_2
    L11_2 = TRSTR
    L12_2 = "pet_attr."
    L13_2 = L9_2
    L14_2 = ".name"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2 = L11_2[L12_2]
    L12_2 = " "
    L13_2 = L10_2
    L11_2 = L11_2 .. L12_2 .. L13_2
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L3_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  return L3_2
end

L29_1.get_diff_attribs = L35_1

function L35_1(A0_2, A1_2, A2_2)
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

L29_1.show_upgrade_fly_popups = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "alerts.how_get_pet"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A0_2.hero_def
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L29_1.show_how_get_hero = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_how_get_hero
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L29_1.on_get_herostone_MouseButtonClick = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_how_get_hero
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L29_1.on_special_label_btn_MouseButtonClick = L35_1

function L35_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2
  L5_2 = A0_2.is_max_exp
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_error_popup
    L8_2 = A1_2
    L9_2 = TRSTR
    L9_2 = L9_2["pet_info.pet_max_level_info"]
    L10_2 = {}
    L11_2 = A2_2
    L12_2 = A3_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L29_1.on_getexp_MouseButtonPressed = L35_1

function L35_1(A0_2)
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

L29_1.on_getexp_MouseButtonClick = L35_1

function L35_1(A0_2)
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

L29_1.on_hero_scene_click_MouseButtonClick = L35_1

function L35_1(A0_2)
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

L29_1.on_window_prev_pressed = L35_1

function L35_1(A0_2)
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

L29_1.on_window_next_pressed = L35_1

function L35_1(A0_2)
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
        L2_2 = A0_2
        L1_2 = A0_2.get_hero_model
        L1_2 = L1_2(L2_2)
        L2_2 = L1_2
        L1_2 = L1_2.find_wear_equip
        L1_2, L2_2 = L1_2(L2_2)
        if L2_2 then
          L3_2 = "equip_"
          L4_2 = L2_2
          L3_2 = L3_2 .. L4_2
          L4_2 = A0_2.root
          L5_2 = L4_2
          L4_2 = L4_2.findWidget
          L6_2 = L3_2
          L4_2 = L4_2(L5_2, L6_2)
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

L29_1.show_pointer = L35_1

function L35_1(A0_2)
  local L1_2
  L1_2 = "ui/pets/skill_item.layout"
  return L1_2
end

L29_1.get_item_layout = L35_1

function L35_1(A0_2)
  local L1_2
  L1_2 = "ui/pets/connection_skill_item.layout"
  return L1_2
end

L29_1.get_connection_item_layout = L35_1

function L35_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.pet_skill_panel
  L4_2 = L3_2
  L3_2 = L3_2.show_skill_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L29_1.show_skill_popup = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L29_1.hide_popup = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L11_1.setup_tags_panel
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L3_2 = nil
  L4_2 = true
  L1_2(L2_2, L3_2, L4_2)
end

L29_1.setup_tags_panel = L35_1

function L35_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A0_2.pet_skill_panel
  L5_2 = L4_2
  L4_2 = L4_2.skill_list_update_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L13_1.rank_to_color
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
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "add"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "lock"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2.unlocked
  if L8_2 then
    L7_2.visible = false
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "item_bg"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.colour = "#ffffff"
  else
    L5_2.visible = false
    L6_2.visible = false
    L7_2.visible = true
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "item_bg"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.colour = "#b0aeae"
    return
  end
  L5_2.visible = true
  L8_2 = L4_1.pet_skills_levelups
  L8_2 = L8_2.by_level
  L9_2 = A2_2.level
  L8_2 = L8_2[L9_2]
  L8_2 = L8_2.price
  L9_2 = L6_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L10_2 = L9_2.resources
  L10_2 = L10_2.pet_fragments
  L11_2 = A2_2.level
  L12_2 = A0_2.hero_data
  L12_2 = L12_2.level
  if L11_2 < L12_2 then
    L6_2.visible = true
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2["pet_info.upgare_skill_price"]
    if L8_2 <= L10_2 then
      L14_2 = "#0fe7ff"
      if L14_2 then
        goto lbl_69
      end
    end
    L14_2 = L13_1.colors
    L14_2 = L14_2.insufficient_dark
    ::lbl_69::
    L12_2.price_color = L14_2
    L14_2 = L10_1.int_to_string
    L15_2 = L8_2
    L14_2 = L14_2(L15_2)
    L12_2.price = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L5_2.caption = L11_2
  else
    L6_2.visible = false
    L11_2 = "#0fe7ff"
    L12_2 = TRSTR
    L12_2 = L12_2["hero_info.maximum"]
    L11_2 = L11_2 .. L12_2
    L5_2.caption = L11_2
  end
  L11_2 = L6_1.instance
  L12_2 = L11_2
  L11_2 = L11_2.server_time
  L11_2 = L11_2(L12_2)
  L12_2 = L6_1.instance
  L12_2 = L12_2.model
  L12_2 = L12_2.user
  L13_2 = L12_2
  L12_2 = L12_2.get_skillpoints
  L14_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2 == 0
  L14_2 = A0_2
  L13_2 = A0_2.get_hero_model
  L13_2 = L13_2(L14_2)
  L14_2 = L13_2
  L13_2 = L13_2.can_improve
  L15_2 = A2_2.id
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2 and L8_2 <= L10_2
  L15_2 = L6_2
  L14_2 = L6_2.findWidget
  L16_2 = "button_arrow_up"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L12_2 or L15_2
  if not L12_2 then
    L15_2 = not L13_2
  end
  L17_2 = L14_2
  L16_2 = L14_2.changeWidgetSkin
  if L15_2 then
    L18_2 = "nx_common_gray_button_arrow_up"
    if L18_2 then
      goto lbl_121
    end
  end
  L18_2 = "nx_common_green_button_arrow_up"
  ::lbl_121::
  L16_2(L17_2, L18_2)
end

L29_1.skill_list_update_widget = L35_1

function L35_1(A0_2, A1_2)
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

L29_1.on_get_skill_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L6_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "get_skill"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "skill_panel_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_skillpoints_info
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.changeWidgetSkin
  L8_2 = L5_2.purchase_max
  if 0 < L8_2 then
    L8_2 = "nx_common_green_button_add"
    if L8_2 then
      goto lbl_25
    end
  end
  L8_2 = "nx_common_gray_button_add"
  ::lbl_25::
  L6_2(L7_2, L8_2)
  L6_2 = "#ffffff"
  L7_2 = L5_2.current
  if L7_2 == 0 then
    L7_2 = L13_1.colors
    L7_2 = L7_2.insufficient
    L8_2 = " "
    L6_2 = L7_2 .. L8_2
  else
    L7_2 = L5_2.current
    L8_2 = L5_2.max
    if L7_2 > L8_2 then
      L7_2 = L13_1.colors
      L7_2 = L7_2.overfill
      L8_2 = " "
      L6_2 = L7_2 .. L8_2
    end
  end
  L7_2 = L6_2
  L8_2 = L10_1.int_to_string
  L9_2 = L5_2.current
  L8_2 = L8_2(L9_2)
  L9_2 = "#ffffff"
  L10_2 = "/"
  L11_2 = L10_1.int_to_string
  L12_2 = L5_2.max
  L11_2 = L11_2(L12_2)
  L12_2 = TRSTR
  L12_2 = L12_2.icon_skillpoints
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
  L8_2 = L5_2.current
  L9_2 = L5_2.max
  if L8_2 < L9_2 then
    L8_2 = "#0fe7ff"
    L9_2 = L22_1.format_time
    L10_2 = L5_2.next_get_time
    L9_2 = L9_2(L10_2)
    L10_2 = " "
    L11_2 = L7_2
    L7_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
  end
  L8_2 = A0_2.skill_points
  L8_2.caption = L7_2
end

L29_1.update_skill_points = L35_1

function L35_1(A0_2)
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

function L36_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = L6_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.user
  L6_2 = L4_2.model
  L6_2 = L6_2.inventory
  L8_2 = L4_2
  L7_2 = L4_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.hero_data
  L8_2 = L8_2.level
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
    L12_2 = L12_2["pet_info.owner_tab.not_can_improve"]
    L9_2(L10_2, L11_2, L12_2)
    return
  end
  L9_2 = assert
  L10_2 = L4_1.pet_skills_levelups
  L10_2 = L10_2.by_level
  L11_2 = A1_2.level
  L10_2 = L10_2[L11_2]
  L10_2 = L10_2.price
  L9_2 = L9_2(L10_2)
  L10_2 = L4_2.model
  L10_2 = L10_2.user
  L10_2 = L10_2.resources
  L10_2 = L10_2.pet_fragments
  if L9_2 > L10_2 then
    L11_2 = require
    L12_2 = "window.pets.need_more_fragments_modal"
    L11_2 = L11_2(L12_2)
    L11_2 = L11_2()
    L13_2 = L11_2
    L12_2 = L11_2.show
    L12_2(L13_2)
    return
  end
  L12_2 = L5_2
  L11_2 = L5_2.get_skillpoints
  L13_2 = L7_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 == 0 then
    L12_2 = L5_2
    L11_2 = L5_2.get_vip_level_settings
    L11_2 = L11_2(L12_2)
    L12_2 = L11_2.buy_skillpoints_cd_reset
    if 0 < L12_2 then
      L12_2 = L7_1.add_skillpoints
      L12_2()
    else
      L12_2 = L0_1.ifind
      L13_2 = L4_1.vip_levels
      L13_2 = L13_2.by_level_sorted
      
      function L14_2(A0_3)
        local L1_3
        L1_3 = A0_3.buy_skillpoints_cd_reset
        L1_3 = 0 < L1_3
        return L1_3
      end
      
      L12_2, L13_2 = L12_2(L13_2, L14_2)
      L14_2 = L13_2.level
      L15_2 = L7_1.need_vip_level
      L16_2 = {}
      L17_2 = L0_1.format
      L18_2 = {}
      L19_2 = TRSTR
      L19_2 = L19_2["hero_info.alert.purchase_skill_need_vip_level_format"]
      L18_2.level = L14_2
      L18_2[1] = L19_2
      L17_2 = L17_2(L18_2)
      L16_2.text = L17_2
      L15_2(L16_2)
    end
    return
  end
  L11_2 = A0_2.hero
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
  L12_2 = L4_2.model
  L12_2 = L12_2.pets
  L13_2 = A0_2.hero_data
  L13_2 = L13_2.id
  L12_2 = L12_2[L13_2]
  L13_2 = L12_2
  L12_2 = L12_2.dump
  L12_2 = L12_2(L13_2)
  L13_2 = {}
  L14_2 = "improve_pet_skill"
  L15_2 = tostring
  L16_2 = A1_2.def
  L16_2 = L16_2.id
  L15_2 = L15_2(L16_2)
  L13_2.k1 = L15_2
  L15_2 = L12_2.skills
  L16_2 = A1_2.idx
  L15_2 = L15_2[L16_2]
  L13_2.k2 = L15_2
  L15_2 = A0_2.hero_data
  L15_2 = L15_2.id
  L13_2.k3 = L15_2
  L13_2[1] = L14_2
  L14_2 = application
  L14_2 = L14_2.stat
  L15_2 = L14_2
  L14_2 = L14_2.spent
  L16_2 = {}
  L16_2.amount = L9_2
  L16_2.currency = "pet_fragments"
  L16_2.mechanics = L13_2
  L17_2 = L6_1.instance
  L17_2 = L17_2.model
  L17_2 = L17_2.user
  L17_2 = L17_2.resources
  L17_2 = L17_2.pet_fragments
  L16_2.value = L17_2
  L14_2(L15_2, L16_2)
  L14_2 = application
  L14_2 = L14_2.stat
  L15_2 = L14_2
  L14_2 = L14_2.send_event
  L16_2 = "pet_upgrade"
  L17_2 = L0_1.merge
  L18_2 = L13_2
  L19_2 = {}
  L20_2 = A0_2.hero_data
  L20_2 = L20_2.stars
  L19_2.k3 = L20_2
  L20_2 = A0_2.hero_data
  L20_2 = L20_2.id
  L19_2.item = L20_2
  L20_2 = tonumber
  L21_2 = A0_2.hero_data
  L21_2 = L21_2.rank
  L20_2 = L20_2(L21_2)
  L19_2.value = L20_2
  L20_2 = A0_2.hero_data
  L20_2 = L20_2.level
  L19_2.count = L20_2
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L17_2(L18_2, L19_2)
  L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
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
      L29_2 = L35_1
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

L29_1.on_skill_add_click = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.pet_skill_panel
  L2_2 = L2_2._items_list
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = A0_2.pet_skill_panel
  L3_2 = L3_2.container
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.data
    L9_2 = L9_2.def
    L9_2 = L9_2.id
    if L9_2 == A1_2 then
      L10_2 = L3_2
      L9_2 = L3_2.getWidgetByIndex
      L11_2 = L7_2 - 1
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L11_2 = L3_2
        L10_2 = L3_2.isWidgetFullVisible
        L12_2 = L9_2
        L10_2 = L10_2(L11_2, L12_2)
        if L10_2 then
          goto lbl_35
        end
      end
      L10_2 = L7_2 - 1
      L11_2 = L8_2.size
      L10_2 = L10_2 * L11_2
      L3_2.scroll = L10_2
      L11_2 = L3_2
      L10_2 = L3_2.getWidgetByIndex
      L12_2 = L7_2 - 1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2 = L10_2
      ::lbl_35::
      return L9_2
    end
  end
end

L29_1.get_skill_widget = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_hero_model
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.get_owner
    L1_3 = L1_3(L2_3)
    L2_3 = L23_1
    L3_3 = L0_3
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    L4_3 = L2_3
    L3_3 = L2_3.show
    L3_3(L4_3)
    L4_3 = L2_3
    L3_3 = L2_3.wait_close
    L3_3(L4_3)
    L4_3 = L2_3
    L3_3 = L2_3.get_hero
    L3_3 = L3_3(L4_3)
    if L3_3 and L3_3 ~= L1_3 or not L3_3 and L1_3 then
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.set_owner
      L6_3 = L3_3
      L4_3(L5_3, L6_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L29_1.on_choose_owner_MouseButtonClick = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_owner
  L3_2 = L3_2(L4_2)
  L4_2 = L12_1.set_pet_owner_link
  L5_2 = {}
  L5_2.hero_id = A1_2
  L6_2 = A0_2.hero_data
  L6_2 = L6_2.id
  L5_2.pet_id = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  if L3_2 then
    L5_2 = application
    L5_2 = L5_2.stat
    L6_2 = L5_2
    L5_2 = L5_2.send_event
    L7_2 = "gain"
    L8_2 = {}
    L9_2 = "unequip_hero"
    L10_2 = tostring
    L11_2 = L3_2
    L10_2 = L10_2(L11_2)
    L8_2.k1 = L10_2
    L8_2.type = "items"
    L8_2.sub_type = "pet"
    L10_2 = A0_2.hero_data
    L10_2 = L10_2.id
    L8_2.item = L10_2
    L8_2.count = 1
    L8_2[1] = L9_2
    L5_2(L6_2, L7_2, L8_2)
  end
  if A1_2 then
    L5_2 = application
    L5_2 = L5_2.stat
    L6_2 = L5_2
    L5_2 = L5_2.send_event
    L7_2 = "spent"
    L8_2 = {}
    L9_2 = "equip_hero"
    L10_2 = tostring
    L11_2 = A1_2
    L10_2 = L10_2(L11_2)
    L8_2.k1 = L10_2
    L8_2.type = "items"
    L8_2.sub_type = "pet"
    L10_2 = A0_2.hero_data
    L10_2 = L10_2.id
    L8_2.item = L10_2
    L8_2.count = 1
    L8_2[1] = L9_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.update_data
  L5_2(L6_2)
end

L29_1.set_owner = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.hero
  L2_2 = L6_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_pet_max_gs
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

L29_1.update_power = L36_1

function L36_1(A0_2)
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
end

L29_1.update_data = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.pet_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_stats
  L1_2(L2_2)
end

L29_1.update_info_panel = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.pet_skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_pet_model
  L3_2 = A0_2.hero
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.pet_skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_skills
  L1_2(L2_2)
  L1_2 = A0_2.pet_skill_panel
  L2_2 = L1_2
  L1_2 = L1_2.update_layouts
  L1_2(L2_2)
end

L29_1.update_skill_panel = L36_1

function L36_1(A0_2)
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
  L5_2 = L13_1.pet_stars_count_in_level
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

L29_1.setup_stars = L36_1

function L36_1(A0_2, A1_2)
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
    L4_2 = L13_1.rank_to_color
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

L29_1.fill_paragon_info = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = require
    L1_3 = "window.paragon.pet_update_wnd"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L2_3 = A0_2.hero_def
    L2_3 = L2_3.id
    L1_3 = L1_3(L2_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = A0_2.pet_info_panel
    L3_3 = L2_3
    L2_3 = L2_3.fill_paragon_info
    L2_3(L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L29_1.open_paragon_wnd = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.open_paragon_wnd
  L2_2(L3_2)
end

L29_1.on_do_paragon_MouseButtonClick = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.hero_def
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

L29_1.set_hero_bg = L36_1
return L29_1
