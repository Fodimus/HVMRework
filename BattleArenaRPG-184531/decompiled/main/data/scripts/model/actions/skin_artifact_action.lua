local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.drop"
L4_1 = L4_1(L5_1)
L5_1 = L2_1.class
L6_1 = require
L7_1 = "model.actions.timetable_base"
L6_1, L7_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1)
L5_1.name = "skins_artifact_action"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.get_active_def_at
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.active_started_at
  if L4_2 ~= 0 then
    L5_2 = A0_2
    L4_2 = A0_2.get_local_time
    L6_2 = A0_2.active_started_at
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L6_2 = L5_1.baseclass
    L6_2 = L6_2.get_active_def_at
    L7_2 = A0_2
    L8_2 = A0_2.active_started_at
    L9_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if not L6_2 then
      return L3_2
    end
    L7_2 = A0_2.active_started_at
    L7_2 = A1_2 - L7_2
    L8_2 = L6_2.active_length
    if L7_2 < L8_2 then
      return L6_2
    end
  end
  return L3_2
end

L5_1.get_active_def_at = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.active_started_at
  if L3_2 ~= 0 then
    L4_2 = A0_2
    L3_2 = A0_2.get_local_time
    L5_2 = A0_2.active_started_at
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L5_1.baseclass
    L5_2 = L5_2.get_active_def_at
    L6_2 = A0_2
    L7_2 = A0_2.active_started_at
    L8_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L6_2 = A0_2.active_started_at
      L6_2 = A1_2 - L6_2
      L7_2 = L5_2.active_length
      if L6_2 < L7_2 then
        L6_2 = L1_1.artifact_action_state
        L6_2 = L6_2.active
        return L6_2
      end
    end
  end
  L3_2 = A0_2.silent_started_at
  if L3_2 ~= 0 then
    L3_2 = A2_2 or L3_2
    if not A2_2 then
      L3_2 = L5_1.baseclass
      L3_2 = L3_2.get_info
      L4_2 = A0_2
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
    end
    L4_2 = A0_2.silent_started_at
    L4_2 = A1_2 - L4_2
    L5_2 = L3_2.def
    L5_2 = L5_2.length
    if L4_2 < L5_2 then
      L4_2 = L1_1.artifact_action_state
      L4_2 = L4_2.silent
      return L4_2
    end
  end
  L3_2 = L1_1.artifact_action_state
  L3_2 = L3_2.disabled
  return L3_2
end

L5_1.get_action_state = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A2_2 then
    L3_2 = {}
    A2_2 = L3_2
    L3_2 = A0_2.free_skin_id
    if L3_2 ~= 0 then
      L3_2 = A0_2.rare_skin_id
      if L3_2 ~= 0 then
        L3_2 = A0_2.epic_skin_id
        if L3_2 ~= 0 then
          L3_2 = 0
          L4_2 = 0
          L5_2 = ipairs
          L6_2 = A1_2.skins
          L6_2 = L6_2.by_id_sorted
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L10_2 = {}
            L11_2 = L9_2.type
            L12_2 = L1_1.skin_types
            L12_2 = L12_2.rare
            if L11_2 == L12_2 then
              L11_2 = L9_2.donate_id
              L10_2.donate_id = L11_2
              L11_2 = A0_2.rare_skin_id
              L10_2.skin_id = L11_2
              L11_2 = L1_1.skin_types
              L11_2 = L11_2.rare
              L10_2.type = L11_2
              L3_2 = L9_2.skin_coins
              L10_2.skin_coins = L3_2
            else
              L11_2 = L9_2.type
              L12_2 = L1_1.skin_types
              L12_2 = L12_2.epic
              if L11_2 == L12_2 then
                L11_2 = L9_2.donate_id
                L10_2.donate_id = L11_2
                L11_2 = A0_2.epic_skin_id
                L10_2.skin_id = L11_2
                L11_2 = L1_1.skin_types
                L11_2 = L11_2.epic
                L10_2.type = L11_2
                L4_2 = L9_2.skin_coins
                L10_2.skin_coins = L4_2
              else
                L11_2 = L9_2.type
                L12_2 = L1_1.skin_types
                L12_2 = L12_2.none
                if L11_2 == L12_2 then
                  L11_2 = A0_2.free_donate_id
                  L10_2.donate_id = L11_2
                  L11_2 = A0_2.free_skin_id
                  L10_2.skin_id = L11_2
                  L11_2 = L0_1.skins
                  L11_2 = L11_2.by_id
                  L12_2 = A0_2.free_skin_id
                  L11_2 = L11_2[L12_2]
                  L12_2 = L11_2.type
                  L10_2.type = L12_2
                  L12_2 = L10_2.type
                  L13_2 = L1_1.skin_types
                  L13_2 = L13_2.rare
                  L12_2 = L3_2 or L12_2
                  if L12_2 ~= L13_2 or not L3_2 then
                    L12_2 = L4_2
                  end
                  L10_2.skin_coins = L12_2
                end
              end
            end
            L11_2 = table
            L11_2 = L11_2.insert
            L12_2 = A2_2
            L13_2 = L10_2
            L11_2(L12_2, L13_2)
          end
        end
      end
    end
  end
  return A2_2
