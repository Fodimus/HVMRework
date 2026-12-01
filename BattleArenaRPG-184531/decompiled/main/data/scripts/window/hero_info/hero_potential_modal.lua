local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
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
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.message_box"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.hero_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.config"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.resource_drop_label"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.notification_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.battle.unit"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "potential_wnd"
L16_1.parent_visible = false

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L16_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/hero_info/potential_window.layout"
  A0_2.heroes_list = A2_2
  L3_2 = {}
  A0_2.accepted_heroes = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.select_hero
  L5_2 = assert
  L6_2 = L0_1.ifind
  L7_2 = A0_2.heroes_list
  
  function L8_2(A0_3)
    local L1_3
    L1_3 = A1_2
    L1_3 = A0_3 == L1_3
    return L1_3
  end
  
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L16_1._init = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  A0_2.hero_index = A1_2
  L2_2 = A0_2.heroes_list
  L2_2 = L2_2[A1_2]
  A0_2.unit_id = L2_2
end

L16_1.select_hero = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "resource_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.resource_label = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.unit_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L16_1.get_hero_model = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.dump
  L2_2 = L2_2(L3_2)
  A0_2.hero_data = L2_2
  L3_2 = L7_1.calc_hero_max_potential
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2._max_potential = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["hero_info.potential_wnd.title"]
  L5_2 = " "
  L6_2 = L6_1.get_hero_name
  L7_2 = A0_2.hero_data
  L7_2 = L7_2.id
  L6_2 = L6_2(L7_2)
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L10_1.fill_layout
  L5_2 = L3_2
  L6_2 = A0_2.hero_data
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_bonus_damag
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_paragon
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_rank
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_stars
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_skills
  L4_2(L5_2)
  L4_2 = L2_2.potential
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "update_bnt"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "potential_lb"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["hero_info.potential_wnd.level_format"]
  L8_2.level = L4_2
  L10_2 = A0_2._max_potential
  L8_2.max_level = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L7_2 = L2_1.hero_potential
  L7_2 = L7_2.by_level
  L8_2 = L4_2 + 1
  L7_2 = L7_2[L8_2]
  L8_2 = L7_2.price
  if not L8_2 then
    L9_2 = TRSTR
    L9_2 = L9_2["hero_info.maximum"]
    L5_2.caption = L9_2
    L5_2.stateSelected = false
    return
  end
  L9_2 = L3_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.essence
  if L8_2 > L9_2 then
    L10_2 = L6_1.colors
    L10_2 = L10_2.insufficient
    if L10_2 then
      goto lbl_87
    end
  end
  L10_2 = ""
  ::lbl_87::
  L11_2 = L10_2
  L12_2 = L4_1.int_to_string
  L13_2 = L8_2
  L12_2 = L12_2(L13_2)
  L13_2 = "#ffffff "
  L14_2 = TRSTR
  L14_2 = L14_2.icon_essence
  L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
  L5_2.caption = L11_2
  L11_2 = L8_2 <= L9_2
  L5_2.stateSelected = L11_2
end

L16_1.setup_window = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "bg_1"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "bg_2"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.size
  L5_2 = L5_2.width
  L6_2 = A1_2 / A2_2
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L5_2 * L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L7_2
  L10_2 = L4_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.size = L8_2
end

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.hero_data
  L1_2 = L1_2.paragon
  if not L1_2 then
    L1_2 = 0
  end
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.rank
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = 1
  L4_2 = ipairs
  L5_2 = L2_1.paragon_upgrade
  L5_2 = L5_2.by_level_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.rank
    if L2_2 >= L9_2 then
      L3_2 = L8_2.level
    else
      break
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "paragon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L17_1
  L6_2 = L4_2
  L7_2 = L1_2
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "lb"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.int_to_string
  L7_2 = L1_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "caption"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["paragon_wnd.title"]
  L7_2 = ":"
  L6_2 = L6_2 .. L7_2
  L5_2.caption = L6_2
end

L16_1.fill_paragon = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.hero_data
  L1_2 = L1_2.rank
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.level
  L3_2 = L1_2
  L4_2 = L1_2 + 1
  L5_2 = L11_1.max_promote_level
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L2_1.hero_equipment_slots
    L8_2 = L8_2.by_id
    L9_2 = A0_2.unit_id
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.ranks
    L9_2 = L7_2 - 1
    L8_2 = L8_2[L9_2]
    L9_2 = 1
    L10_2 = 6
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = "equip"
      L14_2 = L12_2
      L15_2 = "_id"
      L13_2 = L13_2 .. L14_2 .. L15_2
      L14_2 = L8_2[L13_2]
      L15_2 = L2_1.items
      L15_2 = L15_2.by_id
      L15_2 = L15_2[L14_2]
      L16_2 = L15_2.level
      if L2_2 < L16_2 then
        break
      end
    end
    L3_2 = L7_2
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rank"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.rank_to_color
  L6_2 = L1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.rank_to_frame
  L7_2 = L1_2
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "upgrade_frame"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.colour = L5_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "upgrade_frame"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.multistate = L6_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "upgrade_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L9_2 = L6_1.rank_to_name
  L10_2 = L1_2
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L7_2 = L17_1
  L8_2 = L4_2
  L9_2 = L1_2
  L10_2 = L3_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "caption"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L8_2 = L8_2["hero.rank.name"]
  L9_2 = ":"
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
end

