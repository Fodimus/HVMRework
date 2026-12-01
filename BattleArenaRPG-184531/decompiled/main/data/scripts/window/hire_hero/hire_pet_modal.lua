local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.pet"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.pet"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.pets.pet_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.pets.pet_info_panel_obj"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.pets.pet_skill_class_obj"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.actions.hero_skill_list_class"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.pet_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.tab_bar"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "utils.animation"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.notification_popup"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L8_1
L16_1 = L16_1(L17_1)
L17_1 = L7_1.create_skill_stat
L16_1.create_skill_stat = L17_1
L17_1 = L7_1.show_skill_popup
L16_1.show_skill_popup = L17_1
L17_1 = L7_1.skill_list_update_widget
L16_1.skill_list_update_widget = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.hero_data = A1_2
  L2_2 = L4_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.pet = L2_2
end

L16_1.set_hero_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.window
  L2_2 = {}
  L1_2.skill_list = L2_2
  L1_2 = L1_1.skill_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.groups
  L2_2 = ipairs
  L3_2 = L1_2.by_skill_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.hero_data
    L7_2 = L7_2.skills
    L7_2 = L7_2[L5_2]
    if not L7_2 then
      L7_2 = 0
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.window
    L9_2 = L9_2.skill_list
    L10_2 = {}
    L11_2 = L6_2.skill_id
    L10_2.id = L11_2
    L10_2.group_def = L6_2
    L11_2 = L1_1.skills
    L11_2 = L11_2.by_id
    L12_2 = L6_2.skill_id
    L11_2 = L11_2[L12_2]
    L10_2.def = L11_2
    L11_2 = L6_2.icon
    L10_2.icon = L11_2
    L10_2.level = L7_2
    L11_2 = 0 < L7_2
    L10_2.unlocked = L11_2
    L11_2 = L6_2.skill_id
    L12_2 = A0_2.hero_def
    L12_2 = L12_2.basic_skill
    L12_2 = L12_2.id
    L11_2 = L11_2 == L12_2
    L10_2.basic_skill = L11_2
    L8_2(L9_2, L10_2)
  end
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skill_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.updateData
  L2_2(L3_2)
end

L16_1.fill_skills = L17_1
L17_1 = L0_1.class
L18_1 = L2_1
L17_1 = L17_1(L18_1)
L17_1.name = "hire_pet_modal"
L18_1 = L5_1.set_hero_bg
L17_1.set_hero_bg = L18_1
L18_1 = L5_1.fill_stars
L17_1.fill_stars = L18_1
L18_1 = L5_1.setup_stars
L17_1.setup_stars = L18_1
L18_1 = L5_1.get_hero_model
L17_1.get_hero_model = L18_1
L18_1 = L5_1.on_hero_scene_click_MouseButtonClick
L17_1.on_hero_scene_click_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L17_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/mercenary/pet_window.layout"
  L4_2 = {}
  L5_2 = {}
  L5_2.container = "_Main"
  L5_2.layout = "ui/pets/common_window.layout"
  L6_2 = {}
  L6_2.container = "hero_place"
  L6_2.layout = "ui/hero_info/common_opend_hero.layout"
  L7_2 = {}
  L7_2.container = "panel_info"
  L7_2.layout = "ui/pets/open_panel_info.layout"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  A0_2.layout_subitems = L4_2
  A0_2.pets = A1_2
  A0_2.owner = A3_2
  L5_2 = A0_2
  L4_2 = A0_2.select_pet
  L6_2 = assert
  L7_2 = L0_1.ifind
  L8_2 = A1_2
  
  function L9_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.id
    L2_3 = A2_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2, L9_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L17_1._init = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.pet_index = A1_2
  L2_2 = assert
  L3_2 = A0_2.pets
  L3_2 = L3_2[A1_2]
  L2_2 = L2_2(L3_2)
  L3_2 = assert
  L4_2 = L1_1.units
  L4_2 = L4_2.by_id
  L5_2 = L2_2.id
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2(L4_2)
  A0_2.hero_def = L3_2
  L3_2 = {}
  L4_2 = L2_2.id
  L3_2.id = L4_2
  L4_2 = L2_2.level
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.level = L4_2
  L4_2 = L2_2.exp
  if not L4_2 then
    L4_2 = 0
  end
  L3_2.exp = L4_2
  L4_2 = L2_2.rank
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.rank = L4_2
  L4_2 = L2_2.stars
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.stars = L4_2
  L4_2 = L2_2.skills
  if not L4_2 then
    L4_2 = L3_1.normalize_skill_levels
    L5_2 = L2_2.id
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  L3_2.skills = L4_2
  L4_2 = L2_2.equip
  if not L4_2 then
    L4_2 = L3_1.normalize_equip
    L5_2 = L2_2.id
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  L3_2.equip = L4_2
  L4_2 = L2_2.paragon
  if not L4_2 then
    L4_2 = 0
  end
  L3_2.paragon = L4_2
  A0_2.hero_data = L3_2
  L3_2 = L4_1
  L4_2 = A0_2.hero_data
  L3_2 = L3_2(L4_2)
  A0_2.hero = L3_2