end

L5_1.patch_sale_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L0_1.action_settings
  L3_2 = L3_2.skin_artifact_level_start
  if L2_2 < L3_2 then
    L2_2 = {}
    L2_2.active = false
    L3_2 = {}
    L2_2.def = L3_2
    L3_2 = A0_2.name
    L2_2.name = L3_2
    return L2_2
  end
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.def
  L5_2 = A0_2
  L4_2 = A0_2.get_action_state
  L6_2 = A1_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L2_2.sale_def
  L6_2 = L1_1.artifact_action_state
  L6_2 = L6_2.active
  if L4_2 == L6_2 then
    L6_2 = {}
    L7_2 = L3_2.name
    L6_2.name = L7_2
    L6_2.def = L3_2
    L6_2.sale_def = L5_2
    L6_2.mul = 1
    L6_2.active = true
    L7_2 = A0_2.active_started_at
    L6_2.start_at = L7_2
    L7_2 = A0_2.active_started_at
    L8_2 = L3_2.active_length
    L7_2 = L7_2 + L8_2
    L6_2.end_at = L7_2
    return L6_2
  else
    L6_2 = {}
    L7_2 = L3_2.name
    L6_2.name = L7_2
    L6_2.def = L3_2
    L6_2.mul = 1
    L6_2.sale_def = L5_2
    L6_2.active = false
    return L6_2
  end
end

L5_1.get_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.silent_started_at
  L4_2 = L2_2.start_at
  if L3_2 >= L4_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.silent_started_at
  L3_2 = A1_2 - L3_2
  L4_2 = L2_2.def
  L4_2 = L4_2.length
  if L3_2 < L4_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L0_1.action_settings
  L4_2 = L4_2.skin_artifact_level_start
  if L3_2 < L4_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.intro
  if L3_2 < 100 then
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L5_1.need_start = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.get_info
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "skins_artifact_action start"
  L6_2 = A1_2
  L7_2 = L3_2.start_at
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L3_2.start_at
  A0_2.silent_started_at = L4_2
  L4_2 = L2_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.random
  L6_2 = 1
  L7_2 = L0_1.action_settings
  L7_2 = L7_2.skin_artifact_max_chest_num
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2.chosen_chest = L4_2
  A0_2.opened_chests = 0
  A0_2.skin_donate = 0
  A0_2.epic_skin_id = 0
  A0_2.rare_skin_id = 0
  A0_2.free_skin_id = 0
  A0_2.free_donate_id = 0
end

L5_1.start = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.set_skins_info
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_used_recently
  L2_2(L3_2)
  A0_2.active_started_at = A1_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "skin artiact CHOSEN"
  L4_2 = A0_2.rare_skin_id
  L5_2 = A0_2.epic_skin_id
  L6_2 = A0_2.free_skin_id
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L5_1.start_active = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = nil
  L3_2 = nil
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2.def
  L6_2 = L6_2.skins
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L1_1.skin_types
    L11_2 = L11_2.rare
    if L10_2 == L11_2 then
      L2_2 = L9_2.donate_id
    else
      L10_2 = L9_2.type
      L11_2 = L1_1.skin_types
      L11_2 = L11_2.epic
      if L10_2 == L11_2 then
        L3_2 = L9_2.donate_id
      end
    end
  end
  L5_2 = L2_2
  L6_2 = L3_2
  return L5_2, L6_2
end