L16_1.fill_rank = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = L12_1.gui_show_stars
  L1_2 = L1_2.middle_stars
  if A0_2 > L1_2 then
    L1_2 = 1.15
    return L1_2
  else
    L1_2 = L12_1.gui_show_stars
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

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.hero_data
  L1_2 = L1_2.stars
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "stars"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "hero_stars"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = L10_1.choose_stars_skin
  L5_2 = L1_2
  L6_2 = false
  L7_2 = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.setUserString
  L7_2 = "StarsSkin"
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L18_1
  L6_2 = L1_2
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
  L9_2 = L6_1.hero_stars_count_in_level
  L10_2 = L1_2
  L9_2, L10_2 = L9_2(L10_2)
  L11_2 = L9_2 + L10_2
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
  L14_2 = L12_2.width
  L15_2 = L11_2 - 1
  L15_2 = L15_2 * L13_2
  L14_2 = L14_2 + L15_2
  L14_2 = L14_2 + 4
  L15_2 = MyGUI
  L15_2 = L15_2.IntSize
  L16_2 = L14_2
  L17_2 = L3_2.height
  L15_2 = L15_2(L16_2, L17_2)
  L3_2.size = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntPoint
  L16_2 = L2_2.width
  L16_2 = L16_2 - L14_2
  L17_2 = L3_2.top
  L15_2 = L15_2(L16_2, L17_2)
  L3_2.position = L15_2
  L15_2 = 0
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
    L20_2.enabled = false
    L15_2 = L15_2 + L13_2
  end
  L16_2 = 1
  L17_2 = L6_1.hero_stars_count_in_level
  L18_2 = L1_2
  L17_2 = L17_2(L18_2)
  L18_2 = 1
  for L19_2 = L16_2, L17_2, L18_2 do
    L21_2 = L2_2
    L20_2 = L2_2.findWidget
    L22_2 = "star_"
    L23_2 = tostring
    L24_2 = L19_2
    L23_2 = L23_2(L24_2)
    L22_2 = L22_2 .. L23_2
    L20_2 = L20_2(L21_2, L22_2)
    if L20_2 then
      L21_2 = L2_2
      L20_2 = L2_2.findWidget
      L22_2 = "star_"
      L23_2 = tostring
      L24_2 = L19_2
      L23_2 = L23_2(L24_2)
      L22_2 = L22_2 .. L23_2
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = L6_1.hero_stars_in_level
      L22_2 = L1_2
      L21_2 = L21_2(L22_2)
      if not L21_2 then
        L21_2 = 1
      end
      L21_2 = L19_2 <= L21_2
      L20_2.enabled = L21_2
    end
  end
  L16_2 = L17_1
  L17_2 = L2_2
  L18_2 = L1_2
  L19_2 = L11_1.max_unit_stars
  L16_2(L17_2, L18_2, L19_2)
  L17_2 = L2_2
  L16_2 = L2_2.findWidget
  L18_2 = "caption"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = TRSTR
  L17_2 = L17_2["hero_info.evolution"]
  L18_2 = ":"
  L17_2 = L17_2 .. L18_2
  L16_2.caption = L17_2
end

L16_1.fill_stars = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.hero_data
  L1_2 = L1_2.level
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.rank
  L3_2 = 0
  L4_2 = 0
  L5_2 = L2_1.units
  L5_2 = L5_2.by_id
  L6_2 = A0_2.unit_id
  L5_2 = L5_2[L6_2]
  L6_2 = ipairs
  L7_2 = L2_1.skill_slots
  L7_2 = L7_2.by_id
  L8_2 = A0_2.unit_id
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.groups
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L2_1.skills
    L11_2 = L11_2.by_id
    L12_2 = L10_2.skill_id
    L11_2 = L11_2[L12_2]
    L12_2 = L10_2.unlock
    if L2_2 >= L12_2 then
      L13_2 = L5_2.basic_skill_id
      L14_2 = L10_2.skill_id
      if L13_2 ~= L14_2 then
        L4_2 = L4_2 + L1_2
        L13_2 = A0_2.hero_data
        L13_2 = L13_2.skills
        L13_2 = L13_2[L9_2]
        L3_2 = L3_2 + L13_2
      end
    end
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "skills"
  L6_2 = L6_2(L7_2, L8_2)
  if L4_2 == 0 then
    L4_2 = 1
  end
  L7_2 = L17_1
  L8_2 = L6_2
  L9_2 = L3_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "caption"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L8_2 = L8_2["hero.skills_upgrade.name"]
  L9_2 = ":"
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "lb"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_1.int_to_string
  L9_2 = L3_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
