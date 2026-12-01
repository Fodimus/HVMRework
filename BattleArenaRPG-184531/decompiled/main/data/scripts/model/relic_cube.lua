local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L1_1.relic_cube_state
  L3_2 = L3_2.craft
  if A0_2 == L3_2 and A2_2 and A2_2 < A1_2 then
    L3_2 = L1_1.relic_cube_state
    L3_2 = L3_2.complete
    L4_2 = nil
    return L3_2, L4_2
  end
  L3_2 = A0_2
  L4_2 = A2_2
  return L3_2, L4_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.state
    L8_2 = L1_1.relic_cube_state
    L8_2 = L8_2.none
    if L7_2 ~= L8_2 then
      L7_2 = L6_2.next_at
      if L7_2 == 0 then
        L7_2 = nil
      end
      L8_2 = L6_2.level
      L9_2 = L4_1
      L10_2 = L6_2.state
      L11_2 = A1_2
      L12_2 = L7_2
      L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2, L12_2)
      return L8_2, L9_2, L10_2, L11_2, L12_2
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_current_level
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L3_1.get_active = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league_level
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.relic_cube_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[1]
  L4_2 = ipairs
  L5_2 = L2_1.relic_cube_levels
  L5_2 = L5_2.by_level_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.arena_level
    if L2_2 < L9_2 then
      break
    end
    L3_2 = L8_2
  end
  L4_2 = L3_2.level
  L5_2 = L1_1.relic_cube_state
  L5_2 = L5_2.none
  return L4_2, L5_2
end

L3_1.get_current_level = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.state
    L8_2 = L1_1.relic_cube_state
    L8_2 = L8_2.complete
    if L7_2 == L8_2 then
      L7_2 = true
      return L7_2
    else
      L7_2 = L6_2.state
      L8_2 = L1_1.relic_cube_state
      L8_2 = L8_2.craft
      if L7_2 == L8_2 then
        L7_2 = L6_2.next_at
        if L7_2 ~= 0 and A1_2 > L7_2 then
          L8_2 = true
          return L8_2
        end
      end
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.has_complete = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2[A1_2]
  L3_2 = L1_1.relic_cube_state
  L3_2 = L3_2.complete
  L2_2.state = L3_2
  L2_2.next_at = 0
end

L3_1.force_craft = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = math
  L2_2 = L2_2.ceil
  L3_2 = A1_2 ^ 0.73
  L3_2 = 0.07 * L3_2
  L2_2 = L2_2(L3_2)
  if L2_2 < 1 then
    L2_2 = 1
  end
  return L2_2
end

L3_1.get_force_price = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.exec_time
  L4_2 = A0_2[A1_2]
  L5_2 = L4_2.def
  L6_2 = L1_1.relic_cube_state
  L6_2 = L6_2.craft
  L4_2.state = L6_2
  L6_2 = L5_2.time
  L6_2 = L3_2 + L6_2
  L4_2.next_at = L6_2
  L4_2.converted = 0
  L7_2 = A0_2
  L6_2 = A0_2.generate_relic
  L8_2 = L5_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  return L5_2
end

L3_1.start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2[A1_2]
  L3_2 = L2_2.converted
  L3_2 = L3_2 == 0
  return L3_2
end

L3_1.change_avail = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2[A1_2]
  L4_2 = L3_2.def
  L3_2.converted = 1
  L6_2 = A0_2
  L5_2 = A0_2.generate_relic
  L7_2 = L4_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  return L4_2
end

