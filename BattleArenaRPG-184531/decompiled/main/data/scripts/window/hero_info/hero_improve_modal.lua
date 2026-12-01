local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.can_improve_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.hero_equip_class"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.pet_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.titan_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "hero_improve"

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = A1_2.heroes
  A0_2.team = L3_2
  A0_2.layout = "ui/hero_improve/window.layout"
  A0_2.opened_from_hero_modal = A2_2
  L3_2 = A0_2.team
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.select_hero
    L5_2 = assert
    L6_2 = L0_1.ifind
    L7_2 = A0_2.team
    
    function L8_2(A0_3)
      local L1_3
      L1_3 = A1_2.hero_id
      L1_3 = A0_3 == L1_3
      return L1_3
    end
    
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  else
    L3_2 = L3_1.units
    L3_2 = L3_2.by_id
    L4_2 = A1_2.hero_id
    L3_2 = L3_2[L4_2]
    L4_2 = nil
    L5_2 = L3_2.unit_type
    L6_2 = L2_1.unit_type
    L6_2 = L6_2.pet
    if L5_2 == L6_2 then
      L5_2 = L5_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.pets
      L6_2 = A1_2.hero_id
      L4_2 = L5_2[L6_2]
    else
      L5_2 = L3_2.unit_type
      L6_2 = L2_1.unit_type
      L6_2 = L6_2.titan
      if L5_2 == L6_2 then
        L5_2 = L5_1.instance
        L5_2 = L5_2.model
        L5_2 = L5_2.titans
        L6_2 = A1_2.hero_id
        L4_2 = L5_2[L6_2]
      else
        L5_2 = L5_1.instance
        L5_2 = L5_2.model
        L5_2 = L5_2.heroes
        L6_2 = A1_2.hero_id
        L4_2 = L5_2[L6_2]
      end
    end
    L5_2 = {}
    L6_2 = A1_2.hero_id
    L5_2.id = L6_2
    L6_2 = L4_2.stars
    L5_2.stars = L6_2
    L6_2 = L4_2.rank
    L5_2.rank = L6_2
    L6_2 = L4_2.level
    L5_2.level = L6_2
    L6_2 = L4_2.exp
    L5_2.exp = L6_2
    L5_2.hero_model = L4_2
    L6_2 = L3_2.unit_type
    L5_2.unit_type = L6_2
    A0_2.hero = L5_2
  end
  A0_2.mechanics = "hero_improve"
end

L11_1._init = L12_1

