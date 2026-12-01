local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.tab_bar"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.hero"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.hero_info.hero_info_atribs"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.actions.hero_info_panel_class"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.hero_skill_list_class"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "utils.unit_utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.actions.hero_skin_list_class"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.hero_info.hero_rune_list_class"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "client.config"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.pet_cell"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "ui.titan_cell"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "model.constants"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "model.commands"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "model.attribs"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "model.hero"
L23_1 = L23_1(L24_1)
L24_1 = L0_1.class
L24_1 = L24_1()

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 == "table"
  return L1_2
end

function L26_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L24_1._init = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "skills"
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_current_state
  L1_2(L2_2)
end

L24_1.on_show = L26_1

function L26_1(A0_2)
  local L1_2
end

L24_1.on_hide = L26_1
L26_1 = L0_1.class
L26_1 = L26_1()

function L27_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L26_1._init = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2.state = "info"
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
  L1_2.state = "skins"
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
  L1_2.state = "rune"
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
L30_1 = L1_1
L29_1 = L29_1(L30_1)
L29_1.name = "hero_base_modal"
L30_1 = L0_1.class
L31_1 = L12_1
L30_1 = L30_1(L31_1)
L29_1.hero_info_panel_class = L30_1
L31_1 = L0_1.class
L32_1 = L13_1
L31_1 = L31_1(L32_1)
L29_1.hero_skill_list_class = L31_1
L32_1 = L0_1.class
L33_1 = L15_1
L32_1 = L32_1(L33_1)
L29_1.hero_skin_list_class = L32_1
L33_1 = L0_1.class
L34_1 = L16_1
L33_1 = L33_1(L34_1)
L29_1.hero_rune_list_class = L33_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L29_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.skin_list = L1_2
  L1_2 = {}
  A0_2.skill_list = L1_2
  L1_2 = {}
  L2_2 = {}
  L2_2.container = "_Main"
  L2_2.layout = "ui/hero_info/common_window.layout"
  L3_2 = {}
  L3_2.container = "hero_place"
  L3_2.layout = "ui/hero_info/common_hero.layout"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.layout_subitems = L1_2
  A0_2.state = "skills"
  L1_2 = {}
  L2_2 = L24_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L1_2.skills = L2_2
  L2_2 = L26_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L1_2.info = L2_2
  L2_2 = L27_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L1_2.skins = L2_2
  L2_2 = L28_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L1_2.rune = L2_2
  A0_2.tabs = L1_2
end

L29_1._init = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L29_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.tags_popup
  if not L1_2 then
    L1_2 = L5_1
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
  end
  L1_2 = L7_1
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
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_team_level
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.skins_unlocked
  L3_2 = L3_2 == 1
  L4_2 = L17_1.gui_mechanics_lv_show
  L4_2 = L4_2.view_skins_tab
  if L1_2 >= L4_2 or L3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "goto_skins"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
    L5_2 = A0_2
    L4_2 = A0_2.set_tab_position
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "goto_info"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = 75
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = A0_2
    L4_2 = A0_2.set_tab_position
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "goto_rune"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = 113
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "goto_skins"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L5_2 = A0_2
    L4_2 = A0_2.set_tab_position
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "goto_info"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = 37
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = A0_2
    L4_2 = A0_2.set_tab_position
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "goto_rune"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = 75
    L4_2(L5_2, L6_2, L7_2)
  end
end

L29_1.on_show = L34_1

function L34_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A1_2.position
  L3_2.left = A2_2
  A1_2.position = L3_2
end

L29_1.set_tab_position = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tags_popup
  if L1_2 then
    L1_2 = A0_2.tags_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.hero_info_panel
  if L1_2 then
    L1_2 = A0_2.hero_info_panel
    L2_2 = L1_2
    L1_2 = L1_2.on_window_close
    L1_2(L2_2)
  end
  L1_2 = A0_2.hero_skill_list
  if L1_2 then
    L1_2 = A0_2.hero_skill_list
    L2_2 = L1_2
    L1_2 = L1_2.on_window_close
    L1_2(L2_2)
  end
  L1_2 = A0_2.hero_skin_list
  if L1_2 then
    L1_2 = A0_2.hero_skin_list
    L2_2 = L1_2
    L1_2 = L1_2.on_window_close
    L1_2(L2_2)
  end
  L1_2 = A0_2.hero_runes_list
  if L1_2 then
    L1_2 = A0_2.hero_runes_list
    L2_2 = L1_2
    L1_2 = L1_2.on_window_close
    L1_2(L2_2)
  end
  L1_2 = L29_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L29_1.on_close = L34_1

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
  L3_2 = "panel_runes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.state
  L2_2 = L2_2 == "rune"
  L1_2.visible = L2_2
end

L29_1.show_current_state = L34_1

function L34_1(A0_2)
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

L29_1.hero_check_all_tags = L34_1

