local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.pets.pet_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.pets.pet_not_opened_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.heroes_info.heroes_info_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.pets.not_opend_pets_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.pets.opend_pets_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.heroes_info.separator_cell"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L8_1
L12_1 = L12_1(L13_1)
L12_1.name = "pets_info_modal"

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = "all"
  L3_2 = "elf"
  L4_2 = "robot"
  L5_2 = "unholy"
  L6_2 = "dwarf"
  L7_2 = "ordu"
  L8_2 = "sea_guards"
  L9_2 = "beast"
  L10_2 = "hunter"
  L11_2 = "light"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L1_2[7] = L8_2
  L1_2[8] = L9_2
  L1_2[9] = L10_2
  L1_2[10] = L11_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/pets/pets_info_window.layout"
  L2_2 = {}
  A0_2.not_owner = L2_2
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.redraw_not_opened
  if L1_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2.model
    L2_2 = L2_2.inventory
    L3_2 = L1_2.model
    L3_2 = L3_2.pets
    L4_2 = A0_2.redraw_not_opened
    L3_2 = L3_2[L4_2]
    L5_2 = L2_2
    L4_2 = L2_2.get_hero_stones
    L6_2 = A0_2.redraw_not_opened
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L3_2
    L5_2 = L3_2.get_stones_for_open
    L5_2 = L5_2(L6_2)
    L6_2 = A0_2.not_opened_heroes_map
    L7_2 = A0_2.redraw_not_opened
    L6_2 = L6_2[L7_2]
    if not L6_2 or L4_2 >= L5_2 then
      L8_2 = A0_2
      L7_2 = A0_2.rebuild
      L7_2(L8_2)
      L7_2 = A0_2.container
      L8_2 = {}
      L9_2 = 0
      L10_2 = 0
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L7_2.scrollPos = L8_2
    end
    A0_2.redraw_not_opened = nil
  else
    L2_2 = A0_2
    L1_2 = A0_2.rebuild
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.check_red_dot_tab_visible
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_layouts
  L1_2(L2_2)
end

L12_1.on_show_modal = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.name
  if L2_2 == "pet_accepted" then
    L3_2 = A0_2
    L2_2 = A0_2.rebuild_and_update
    L2_2(L3_2)
  end
end

L12_1.process_event = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.pets
  L2_2 = L2_2[A1_2]
  L3_2 = L2_1.instance
  L3_2 = L3_2.available
  L4_2 = L3_2
  L3_2 = L3_2.get_pet_gs
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L4_2.id = A1_2
  L4_2.gs = L3_2
  L4_2.model = L2_2
  L6_2 = L2_2
  L5_2 = L2_2.have_owner
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A0_2.opened_heroes
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A0_2.not_owner
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L12_1.add_opened_pet = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.pets
  L2_2 = L2_2[A1_2]
  return L2_2
end

L12_1.get_model = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L1_1._pets_with_stone
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2[1]
    L10_2 = A0_2
    L9_2 = A0_2.check_available_tag
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 and L8_2 then
      L9_2 = L5_1.is_unit_active
      L10_2 = L8_2
      L11_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = L1_2.model
        L9_2 = L9_2.pets
        L10_2 = L8_2.id
        L9_2 = L9_2[L10_2]
        L11_2 = L9_2
        L10_2 = L9_2.is_unlocked
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L11_2 = A0_2
          L10_2 = A0_2.add_opened_pet
          L12_2 = L9_2.id
          L10_2(L11_2, L12_2)
        else
          L10_2 = L1_2.model
          L10_2 = L10_2.inventory
          L11_2 = L10_2
          L10_2 = L10_2.get_pet_drop
          L12_2 = L8_2.id
          L10_2 = L10_2(L11_2, L12_2)
          if 0 < L10_2 then
          else
            L10_2 = L1_2.model
            L10_2 = L10_2.inventory
            L12_2 = L10_2
            L11_2 = L10_2.get_items_count
            L13_2 = L6_2
            L11_2 = L11_2(L12_2, L13_2)
            L13_2 = L9_2
            L12_2 = L9_2.get_stones_for_open
            L12_2 = L12_2(L13_2)
            if L11_2 >= L12_2 then
              L13_2 = table
              L13_2 = L13_2.insert
              L14_2 = A0_2.can_be_opened_heroes
              L15_2 = {}
              L16_2 = L8_2.id
              L15_2.id = L16_2
              L13_2(L14_2, L15_2)
            else
              L13_2 = L8_2.get_level
              if L13_2 then
                L13_2 = {}
                L14_2 = L8_2.id
                L13_2.id = L14_2
                L13_2.need = L12_2
                L13_2.have = L11_2
                L14_2 = A0_2.not_opened_heroes_map
                L15_2 = L13_2.id
                L14_2[L15_2] = L13_2
                L14_2 = table
                L14_2 = L14_2.insert
                L15_2 = A0_2.not_opened_heroes
                L16_2 = L8_2.get_level
                L15_2 = L15_2[L16_2]
                L16_2 = L13_2
                L14_2(L15_2, L16_2)
              else
                L13_2 = log
                L13_2 = L13_2.error
                L14_2 = "error incomplete pet"
                L15_2 = L8_2.id
                L16_2 = "chest level"
                L17_2 = L8_2.get_level
                L18_2 = "def"
                L19_2 = L6_2
                L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
              end
            end
          end
        end
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = A0_2.not_owner
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.gs
    if not L2_3 then
      L2_3 = 0
    end
    L3_3 = A1_3.gs
    if not L3_3 then
      L3_3 = 0
    end
    L4_3 = A0_3.model
    L4_3 = L4_3.level
    L5_3 = A1_3.model
    L5_3 = L5_3.level
    L4_3 = L4_3 > L5_3
    return L4_3
  end
  
  L3_2(L4_2, L5_2)