L3_1.change = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A1_2.level
  L3_2 = A0_2[L3_2]
  L4_2 = L3_2.index
  L4_2 = L4_2 + 1
  L5_2 = A1_2.slots_list
  L6_2 = L3_2.first
  if L6_2 == 0 then
    L7_2 = A1_2.first_limit
    if L7_2 then
      L7_2 = A1_2.first_limit
      if L7_2 ~= 0 then
        L7_2 = A1_2.limit_quality
        if L7_2 then
          L7_2 = A1_2.limit_quality
          if L7_2 ~= 0 then
            L7_2 = A1_2.first_limit
            if L4_2 <= L7_2 then
              L7_2 = {}
              L8_2 = ipairs
              L9_2 = A1_2.slots
              L8_2, L9_2, L10_2 = L8_2(L9_2)
              for L11_2, L12_2 in L8_2, L9_2, L10_2 do
                L13_2 = L12_2.quality
                L14_2 = A1_2.limit_quality
                if L13_2 > L14_2 then
                  L13_2 = L0_1.wraptable
                  L14_2 = L12_2
                  L15_2 = {}
                  L16_2 = A1_2.limit_quality
                  L15_2.quality = L16_2
                  L13_2 = L13_2(L14_2, L15_2)
                  L14_2 = table
                  L14_2 = L14_2.insert
                  L15_2 = L7_2
                  L16_2 = L13_2
                  L14_2(L15_2, L16_2)
                else
                  L13_2 = table
                  L13_2 = L13_2.insert
                  L14_2 = L7_2
                  L15_2 = L12_2
                  L13_2(L14_2, L15_2)
                end
              end
              L8_2 = require
              L9_2 = "model.drop_list"
              L8_2 = L8_2(L9_2)
              L9_2 = L8_2.build
              L10_2 = L7_2
              L9_2 = L9_2(L10_2)
              L5_2 = L9_2
            else
              L4_2 = 1
              L3_2.first = 1
            end
          end
        end
      end
    end
  end
  L7_2 = #L5_2
  if L4_2 > L7_2 then
    L4_2 = 1
  end
  L7_2 = L5_2[L4_2]
  L8_2 = L7_2.quality
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = L7_2.filter
  if not L9_2 then
    L9_2 = L2_1
    L10_2 = L9_2
    L9_2 = L9_2.get_drop_filter
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
  end
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = L2_1.relics
  L12_2 = L12_2.by_id_sorted
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.stars
    if not L16_2 then
      L16_2 = 0
    end
    L17_2 = L15_2.no_drop
    if not L17_2 and L16_2 == 0 and L8_2 ~= 0 then
      L17_2 = L15_2.quality
      if L17_2 == L8_2 then
        if L9_2 then
          L17_2 = L9_2
          L18_2 = L15_2
          L19_2 = L7_2
          L17_2 = L17_2(L18_2, L19_2)
          if not L17_2 then
            goto lbl_111
          end
        end
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L10_2
        L19_2 = L15_2
        L17_2(L18_2, L19_2)
      end
    end
    ::lbl_111::
  end
  L11_2 = A2_2.rand
  L12_2 = L11_2
  L11_2 = L11_2.random_element
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  if not L11_2 then
    L12_2 = error
    L13_2 = "failed generate relic"
    L12_2(L13_2)
  end
  L3_2.index = L4_2
  L12_2 = L11_2.id
  L3_2.id = L12_2
  L12_2 = L3_1.generate_tag
  L13_2 = A2_2.rand
  L14_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2)
  L3_2.tag = L12_2
end

L3_1.generate_relic = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2[A1_2]
  L3_2 = tostring
  L4_2 = L2_2.tag
  L3_2 = L3_2(L4_2)
  if L3_2 == "0" then
    L3_2 = "any"
  end
  L4_2 = {}
  L5_2 = L1_1.reward_type
  L5_2 = L5_2.relic
  L4_2.type = L5_2
  L5_2 = L2_2.id
  L4_2.id = L5_2
  L4_2.tag = L3_2
  L4_2.amount = 1
  return L4_2
end

L3_1.dump = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2[A1_2]
  L2_2.id = 0
  L2_2.tag = 0
  L3_2 = L1_1.relic_cube_state
  L3_2 = L3_2.none
  L2_2.state = L3_2
  L2_2.next_at = 0
  L2_2.converted = 0
end

L3_1.reset = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.tag
  if not L2_2 or L2_2 == "" then
    L4_2 = A0_2
    L3_2 = A0_2.random_element
    L5_2 = A1_2.skill
    L5_2 = L5_2.tags
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  if not L2_2 then
    L2_2 = "any"
  end
  return L2_2
end

L3_1.generate_tag = L5_1
return L3_1