function L34_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2
  L4_2 = assert
  L5_2 = A1_2
  L4_2(L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.dump
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L4_2.selected_at = L5_2
  A0_2.hero_data = L4_2
  L5_2 = L9_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  A0_2.hero = L5_2
  L6_2 = L0_1.copy
  L7_2 = A0_2.hero_data
  L6_2 = L6_2(L7_2)
  A0_2.info_hero_data = L6_2
  L6_2 = A0_2.info_hero_data
  L7_2 = {}
  L6_2.equip = L7_2
  L6_2 = L9_1
  L7_2 = A0_2.info_hero_data
  L6_2 = L6_2(L7_2)
  A0_2.info_hero = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_name"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L10_1.get_hero_name
    L8_2 = A0_2.hero_def
    L8_2 = L8_2.id
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
  else
    L7_2 = A0_2.root
    L8_2 = L10_1.get_hero_name
    L9_2 = A0_2.hero_def
    L9_2 = L9_2.id
    L8_2 = L8_2(L9_2)
    L7_2.caption = L8_2
  end
  L7_2 = L10_1.rank_to_color
  L8_2 = L4_2.rank
  L7_2 = L7_2(L8_2)
  A0_2.color = L7_2
  L7_2 = L10_1.rank_to_frame
  L8_2 = L4_2.rank
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "upgrade_frame"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.color
  L8_2.colour = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "upgrade_frame"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.multistate = L7_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "upgrade_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.color
  L10_2 = L10_1.rank_to_name
  L11_2 = L4_2.rank
  L10_2 = L10_2(L11_2)
  L9_2 = L9_2 .. L10_2
  L8_2.caption = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "level"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = tostring
  L10_2 = L4_2.level
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L9_2 = A0_2
  L8_2 = A0_2.hero_check_all_tags
  L8_2 = L8_2(L9_2)
  L9_2 = L8_1.setup_tags_panel
  L10_2 = L8_2
  L9_2(L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.is_max_exp
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "getexp"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "exp_progress"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.progressRange = L11_2
  L13_2.progressPosition = L10_2
  if not L9_2 then
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "exp_progress_label"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L6_1.int_to_string
    L16_2 = L10_2
    L15_2 = L15_2(L16_2)
    L16_2 = "/"
    L17_2 = L6_1.int_to_string
    L18_2 = L11_2
    L17_2 = L17_2(L18_2)
    L15_2 = L15_2 .. L16_2 .. L17_2
    L14_2.caption = L15_2
    if L12_2 then
      L15_2 = L12_2
      L14_2 = L12_2.changeWidgetSkin
      L16_2 = "nx_common_green_button_add"
      L14_2(L15_2, L16_2)
    end
  else
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "exp_progress_label"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = TRSTR
    L15_2 = L15_2["inventory.MAXIMUM"]
    L14_2.caption = L15_2
    if L12_2 then
      L15_2 = L12_2
      L14_2 = L12_2.changeWidgetSkin
      L16_2 = "nx_common_gray_button_add"
      L14_2(L15_2, L16_2)
    end
  end
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "power"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L6_1.int_to_string
  L16_2 = math
  L16_2 = L16_2.floor
  L17_2 = L5_2.gs
  L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2 = L16_2(L17_2)
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2)
  L14_2.caption = L15_2
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "power_percent"
  L14_2 = L14_2(L15_2, L16_2)
  if L14_2 then
    L15_2 = A0_2.root
    L16_2 = L15_2
    L15_2 = L15_2.findWidget
    L17_2 = "power_progress"
    L15_2 = L15_2(L16_2, L17_2)
    if L15_2 then
      L16_2 = L8_1.setup_power_percent
      L17_2 = {}
      L18_2 = L5_2.gs
      L17_2.gs = L18_2
      L17_2.max_gs = A2_2
      L17_2.label = L14_2
      L17_2.progress_w = L15_2
      L16_2(L17_2)
    else
      L16_2 = L8_1.get_power_percent_label
      L17_2 = {}
      L18_2 = L5_2.gs
      L17_2.gs = L18_2
      L17_2.max_gs = A2_2
      L16_2 = L16_2(L17_2)
      L14_2.caption = L16_2
    end
  end
  L15_2 = 1
  L16_2 = L10_1.hero_stars_count_in_level
  L17_2 = L4_2.stars
  L16_2 = L16_2(L17_2)
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L19_2 = A0_2.root
    L20_2 = L19_2
    L19_2 = L19_2.findWidget
    L21_2 = "star_"
    L22_2 = tostring
    L23_2 = L18_2
    L22_2 = L22_2(L23_2)
    L21_2 = L21_2 .. L22_2
    L19_2 = L19_2(L20_2, L21_2)
    if L19_2 then
      L19_2 = A0_2.root
      L20_2 = L19_2
      L19_2 = L19_2.findWidget
      L21_2 = "star_"
      L22_2 = tostring
      L23_2 = L18_2
      L22_2 = L22_2(L23_2)
      L21_2 = L21_2 .. L22_2
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = L10_1.hero_stars_in_level
      L21_2 = L4_2.stars
      L20_2 = L20_2(L21_2)
      if not L20_2 then
        L20_2 = 1
      end
      L20_2 = L18_2 <= L20_2
      L19_2.enabled = L20_2
    end
  end
  L15_2 = L4_2.rank
  if not L15_2 then
    L15_2 = 1
  end
  L16_2 = L2_1.hero_equipment_slots
  L16_2 = L16_2.by_id
  L17_2 = A0_2.hero_def
  L17_2 = L17_2.id
  L16_2 = L16_2[L17_2]
  L16_2 = L16_2.ranks
  L16_2 = L16_2[L15_2]
  if L16_2 then
    L17_2 = 1
    L18_2 = 6
    L19_2 = 1
    for L20_2 = L17_2, L18_2, L19_2 do
      L22_2 = A0_2
      L21_2 = A0_2.fill_equip_slot
      L23_2 = L20_2
      L24_2 = L16_2
      L21_2(L22_2, L23_2, L24_2)
    end
  else
    L17_2 = log
    L17_2 = L17_2.error
    L18_2 = "not found quip slots for"
    L19_2 = A0_2.hero_def
    L19_2 = L19_2.id
    L20_2 = L15_2
    L17_2(L18_2, L19_2, L20_2)
  end
  L18_2 = A0_2
  L17_2 = A0_2.load_hero_info_panel
  L17_2(L18_2)
  L18_2 = A0_2
  L17_2 = A0_2.load_hero_skill_list
  L17_2(L18_2)
  L18_2 = A0_2
  L17_2 = A0_2.load_hero_skin_list
  L17_2(L18_2)
  L18_2 = A0_2
  L17_2 = A0_2.load_hero_runes_list
  L17_2(L18_2)
  L18_2 = A0_2
  L17_2 = A0_2.fill_unique_equipment
  L17_2(L18_2)
  L17_2 = nil
  L19_2 = A0_2
  L18_2 = A0_2.get_active_skin
  L18_2 = L18_2(L19_2)
  if L18_2 ~= 0 then
    L20_2 = A1_2
    L19_2 = A1_2.get_skin_skelet
    L21_2 = L18_2
    L19_2 = L19_2(L20_2, L21_2)
    L17_2 = L19_2
  end
  L19_2 = L2_1
  L20_2 = L19_2
  L19_2 = L19_2.find_default_skin
  L21_2 = A0_2.hero_def
  L21_2 = L21_2.id
  L19_2 = L19_2(L20_2, L21_2)
  if not L17_2 then
    L20_2 = L2_1
    L21_2 = L20_2
    L20_2 = L20_2.get_unit_skelet
    L22_2 = A0_2.hero_def
    L22_2 = L22_2.id
    L23_2 = L3_1.instance
    L24_2 = L23_2
    L23_2 = L23_2.server_time
    L23_2 = L23_2(L24_2)
    L24_2 = L19_2.id
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L17_2 = L20_2
  end
  L20_2 = A0_2._hero_skelet
  if L20_2 ~= L17_2 then
    L20_2 = A0_2.skeleton
    if L20_2 then
      L20_2 = A0_2.thread
      L21_2 = L20_2
      L20_2 = L20_2.RemoveThread
      L22_2 = A0_2.skeleton
      L22_2 = L22_2.controller
      L20_2(L21_2, L22_2)
    end
    L20_2 = L8_1.create_delayed_container
    L21_2 = {}
    L22_2 = {}
    L23_2 = 0
    L24_2 = -50
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L21_2.pos = L22_2
    L20_2 = L20_2(L21_2)
    L22_2 = L20_2
    L21_2 = L20_2.GetTransformModificator
    L21_2 = L21_2(L22_2)
    L22_2 = A0_2.root
    L23_2 = L22_2
    L22_2 = L22_2.findWidget
    L24_2 = "hero_scene"
    L22_2 = L22_2(L23_2, L24_2)
    L23_2 = L22_2.width
    L24_2 = L22_2.height
    L25_2 = Sandbox
    L25_2 = L25_2.Vector2f
    L26_2 = L23_2 * 0.5
    L27_2 = L24_2 * 0.85
    L25_2 = L25_2(L26_2, L27_2)
    L21_2.Translate = L25_2
    A0_2._hero_skelet = L17_2
    L25_2 = L4_1.load_skeleton_animation
    L26_2 = {}
    L26_2.shared = true
    L27_2 = A0_2._hero_skelet
    L26_2.skelet = L27_2
    L28_2 = L5_2
    L27_2 = L5_2.get_skelet_scale
    L27_2 = L27_2(L28_2)
    L29_2 = L5_2
    L28_2 = L5_2.get_unit_scale
    L28_2 = L28_2(L29_2)
    L27_2 = L27_2 * L28_2
    L27_2 = L27_2 * 0.9
    L26_2.scale = L27_2
    L25_2 = L25_2(L26_2)
    L26_2 = A0_2.thread
    L27_2 = L26_2
    L26_2 = L26_2.AddThread
    L28_2 = L25_2.controller
    L26_2(L27_2, L28_2)
    A0_2.skeleton = L25_2
    L26_2 = A0_2.skeleton
    L26_2 = L26_2.controller
    L27_2 = L26_2
    L26_2 = L26_2.StartAnimation
    L28_2 = "Idle"
    L29_2 = true
    L26_2(L27_2, L28_2, L29_2)
    L26_2 = L14_1.is_premium
    L27_2 = A0_2.hero_def
    L27_2 = L27_2.id
    L26_2 = L26_2(L27_2)
    if not A3_2 then
      if L26_2 then
        L27_2 = images
        L27_2 = L27_2.scenes
        L27_2 = L27_2.hero_info
        L27_2 = L27_2.stand_gold
        if L27_2 then
          goto lbl_347
        end
      end
      L27_2 = images
      L27_2 = L27_2.scenes
      L27_2 = L27_2.hero_info
      L27_2 = L27_2.stand
      ::lbl_347::
      L29_2 = L20_2
      L28_2 = L20_2.AddObject
      L30_2 = L0_1.new
      L31_2 = {}
      L32_2 = Sandbox
      L32_2 = L32_2.Sprite
      L32_2 = L32_2()
      L31_2.Image = L27_2
      L33_2 = {}
      L34_2 = 0
      L35_2 = 0
      L33_2[1] = L34_2
      L33_2[2] = L35_2
      L31_2.Pos = L33_2
      L31_2[1] = L32_2
      L30_2, L31_2, L32_2, L33_2, L34_2, L35_2 = L30_2(L31_2)
      L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2)
    end
    L22_2.object = L20_2
    L28_2 = L20_2
    L27_2 = L20_2.AddObject
    L29_2 = L25_2.container
    L27_2(L28_2, L29_2)
  end