L5_1.get_donate_by_type = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = L0_1.skins
  L5_2 = L5_2.by_hero_id
  L5_2 = L5_2[A2_2]
  L6_2 = A1_2.model
  L6_2 = L6_2.heroes
  L6_2 = L6_2[A2_2]
  L7_2 = pairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.available_for_sale
    if L12_2 then
      L12_2 = L2_1.is_element_in_table
      L13_2 = A3_2
      L14_2 = L11_2.type
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L13_2 = L6_2
        L12_2 = L6_2.get_skin_level
        L14_2 = L11_2.id
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 == 0 or not A4_2 then
          L13_2 = L11_2.id
          return L13_2
        end
      end
    end
  end
end

L5_1.get_skin = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L2_2 = nil
  L3_2 = nil
  L4_2 = nil
  L5_2 = nil
  L6_2 = nil
  L7_2 = nil
  L8_2 = {}
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.get_context
  L9_2 = L9_2(L10_2)
  L10_2 = true
  L11_2 = L3_1.get_skin_variants
  L12_2 = L9_2
  L13_2 = A1_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L11_2.rare
  L13_2 = L11_2.epic
  L14_2 = L11_2.ex_rare
  L15_2 = L11_2.ex_epic
  L16_2 = L2_1.merge_unique_items
  L17_2 = L12_2
  L18_2 = L13_2
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L2_1.merge_unique_items
  L18_2 = L14_2
  L19_2 = L15_2
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = nil
  L19_2 = nil
  L21_2 = A0_2
  L20_2 = A0_2.get_donate_by_type
  L22_2 = A1_2
  L20_2, L21_2 = L20_2(L21_2, L22_2)
  L6_2 = L21_2
  L7_2 = L20_2
  L20_2 = #L13_2
  if 0 < L20_2 then
    L18_2 = L13_2
    L20_2 = log
    L20_2 = L20_2.debug
    L21_2 = "[skins_artifact] find epic in need"
    L20_2(L21_2)
  else
    L20_2 = #L15_2
    if 0 < L20_2 then
      L18_2 = L15_2
      L20_2 = log
      L20_2 = L20_2.debug
      L21_2 = "[skins_artifact] find epic in all user"
      L20_2(L21_2)
    else
      L20_2 = L3_1.get_skins_by_type
      L21_2 = L9_2
      L22_2 = A1_2
      L20_2 = L20_2(L21_2, L22_2)
      L8_2 = L20_2
      L18_2 = L8_2.epic
      L10_2 = false
      L20_2 = log
      L20_2 = L20_2.debug
      L21_2 = "[skins_artifact] find epic in random"
      L20_2(L21_2)
    end
  end
  L20_2 = L9_2.rand
  L21_2 = L20_2
  L20_2 = L20_2.random_element
  L22_2 = L18_2
  L20_2 = L20_2(L21_2, L22_2)
  L22_2 = A0_2
  L21_2 = A0_2.get_skin
  L23_2 = L9_2
  L24_2 = L20_2
  L25_2 = {}
  L26_2 = L1_1.skin_types
  L26_2 = L26_2.epic
  L25_2[1] = L26_2
  L26_2 = L10_2
  L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2)
  L2_2 = L21_2
  L21_2 = L2_1.remove
  L22_2 = L16_2
  L23_2 = L20_2
  L21_2(L22_2, L23_2)
  L21_2 = L2_1.remove
  L22_2 = L17_2
  L23_2 = L20_2
  L21_2(L22_2, L23_2)
  L21_2 = L2_1.remove
  L22_2 = L12_2
  L23_2 = L20_2
  L21_2(L22_2, L23_2)
  L21_2 = L2_1.remove
  L22_2 = L14_2
  L23_2 = L20_2
  L21_2(L22_2, L23_2)
  A0_2.epic_skin_id = L2_2
  L10_2 = true
  L21_2 = #L12_2
  if 0 < L21_2 then
    L19_2 = L12_2
    L21_2 = log
    L21_2 = L21_2.debug
    L22_2 = "[skins_artifact] find rare in need"
    L21_2(L22_2)
  else
    L21_2 = #L14_2
    if 0 < L21_2 then
      L19_2 = L14_2
      L21_2 = log
      L21_2 = L21_2.debug
      L22_2 = "[skins_artifact] find rare in all user"
      L21_2(L22_2)
    else
      L21_2 = L8_2.rare
      if not L21_2 then
        L21_2 = L3_1.get_skins_by_type
        L22_2 = L9_2
        L23_2 = A1_2
        L21_2 = L21_2(L22_2, L23_2)
        L8_2 = L21_2
      end
      L19_2 = L8_2.rare
      L21_2 = L2_1.remove
      L22_2 = L19_2
      L23_2 = L20_2
      L21_2(L22_2, L23_2)
      L10_2 = false
      L21_2 = log
      L21_2 = L21_2.debug
      L22_2 = "[skins_artifact] find rare in random"
      L21_2(L22_2)
    end
  end
  L21_2 = L9_2.rand
  L22_2 = L21_2
  L21_2 = L21_2.random_element
  L23_2 = L19_2
  L21_2 = L21_2(L22_2, L23_2)
  L23_2 = A0_2
  L22_2 = A0_2.get_skin
  L24_2 = L9_2
  L25_2 = L21_2
  L26_2 = {}
  L27_2 = L1_1.skin_types
  L27_2 = L27_2.rare
  L26_2[1] = L27_2
  L27_2 = L10_2
  L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2)
  L3_2 = L22_2
  L22_2 = L2_1.remove
  L23_2 = L16_2
  L24_2 = L21_2
  L22_2(L23_2, L24_2)
  L22_2 = L2_1.remove
  L23_2 = L17_2
  L24_2 = L21_2
  L22_2(L23_2, L24_2)
  A0_2.rare_skin_id = L3_2
  L10_2 = true
  L22_2 = nil
  L23_2 = #L16_2
  if 0 < L23_2 then
    L22_2 = L16_2
    L23_2 = log
    L23_2 = L23_2.debug
    L24_2 = "[skins_artifact] find free in need"
    L23_2(L24_2)
  else
    L23_2 = #L17_2
    if 0 < L23_2 then
      L22_2 = L17_2
      L23_2 = log
      L23_2 = L23_2.debug
      L24_2 = "[skins_artifact] find free in all user"
      L23_2(L24_2)
    else
      L23_2 = L8_2.free
      if not L23_2 then
        L23_2 = L3_1.get_skins_by_type
        L24_2 = L9_2
        L25_2 = A1_2
        L23_2 = L23_2(L24_2, L25_2)
        L8_2 = L23_2
      end
      L22_2 = L8_2.free
      L23_2 = L2_1.remove
      L24_2 = L22_2
      L25_2 = L21_2
      L23_2(L24_2, L25_2)
      L23_2 = L2_1.remove
      L24_2 = L22_2
      L25_2 = L20_2
      L23_2(L24_2, L25_2)
      L10_2 = false
      L23_2 = log
      L23_2 = L23_2.debug
      L24_2 = "[skins_artifact] find free in random"
      L23_2(L24_2)
    end
  end
  L23_2 = L9_2.rand
  L24_2 = L23_2
  L23_2 = L23_2.random_element
  L25_2 = L22_2
  L23_2 = L23_2(L24_2, L25_2)
  L25_2 = A0_2
  L24_2 = A0_2.get_skin
  L26_2 = L9_2
  L27_2 = L23_2
  L28_2 = {}
  L29_2 = L1_1.skin_types
  L29_2 = L29_2.rare
  L30_2 = L1_1.skin_types
  L30_2 = L30_2.epic
  L28_2[1] = L29_2
  L28_2[2] = L30_2
  L29_2 = L10_2
  L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2, L29_2)
  L4_2 = L24_2
  L24_2 = L0_1.skins
  L24_2 = L24_2.by_id
  L24_2 = L24_2[L4_2]
  L25_2 = L24_2.type
  L26_2 = L1_1.skin_types
  L26_2 = L26_2.rare
  L5_2 = L7_2 or L5_2
  if L25_2 ~= L26_2 or not L7_2 then
    L5_2 = L6_2
  end
  A0_2.free_skin_id = L4_2
  A0_2.free_donate_id = L5_2
