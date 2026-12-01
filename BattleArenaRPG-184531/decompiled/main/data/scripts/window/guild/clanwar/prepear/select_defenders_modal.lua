local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hero_choose.hero_choose_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.battle"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "clanwar_hero_choose"
L9_1 = 52

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "clanwar"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.layout = "ui/islands/islands_select_heroes_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  L2_2 = A1_2.slot
  A0_2._slot = L2_2
  L2_2 = A1_2.only_legend
  A0_2._only_legend = L2_2
  A0_2.is_resurrect_available = nil
  A0_2._has_dead = nil
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar
  L2_2 = L2_2.min_heroes_count
  L2_2 = L2_2()
  A0_2._min_heroes = L2_2
end

L8_1._init = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "mercenary"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2._only_legend
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2._resize_tabs
    L3_2 = 30
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "window_caption"
    L1_2 = L1_2(L2_2, L3_2)
    L3_2 = L1_2
    L2_2 = L1_2.changeWidgetSkin
    L4_2 = "nx_label_h2_autosize"
    L2_2(L3_2, L4_2)
    L2_2 = MyGUI
    L2_2 = L2_2.IntPoint
    L3_2 = 30
    L4_2 = 0
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.position = L2_2
    L2_2 = MyGUI
    L2_2 = L2_2.IntSize
    L3_2 = 420
    L4_2 = 26
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.size = L2_2
    L1_2.visible = true
    L2_2 = TRSTR
    L2_2 = L2_2["clanwar.wnd.legend_team"]
    L1_2.caption = L2_2
  end
end

L8_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L9_1
  return L1_2
end

L8_1.get_delegate_size = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = L4_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.get_used_defenders
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2._slot
    if L6_2 ~= L8_2 then
      L8_2 = ipairs
      L9_2 = L7_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L12_2.id
        L1_2[L13_2] = true
      end
    end
  end
  return L1_2
end

L8_1.get_used_defenders_map = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.clanwar
  L5_2 = A0_2
  L4_2 = A0_2.get_used_defenders_map
  L4_2 = L4_2(L5_2)
  L5_2 = pairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = tonumber
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L11_2 = L2_1.units
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = L2_1
      L13_2 = L12_2
      L12_2 = L12_2.is_hero_disabled
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L12_2 = true
        L13_2 = A0_2._only_legend
        if L13_2 then
          L13_2 = L7_1.is_premium
          L14_2 = L10_2
          L13_2 = L13_2(L14_2)
          L12_2 = L13_2
        end
        if L12_2 then
          L14_2 = L9_2
          L13_2 = L9_2.dump
          L13_2 = L13_2(L14_2)
          L13_2.id = L10_2
          L14_2 = L3_1.unit_type
          L14_2 = L14_2.hero
          L13_2.type = L14_2
          L14_2 = L11_2.position
          L13_2.position = L14_2
          L14_2 = L11_2.role
          L13_2.role = L14_2
          L13_2.def = L11_2
          L15_2 = A0_2
          L14_2 = A0_2.get_hero_gs
          L16_2 = L13_2
          L14_2 = L14_2(L15_2, L16_2)
          L13_2.gs = L14_2
          L14_2 = L13_2.gs
          L13_2.power = L14_2
          L14_2 = L2_2.available
          L15_2 = L14_2
          L14_2 = L14_2.get_hero_max_gs
          L16_2 = L10_2
          L14_2 = L14_2(L15_2, L16_2)
          L13_2.max_gs = L14_2
          L14_2 = L4_2[L10_2]
          L13_2.is_defender = L14_2
          L14_2 = L3_2.is_hero_available
          L15_2 = L13_2
          L14_2 = L14_2(L15_2)
          L14_2 = not L14_2
          L13_2.is_locked = L14_2
          L14_2 = L13_2.is_locked
          if not L14_2 then
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = A0_2.heroes
            L16_2 = L13_2
            L14_2(L15_2, L16_2)
          else
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = A0_2.heroes_not_available
            L16_2 = L13_2
            L14_2(L15_2, L16_2)
          end
        end
      end
    end
  end
end

L8_1.create_available_heroes = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.clanwar
  L5_2 = A0_2
  L4_2 = A0_2.get_used_defenders_map
  L4_2 = L4_2(L5_2)
  L5_2 = pairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = tonumber
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L11_2 = L2_1.units
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = L2_1
      L13_2 = L12_2
      L12_2 = L12_2.is_hero_disabled
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L13_2 = L9_2
        L12_2 = L9_2.dump
        L12_2 = L12_2(L13_2)
        L13_2 = L3_1.unit_type
        L13_2 = L13_2.pet
        L12_2.type = L13_2
        L13_2 = L11_2.position
        L12_2.position = L13_2
        L13_2 = L11_2.role
        L12_2.role = L13_2
        L13_2 = L2_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_pet_gs
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.gs = L13_2
        L13_2 = L12_2.gs
        L12_2.power = L13_2
        L12_2.def = L11_2
        L13_2 = L2_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_pet_max_gs
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.max_gs = L13_2
        L13_2 = L3_2.is_hero_available
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        L13_2 = not L13_2
        L12_2.is_locked = L13_2
        L13_2 = L4_2[L10_2]
        L12_2.is_defender = L13_2
        L13_2 = L12_2.is_locked
        if not L13_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A0_2.pets
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        else
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A0_2.pets_not_available
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
  end