end

L29_1._fill_data = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = A0_2.selected_skin
  if not L1_2 then
    L1_2 = 0
  end
  return L1_2
end

L29_1.get_active_skin = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.hero_info_panel
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "panel_info"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.hero_info_panel_class
    L3_2 = L1_2
    L4_2 = A0_2
    L5_2 = true
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    A0_2.hero_info_panel = L2_2
  end
  L1_2 = A0_2.hero_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_hero_def
  L3_2 = A0_2.hero_def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.hero_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.set_hero_data
  L3_2 = A0_2.hero_data
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.hero_info_panel
  L2_2 = L1_2
  L1_2 = L1_2.fill_stats
  L1_2(L2_2)
end

L29_1.load_hero_info_panel = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.hero_skill_list
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "panel_info"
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

L29_1.load_hero_skill_list = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L29_1.can_edit_resonance = L34_1

function L34_1(A0_2)
  local L1_2
end

L29_1.on_resonance_upgrade_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.resonance_level
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = L2_1.resonance_levels
  L3_2 = L3_2.by_level
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  L4_2 = 0 < L2_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "icon"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "cost"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "add"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L10_1.get_skill_icon
  L9_2 = "resonance_"
  L10_2 = A0_2.hero_def
  L10_2 = L10_2.id
  L11_2 = "_icon"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2(L9_2)
  L5_2.image = L8_2
  L5_2.shader = nil
  if L4_2 then
    L8_2 = "#ffffff"
    if L8_2 then
      goto lbl_38
    end
  end
  L8_2 = "#777777"
  ::lbl_38::
  L5_2.colour = L8_2
  L9_2 = L5_2
  L8_2 = L5_2.findSkinWidget
  L10_2 = "frame"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_2
  L8_2 = L8_2.changeWidgetSkin
  L10_2 = "ng_hero_info_resonance_frame"
  L8_2(L9_2, L10_2)
  L9_2 = L5_2
  L8_2 = L5_2.findSkinWidget
  L10_2 = "frame"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.colour = "#ffffff"
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "legend_frame"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = false
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "resonance_stars"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = L4_2
  L9_2 = L10_1.get_stars_level
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = L2_2
  L12_2 = 1
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2, L12_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  if L9_2 == 3 then
    L10_2 = "nx_common_up_gold_star"
    if L10_2 then
      goto lbl_75
    end
  end
  if L9_2 == 2 then
    L10_2 = "nx_common_upgrade_star"
    if L10_2 then
      goto lbl_75
    end
  end
  L10_2 = "nx_common_item_star"
  ::lbl_75::
  if L4_2 then
    L11_2 = L10_1.hero_stars_in_level
    L12_2 = L2_2
    L11_2 = L11_2(L12_2)
    if L11_2 then
      goto lbl_83
    end
  end
  L11_2 = 0
  ::lbl_83::
  L12_2 = 1
  L13_2 = 5
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = L8_2
    L16_2 = L8_2.findWidget
    L18_2 = "resonance_star_"
    L19_2 = L15_2
    L18_2 = L18_2 .. L19_2
    L16_2 = L16_2(L17_2, L18_2)
    L18_2 = L16_2
    L17_2 = L16_2.changeWidgetSkin
    L19_2 = L10_2
    L17_2(L18_2, L19_2)
    L17_2 = L15_2 <= L11_2
    L16_2.enabled = L17_2
  end
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "lock"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = not L4_2
  L12_2.visible = L13_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "item_bg"
  L12_2 = L12_2(L13_2, L14_2)
  if L4_2 then
    L13_2 = "#ffffff"
    if L13_2 then
      goto lbl_115
    end
  end
  L13_2 = "#b0aeae"
  ::lbl_115::
  L12_2.colour = L13_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "name"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L10_1.get_resonance_name
  L14_2 = A0_2.hero_def
  L14_2 = L14_2.id
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "level"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.visible = L4_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "level"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = TRSTR
  L13_2 = L13_2.LEVEL
  L14_2 = " "
  L15_2 = L2_2
  L13_2 = L13_2 .. L14_2 .. L15_2
  L12_2.caption = L13_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "requirement"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.visible = false
  if L6_2 then
    L6_2.visible = false
  end
  if L7_2 then
    L7_2.visible = false
  end
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "resonance_upgrade"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = A0_2
  L13_2 = A0_2.can_edit_resonance
  L13_2 = L13_2(L14_2)
  if L13_2 then
    L13_2 = not L3_2
    L13_2 = not L13_2
  end
  L12_2.visible = L13_2
  if not L3_2 then
    L12_2.enabled = false
    L14_2 = L12_2
    L13_2 = L12_2.changeWidgetSkin
    L15_2 = "nx_common_gold_button"
    L13_2(L14_2, L15_2)
  else
    L13_2 = A0_2.hero_data
    L13_2 = L13_2.stars
    L14_2 = L3_2.level
    if L13_2 < L14_2 then
      L12_2.enabled = true
      L14_2 = L12_2
      L13_2 = L12_2.changeWidgetSkin
      L15_2 = "nx_common_gray_button"
      L13_2(L14_2, L15_2)
    else
      L14_2 = A0_2
      L13_2 = A0_2.can_edit_resonance
      L13_2 = L13_2(L14_2)
      if L13_2 then
        L12_2.enabled = true
        L14_2 = L12_2
        L13_2 = L12_2.changeWidgetSkin
        L15_2 = "nx_common_gold_button"
        L13_2(L14_2, L15_2)
      end
    end
  end
  if L4_2 then
    L13_2 = TRSTR
    L13_2 = L13_2["resonance.upgrade"]
    if L13_2 then
      goto lbl_190
    end
  end
  L13_2 = TRSTR
  L13_2 = L13_2["resonance.unlock"]
  ::lbl_190::
  L12_2.caption = L13_2
