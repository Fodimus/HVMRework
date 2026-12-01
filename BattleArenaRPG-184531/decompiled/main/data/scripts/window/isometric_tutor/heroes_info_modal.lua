local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.heroes_info.heroes_info_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.heroes_info.hero_not_opened_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.heroes_info.legend_hero_not_opened_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.isometric_tutor.hero_modal"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "heroes_info_tutor_modal"

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.tutorial
  L2_2 = L2_2.intro
  L3_2 = L1_2.isometric_tutorial
  L4_2 = L3_2
  L3_2 = L3_2.get_screenplay
  L5_2 = "team"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = A0_2.level
  if 0 < L4_2 then
    L4_2 = A0_2.id
    L4_2 = L3_2[L4_2]
    if L4_2 then
      L5_2 = L4_2.unlock
      if L5_2 then
        goto lbl_24
      end
    end
    L5_2 = 0
    ::lbl_24::
    if L4_2 then
      L6_2 = L4_2.show_step
      if L6_2 and L2_2 == L5_2 then
        L6_2 = L1_2.model
        L6_2 = L6_2.isometric_tutorial
        L6_2 = L6_2.config
        L6_2 = L6_2.step
        L7_2 = L4_2.show_step
        L7_2 = L6_2 >= L7_2
        return L7_2
    end
    else
      L6_2 = L2_2 >= L5_2
      return L6_2
    end
  end
  L4_2 = false
  return L4_2
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L4_1._heroes_with_stone
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2[1]
    L10_2 = A0_2
    L9_2 = A0_2.check_available_tag
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = L3_1.is_unit_active
      L10_2 = L8_2
      L11_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = L1_2.model
        L9_2 = L9_2.heroes
        L10_2 = L8_2.id
        L9_2 = L9_2[L10_2]
        L10_2 = L9_1
        L11_2 = L9_2
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L11_2 = A0_2
          L10_2 = A0_2.add_opened_hero
          L12_2 = L9_2.id
          L10_2(L11_2, L12_2)
        else
          L10_2 = L1_2.model
          L10_2 = L10_2.inventory
          L11_2 = L10_2
          L10_2 = L10_2.get_hero_drop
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
              L13_2 = L9_2.def
              L13_2 = L13_2.soul_stone
              if L13_2 then
                L14_2 = L8_2.get_level
                if L14_2 then
                  L14_2 = {}
                  L15_2 = L8_2.id
                  L14_2.id = L15_2
                  L14_2.need = L12_2
                  L14_2.have = L11_2
                  L15_2 = A0_2.not_opened_heroes_map
                  L16_2 = L14_2.id
                  L15_2[L16_2] = L14_2
                  L15_2 = L3_1.is_drop_unlocked
                  L16_2 = L8_2.id
                  L17_2 = L2_2
                  L15_2 = L15_2(L16_2, L17_2)
                  if not L15_2 then
                    L15_2 = table
                    L15_2 = L15_2.insert
                    L16_2 = A0_2.no_drop_heroes
                    L17_2 = L14_2
                    L15_2(L16_2, L17_2)
                  else
                    L15_2 = L3_1.is_legend
                    L16_2 = L8_2.id
                    L15_2 = L15_2(L16_2)
                    if L15_2 then
                      L15_2 = table
                      L15_2 = L15_2.insert
                      L16_2 = A0_2.not_opened_heroes
                      L17_2 = A0_2.legend_num
                      L16_2 = L16_2[L17_2]
                      L17_2 = L14_2
                      L15_2(L16_2, L17_2)
                    else
                      L15_2 = table
                      L15_2 = L15_2.insert
                      L16_2 = A0_2.not_opened_heroes
                      L17_2 = L8_2.get_level
                      L16_2 = L16_2[L17_2]
                      L17_2 = L14_2
                      L15_2(L16_2, L17_2)
                    end
                  end
              end
              else
                L14_2 = log
                L14_2 = L14_2.error
                L15_2 = "error incomplete hero"
                L16_2 = L8_2.id
                L17_2 = "chest level"
                L18_2 = L8_2.get_level
                L19_2 = "def"
                L20_2 = L13_2
                L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
              end
            end
          end
        end
      end
    end
  end
end

L8_1.fill_units_lists = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = nil
  L3_2 = L3_1.is_legend
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L6_1
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L3_2 = L5_1
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.hide_find_stones_btn
  L3_2(L4_2)
end

L8_1.show_not_opened_hero_window = L10_1

function L10_1(A0_2, A1_2)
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
  L3_2 = L7_1
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L8_1.show_opened_hero_info_window = L10_1
return L8_1