end

L17_1.select_pet = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L15_1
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
  L1_2 = L6_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "panel_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.pet_info_panel = L1_2
  L1_2 = L16_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "panel_skills"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.pet_skill_list = L1_2
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.create_skill_list
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = {}
  L4_2 = "skills"
  L5_2 = "info"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.hide_popups
      L0_3(L1_3)
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "panel_skills"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L6_2
      L1_3 = L1_3 == "skills"
      L0_3.visible = L1_3
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "panel_info"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L6_2
      L1_3 = L1_3 == "info"
      L0_3.visible = L1_3
    end
    
    L7_2.on_show = L8_2
    L1_2[L6_2] = L7_2
  end
  L2_2 = L13_1
  L3_2 = A0_2
  L4_2 = "tabs_panel"
  L5_2 = L1_2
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
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L17_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L1_2 = A0_2.hide_popups
  L1_2(L2_2)
  L1_2 = A0_2.hero_data
  L2_2 = A0_2.pets
  L3_2 = A0_2.pet_index
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.owner
  if not L3_2 then
    L3_2 = type
    L4_2 = L2_2.owner
    L3_2 = L3_2(L4_2)
    L3_2 = L3_2 == "table" and L3_2
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "pet_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L10_1.get_pet_name
  L6_2 = L1_2.id
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_owner"
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 then
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["hero_info.mercenary_owner_format"]
    L8_2 = L3_2.name
    L6_2.owner = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_44
    end
  end
  L5_2 = ""
  ::lbl_44::
  L4_2.caption = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.set_hero_bg
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_stars
  L4_2(L5_2)
  L4_2 = L11_1.setup_tags_panel
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.tags
  L6_2 = nil
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L10_1.rank_to_color
  L5_2 = L1_2.rank
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "upgrade_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findSkinWidget
  L8_2 = "upgrade_frame"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.colour = L4_2
  L7_2 = L10_1.rank_to_frame
  L8_2 = L1_2.rank
  L7_2 = L7_2(L8_2)
  L6_2.multistate = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.findSkinWidget
  L9_2 = "upgrade_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2
  L9_2 = L10_1.rank_to_name
  L10_2 = L1_2.rank
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "level"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = tostring
  L9_2 = L1_2.level
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L7_2 = L1_1.pets_levels
  L7_2 = L7_2.by_level
  L8_2 = L1_2.level
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.exp
  L8_2 = L3_2 or L8_2
  if L3_2 then
    L8_2 = L3_2.level
    if not L8_2 then
      L8_2 = L3_2.team_level
    end
  end
  L9_2 = L8_2 or L9_2
  if L8_2 then
    L9_2 = L1_1.team_levels
    L9_2 = L9_2.by_level
    L9_2 = L9_2[L8_2]
  end
  if L9_2 then
    L10_2 = L9_2.max_pet_level
    if L10_2 then
      goto lbl_109
    end
  end
  L10_2 = 100
  ::lbl_109::
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "exp_progress"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.progressRange = L7_2
  L12_2 = L1_2.exp
  L11_2.progressPosition = L12_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "exp_progress_label"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L1_2.level
  if L10_2 <= L13_2 then
    L13_2 = L1_2.exp
    if L7_2 <= L13_2 then
      L13_2 = TRSTR
      L13_2 = L13_2["inventory.MAXIMUM"]
      if L13_2 then
        goto lbl_138
      end
    end
  end
  L13_2 = L12_1.int_to_string
  L14_2 = L1_2.exp
  L13_2 = L13_2(L14_2)
  L14_2 = "/"
  L15_2 = L12_1.int_to_string
  L16_2 = L7_2
  L15_2 = L15_2(L16_2)
  L13_2 = L13_2 .. L14_2 .. L15_2
  ::lbl_138::
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "power"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_1.int_to_string
  L14_2 = math
  L14_2 = L14_2.floor
  L15_2 = A0_2.hero
  L15_2 = L15_2.gs
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L12_2.caption = L13_2
  L12_2 = L2_2.max_gs
  if not L12_2 and L9_2 then
    L13_2 = L4_1
    L14_2 = L3_1.get_ideal
    L15_2 = L1_2.id
    L16_2 = L8_2
    L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L12_2 = L13_2.gs
  end
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "power_percent"
  L13_2 = L13_2(L14_2, L15_2)
  if L12_2 then
    L14_2 = L11_1.get_power_percent_label
    L15_2 = {}
    L16_2 = A0_2.hero
    L16_2 = L16_2.gs
    L15_2.gs = L16_2
    L15_2.max_gs = L12_2
    L14_2 = L14_2(L15_2)
    if L14_2 then
      goto lbl_179
    end
  end
  L14_2 = ""
  ::lbl_179::
  L13_2.caption = L14_2
  L14_2 = A0_2
  L13_2 = A0_2.fill_equipment
  L13_2(L14_2)
  L13_2 = A0_2.pet_info_panel
  L14_2 = L13_2
  L13_2 = L13_2.set_pet_def
  L15_2 = A0_2.hero_def
  L13_2(L14_2, L15_2)
  L13_2 = A0_2.pet_info_panel
  L14_2 = L13_2
  L13_2 = L13_2.set_pet_data
  L15_2 = L1_2
  L13_2(L14_2, L15_2)
  L13_2 = A0_2.pet_info_panel
  L14_2 = L13_2
  L13_2 = L13_2.fill_stats
  L13_2(L14_2)
  L13_2 = A0_2.pet_skill_list
  L14_2 = L13_2
  L13_2 = L13_2.set_hero_def
  L15_2 = A0_2.hero_def
  L13_2(L14_2, L15_2)
  L13_2 = A0_2.pet_skill_list
  L14_2 = L13_2
  L13_2 = L13_2.set_hero_data
  L15_2 = L1_2
  L13_2(L14_2, L15_2)
  L13_2 = A0_2.pet_skill_list
  L14_2 = L13_2
  L13_2 = L13_2.fill_skills
  L13_2(L14_2)
  L14_2 = A0_2
  L13_2 = A0_2.load_pet_scene
  L13_2(L14_2)