end

L29_1.fill_resonance_skill_widget = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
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
    L2_2 = L2_2(L3_2, L4_2)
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
end

L29_1.load_hero_skin_list = L34_1

function L34_1(A0_2, A1_2, A2_2)
end

L29_1.select_skin = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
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
    L2_2 = L2_2(L3_2, L4_2)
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
end

L29_1.load_hero_runes_list = L34_1

function L34_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.is_resonance
  if L3_2 then
    L3_2 = A0_2.skill_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget_vert
    L5_2 = A1_2
    L6_2 = {}
    L7_2 = L10_1.get_resonance_name
    L8_2 = A0_2.hero_def
    L8_2 = L8_2.id
    L7_2 = L7_2(L8_2)
    L6_2.name = L7_2
    L7_2 = L10_1.get_resonance_popup_descr
    L8_2 = A0_2.hero_def
    L9_2 = A0_2.hero_data
    L9_2 = L9_2.resonance_level
    if not L9_2 then
      L9_2 = 0
    end
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.description = L7_2
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = A0_2.hero_skill_list
  L4_2 = L3_2
  L3_2 = L3_2.show_skill_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L29_1.show_skill_popup = L34_1

function L34_1(A0_2, A1_2)
end

L29_1.skill_list_create_widget = L34_1

