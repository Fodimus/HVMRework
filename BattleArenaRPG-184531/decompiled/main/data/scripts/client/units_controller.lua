local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.pet"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.titan"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.pet"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.titan"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.context"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.common"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.hero_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.pet_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.titan_cell"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.hire_hero.hire_hero_modal"
L13_1 = L13_1(L14_1)
L14_1 = {}

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.unit_type
  L1_2 = L1_2.pet
  if A0_2 == L1_2 then
    L1_2 = L1_1
    L2_2 = L4_1
    return L1_2, L2_2
  else
    L1_2 = L7_1.unit_type
    L1_2 = L1_2.titan
    if A0_2 == L1_2 then
      L1_2 = L2_1
      L2_2 = L5_1
      return L1_2, L2_2
    else
      L1_2 = L0_1
      L2_2 = L3_1
      return L1_2, L2_2
    end
  end
end

L14_1.get_model_class = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  L4_2 = L6_1.units
  L4_2 = L4_2.by_id
  L5_2 = A0_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L14_1.get_model_class
  L6_2 = L4_2.unit_type
  L5_2, L6_2 = L5_2(L6_2)
  L7_2 = {}
  L8_2 = A0_2.id
  L7_2.id = L8_2
  L8_2 = A0_2.stars
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.stars = L8_2
  L8_2 = A0_2.rank
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.rank = L8_2
  L8_2 = A0_2.level
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.level = L8_2
  L8_2 = A0_2.is_dead
  if not L8_2 then
    L8_2 = false
  end
  L7_2.is_dead = L8_2
  L8_2 = A0_2.exp
  if not L8_2 then
    L8_2 = 0
  end
  L7_2.exp = L8_2
  L7_2.owner = A1_2
  L8_2 = A0_2.relics_chain
  L7_2.relics_chain = L8_2
  L8_2 = A0_2.relics_slots
  L7_2.relics_slots = L8_2
  L8_2 = L3_2.reused
  if L8_2 then
    L8_2 = A0_2.hp_percent
    if L8_2 then
      goto lbl_54
    end
    L8_2 = 0
    if L8_2 then
      goto lbl_54
    end
  end
  L8_2 = nil
  ::lbl_54::
  L7_2.hp_percent = L8_2
  L8_2 = L3_2.reused
  if L8_2 then
    L8_2 = A0_2.mp_percent
    if L8_2 then
      goto lbl_65
    end
    L8_2 = 0
    if L8_2 then
      goto lbl_65
    end
  end
  L8_2 = nil
  ::lbl_65::
  L7_2.mp_percent = L8_2
  L8_2 = L4_2.unit_type
  L7_2.unit_type = L8_2
  L8_2 = L5_2.set_full_fields
  L9_2 = L7_2
  L10_2 = A0_2
  L8_2(L9_2, L10_2)
  L8_2 = setmetatable
  L9_2 = L7_2
  L10_2 = {}
  L10_2.__index = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = nil
  L10_2 = L3_2.need_gs
  if L10_2 then
    L10_2 = A1_2 or L10_2
    if A1_2 then
      L10_2 = A1_2.level
    end
    if L10_2 and L10_2 == 0 then
      L10_2 = nil
    end
    L11_2 = L5_2.get_ideal
    L12_2 = L8_2.id
    L13_2 = L10_2 or L13_2
    if not L10_2 then
      L13_2 = L8_2.level
    end
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L8_1.instance
    L13_2 = L12_2
    L12_2 = L12_2.server_time
    L12_2 = L12_2(L13_2)
    L11_2.selected_at = L12_2
    L12_2 = L6_2
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    L13_2 = {}
    L14_2 = L12_2.gs
    L13_2.max_gs = L14_2
    L9_2 = L13_2
  end
  L10_2 = L8_2
  L11_2 = L9_2
  return L10_2, L11_2
end

L14_1.set_full_fields = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.unit_type
    if not L8_2 then
      L9_2 = L6_1.units
      L9_2 = L9_2.by_id
      L10_2 = L7_2.id
      L9_2 = L9_2[L10_2]
      L8_2 = L9_2.unit_type
    end
    L9_2 = L9_1.is_element_in_table
    L10_2 = A1_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  return L2_2
