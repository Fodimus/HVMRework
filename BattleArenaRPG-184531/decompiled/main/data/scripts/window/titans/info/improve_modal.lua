local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.titan_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.hero_info.hero_improve_modal"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L7_1
L8_1 = L8_1(L9_1)
L8_1.name = "titan_improve"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/hero_improve/window.layout"
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.hero_id
  L2_2 = L2_2[L3_2]
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.titans
  L4_2 = A1_2.hero_id
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = A1_2.hero_id
  L4_2.id = L5_2
  L5_2 = L3_2.stars
  L4_2.stars = L5_2
  L5_2 = L3_2.rank
  L4_2.rank = L5_2
  L5_2 = L3_2.level
  L4_2.level = L5_2
  L5_2 = L3_2.exp
  L4_2.exp = L5_2
  L4_2.hero_model = L3_2
  L5_2 = L2_2.unit_type
  L4_2.unit_type = L5_2
  A0_2.hero = L4_2
  A0_2.mechanics = "titan_improve"
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.changeWidgetSkin
  L3_2 = "nx_titan_cell_with_level_49"
  L1_2(L2_2, L3_2)
  L1_2 = L4_1.fill_layout
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.hero
  L3_2 = L3_2.hero_model
  L1_2(L2_2, L3_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.hero
  L1_2 = L1_2.hero_model
  L2_2 = nil
  L3_2 = nil
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "power_description"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.instance
  L5_2 = L5_2.available
  L6_2 = L5_2
  L5_2 = L5_2.get_titan_gs
  L7_2 = A0_2.hero
  L7_2 = L7_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L2_2 = L5_2
  L5_2 = L3_1.instance
  L5_2 = L5_2.available
  L6_2 = L5_2
  L5_2 = L5_2.get_titan_max_gs
  L7_2 = A0_2.hero
  L7_2 = L7_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L3_2 = L5_2
  L5_2 = TRSTR
  L5_2 = L5_2["improve_titan.power_description"]
  L4_2.caption = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "power"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L6_1.int_to_string
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L5_2.caption = L6_2
  L5_2 = L5_1.setup_power_percent
  L6_2 = {}
  L6_2.gs = L2_2
  L6_2.max_gs = L3_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "power_percent"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.label = L7_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "power_progress"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.progress_w = L7_2
  L5_2(L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findSkinWidget
  L7_2 = "Buttons"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
end

L8_1.setup_header = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "advice_"
  L7_2 = A1_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.int_to_string
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.int_to_string
  L7_2 = A3_2
  L6_2 = L6_2(L7_2)
  L7_2 = L4_2.enabled
  if L7_2 then
    L7_2 = "#00ff00"
    L8_2 = "#00ff00"
    if A3_2 and 0 < A3_2 then
      L9_2 = L5_1.red_green_percent_color
      L10_2 = A2_2 / A3_2
      L10_2 = L10_2 * 100
      L9_2 = L9_2(L10_2)
      L7_2 = L9_2
    end
    L9_2 = L7_2
    L10_2 = L5_2
    L11_2 = "#ffffff"
    L5_2 = L9_2 .. L10_2 .. L11_2
    L9_2 = L8_2
    L10_2 = L6_2
    L11_2 = "#ffffff"
    L6_2 = L9_2 .. L10_2 .. L11_2
  end
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L10_2 = "improve_titan.advice."
  L11_2 = A1_2
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2[L10_2]
  L8_2.curr = L5_2
  L8_2.max = L6_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L4_2.caption = L7_2
end

L8_1.setup_caption = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.unit_check_lvlup
  L3_2 = A0_2.hero
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.disable_block
    L3_2 = "lvlup"
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.hero
  L1_2 = L1_2.level
  L2_2 = A0_2.hero
  L2_2 = L2_2.hero_model
  L4_2 = L2_2
  L3_2 = L2_2.max_level
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_team_level
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.get_level_limit
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L5_2
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_caption
  L9_2 = "lvlup"
  L10_2 = L1_2
  L11_2 = L6_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
end

L8_1.check_lvlup = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.hero
  L2_2 = L2_2.hero_model
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_team_level
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.get_level_limit
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.max_level
  L5_2 = L5_2(L6_2)
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L4_2
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.level
  if L7_2 then
    L7_2 = A1_2.exp
    if L7_2 then
      L7_2 = A1_2.level
      if L6_2 > L7_2 then
        L7_2 = L2_1.titans_levels
        L7_2 = L7_2.by_level
        L8_2 = A1_2.level
        L7_2 = L7_2[L8_2]
        L7_2 = L7_2.exp
        L8_2 = A1_2.exp
        L8_2 = L7_2 - L8_2
        L8_2 = L8_2 + 1
        L9_2 = L2_1.items
        L9_2 = L9_2.by_category
        L10_2 = L1_1.item_category_types
        L10_2 = L10_2.titan_exp
        L9_2 = L9_2[L10_2]
        L10_2 = 0
        L11_2 = pairs
        L12_2 = L9_2
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = L3_1.instance
          L16_2 = L16_2.model
          L16_2 = L16_2.inventory
          L17_2 = L16_2
          L16_2 = L16_2.get_items_count
          L18_2 = L15_2.id
          L16_2 = L16_2(L17_2, L18_2)
          L17_2 = L15_2.exp
          L17_2 = L16_2 * L17_2
          L10_2 = L10_2 + L17_2
        end
        if L8_2 <= L10_2 then
          L12_2 = A0_2
          L11_2 = A0_2.enable_block
          L13_2 = "lvlup"
          L11_2(L12_2, L13_2)
          L11_2 = A1_2.id
          A0_2.lvlup_hero_id = L11_2
          L11_2 = true
          return L11_2
        end
      end
    end
  end
end

L8_1.unit_check_lvlup = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.unit_check_evolve
  L3_2 = A0_2.hero
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.disable_block
    L3_2 = "evolve"
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.hero
  L1_2 = L1_2.hero_model
  L2_2 = L1_2
  L1_2 = L1_2.get_stone_item_def
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_items_count
  L4_2 = L1_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.titans_evolve_levels
  L3_2 = L3_2.by_id
  L4_2 = A0_2.hero
  L4_2 = L4_2.stars
  L4_2 = L4_2 + 1
  L3_2 = L3_2[L4_2]
  L4_2 = 0
  if L3_2 then
    L4_2 = L3_2.upgrade_fragments
  end
  L6_2 = A0_2
  L5_2 = A0_2.setup_caption
  L7_2 = "evolve"
  L8_2 = L2_2
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L8_1.check_evolve = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.stars
  if L2_2 then
    L2_2 = A1_2.stars
    L3_2 = L1_1.max_titan_stars
    if L2_2 < L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.enable_block
      L4_2 = "evolve"
      L2_2(L3_2, L4_2)
      L2_2 = A1_2.id
      A0_2.evolve_hero_id = L2_2
      L2_2 = true
      return L2_2
    end
  end
end

L8_1.unit_check_evolve = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.unit_check_improve_skills
  L3_2 = A0_2.hero
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.disable_block
    L5_2 = "improve"
    L3_2(L4_2, L5_2)
  end
  L3_2 = L2_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.groups
  L4_2 = A0_2.hero
  L4_2 = L4_2.rank
  L5_2 = 0
  if L2_2 then
    L6_2 = #L2_2
    if L6_2 then
      goto lbl_24
    end
  end
  L6_2 = 0
  ::lbl_24::
  L7_2 = 1
  L8_2 = #L3_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L3_2[L10_2]
    L12_2 = L11_2.unlock
    if L4_2 >= L12_2 then
      L12_2 = L11_2.skill_id
      L13_2 = A0_2.hero
      L13_2 = L13_2.hero_model
      L13_2 = L13_2.def
      L13_2 = L13_2.basic_skill
      L13_2 = L13_2.id
      if L12_2 ~= L13_2 then
        L5_2 = L5_2 + 1
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.setup_caption
  L9_2 = "improve"
  L10_2 = L6_2
  L11_2 = L5_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
end

L8_1.check_improve_skills = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.level
  if L2_2 then
    L2_2 = A1_2.hero_model
    L3_2 = L2_2
    L2_2 = L2_2.has_skill_for_upgrade
    L2_2, L3_2 = L2_2(L3_2)
    if L2_2 then
      L5_2 = A0_2
      L4_2 = A0_2.enable_block
      L6_2 = "improve"
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.id
      A0_2.improve_hero_id = L4_2
      A0_2.skills_for_upgrade = L3_2
      L4_2 = true
      L5_2 = L3_2
      return L4_2, L5_2
    end
  end
end

L8_1.unit_check_improve_skills = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2
  L1_2 = A0_2.titan_check_wear_equip
  L3_2 = A0_2.hero
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.disable_block
    L3_2 = "wear"
    L1_2(L2_2, L3_2)
  end
  L1_2 = L2_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.hero
  L2_2 = L2_2.hero_model
  L3_2 = 0
  L4_2 = 0
  L5_2 = 0
  L7_2 = L2_2
  L6_2 = L2_2.get_equip_info
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = 1
  L9_2 = 3
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = "equip"
    L13_2 = L11_2
    L14_2 = "_id"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L13_2 = L6_2[L12_2]
    L14_2 = L2_1.titans_items
    L14_2 = L14_2.by_id
    L14_2 = L14_2[L13_2]
    L15_2 = L14_2.level
    L16_2 = A0_2.hero
    L16_2 = L16_2.level
    if L15_2 <= L16_2 then
      L3_2 = L3_2 + 1
    end
    L16_2 = L2_2
    L15_2 = L2_2.get_curr_equip_id
    L17_2 = L11_2
    L15_2 = L15_2(L16_2, L17_2)
    if L15_2 then
      L4_2 = L4_2 + 1
    else
      L16_2 = L14_2.level
      L17_2 = A0_2.hero
      L17_2 = L17_2.level
      if L16_2 <= L17_2 then
        L16_2 = L3_1.instance
        L16_2 = L16_2.available
        L17_2 = L16_2
        L16_2 = L16_2.get_titan_equip_info
        L18_2 = L13_2
        L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
        if L16_2 or L17_2 then
          L5_2 = L5_2 + 1
          L19_2 = A0_2._can_equip_slot
          if not L19_2 then
            L19_2 = L11_2
          end
          A0_2._can_equip_slot = L19_2
        end
      end
    end
  end
  if L4_2 == L3_2 then
    L9_2 = A0_2
    L8_2 = A0_2.disable_block
    L10_2 = "wear"
    L8_2(L9_2, L10_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.setup_caption
  L10_2 = "wear"
  L11_2 = L5_2
  L12_2 = L3_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
end

L8_1.check_wear_equip = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.hero
  L1_2 = L1_2.hero_model
  L2_2 = 0
  L3_2 = 0
  L4_2 = 0
  L5_2 = {}
  L6_2 = 1
  L7_2 = 3
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = L1_2
    L10_2 = L1_2.get_curr_equip_id
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L2_2 = L2_2 + 1
      L12_2 = L1_2
      L11_2 = L1_2.can_evolve_equip
      L13_2 = L9_2
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L4_2 = L4_2 + 1
      else
        L14_2 = L1_2
        L13_2 = L1_2.get_equip_level
        L15_2 = L9_2
        L13_2 = L13_2(L14_2, L15_2)
        L15_2 = L1_2
        L14_2 = L1_2.get_equip_max_level
        L16_2 = L9_2
        L14_2 = L14_2(L15_2, L16_2)
        if L13_2 < L14_2 then
          L4_2 = L4_2 + 1
          A0_2.can_evolve_equip = L9_2
        elseif L12_2 == "max_star" then
          L3_2 = L3_2 + 1
        end
      end
    end
  end
  if L4_2 == 0 then
    L7_2 = A0_2
    L6_2 = A0_2.disable_block
    L8_2 = "enchant"
    L6_2(L7_2, L8_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.enable_block
    L8_2 = "enchant"
    L6_2(L7_2, L8_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.setup_caption
  L8_2 = "enchant"
  L9_2 = L4_2
  L10_2 = L2_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L8_1.check_enchant = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.send_click_stat
  L3_2 = "evolve_equip"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = A0_2.can_evolve_equip
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.open_hero_info
    L3_2 = A0_2.hero
    L3_2 = L3_2.id
    L4_2 = "evolve_equip"
    L1_2(L2_2, L3_2, L4_2)
  end
end

L8_1.on_button_enchant_MouseButtonClick = L9_1

function L9_1(A0_2, A1_2, A2_2)
  A0_2.pointer = A2_2
end

L8_1.open_hero_info = L9_1
return L8_1