function L34_1(A0_2, A1_2)
end

L29_1.skin_list_create_widget = L34_1

function L34_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.hero_skin_list
  L5_2 = L4_2
  L4_2 = L4_2.skin_list_update_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L29_1.skin_list_update_widget = L34_1

function L34_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A2_2.is_resonance
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_resonance_skill_widget
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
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

L29_1.skill_list_update_widget = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skill_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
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

L29_1.on_window_prev_pressed = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skill_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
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

L29_1.on_window_next_pressed = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWindowButtonWidget
  L4_2 = "prev"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWindowButtonWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = A1_2
end

L29_1.set_change_hero_enabled = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.StartAnimation
  L3_2 = "Cheer"
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.AddAnimation
  L3_2 = "Cheer"
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.AddAnimation
  L3_2 = "Cheer"
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.AddAnimation
  L3_2 = "Idle"
  L4_2 = 0
  L1_2(L2_2, L3_2, L4_2)
end

L29_1.on_hero_scene_click_MouseButtonClick = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = error
  L2_2 = "not implemented"
  L1_2(L2_2)
end

L29_1.is_max_exp = L34_1

function L34_1(A0_2)
  local L1_2
end

L29_1.fill_unique_equipment = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1
  L3_2 = {}
  L4_2 = A0_2.hero
  L3_2.hero = L4_2
  L4_2 = A0_2.hero_info_panel
  L4_2 = L4_2.attribs_info
  L3_2.attribs = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L29_1.on_hero_descr_info_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.pet_id
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "choose_pet"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "active_pet"
  L4_2 = L4_2(L5_2, L6_2)
  if L2_2 and L2_2 ~= 0 then
    L3_2.visible = false
    L4_2.visible = true
    L5_2 = L3_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.pets
    L5_2 = L5_2[L2_2]
    L6_2 = L18_1.fill_layout
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "pet_cell"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  else
    L3_2.visible = true
    L4_2.visible = false
  end
end

L29_1.fill_pet_info = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.potential
  if L2_2 then
    A1_2.visible = true
    L3_2 = A1_2
    L2_2 = A1_2.findWidget
    L4_2 = "potential_lb"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = TRSTR
    L3_2 = L3_2.LEVEL
    L4_2 = " "
    L5_2 = L6_1.int_to_string
    L6_2 = A0_2.hero_data
    L6_2 = L6_2.potential
    L5_2 = L5_2(L6_2)
    L3_2 = L3_2 .. L4_2 .. L5_2
    L2_2.caption = L3_2
    L4_2 = A1_2
    L3_2 = A1_2.findWidget
    L5_2 = "do_potential"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L5_2 = L4_2
    L4_2 = L4_2.get_team_level
    L4_2, L5_2 = L4_2(L5_2)
    L6_2 = L17_1.gui_mechanics_lv_show
    L6_2 = L6_2.potential
    L6_2 = L4_2 >= L6_2
    L3_2.stateSelected = L6_2
  else
    A1_2.visible = false
  end