end

L14_1.filter_by_unit_type = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L14_1.filter_by_unit_type
  L2_2 = A0_2
  L3_2 = {}
  L4_2 = L7_1.unit_type
  L4_2 = L4_2.hero
  L5_2 = L7_1.unit_type
  L5_2 = L5_2.mercenary
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  return L1_2(L2_2, L3_2)
end

L14_1.filter_heroes = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L1_2 = assert
  L2_2 = A0_2.units
  L1_2 = L1_2(L2_2)
  L2_2 = assert
  L3_2 = A0_2.container
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.flags
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L3_2.mirror
  if L4_2 == nil then
    L5_2 = L2_2
    L4_2 = L2_2.getUserString
    L6_2 = "mirror"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2 = L4_2 == "true"
    L3_2.mirror = L4_2
  end
  L4_2 = L3_2.mirror
  L5_2 = A0_2.space
  if not L5_2 then
    L5_2 = tonumber
    L7_2 = L2_2
    L6_2 = L2_2.getUserString
    L8_2 = "space"
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L6_2(L7_2, L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
    if not L5_2 then
      L5_2 = 0
    end
  end
  L6_2 = assert
  L7_2 = A0_2.hero_layout
  L6_2 = L6_2(L7_2)
  L7_2 = assert
  L8_2 = A0_2.pet_layout
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.titan_layout
  L9_2 = A0_2.setup_item
  if not L9_2 then
    L9_2 = L14_1.fill_layout
  end
  L10_2 = A0_2.start_pos_x
  if not L10_2 then
    L10_2 = 0
  end
  L11_2 = A0_2.pos_y
  if not L11_2 then
    L11_2 = 0
  end
  L12_2 = 0
  L13_2 = {}
  L14_2 = A0_2.multy
  if not L14_2 then
    L15_2 = #L1_2
    if L15_2 <= 5 then
      L15_2 = 4
      if L15_2 then
        goto lbl_65
        L14_2 = L15_2 or L14_2
      end
    end
    L14_2 = 5
  end
  ::lbl_65::
  L15_2 = ipairs
  L16_2 = L1_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = L6_1.units
    L20_2 = L20_2.by_id
    L21_2 = L19_2.id
    L20_2 = L20_2[L21_2]
    L21_2 = L20_2.unit_type
    L22_2 = L7_1.unit_type
    L22_2 = L22_2.pet
    L21_2 = L21_2 == L22_2
    L22_2 = L20_2.unit_type
    L23_2 = L7_1.unit_type
    L23_2 = L23_2.titan
    L22_2 = L22_2 == L23_2
    L23_2 = not L21_2 and L23_2
    L24_2 = L6_2
    if L22_2 then
      L24_2 = L8_2
    elseif L21_2 then
      L24_2 = L7_2
    end
    if L24_2 then
      L25_2 = MyGUI
      L25_2 = L25_2.LayoutManager
      L25_2 = L25_2.getInstancePtr
      L25_2 = L25_2()
      L26_2 = L25_2
      L25_2 = L25_2.loadLayout
      L27_2 = L24_2
      L28_2 = ""
      L29_2 = L2_2
      L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
      L25_2 = L25_2[1]
      L26_2 = L25_2.width
      if L18_2 == 1 then
        if not L4_2 then
          L27_2 = -L26_2
          L12_2 = L27_2 - L5_2
          L27_2 = L26_2 + L5_2
          L10_2 = L14_2 * L27_2
        else
          L12_2 = L26_2 + L5_2
        end
      end
      L27_2 = MyGUI
      L27_2 = L27_2.IntPoint
      L28_2 = L10_2
      L29_2 = L11_2
      L27_2 = L27_2(L28_2, L29_2)
      L25_2.position = L27_2
      L10_2 = L10_2 + L12_2
      L27_2 = L9_2
      L28_2 = L25_2
      L29_2 = L19_2
      L30_2 = L3_2
      L27_2(L28_2, L29_2, L30_2)
      L27_2 = A0_2.on_unit_click
      if L27_2 then
        L27_2 = type
        L28_2 = A0_2.on_unit_click
        L27_2 = L27_2(L28_2)
        if L27_2 == "string" then
          L27_2 = A0_2.on_unit_click
          if L27_2 == "default" then
            L28_2 = L25_2
            L27_2 = L25_2.eventMouseButtonClick
            
            function L29_2(A0_3)
              local L1_3, L2_3, L3_3, L4_3, L5_3
              L1_3 = L23_2
              if L1_3 then
                L1_3 = L14_1.filter_by_unit_type
                L2_3 = L1_2
                L3_3 = {}
                L4_3 = L7_1.unit_type
                L4_3 = L4_3.hero
                L5_3 = L7_1.unit_type
                L5_3 = L5_3.mercenary
                L3_3[1] = L4_3
                L3_3[2] = L5_3
                L1_3 = L1_3(L2_3, L3_3)
                L2_3 = L13_1
                L3_3 = L1_3
                L4_3 = L19_2.id
                L2_3 = L2_3(L3_3, L4_3)
                L3_3 = L2_3
                L2_3 = L2_3.show
                L4_3 = {}
                L4_3.mute = true
                L2_3(L3_3, L4_3)
              else
                L1_3 = L21_2
                if L1_3 then
                  L1_3 = L14_1.filter_by_unit_type
                  L2_3 = L1_2
                  L3_3 = {}
                  L4_3 = L7_1.unit_type
                  L4_3 = L4_3.pet
                  L3_3[1] = L4_3
                  L1_3 = L1_3(L2_3, L3_3)
                  L2_3 = require
                  L3_3 = "window.hire_hero.hire_pet_modal"
                  L2_3 = L2_3(L3_3)
                  L3_3 = L2_3
                  L4_3 = L1_3
                  L5_3 = L19_2.id
                  L3_3 = L3_3(L4_3, L5_3)
                  L4_3 = L3_3
                  L3_3 = L3_3.show
                  L5_3 = {}
                  L5_3.mute = true
                  L3_3(L4_3, L5_3)
                end
              end
            end
            
            L27_2(L28_2, L29_2)
        end
        else
          L28_2 = L25_2
          L27_2 = L25_2.eventMouseButtonClick
          
          function L29_2(A0_3)
            local L1_3, L2_3, L3_3
            L1_3 = A0_2.on_unit_click
            L2_3 = L19_2.id
            L3_3 = A0_3
            L1_3(L2_3, L3_3)
          end
          
          L27_2(L28_2, L29_2)
        end
      end
      L27_2 = table
      L27_2 = L27_2.insert
      L28_2 = L13_2
      L29_2 = {}
      L29_2.layout = L25_2
      L29_2.unit = L19_2
      L27_2(L28_2, L29_2)
    end
  end
  return L13_2
end

L14_1.setup_units_panel = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit_type
  if not L4_2 then
    L5_2 = L6_1.units
    L5_2 = L5_2.by_id
    L6_2 = A1_2.id
    L5_2 = L5_2[L6_2]
    L4_2 = L5_2.unit_type
  end
  L5_2 = L7_1.unit_type
  L5_2 = L5_2.pet
  L5_2 = L4_2 == L5_2
  L6_2 = L7_1.unit_type
  L6_2 = L6_2.titan
  L6_2 = L4_2 == L6_2
  L7_2 = L10_1
  if L5_2 then
    L7_2 = L11_1
  elseif L6_2 then
    L7_2 = L12_1
  end
  L8_2 = L7_2.fill_layout
  L9_2 = A0_2
  L10_2 = A1_2
  L11_2 = A2_2
  L8_2(L9_2, L10_2, L11_2)
  if A3_2 then
    L9_2 = A0_2
    L8_2 = A0_2.findWidget
    L10_2 = "hero_cell"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2
    L8_2 = L8_2.eventMouseButtonPressed
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A3_2
      L2_3 = A0_3
      L3_3 = L6_1.units
      L3_3 = L3_3.by_id
      L4_3 = A1_2.id
      L3_3 = L3_3[L4_3]
      L1_3(L2_3, L3_3)
    end
    
    L8_2(L9_2, L10_2)
  end
end

L14_1.fill_layout = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L14_1.fill_layout
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A1_2.unit_type
  if not L4_2 then
    L5_2 = L6_1.units
    L5_2 = L5_2.by_id
    L6_2 = A1_2.id
    L5_2 = L5_2[L6_2]
    L4_2 = L5_2.unit_type
  end
  L5_2 = L7_1.unit_type
  L5_2 = L5_2.pet
  L5_2 = L4_2 ~= L5_2
  if L5_2 then
    L6_2 = L10_1
    if L6_2 then
      goto lbl_29
    end
  end
  L6_2 = L11_1
  ::lbl_29::
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "hp_progress"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A1_2.is_dead
    if L8_2 then
      L8_2 = L6_2.set_dead
      L9_2 = A0_2
      L8_2(L9_2)
    else
      L8_2 = L6_2.set_alive
      L9_2 = A0_2
      L8_2(L9_2)
      L8_2 = A1_2.hp_percent
      L7_2.progressPosition = L8_2
    end
  end
end

L14_1.fill_layout_w_track = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L6_1.units
  L4_2 = L4_2.by_id
  L5_2 = A0_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.unit_type
  L6_2 = L7_1.unit_type
  L6_2 = L6_2.pet
  L5_2 = L5_2 == L6_2
  L6_2 = L4_2.unit_type
  L7_2 = L7_1.unit_type
  L7_2 = L7_2.titan
  L6_2 = L6_2 == L7_2
  if L5_2 then
    return A2_2
  elseif L6_2 then
    return A3_2
  end
  return A1_2
end

L14_1.choose_layout = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L6_1.units
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = L14_1.get_model_class
    L10_2 = L8_2.unit_type
    L9_2, L10_2 = L9_2(L10_2)
    L11_2 = L9_2.get_ideal
    L12_2 = L7_2.id
    L13_2 = A1_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L10_2
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    L12_2 = L12_2.gs
    L2_2 = L2_2 + L12_2
  end
  return L2_2
end

L14_1.calc_squad_max_gs = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_1.units
    L7_2 = L7_2.by_id
    L8_2 = L6_2.id
    L7_2 = L7_2[L8_2]
    L8_2 = L7_2.unit_type
    L9_2 = L7_1.unit_type
    L9_2 = L9_2.pet
    if L8_2 == L9_2 then
      L8_2 = L8_1.instance
      L8_2 = L8_2.available
      L9_2 = L8_2
      L8_2 = L8_2.get_pet_max_gs
      L10_2 = L6_2.id
      L8_2 = L8_2(L9_2, L10_2)
      L1_2 = L1_2 + L8_2
    else
      L8_2 = L8_1.instance
      L8_2 = L8_2.available
      L9_2 = L8_2
      L8_2 = L8_2.get_hero_max_gs
      L10_2 = L6_2.id
      L8_2 = L8_2(L9_2, L10_2)
      L1_2 = L1_2 + L8_2
    end
  end
  return L1_2
end

L14_1.calc_my_squad_max_gs = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 ~= "mercenary" then
      L7_2 = L6_1.units
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L6_2]
      L8_2 = L7_2.unit_type
      L9_2 = L7_1.unit_type
      L9_2 = L9_2.pet
      if L8_2 == L9_2 then
        L8_2 = L8_1.instance
        L8_2 = L8_2.model
        L8_2 = L8_2.pets
        L8_2 = L8_2[L6_2]
        L9_2 = L8_2
        L8_2 = L8_2.dump
        L8_2 = L8_2(L9_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      else
        L8_2 = L8_1.instance
        L8_2 = L8_2.model
        L8_2 = L8_2.heroes
        L8_2 = L8_2[L6_2]
        L9_2 = L8_2
        L8_2 = L8_2.dump
        L8_2 = L8_2(L9_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  return L1_2
end

L14_1.dump_team = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L6_1.units
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  L3_2 = L14_1.get_model_class
  L4_2 = L2_2.unit_type
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L3_2.normalize
  L6_2 = A0_2
  L7_2 = A1_2
  return L5_2(L6_2, L7_2)
end

L14_1.normalize_unit = L15_1
return L14_1