function L12_1(A0_2)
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
  L5_2 = A0_2.hero
  L5_2 = L5_2.unit_type
  L6_2 = L2_1.unit_type
  L6_2 = L6_2.pet
  if L5_2 == L6_2 then
    L5_2 = L7_1.fill_layout
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "hero"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.hero
    L7_2 = L7_2.hero_model
    L5_2(L6_2, L7_2)
    L5_2 = L5_1.instance
    L5_2 = L5_2.available
    L6_2 = L5_2
    L5_2 = L5_2.get_pet_gs
    L7_2 = A0_2.hero
    L7_2 = L7_2.id
    L5_2 = L5_2(L6_2, L7_2)
    L2_2 = L5_2
    L5_2 = L5_1.instance
    L5_2 = L5_2.available
    L6_2 = L5_2
    L5_2 = L5_2.get_pet_max_gs
    L7_2 = A0_2.hero
    L7_2 = L7_2.id
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
    L5_2 = TRSTR
    L5_2 = L5_2["improve_pet.power_description"]
    L4_2.caption = L5_2
  else
    L5_2 = A0_2.hero
    L5_2 = L5_2.unit_type
    L6_2 = L2_1.unit_type
    L6_2 = L6_2.titan
    if L5_2 == L6_2 then
      L5_2 = L8_1.fill_layout
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "hero"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = A0_2.hero
      L7_2 = L7_2.hero_model
      L5_2(L6_2, L7_2)
      L5_2 = L5_1.instance
      L5_2 = L5_2.available
      L6_2 = L5_2
      L5_2 = L5_2.get_titan_gs
      L7_2 = A0_2.hero
      L7_2 = L7_2.id
      L5_2 = L5_2(L6_2, L7_2)
      L2_2 = L5_2
      L5_2 = L5_1.instance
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
    else
      L5_2 = L6_1.fill_layout
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "hero"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L1_2
      L5_2(L6_2, L7_2)
      L5_2 = L5_1.instance
      L5_2 = L5_2.available
      L6_2 = L5_2
      L5_2 = L5_2.get_hero_gs
      L7_2 = A0_2.hero
      L7_2 = L7_2.id
      L5_2 = L5_2(L6_2, L7_2)
      L2_2 = L5_2
      L5_2 = L5_1.instance
      L5_2 = L5_2.available
      L6_2 = L5_2
      L5_2 = L5_2.get_hero_max_gs
      L7_2 = A0_2.hero
      L7_2 = L7_2.id
      L5_2 = L5_2(L6_2, L7_2)
      L3_2 = L5_2
      L5_2 = TRSTR
      L5_2 = L5_2["improve_hero.power_description"]
      L4_2.caption = L5_2
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "power"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L10_1.int_to_string
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L5_2.caption = L6_2
  L5_2 = L9_1.setup_power_percent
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
  L5_2 = A0_2.team
  if not L5_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findSkinWidget
    L7_2 = "Buttons"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
end

L11_1.setup_header = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "button_"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advice_"
  L6_2 = A1_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
end

L11_1.hide_block = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "button_"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = true
  L2_2.visible = true
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advice_"
  L6_2 = A1_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = true
  L3_2.visible = true
end

L11_1.enable_block = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "button_"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = false
  L2_2.visible = true
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advice_"
  L6_2 = A1_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = false
  L3_2.visible = true
end

L11_1.disable_block = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = "improve_hero"
  L5_2 = A0_2.hero
  L5_2 = L5_2.unit_type
  L6_2 = L2_1.unit_type
  L6_2 = L6_2.pet
  if L5_2 == L6_2 then
    L4_2 = "improve_pet"
  else
    L5_2 = A0_2.hero
    L5_2 = L5_2.unit_type
    L6_2 = L2_1.unit_type
    L6_2 = L6_2.titan
    if L5_2 == L6_2 then
      L4_2 = "improve_titan"
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "advice_"
  L8_2 = A1_2
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L10_1.int_to_string
  L7_2 = A2_2
  L6_2 = L6_2(L7_2)
  L7_2 = L10_1.int_to_string
  L8_2 = A3_2
  L7_2 = L7_2(L8_2)
  L8_2 = L5_2.enabled
  if L8_2 then
    L8_2 = "#00ff00"
    L9_2 = "#00ff00"
    if A3_2 and 0 < A3_2 then
      L10_2 = L9_1.red_green_percent_color
      L11_2 = A2_2 / A3_2
      L11_2 = L11_2 * 100
      L10_2 = L10_2(L11_2)
      L8_2 = L10_2
    end
    L10_2 = L8_2
    L11_2 = L6_2
    L12_2 = "#ffffff"
    L6_2 = L10_2 .. L11_2 .. L12_2
    L10_2 = L9_2
    L11_2 = L7_2
    L12_2 = "#ffffff"
    L7_2 = L10_2 .. L11_2 .. L12_2
  end
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L11_2 = L4_2
  L12_2 = ".advice."
  L13_2 = A1_2
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L9_2.curr = L6_2
  L9_2.max = L7_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L5_2.caption = L8_2
end