end

L8_1.create_available_pets = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L8_1.setup_window_type = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.get_save_command
  L3_2 = A0_2._slot
  return L1_2(L2_2, L3_2)
end

L8_1.get_saved_squad = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.chosen_heroes = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_saved_squad
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.heroes_by_id
    L8_2 = L6_2.id
    L7_2 = L7_2[L8_2]
    if L7_2 then
      L8_2 = L7_2.type
      L9_2 = L3_1.unit_type
      L9_2 = L9_2.hero
      if L8_2 == L9_2 then
        L9_2 = A0_2
        L8_2 = A0_2.is_hero_locked
        L10_2 = L7_2
        L8_2 = L8_2(L9_2, L10_2)
        if not L8_2 then
          L7_2.is_chosen = true
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = A0_2.chosen_heroes
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
      end
    end
    elseif L7_2 then
      L8_2 = L7_2.type
      L9_2 = L3_1.unit_type
      L9_2 = L9_2.pet
      if L8_2 == L9_2 then
        A0_2.chosen_pet = L7_2
      end
    end
  end
  L2_2 = L6_1.sort_hero_list
  L3_2 = A0_2.chosen_heroes
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L8_1.load_saved_heroes = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_locked
  if L3_2 then
    L3_2 = A1_2.is_defender
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.on_hero_list_click
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  ::lbl_13::
end

L8_1.on_hero_list_click = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.is_defender
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["bastion.hero_choose.is_defender"]
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.is_locked
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["spaceport.min_hero_level_format"]
    L9_2 = L2_1.clanwar_settings
    L9_2 = L9_2.unit_min_level
    L7_2.level = L9_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L8_1.try_select_hero = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A1_2
  end
  L6_2 = A2_2
  L7_2 = {}
  L8_2 = A3_2 or L8_2
  if not A3_2 then
    L8_2 = A2_2.is_locked
    if not L8_2 then
      L8_2 = A2_2.is_defender
    end
  end
  L7_2.disabled = L8_2
  L4_2(L5_2, L6_2, L7_2)
end

L8_1.fill_hero = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.heroes_not_available
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.id
    if L6_2 then
      L6_2 = L5_2.type
      L7_2 = L3_1.unit_type
      L7_2 = L7_2.hero
      if L6_2 == L7_2 then
        L6_2 = A0_2.heroes_by_id
        L7_2 = L5_2.id
        L6_2[L7_2] = L5_2
      else
        L6_2 = L5_2.type
        L7_2 = L3_1.unit_type
        L7_2 = L7_2.mercenary
        if L6_2 == L7_2 then
          L6_2 = A0_2.heroes_by_id
          L6_2.mercenary = L5_2
        end
      end
    end
  end
  L1_2 = ipairs
  L2_2 = A0_2.pets_not_available
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.heroes_by_id
    L7_2 = L5_2.id
    L6_2[L7_2] = L5_2
  end
end

L8_1.fill_data = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A1_2[1]
    if L2_2 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.type
    L3_3 = L3_1.unit_type
    L3_3 = L3_3.mercenary
    if L2_3 == L3_3 then
      L2_3 = true
      return L2_3
    else
      L2_3 = A1_3.type
      L3_3 = L3_1.unit_type
      L3_3 = L3_3.mercenary
      if L2_3 == L3_3 then
        L2_3 = false
        return L2_3
      else
        L2_3 = A0_3.gs
        L3_3 = A1_3.gs
        L2_3 = L2_3 > L3_3
        return L2_3
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L8_1.sort_heroes = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_hero_level_format"]
  L4_2 = L2_1.clanwar_settings
  L4_2 = L4_2.unit_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L8_1.get_separator_text = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/hero_items.layout"
  return L1_2
end

L8_1.get_delegate_layout = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A0_2.chosen_heroes
    L2_2 = #L2_2
    L3_2 = A0_2._min_heroes
    if L2_2 < L3_2 then
      A1_2 = false
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = A1_2
end

L8_1.set_next_btn_enabled = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.stateSelected
  if L2_2 then
    L3_2 = {}
    L4_2 = ipairs
    L5_2 = A0_2.chosen_heroes
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L8_2.id
      L9_2(L10_2, L11_2)
    end
    A0_2._selected_heroes = L3_2
    L5_2 = A0_2
    L4_2 = A0_2.do_next
    L4_2(L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["clanwar.hero_choose.need_hero"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L8_1.on_next_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.copy
  L2_2 = A0_2._selected_heroes
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.chosen_pet
  if L2_2 then
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = L1_2
    L4_2 = A0_2.chosen_pet
    L4_2 = L4_2.id
    L2_2(L3_2, L4_2)
  end
  return L1_2
end

L8_1.get_choosed_defenders = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["bastion.hero_choose.is_defender"]
  return L1_2
end

L8_1.get_pet_defender_text = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_pets_level_format"]
  L4_2 = L2_1.clanwar_settings
  L4_2 = L4_2.unit_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L8_1.get_pet_loked_text = L10_1
return L8_1