end

L5_1.set_skins_info = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.rare_skin_id
  L2_2 = A0_2.epic_skin_id
  L3_2 = A0_2.free_skin_id
  L4_2 = A0_2.used_skins
  if L4_2 == 0 then
    L4_2 = L1_2
    L5_2 = ";"
    L6_2 = L2_2
    L7_2 = ";"
    L8_2 = L3_2
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
    A0_2.used_skins = L4_2
  else
    L4_2 = 1
    L5_2 = L1_2
    L6_2 = ";"
    L7_2 = L2_2
    L8_2 = ";"
    L9_2 = L3_2
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
    L6_2 = string
    L6_2 = L6_2.gmatch
    L7_2 = tostring
    L8_2 = A0_2.used_skins
    L7_2 = L7_2(L8_2)
    L8_2 = "([^;]+)"
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    for L9_2 in L6_2, L7_2, L8_2 do
      L10_2 = L0_1.action_settings
      L10_2 = L10_2.skin_artifact_recently_count
      L10_2 = L10_2 - 3
      if L4_2 >= L10_2 then
        break
      end
      L10_2 = L5_2
      L11_2 = ";"
      L12_2 = L9_2
      L5_2 = L10_2 .. L11_2 .. L12_2
      L4_2 = L4_2 + 1
    end
    A0_2.used_skins = L5_2
  end