L11_1.setup_caption = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L1_2 = L1_2.unit_type
  L2_2 = L2_1.unit_type
  L2_2 = L2_2.pet
  if L1_2 == L2_2 then
    L1_2 = A0_2.hero
    L1_2 = L1_2.level
    L2_2 = L5_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.user
    L3_2 = L2_2
    L2_2 = L2_2.get_pet_level_limit
    L2_2 = L2_2(L3_2)
    L4_2 = A0_2
    L3_2 = A0_2.setup_caption
    L5_2 = "lvlup"
    L6_2 = L1_2
    L7_2 = L2_2
    L3_2(L4_2, L5_2, L6_2, L7_2)
  else
    L1_2 = A0_2.hero
    L1_2 = L1_2.unit_type
    L2_2 = L2_1.unit_type
    L2_2 = L2_2.titan
    if L1_2 == L2_2 then
      L1_2 = A0_2.hero
      L1_2 = L1_2.level
      L2_2 = A0_2.hero
      L2_2 = L2_2.hero_model
      L4_2 = L2_2
      L3_2 = L2_2.max_level
      L3_2 = L3_2(L4_2)
      L5_2 = A0_2
      L4_2 = A0_2.setup_caption
      L6_2 = "lvlup"
      L7_2 = L1_2
      L8_2 = L3_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
    else
      L1_2 = A0_2.hero
      L1_2 = L1_2.level
      L2_2 = L3_1.team_levels
      L2_2 = L2_2.by_level
      L3_2 = L5_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.user
      L3_2 = L3_2.team
      L3_2 = L3_2.level
      L2_2 = L2_2[L3_2]
      L2_2 = L2_2.max_hero_level
      L4_2 = A0_2
      L3_2 = A0_2.setup_caption
      L5_2 = "lvlup"
      L6_2 = L1_2
      L7_2 = L2_2
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
  end
end

L11_1.check_lvlup = L12_1

function L12_1(A0_2)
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
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_items_count
  L4_2 = L1_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = nil
  L4_2 = A0_2.hero
  L4_2 = L4_2.unit_type
  L5_2 = L2_1.unit_type
  L5_2 = L5_2.pet
  if L4_2 == L5_2 then
    L4_2 = L3_1.pets_evolve_levels
    L4_2 = L4_2.by_id
    L5_2 = A0_2.hero
    L5_2 = L5_2.stars
    L5_2 = L5_2 + 1
    L3_2 = L4_2[L5_2]
  else
    L4_2 = A0_2.hero
    L4_2 = L4_2.unit_type
    L5_2 = L2_1.unit_type
    L5_2 = L5_2.titan
    if L4_2 == L5_2 then
      L4_2 = L3_1.titans_evolve_levels
      L4_2 = L4_2.by_id
      L5_2 = A0_2.hero
      L5_2 = L5_2.stars
      L5_2 = L5_2 + 1
      L3_2 = L4_2[L5_2]
    else
      L4_2 = L3_1.evolve_levels
      L4_2 = L4_2.by_id
      L5_2 = A0_2.hero
      L5_2 = L5_2.stars
      L5_2 = L5_2 + 1
      L3_2 = L4_2[L5_2]
    end
  end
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