end

L16_1.fill_skills = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.resource_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = A0_2.hero_data
    L0_3 = L0_3.potential
    if not L0_3 then
      L0_3 = 0
    end
    L1_3 = L2_1.hero_potential
    L1_3 = L1_3.by_level
    L2_3 = L0_3 + 1
    L1_3 = L1_3[L2_3]
    L2_3 = L1_3.price
    L3_3 = L3_1.instance
    L3_3 = L3_3.model
    L3_3 = L3_3.user
    L3_3 = L3_3.resources
    L3_3 = L3_3.essence
    L4_3 = false
    L5_3 = A0_2._max_potential
    if L0_3 >= L5_3 then
      if L2_3 then
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.show_popup
        L7_3 = A1_2
        L8_3 = TRSTR
        L8_3 = L8_3["hero_info.potential_wnd.descr_1"]
        L5_3(L6_3, L7_3, L8_3)
      end
      return
    end
    if L2_3 and L2_3 > L3_3 then
      L5_3 = L2_3 - L3_3
      L6_3 = L2_1.units_settings
      L6_3 = L6_3.essence_by_gems_price
      L6_3 = L5_3 * L6_3
      L7_3 = L0_1.format
      L8_3 = {}
      L9_3 = TRSTR
      L9_3 = L9_3["bastion.buy_more_essence.descr"]
      L8_3.amount = L6_3
      L8_3[1] = L9_3
      L7_3 = L7_3(L8_3)
      L8_3 = L9_1.show_and_wait
      L9_3 = {}
      L10_3 = TRSTR
      L10_3 = L10_3["bastion.buy_more_essence.title"]
      L9_3.caption = L10_3
      L9_3.text = L7_3
      L10_3 = {}
      L11_3 = TRSTR
      L11_3 = L11_3.yes
      L10_3.caption = L11_3
      L9_3.ok = L10_3
      L10_3 = {}
      L10_3.red = true
      L11_3 = TRSTR
      L11_3 = L11_3.CANCEL
      L10_3.text = L11_3
      L9_3.cancel = L10_3
      L8_3 = L8_3(L9_3)
      L4_3 = L8_3 == "ok"
    end
    if L2_3 > L3_3 and not L4_3 then
      L5_3 = L8_1.need_more_essence
      L6_3 = {}
      L6_3.cost = L2_3
      
      function L7_3()
        local L0_4, L1_4
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.setup_window
        L0_4(L1_4)
      end
      
      L6_3.wait_callback = L7_3
      L5_3(L6_3)
      return
    end
    L5_3 = L2_3 - L3_3
    L6_3 = L2_1.units_settings
    L6_3 = L6_3.essence_by_gems_price
    L6_3 = L5_3 * L6_3
    L7_3 = L3_1.instance
    L7_3 = L7_3.model
    L7_3 = L7_3.user
    L7_3 = L7_3.resources
    L7_3 = L7_3.gems
    if L6_3 > L7_3 then
      L7_3 = L8_1.need_more_gems
      L8_3 = {}
      L8_3.cost = L6_3
      
      function L9_3()
        local L0_4, L1_4
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.setup_window
        L0_4(L1_4)
      end
      
      L8_3.wait_callback = L9_3
      L7_3(L8_3)
      return
    end
    L7_3 = A0_2.unit_id
    L8_3 = L5_1.update_unit_potential
    L9_3 = {}
    L9_3.unit_id = L7_3
    L9_3.buy_essence = L4_3
    L8_3 = L8_3(L9_3)
    L9_3 = L3_1.instance
    L10_3 = L9_3
    L9_3 = L9_3.execute
    L11_3 = L8_3
    L9_3 = L9_3(L10_3, L11_3)
    if L9_3 then
      L9_3 = A0_2
      L10_3 = L9_3
      L9_3 = L9_3.fill_bonus_damag
      L9_3(L10_3)
      L9_3 = A0_2.accepted_heroes
      L9_3[L7_3] = true
    end
    L9_3 = A0_2
    L10_3 = L9_3
    L9_3 = L9_3.setup_window
    L9_3(L10_3)
  end
  
  L2_2(L3_2, L4_2)
end

L16_1.on_update_bnt_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_potential
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L15_1.calc_potential_proc
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 * 100
  L5_2 = "#ffe21d"
  L6_2 = L4_1.float_to_string2
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L7_2 = "%#ffffff"
  L5_2 = L5_2 .. L6_2 .. L7_2
  if L3_2 then
    L6_2 = L5_2
    L7_2 = " ("
    L8_2 = TRSTR
    L8_2 = L8_2.MAX
    L9_2 = ")"
    L5_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "bonus_damage"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "lable"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["bonus_dmg.descr"]
  L8_2.damag = L5_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
end

L16_1.fill_bonus_damag = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.essence
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["essence.descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_resource_panel_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L14_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.show_popup = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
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
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
end

L16_1.on_window_prev_pressed = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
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
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
end

L16_1.on_window_next_pressed = L19_1
return L16_1
