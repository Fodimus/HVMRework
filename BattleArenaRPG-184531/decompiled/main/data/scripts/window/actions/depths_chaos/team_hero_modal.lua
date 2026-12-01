local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hire_hero.hire_hero_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.hero_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.hero"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.unit_utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.animation"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "depths_chaos_hero_modal"
L11_1.parent_visible = true

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.layout = "ui/mercenary/one_hero_window.layout"
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = assert
  L2_2 = A0_2.heroes_list
  L3_2 = A0_2.hero_index
  L2_2 = L2_2[L3_2]
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.max_gs
  L3_2 = L1_2.level
  if not L2_2 then
    L4_2 = require
    L5_2 = "model.hero"
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2.get_ideal
    L5_2 = L1_2.id
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L5_1
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    L2_2 = L5_2.gs
  end
  L5_2 = A0_2
  L4_2 = A0_2.set_hero_bg
  L4_2(L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_stars"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.fill_stars
  L6_2 = L4_2
  L7_2 = L1_2
  L8_2 = false
  L9_2 = false
  L10_2 = false
  L11_2 = true
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = L1_2.owner
  if L5_2 then
    L5_2 = L1_2.owner
    L5_2 = L5_2.name
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_owner"
  L6_2 = L6_2(L7_2, L8_2)
  if L5_2 then
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["hero_info.mercenary_owner_format"]
    L8_2.owner = L5_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_56
    end
  end
  L7_2 = ""
  ::lbl_56::
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "panel_runes"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
  L7_2 = A0_2
  L6_2 = A0_2._fill_data
  L8_2 = L1_2
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
end

L11_1.fill_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos
  L2_2 = L1_2.team
  L2_2 = L2_2.level
  L3_2 = L1_2.team
  L3_2 = L3_2.exp
  L4_2 = L3_1.depths_chaos_team_levels
  L4_2 = L4_2.by_level
  L4_2 = L4_2[L2_2]
  L5_2 = L4_2.exp
  L6_2 = L3_2 >= L5_2 and L6_2
  L7_2 = L6_2
  L8_2 = L3_2
  L9_2 = L5_2
  return L7_2, L8_2, L9_2
end

L11_1.is_max_exp = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  A1_2.selected_at = L3_2
  A0_2.hero_data = A1_2
  L3_2 = L5_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  A0_2.hero = L3_2
  L4_2 = L0_1.copy
  L5_2 = A0_2.hero_data
  L4_2 = L4_2(L5_2)
  A0_2.info_hero_data = L4_2
  L4_2 = A0_2.info_hero_data
  L5_2 = {}
  L4_2.equip = L5_2
  L4_2 = L5_1
  L5_2 = A0_2.info_hero_data
  L4_2 = L4_2(L5_2)
  A0_2.info_hero = L4_2
  L4_2 = A0_2.root
  L5_2 = L6_1.get_hero_name
  L6_2 = A0_2.hero_def
  L6_2 = L6_2.id
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L6_1.rank_to_color
  L5_2 = A1_2.rank
  L4_2 = L4_2(L5_2)
  A0_2.color = L4_2
  L4_2 = L6_1.rank_to_frame
  L5_2 = A1_2.rank
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "upgrade_frame"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.color
  L5_2.colour = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "upgrade_frame"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.multistate = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "upgrade_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.color
  L7_2 = L6_1.rank_to_name
  L8_2 = A1_2.rank
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 .. L7_2
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "level"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = tostring
  L7_2 = A1_2.level
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.hero_check_all_tags
  L5_2 = L5_2(L6_2)
  L6_2 = L7_1.setup_tags_panel
  L7_2 = L5_2
  L8_2 = nil
  L9_2 = true
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.is_max_exp
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "getexp"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "exp_progress"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.progressRange = L8_2
  L10_2.progressPosition = L7_2
  if not L6_2 then
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "exp_progress_label"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L8_1.int_to_string
    L13_2 = L7_2
    L12_2 = L12_2(L13_2)
    L13_2 = "/"
    L14_2 = L8_1.int_to_string
    L15_2 = L8_2
    L14_2 = L14_2(L15_2)
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2.caption = L12_2
    if L9_2 then
      L12_2 = L9_2
      L11_2 = L9_2.changeWidgetSkin
      L13_2 = "nx_common_green_button_add"
      L11_2(L12_2, L13_2)
    end
  else
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "exp_progress_label"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = TRSTR
    L12_2 = L12_2["inventory.MAXIMUM"]
    L11_2.caption = L12_2
    if L9_2 then
      L12_2 = L9_2
      L11_2 = L9_2.changeWidgetSkin
      L13_2 = "nx_common_gray_button_add"
      L11_2(L12_2, L13_2)
    end
  end
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "power"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L8_1.int_to_string
  L13_2 = math
  L13_2 = L13_2.floor
  L14_2 = L3_2.gs
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L13_2(L14_2)
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L11_2.caption = L12_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "power_percent"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L7_1.get_power_percent_label
  L13_2 = {}
  L14_2 = L3_2.gs
  L13_2.gs = L14_2
  L13_2.max_gs = A2_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L11_2 = A1_2.rank
  if not L11_2 then
    L11_2 = 1
  end
  L12_2 = L3_1.hero_equipment_slots
  L12_2 = L12_2.by_id
  L13_2 = A0_2.hero_def
  L13_2 = L13_2.id
  L12_2 = L12_2[L13_2]
  L12_2 = L12_2.ranks
  L12_2 = L12_2[L11_2]
  if L12_2 then
    L13_2 = 1
    L14_2 = 6
    L15_2 = 1
    for L16_2 = L13_2, L14_2, L15_2 do
      L18_2 = A0_2
      L17_2 = A0_2.fill_equip_slot
      L19_2 = L16_2
      L20_2 = L12_2
      L17_2(L18_2, L19_2, L20_2)
    end
  end
  L14_2 = A0_2
  L13_2 = A0_2.load_hero_info_panel
  L13_2(L14_2)
  L14_2 = A0_2
  L13_2 = A0_2.load_hero_skill_list
  L13_2(L14_2)
  L14_2 = A0_2
  L13_2 = A0_2.load_hero_skin_list
  L13_2(L14_2)
  L14_2 = A0_2
  L13_2 = A0_2.load_hero_runes_list
  L13_2(L14_2)
  L14_2 = A0_2
  L13_2 = A0_2.fill_unique_equipment
  L13_2(L14_2)
  L13_2 = nil
  L15_2 = A0_2
  L14_2 = A0_2.get_active_skin
  L14_2 = L14_2(L15_2)
  if L14_2 ~= 0 then
    L15_2 = L3_1.skins
    L15_2 = L15_2.by_id
    L13_2 = L15_2[L14_2]
  end
  if L13_2 then
    L15_2 = L13_2.skelet
    if L15_2 then
      goto lbl_191
      L13_2 = L15_2 or L13_2
    end
  end
  L15_2 = L3_1
  L16_2 = L15_2
  L15_2 = L15_2.get_unit_skelet
  L17_2 = A0_2.hero_def
  L17_2 = L17_2.id
  L18_2 = L4_1.instance
  L19_2 = L18_2
  L18_2 = L18_2.server_time
  L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L18_2(L19_2)
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L13_2 = L15_2
  ::lbl_191::
  L15_2 = A0_2._hero_skelet
  if L15_2 ~= L13_2 then
    L15_2 = A0_2.skeleton
    if L15_2 then
      L15_2 = A0_2.thread
      L16_2 = L15_2
      L15_2 = L15_2.RemoveThread
      L17_2 = A0_2.skeleton
      L17_2 = L17_2.controller
      L15_2(L16_2, L17_2)
    end
    L15_2 = L7_1.create_delayed_container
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
    L18_2 = L17_2.width
    L19_2 = L17_2.height
    L20_2 = Sandbox
    L20_2 = L20_2.Vector2f
    L21_2 = L18_2 * 0.5
    L22_2 = L19_2 * 0.85
    L20_2 = L20_2(L21_2, L22_2)
    L16_2.Translate = L20_2
    A0_2._hero_skelet = L13_2
    L20_2 = L10_1.load_skeleton_animation
    L21_2 = {}
    L21_2.shared = true
    L22_2 = A0_2._hero_skelet
    L21_2.skelet = L22_2
    L23_2 = L3_2
    L22_2 = L3_2.get_skelet_scale
    L22_2 = L22_2(L23_2)
    L24_2 = L3_2
    L23_2 = L3_2.get_unit_scale
    L23_2 = L23_2(L24_2)
    L22_2 = L22_2 * L23_2
    L22_2 = L22_2 * 0.8
    L21_2.scale = L22_2
    L20_2 = L20_2(L21_2)
    L21_2 = A0_2.thread
    L22_2 = L21_2
    L21_2 = L21_2.AddThread
    L23_2 = L20_2.controller
    L21_2(L22_2, L23_2)
    A0_2.skeleton = L20_2
    L21_2 = A0_2.skeleton
    L21_2 = L21_2.controller
    L22_2 = L21_2
    L21_2 = L21_2.StartAnimation
    L23_2 = "Idle"
    L24_2 = true
    L21_2(L22_2, L23_2, L24_2)
    L17_2.object = L15_2
    L22_2 = L15_2
    L21_2 = L15_2.AddObject
    L23_2 = L20_2.container
    L21_2(L22_2, L23_2)
  end
end

L11_1._fill_data = L12_1
return L11_1