L11_1.check_evolve = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.hero
  L1_2 = L1_2.unit_type
  L2_2 = L2_1.unit_type
  L2_2 = L2_2.pet
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.hide_block
    L3_2 = "improve"
    L1_2(L2_2, L3_2)
    return
  end
  L1_2 = A0_2.hero
  L1_2 = L1_2.unit_type
  L2_2 = L2_1.unit_type
  L2_2 = L2_2.titan
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.hide_block
    L3_2 = "improve"
    L1_2(L2_2, L3_2)
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.unit_check_improve_skills
  L3_2 = A0_2.hero
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.disable_block
    L3_2 = "improve"
    L1_2(L2_2, L3_2)
  end
  L1_2 = L3_1.skill_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.groups
  L2_2 = A0_2.hero
  L2_2 = L2_2.rank
  L3_2 = L3_1.team_levels
  L3_2 = L3_2.by_level
  L4_2 = L5_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.max_hero_level
  L4_2 = 0
  L5_2 = 0
  L6_2 = 1
  L7_2 = #L1_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L1_2[L9_2]
    L11_2 = L10_2.unlock
    if L2_2 >= L11_2 then
      L11_2 = L10_2.skill_id
      L12_2 = A0_2.hero
      L12_2 = L12_2.hero_model
      L12_2 = L12_2.def
      L12_2 = L12_2.basic_skill
      L12_2 = L12_2.id
      if L11_2 ~= L12_2 then
        L4_2 = L4_2 + 1
        L11_2 = A0_2.hero
        L11_2 = L11_2.hero_model
        L12_2 = L11_2
        L11_2 = L11_2.get_skill_level
        L13_2 = L9_2
        L11_2 = L11_2(L12_2, L13_2)
        if L3_2 <= L11_2 then
          L5_2 = L5_2 + 1
        end
      end
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.setup_caption
  L8_2 = "improve"
  L9_2 = L4_2 - L5_2
  L10_2 = L4_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L11_1.check_improve_skills = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.hero
  L1_2 = L1_2.unit_type
  L2_2 = L2_1.unit_type
  L2_2 = L2_2.pet
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.check_wear_equip_pet
    L1_2(L2_2)
  else
    L1_2 = A0_2.hero
    L1_2 = L1_2.unit_type
    L2_2 = L2_1.unit_type
    L2_2 = L2_2.titan
    if L1_2 == L2_2 then
      L2_2 = A0_2
      L1_2 = A0_2.check_wear_equip_titan
      L1_2(L2_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2.check_wear_equip_hero
      L1_2(L2_2)
    end
  end
end

L11_1.check_wear_equip = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L1_2 = A0_2.unit_check_wear_equip
  L3_2 = A0_2.hero
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.disable_block
    L3_2 = "wear"
    L1_2(L2_2, L3_2)
  end
  L1_2 = 0
  L2_2 = 0
  L3_2 = A0_2.hero
  L3_2 = L3_2.hero_model
  L4_2 = L3_2
  L3_2 = L3_2.get_equip_info
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = 6
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = "equip"
    L9_2 = L7_2
    L10_2 = "_id"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = L3_2[L8_2]
    L10_2 = A0_2.hero
    L10_2 = L10_2.hero_model
    L11_2 = L10_2
    L10_2 = L10_2.get_equip_id
    L12_2 = L7_2
    L10_2 = L10_2(L11_2, L12_2)
    if L9_2 and L9_2 ~= 0 then
      if L10_2 == 0 then
        L11_2 = L5_1.instance
        L11_2 = L11_2.available
        L12_2 = L11_2
        L11_2 = L11_2.get_equip_info
        L13_2 = L9_2
        L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
        if L11_2 or L12_2 or L13_2 then
          L14_2 = L3_1.items
          L14_2 = L14_2.by_id
          L14_2 = L14_2[L9_2]
          L15_2 = L14_2.level
          L16_2 = A0_2.hero
          L16_2 = L16_2.level
          if L15_2 <= L16_2 then
            L1_2 = L1_2 + 1
          end
        end
      else
        L1_2 = L1_2 + 1
        L2_2 = L2_2 + 1
      end
    end
  end
  if L2_2 == L1_2 then
    L5_2 = A0_2
    L4_2 = A0_2.disable_block
    L6_2 = "wear"
    L4_2(L5_2, L6_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.setup_caption
  L6_2 = "wear"
  L7_2 = L1_2 - L2_2
  L8_2 = L1_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L11_1.check_wear_equip_hero = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = A0_2
  L1_2 = A0_2.unit_check_wear_equip
  L3_2 = A0_2.hero
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.disable_block
    L3_2 = "wear"
    L1_2(L2_2, L3_2)
  end
  L1_2 = L3_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L5_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_all_pets_stones
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.pet_fragments
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.stone_id
    L10_2 = L1_2.soul_stone_id
    if L9_2 ~= L10_2 then
      L9_2 = L8_2.amount
      L3_2 = L3_2 + L9_2
    end
  end
  L4_2 = A0_2.hero
  L4_2 = L4_2.hero_model
  L5_2 = 0
  L6_2 = 0
  L7_2 = 0
  L9_2 = L4_2
  L8_2 = L4_2.get_equip_info
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L10_2 = 1
  L11_2 = 6
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = "equip"
    L15_2 = L13_2
    L16_2 = "_id"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L15_2 = L8_2[L14_2]
    if L15_2 and L15_2 ~= 0 then
      L17_2 = L4_2
      L16_2 = L4_2.get_equip_level
      L18_2 = L13_2
      L16_2 = L16_2(L17_2, L18_2)
      L18_2 = L4_2
      L17_2 = L4_2.get_equip_max_level
      L17_2 = L17_2(L18_2)
      L5_2 = L5_2 + 1
      if L16_2 < L17_2 then
        L19_2 = L4_2
        L18_2 = L4_2.get_equip_max_exp
        L20_2 = L13_2
        L18_2 = L18_2(L19_2, L20_2)
        L20_2 = L4_2
        L19_2 = L4_2.get_equip_exp
        L21_2 = L13_2
        L19_2 = L19_2(L20_2, L21_2)
        L20_2 = math
        L20_2 = L20_2.max
        L21_2 = L18_2 - L19_2
        L22_2 = 0
        L20_2 = L20_2(L21_2, L22_2)
        L21_2 = table
        L21_2 = L21_2.insert
        L22_2 = L9_2
        L23_2 = L20_2
        L21_2(L22_2, L23_2)
      else
        L6_2 = L6_2 + 1
      end
    end
  end
  L10_2 = next
  L11_2 = L9_2
  L10_2 = L10_2(L11_2)
  if L10_2 then
    L10_2 = table
    L10_2 = L10_2.sort
    L11_2 = L9_2
    L10_2(L11_2)
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L3_2 = L3_2 - L14_2
      if 0 <= L3_2 then
        L7_2 = L7_2 + 1
      end
    end
  end
  if L6_2 == L5_2 then
    L11_2 = A0_2
    L10_2 = A0_2.disable_block
    L12_2 = "wear"
    L10_2(L11_2, L12_2)
  end
  L11_2 = A0_2
  L10_2 = A0_2.setup_caption
  L12_2 = "wear"
  L13_2 = L7_2
  L14_2 = L5_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
end

L11_1.check_wear_equip_pet = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2
  L1_2 = A0_2.unit_check_wear_equip
  L3_2 = A0_2.hero
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.disable_block
    L3_2 = "wear"
    L1_2(L2_2, L3_2)
  end
  L1_2 = L3_1.units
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
    L14_2 = L3_1.titans_items
    L14_2 = L14_2.by_id
    L14_2 = L14_2[L13_2]
    L15_2 = L14_2.level
    L16_2 = A0_2.hero
    L16_2 = L16_2.level
    if L15_2 <= L16_2 then
      L4_2 = L4_2 + 1
    end
    L16_2 = L2_2
    L15_2 = L2_2.get_curr_equip_id
    L17_2 = L11_2
    L15_2 = L15_2(L16_2, L17_2)
    if L15_2 then
      L3_2 = L3_2 + 1
    else
      L16_2 = L14_2.level
      L17_2 = A0_2.hero
      L17_2 = L17_2.level
      if L16_2 <= L17_2 then
        L16_2 = L5_1.instance
        L16_2 = L16_2.available
        L17_2 = L16_2
        L16_2 = L16_2.get_titan_equip_info
        L18_2 = L13_2
        L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
        if L16_2 or L17_2 then
          L5_2 = L5_2 + 1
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

L11_1.check_wear_equip_titan = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.hero
  L1_2 = L1_2.unit_type
  L2_2 = L2_1.unit_type
  L2_2 = L2_2.pet
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.hide_block
    L3_2 = "enchant"
    L1_2(L2_2, L3_2)
    return
  end
  L1_2 = A0_2.hero
  L1_2 = L1_2.unit_type
  L2_2 = L2_1.unit_type
  L2_2 = L2_2.titan
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.check_titan_enchant
    L1_2(L2_2)
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.unit_check_enchant
  L3_2 = A0_2.hero
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.disable_block
    L3_2 = "enchant"
    L1_2(L2_2, L3_2)
  end
  L1_2 = 0
  L2_2 = 0
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "enhance"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = 1
    L4_2 = 6
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = A0_2.hero
      L7_2 = L7_2.hero_model
      L8_2 = L7_2
      L7_2 = L7_2.get_equip_id
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 ~= 0 then
        L8_2 = L4_1.getTotalExp
        L9_2 = L7_2
        L8_2 = L8_2(L9_2)
        if 0 < L8_2 then
          L1_2 = L1_2 + 1
          L9_2 = A0_2.hero
          L9_2 = L9_2.hero_model
          L10_2 = L9_2
          L9_2 = L9_2.get_equip_exp
          L11_2 = L6_2
          L9_2 = L9_2(L10_2, L11_2)
          if L8_2 <= L9_2 then
            L2_2 = L2_2 + 1
          end
        end
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.setup_caption
  L5_2 = "enchant"
  L6_2 = L1_2 - L2_2
  L7_2 = L1_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L11_1.check_enchant = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
      elseif L12_2 == "max_star" then
        L3_2 = L3_2 + 1
      end
    end
  end
  if L3_2 == L2_2 then
    L7_2 = A0_2
    L6_2 = A0_2.disable_block
    L8_2 = "enchant"
    L6_2(L7_2, L8_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.setup_caption
  L8_2 = "enchant"
  L9_2 = L2_2 - L3_2
  L10_2 = L2_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L11_1.check_titan_enchant = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.hero_index = A1_2
  L2_2 = A0_2.team
  L2_2 = L2_2[A1_2]
  L3_2 = L3_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = nil
  L5_2 = L3_2.unit_type
  L6_2 = L2_1.unit_type
  L6_2 = L6_2.pet
  if L5_2 == L6_2 then
    L5_2 = L5_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.pets
    L4_2 = L5_2[L2_2]
  else
    L5_2 = L3_2.unit_type
    L6_2 = L2_1.unit_type
    L6_2 = L6_2.titan
    if L5_2 == L6_2 then
      L5_2 = L5_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.titans
      L4_2 = L5_2[L2_2]
    else
      L5_2 = L5_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.heroes
      L4_2 = L5_2[L2_2]
    end
  end
  L5_2 = {}
  L5_2.id = L2_2
  L6_2 = L4_2.stars
  L5_2.stars = L6_2
  L6_2 = L4_2.rank
  L5_2.rank = L6_2
  L6_2 = L4_2.level
  L5_2.level = L6_2
  L6_2 = L4_2.exp
  L5_2.exp = L6_2
  L5_2.hero_model = L4_2
  L6_2 = L3_2.unit_type
  L5_2.unit_type = L6_2
  A0_2.hero = L5_2
end

L11_1.select_hero = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.select_hero
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_header
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_advices
  L2_2(L3_2)
end

L11_1.setup_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.hero_index
  L1_2 = L1_2 - 1
  if L1_2 < 1 then
    L2_2 = A0_2.team
    L1_2 = #L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L11_1.on_window_prev_pressed = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.hero_index
  L1_2 = L1_2 + 1
  L2_2 = A0_2.team
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L11_1.on_window_next_pressed = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.opened_from_hero_modal
  if L3_2 then
    A0_2.pointer = A2_2
    return
  end
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.open_hero_info
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.open_hero_info = L12_1
return L11_1