end

L17_1.fill_data = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L1_1.pet_equipment_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.ranks
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.rank
  L1_2 = L1_2[L2_2]
  L2_2 = 1
  L3_2 = 6
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "equip_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.hero_data
    L7_2 = L7_2.equip
    L7_2 = L7_2[L5_2]
    if not L7_2 then
      L7_2 = {}
    end
    L8_2 = L7_2.id
    if not L8_2 or L8_2 == 0 then
      L9_2 = "equip"
      L10_2 = L5_2
      L11_2 = "_id"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L8_2 = L1_2[L9_2]
    end
    L9_2 = L9_1.fill_pet_slot
    L10_2 = L6_2
    L11_2 = {}
    L11_2.id = L8_2
    L12_2 = L7_2.level
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.level = L12_2
    L9_2(L10_2, L11_2)
    L10_2 = L6_2
    L9_2 = L6_2.setProperty
    L11_2 = "PressedScale"
    L12_2 = "-1"
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = L6_2
    L9_2 = L6_2.eventMouseButtonClick
    
    function L11_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.skill_popup
      L2_3 = L1_3
      L1_3 = L1_3.hide
      L1_3(L2_3)
      L1_3 = A0_2.pet_info_panel
      L2_3 = L1_3
      L1_3 = L1_3.show_hero_equip_popup
      L3_3 = A0_3
      L4_3 = L8_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L9_2(L10_2, L11_2)
  end