end

L5_1.set_used_recently = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_action_state
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.artifact_action_state
  L3_2 = L3_2.silent
  L3_2 = L2_2 == L3_2
  return L3_2
end

L5_1.is_silent = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 0
  L2_2 = {}
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = tostring
  L5_2 = A0_2.used_skins
  L4_2 = L4_2(L5_2)
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L0_1.action_settings
    L7_2 = L7_2.skin_artifact_recently_count
    if L1_2 >= L7_2 then
      break
    end
    L7_2 = tonumber
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 ~= 0 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
    L1_2 = L1_2 + 1
  end
  return L2_2
end

L5_1.get_last_used_skins = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_used_skins
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L0_1.skins
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.hero_id
    if L9_2 == A1_2 then
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end

L5_1.was_used_recently = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.skin_donate
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = tonumber
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    if L6_2 ~= 0 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  return L1_2
end

L5_1.get_donate_skins = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.skin_donate
  if L2_2 == 0 then
    A0_2.skin_donate = A1_2
  else
    L2_2 = A1_2
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.skin_donate
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_2
      L8_2 = ";"
      L9_2 = L6_2
      L2_2 = L7_2 .. L8_2 .. L9_2
    end
    A0_2.skin_donate = L2_2
  end
end

L5_1.set_donate_skins = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2.sale_def
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.skin_id
    if L9_2 == A2_2 then
      return L7_2
    end
  end
end

L5_1.get_pack_id = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.data_storage
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "user"
  L7_2 = "skin_products"
  L8_2 = A2_2.args
  L8_2 = L8_2.product_id
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if L4_2 and 0 < L4_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A2_2.rewards
    L7_2 = {}
    L8_2 = L1_1.reward_type
    L8_2 = L8_2.skin
    L7_2.type = L8_2
    L7_2.id = L4_2
    L7_2.amount = 1
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.get_pack_id
    L7_2 = A3_2
    L8_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if not L5_2 then
      L6_2 = A2_2.throw
      L7_2 = "not found pack sale for skin "
      L8_2 = L4_2
      L7_2 = L7_2 .. L8_2
      L6_2(L7_2)
    end
    L7_2 = A0_2
    L6_2 = A0_2.set_donate_skins
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_info
    L8_2 = A3_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2 = L6_2.sale_def
    L7_2 = L6_2[L5_2]
    L8_2 = L7_2.skin_coins
    if 0 < L8_2 then
      L8_2 = L0_1.skin_unlocks
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L4_2]
      L9_2 = L4_1.currency_to_reward_type
      L10_2 = L8_2.currency
      L9_2 = L9_2(L10_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.rewards
      L12_2 = {}
      L12_2.type = L9_2
      L13_2 = L7_2.skin_coins
      L12_2.amount = L13_2
      L10_2(L11_2, L12_2)
    end
    L8_2 = A1_2.data_storage
    L9_2 = L8_2
    L8_2 = L8_2.set
    L10_2 = "user"
    L11_2 = "skin_products"
    L12_2 = A2_2.args
    L12_2 = L12_2.product_id
    L13_2 = 0
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  else
    L5_2 = A2_2.throw
    L6_2 = "Buy skin is not available for product "
    L7_2 = A2_2.args
    L7_2 = L7_2.product_id
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
end

L5_1.do_purchase = L6_1
return L5_1