end

L29_1.fill_potential_info = L34_1

function L34_1(A0_2, A1_2)
end

L29_1.open_potential_wnd = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_team_level
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L17_1.gui_mechanics_lv_show
  L4_2 = L4_2.potential
  if L2_2 < L4_2 then
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2.potential_lock_popup
    L7_2 = L17_1.gui_mechanics_lv_show
    L7_2 = L7_2.potential
    L5_2.level = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.tags_popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A1_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.open_potential_wnd
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L29_1.on_do_potential_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.paragon_def
  if L2_2 then
    A1_2.visible = true
    L2_2 = ipairs
    L3_2 = L22_1.base_attrib_names
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = A1_2
      L7_2 = A1_2.findWidget
      L9_2 = "hero_paragon_"
      L10_2 = L6_2
      L9_2 = L9_2 .. L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = A0_2.hero
      L8_2 = L8_2.paragon_attribs
      L8_2 = L8_2[L6_2]
      if not L8_2 then
        L8_2 = 0
      end
      if 0 < L8_2 then
        L9_2 = "#29FF4D+"
        if L9_2 then
          goto lbl_27
        end
      end
      L9_2 = ""
      ::lbl_27::
      L10_2 = TRSTR
      L11_2 = "ATTR_"
      L12_2 = L6_2
      L11_2 = L11_2 .. L12_2
      L10_2 = L10_2[L11_2]
      L11_2 = ": "
      L12_2 = L9_2
      L13_2 = L6_1.int_to_string
      L14_2 = L8_2
      L13_2 = L13_2(L14_2)
      L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
      L7_2.caption = L10_2
    end
  else
    A1_2.visible = false
  end
end

L29_1.fill_paragon_info = L34_1

function L34_1(A0_2)
  local L1_2
end

L29_1.open_paragon_wnd = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.open_paragon_wnd
  L2_2(L3_2)
end

L29_1.on_do_paragon_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.choose_pet_for_hero
  L2_2(L3_2)
end

L29_1.on_choose_pet_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.choose_pet_for_hero
  L2_2(L3_2)
end