end

L17_1.fill_equipment = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.skeleton
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2.skeleton
    L3_2 = L3_2.controller
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.position
  L3_2 = L3_2.left
  L4_2 = -60
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = L11_1.create_delayed_container
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = -50
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = L1_2.width
  L5_2 = L5_2 * 0.5
  L6_2 = L1_2.height
  L6_2 = L6_2 * 0.85
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Translate = L4_2
  L3_2 = L14_1.load_skeleton_animation
  L4_2 = {}
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.skelet
  L4_2.skelet = L5_2
  L4_2.shared = true
  L5_2 = A0_2.hero
  L6_2 = L5_2
  L5_2 = L5_2.get_skelet_scale
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.hero
  L7_2 = L6_2
  L6_2 = L6_2.get_unit_scale
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 * L6_2
  L5_2 = L5_2 * 0.8
  L4_2.scale = L5_2
  L3_2 = L3_2(L4_2)
  A0_2.skeleton = L3_2
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2.skeleton
  L5_2 = L5_2.controller
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = "Idle"
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = L2_2
  L3_2 = L2_2.AddObject
  L5_2 = A0_2.skeleton
  L5_2 = L5_2.container
  L3_2(L4_2, L5_2)
  L1_2.object = L2_2
end

L17_1.load_pet_scene = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.fill_paragon_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "do_paragon"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
end

L17_1.fill_paragon_info = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = "ui/mercenary/skill_item.layout"
  return L1_2
end

L17_1.get_item_layout = L18_1

function L18_1(A0_2, A1_2)
end

L17_1.skill_list_create_widget = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.pet_skill_list
  L5_2 = L4_2
  L4_2 = L4_2.skill_list_update_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findSkinWidget
  L6_2 = "frame"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L10_1.rank_to_color
  L6_2 = A2_2.group_def
  L6_2 = L6_2.unlock
  L5_2 = L5_2(L6_2)
  L4_2.colour = L5_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "lock"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.unlocked
  L5_2 = not L5_2
  L4_2.visible = L5_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "item_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.unlocked
  if L5_2 then
    L5_2 = "#ffffff"
    if L5_2 then
      goto lbl_31
    end
  end
  L5_2 = "#b0aeae"
  ::lbl_31::
  L4_2.colour = L5_2
end

L17_1.skill_list_update_widget = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.equip_popup
  L4_2 = L3_2
  L3_2 = L3_2.hide
  L3_2(L4_2)
  L3_2 = A0_2.pet_skill_list
  L4_2 = L3_2
  L3_2 = L3_2.show_skill_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.show_skill_popup = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.skill_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.equip_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.tags_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L17_1.hide_popups = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L17_1.on_window_close_pressed = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.pet_skill_list
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.pet_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = A0_2.equip_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.tags_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L17_1.on_close = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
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
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_stars"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.hero_data
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.create_stars = L18_1
return L17_1