end

L12_1.fill_units_lists = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  A0_2.not_owner = L1_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.rebuild
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.rebuild = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = next
  L2_2 = A0_2.not_owner
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = table
    L1_2 = L1_2.insert
    L2_2 = A0_2._items_list
    L3_2 = L11_1
    L4_2 = TRSTR
    L4_2 = L4_2["pets.no_owner"]
    L5_2 = nil
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L3_2(L4_2, L5_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L1_2 = math
    L1_2 = L1_2.floor
    L2_2 = A0_2.not_owner
    L2_2 = #L2_2
    L2_2 = L2_2 + 1
    L2_2 = L2_2 / 2
    L1_2 = L1_2(L2_2)
    L2_2 = 1
    L3_2 = L1_2
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L7_2 = A0_2
      L6_2 = A0_2.get_open_widget_class
      L6_2 = L6_2(L7_2)
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2._items_list
      L9_2 = L6_2
      L10_2 = A0_2
      L11_2 = {}
      L12_2 = A0_2.not_owner
      L13_2 = L5_2 * 2
      L13_2 = L13_2 - 1
      L12_2 = L12_2[L13_2]
      L13_2 = A0_2.not_owner
      L14_2 = L5_2 * 2
      L13_2 = L13_2[L14_2]
      L11_2[1] = L12_2
      L11_2[2] = L13_2
      L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L9_2(L10_2, L11_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  end
end

L12_1.after_opened_create = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L10_1
  return L1_2
end

L12_1.get_open_widget_class = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L9_1
  return L1_2
end

L12_1.get_not_open_widget_class = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.pets
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_stones_for_open
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.unlock_hero
  L5_2 = {}
  L5_2.hero_id = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.force_checker
    L7_2 = "new_pet"
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.rebuild_and_update
    L5_2(L6_2)
  else
    return
  end
  L5_2 = L4_1.spent_items_stat
  L6_2 = {}
  L7_2 = {}
  L8_2 = L2_2.def
  L8_2 = L8_2.soul_stone_id
  L7_2.id = L8_2
  L7_2.amount = L3_2
  L6_2[1] = L7_2
  L7_2 = {}
  L8_2 = "collect_pet"
  L9_2 = tostring
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L7_2.k1 = L9_2
  L7_2[1] = L8_2
  L5_2(L6_2, L7_2)
end

L12_1.unlock_hero = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L2_1.instance
  L3_2 = L3_2.available
  L4_2 = L3_2
  L3_2 = L3_2.is_smth_new_for_pet
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L12_1.get_equip_available_for_hero = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.has_skill_upgrade_for_pet
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.pets
  L4_2 = L4_2[A1_2]
  return L2_2(L3_2, L4_2)
end

L12_1.get_skill_update_for_pet = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L12_1.show_not_opened_hero_window = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.opened_heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = tonumber
    L11_2 = L7_2.id
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
  end
  L3_2 = ipairs
  L4_2 = A0_2.not_owner
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = tonumber
    L11_2 = L7_2.id
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
  end
  L3_2 = L6_1
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L12_1.show_opened_hero_info_window = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = ui_event_sound
  L4_2 = A0_2.container
  L5_2 = L4_2
  L4_2 = L4_2.getUserString
  L6_2 = "ClickSound"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.scrollToWidget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.show_opened_hero_info_window
  L5_2 = A2_2.id
  L3_2(L4_2, L5_2)
end

L12_1.on_opened_pet_click = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ui_event_sound
  L4_2 = A0_2.container
  L5_2 = L4_2
  L4_2 = L4_2.getUserString
  L6_2 = "ClickSound"
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.scrollToWidget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_stones
  L5_2 = A2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.pets
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_stones_for_open
  L5_2 = L5_2(L6_2)
  if L3_2 >= L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.process_open_hero
    L8_2 = A2_2.id
    L6_2(L7_2, L8_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.process_show_not_opened_hero
    L8_2 = A2_2.id
    L6_2(L7_2, L8_2)
  end
end

L12_1.on_not_opened_pet_click = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2.available_in_arena
  L3_2.level = A1_2
  L3_2[1] = L4_2
  return L2_2(L3_2)
end

L12_1.get_not_opened_separator_text = L13_1

function L13_1(A0_2)
  local L1_2
end

L12_1.create_bonus_damag_info = L13_1

function L13_1(A0_2)
  local L1_2
end

L12_1.update_bonus_damag_info = L13_1
return L12_1