L29_1.on_pet_setup_MouseButtonClick = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = require
    L1_3 = "window.pets.choose_pet_for_owner_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2.hero_data
    L1_3 = L1_3.pet_id
    L2_3 = L3_1.instance
    L2_3 = L2_3.model
    L2_3 = L2_3.heroes
    L3_3 = A0_2.hero_def
    L3_3 = L3_3.id
    L2_3 = L2_3[L3_3]
    L3_3 = L0_3
    L4_3 = L2_3
    L5_3 = L1_3
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.show
    L4_3(L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.wait_close
    L4_3(L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.get_pet
    L4_3 = L4_3(L5_3)
    if L4_3 and L4_3 ~= L1_3 or not L4_3 and L1_3 then
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.set_pet
      L7_3 = L4_3
      L5_3(L6_3, L7_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L29_1.choose_pet_for_hero = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.id
  L3_2 = A0_2.hero_data
  L3_2 = L3_2.pet_id
  if not L3_2 or L3_2 == 0 then
    L3_2 = nil
  end
  L4_2 = A1_2
  if not A1_2 or A1_2 == 0 then
    L4_2 = nil
  end
  L5_2 = {}
  if not L3_2 and L4_2 then
    L6_2 = L21_1.set_pet_owner_link
    L7_2 = {}
    L7_2.hero_id = L2_2
    L7_2.pet_id = L4_2
    L6_2 = L6_2(L7_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L5_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  elseif L3_2 and L4_2 and L3_2 ~= L4_2 then
    L6_2 = L21_1.set_pet_owner_link
    L7_2 = {}
    L7_2.hero_id = nil
    L7_2.pet_id = L3_2
    L6_2 = L6_2(L7_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L5_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = L21_1.set_pet_owner_link
    L8_2 = {}
    L8_2.hero_id = L2_2
    L8_2.pet_id = L4_2
    L7_2 = L7_2(L8_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L5_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  elseif L3_2 and not L4_2 then
    L6_2 = L21_1.set_pet_owner_link
    L7_2 = {}
    L7_2.hero_id = nil
    L7_2.pet_id = L3_2
    L6_2 = L6_2(L7_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L5_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L3_1.instance
    L12_2 = L11_2
    L11_2 = L11_2.execute
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    if not L11_2 then
      return
    end
    L11_2 = L10_2.remove_owner
    if L11_2 then
      L11_2 = application
      L11_2 = L11_2.stat
      L12_2 = L11_2
      L11_2 = L11_2.send_event
      L13_2 = "gain"
      L14_2 = {}
      L15_2 = "unequip_hero"
      L16_2 = tostring
      L17_2 = L10_2.remove_owner
      L16_2 = L16_2(L17_2)
      L14_2.k1 = L16_2
      L14_2.type = "items"
      L14_2.sub_type = "pet"
      L16_2 = L10_2.pet_owner
      L14_2.item = L16_2
      L14_2.count = 1
      L14_2[1] = L15_2
      L11_2(L12_2, L13_2, L14_2)
    end
    L11_2 = L10_2.set_owner
    if L11_2 then
      L11_2 = application
      L11_2 = L11_2.stat
      L12_2 = L11_2
      L11_2 = L11_2.send_event
      L13_2 = "spent"
      L14_2 = {}
      L15_2 = "equip_hero"
      L16_2 = tostring
      L17_2 = L10_2.set_owner
      L16_2 = L16_2(L17_2)
      L14_2.k1 = L16_2
      L14_2.type = "items"
      L14_2.sub_type = "pet"
      L16_2 = L10_2.pet_owner
      L14_2.item = L16_2
      L14_2.count = 1
      L14_2[1] = L15_2
      L11_2(L12_2, L13_2, L14_2)
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.fill_data
  L6_2(L7_2)
end

L29_1.set_pet = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.pet_id
  L3_2 = L2_1.skill_slots
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    return
  end
  L4_2 = require
  L5_2 = "window.pets.pet_skill_class_obj"
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.groups
  L6_2 = ipairs
  L7_2 = L5_2.by_skill_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.skill
    L12_2 = L11_2.active_type
    L13_2 = L20_1.skill_active_type
    L13_2 = L13_2.connection
    if L12_2 == L13_2 then
      L12_2 = A0_2.skill_popup
      if L12_2 then
        L12_2 = L3_1.instance
        L12_2 = L12_2.model
        L12_2 = L12_2.pets
        L12_2 = L12_2[L2_2]
        L13_2 = "skill"
        L14_2 = L9_2
        L15_2 = "_level"
        L13_2 = L13_2 .. L14_2 .. L15_2
        L14_2 = {}
        L14_2.def = L11_2
        L14_2.group_def = L10_2
        L15_2 = tonumber
        L16_2 = L12_2[L13_2]
        L15_2 = L15_2(L16_2)
        L14_2.level = L15_2
        L15_2 = L4_2.create_skill_stat
        L16_2 = L14_2
        L15_2 = L15_2(L16_2)
        L16_2 = TRSTR
        L17_2 = "skill."
        L18_2 = L11_2.id
        L19_2 = ".descr"
        L17_2 = L17_2 .. L18_2 .. L19_2
        L16_2 = L16_2[L17_2]
        if L15_2 ~= "" then
          L17_2 = L16_2
          L18_2 = [[


]]
          L19_2 = L15_2
          L16_2 = L17_2 .. L18_2 .. L19_2
        end
        L17_2 = A0_2.skill_popup
        L18_2 = L17_2
        L17_2 = L17_2.show_on_widget
        L20_2 = A1_2
        L19_2 = A1_2.findWidget
        L21_2 = "pet_cell"
        L19_2 = L19_2(L20_2, L21_2)
        L20_2 = {}
        L21_2 = TRSTR
        L22_2 = "skill."
        L23_2 = L11_2.id
        L24_2 = ".name"
        L22_2 = L22_2 .. L23_2 .. L24_2
        L21_2 = L21_2[L22_2]
        L20_2.name = L21_2
        L20_2.description = L16_2
        L17_2(L18_2, L19_2, L20_2)
      end
    end
  end
end

L29_1.on_active_pet_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2, A2_2)
end

L29_1.on_rune_slot_click = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L2_2 = L23_1.parse_titan_connection
  L3_2 = A0_2.hero_data
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "choose_titan"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "active_titan"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "empty_titan"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 3
  L7_2 = 51
  L8_2 = 49
  L9_2 = 0
  L10_2 = 20
  L11_2 = L2_2[1]
  if L11_2 then
    L12_2 = L4_2
    L11_2 = L4_2.destroyAllChilds
    L11_2(L12_2)
    L5_2.visible = false
    L3_2.visible = false
    L4_2.visible = true
    L11_2 = 4
    
    function L12_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = L4_2
      L1_3 = L0_3
      L0_3 = L0_3.createWidget
      L2_3 = "Widget"
      L3_3 = "PanelEmpty"
      L4_3 = MyGUI
      L4_3 = L4_3.IntCoord
      L5_3 = 0
      L6_3 = L9_2
      L7_3 = L4_2.width
      L8_3 = L8_2
      L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
      L5_3 = MyGUI
      L5_3 = L5_3.Align
      L5_3 = L5_3()
      L6_3 = ""
      L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
      L0_3.inheritsPick = true
      L1_3 = L9_2
      L2_3 = L8_2
      L1_3 = L1_3 + L2_3
      L2_3 = L11_2
      L1_3 = L1_3 + L2_3
      L9_2 = L1_3
      return L0_3
    end
    
    L13_2 = L12_2
    L13_2 = L13_2()
    L14_2 = {}
    L15_2 = ipairs
    L16_2 = L2_2
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      if L18_2 > L6_2 then
        L20_2 = L18_2 - 1
        L20_2 = L20_2 % L6_2
        if L20_2 == 0 then
          L20_2 = L8_1.center_widgets_in_container_h
          L21_2 = L13_2
          L22_2 = L14_2
          L23_2 = L11_2
          L20_2(L21_2, L22_2, L23_2)
          L20_2 = L12_2
          L20_2 = L20_2()
          L13_2 = L20_2
          L20_2 = {}
          L14_2 = L20_2
        end
      end
      L21_2 = L13_2
      L20_2 = L13_2.createWidget
      L22_2 = "Widget"
      L23_2 = "nx_titan_cell_with_level_49"
      L24_2 = MyGUI
      L24_2 = L24_2.IntCoord
      L25_2 = 0
      L26_2 = 0
      L27_2 = L7_2
      L28_2 = L8_2
      L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
      L25_2 = MyGUI
      L25_2 = L25_2.Align
      L25_2 = L25_2()
      L26_2 = ""
      L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
      L20_2.inheritsPick = false
      L22_2 = L20_2
      L21_2 = L20_2.eventMouseButtonClick
      
      function L23_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.on_active_titan_click
        L3_3 = A0_3
        L4_3 = L19_2
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L21_2(L22_2, L23_2)
      L21_2 = L3_1.instance
      L21_2 = L21_2.model
      L21_2 = L21_2.titans
      L22_2 = L19_2.titan_id
      L21_2 = L21_2[L22_2]
      L22_2 = L19_1.fill_layout
      L23_2 = L20_2
      L24_2 = L21_2
      L22_2(L23_2, L24_2)
      L22_2 = table
      L22_2 = L22_2.insert
      L23_2 = L14_2
      L24_2 = L20_2
      L22_2(L23_2, L24_2)
    end
    L15_2 = L8_1.center_widgets_in_container_h
    L16_2 = L13_2
    L17_2 = L14_2
    L18_2 = L11_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = {}
    L16_2 = A1_2.width
    L17_2 = L9_2 + L10_2
    L17_2 = L17_2 - L11_2
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    A1_2.size = L15_2
    L15_2 = {}
    L16_2 = L4_2.width
    L17_2 = L9_2 - L11_2
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L4_2.size = L15_2
  else
    L11_2 = {}
    L12_2 = A1_2.width
    L14_2 = A1_2
    L13_2 = A1_2.getUserString
    L15_2 = "OriginHeight"
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2 = L13_2(L14_2, L15_2)
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L11_2[4] = L15_2
    L11_2[5] = L16_2
    L11_2[6] = L17_2
    L11_2[7] = L18_2
    L11_2[8] = L19_2
    L11_2[9] = L20_2
    L11_2[10] = L21_2
    L11_2[11] = L22_2
    L11_2[12] = L23_2
    L11_2[13] = L24_2
    L11_2[14] = L25_2
    L11_2[15] = L26_2
    L11_2[16] = L27_2
    L11_2[17] = L28_2
    A1_2.size = L11_2
    L11_2 = {}
    L12_2 = L4_2.width
    L14_2 = L4_2
    L13_2 = L4_2.getUserString
    L15_2 = "OriginHeight"
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2 = L13_2(L14_2, L15_2)
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L11_2[4] = L15_2
    L11_2[5] = L16_2
    L11_2[6] = L17_2
    L11_2[7] = L18_2
    L11_2[8] = L19_2
    L11_2[9] = L20_2
    L11_2[10] = L21_2
    L11_2[11] = L22_2
    L11_2[12] = L23_2
    L11_2[13] = L24_2
    L11_2[14] = L25_2
    L11_2[15] = L26_2
    L11_2[16] = L27_2
    L11_2[17] = L28_2
    L4_2.size = L11_2
    L3_2.visible = false
    L4_2.visible = false
    L5_2.visible = true
  end
end

L29_1.fill_titan_info = L34_1

function L34_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = A2_2.titan_id
  L4_2 = L2_1.skill_slots
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    return
  end
  L5_2 = require
  L6_2 = "window.titans.info.skill_class_obj"
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.groups
  L7_2 = ipairs
  L8_2 = L6_2.by_skill_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.skill
    L13_2 = L12_2.active_type
    L14_2 = L20_1.skill_active_type
    L14_2 = L14_2.connection
    if L13_2 == L14_2 then
      L13_2 = A0_2.skill_popup
      if L13_2 then
        L13_2 = L3_1.instance
        L13_2 = L13_2.model
        L13_2 = L13_2.titans
        L13_2 = L13_2[L3_2]
        L14_2 = "skill"
        L15_2 = L12_2.id
        L16_2 = "_level"
        L14_2 = L14_2 .. L15_2 .. L16_2
        L15_2 = {}
        L15_2.def = L12_2
        L15_2.group_def = L11_2
        L16_2 = A2_2.titan_connection_lv
        if not L16_2 then
          L16_2 = 0
        end
        L15_2.level = L16_2
        L16_2 = L5_2.create_skill_stat
        L17_2 = L15_2
        L16_2 = L16_2(L17_2)
        L17_2 = TRSTR
        L18_2 = "skill."
        L19_2 = L12_2.id
        L20_2 = ".descr"
        L18_2 = L18_2 .. L19_2 .. L20_2
        L17_2 = L17_2[L18_2]
        if L16_2 ~= "" then
          L18_2 = L17_2
          L19_2 = [[


]]
          L20_2 = L16_2
          L17_2 = L18_2 .. L19_2 .. L20_2
        end
        L18_2 = A0_2.skill_popup
        L19_2 = L18_2
        L18_2 = L18_2.show_on_widget
        L20_2 = A1_2
        L21_2 = {}
        L22_2 = TRSTR
        L23_2 = "skill."
        L24_2 = L12_2.id
        L25_2 = ".name"
        L23_2 = L23_2 .. L24_2 .. L25_2
        L22_2 = L22_2[L23_2]
        L21_2.name = L22_2
        L21_2.description = L17_2
        L18_2(L19_2, L20_2, L21_2)
      end
    end
  end
end

L29_1.on_active_titan_click = L34_1
return L29_1
