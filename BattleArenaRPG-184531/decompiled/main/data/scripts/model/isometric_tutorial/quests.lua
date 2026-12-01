local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.config
  L3_2 = A1_2.exec_time
  L2_2.created_at = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.init_lines
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = ipairs
  L3_2 = L1_1.isometric_quests
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    L7_2 = A0_2[L7_2]
    L9_2 = L7_2
    L8_2 = L7_2.can_start
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = "init_quest_line_"
      L9_2 = L6_2.line_type
      L8_2 = L8_2 .. L9_2
      L9_2 = L3_1[L8_2]
      if L9_2 then
        L9_2 = L3_1[L8_2]
        L10_2 = A1_2
        L11_2 = L7_2
        L9_2(L10_2, L11_2)
      else
        L10_2 = L7_2
        L9_2 = L7_2.on_init
        L11_2 = {}
        L9_2(L10_2, L11_2)
      end
    end
  end
end

L3_1.init_lines = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 0
  L3_2 = pairs
  L4_2 = A0_2.ds
  L4_2 = L4_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_unlocked
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L2_2 = L2_2 + 1
    end
  end
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = A1_2.def
  L5_2 = L5_2.line_quest
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L1_1
    L10_2 = L9_2
    L9_2 = L9_2.get_extra_data
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      break
    end
    L10_2 = L9_2.amount
    if not L10_2 then
      break
    end
    L10_2 = L9_2.amount
    if L2_2 >= L10_2 then
      L3_2 = L8_2.id
    else
      break
    end
  end
  if 0 < L3_2 then
    L5_2 = A1_2
    L4_2 = A1_2.on_init
    L6_2 = {}
    L7_2 = L2_1.quest_state
    L7_2 = L7_2.complete
    L6_2.state = L7_2
    L6_2.step = L3_2
    L4_2(L5_2, L6_2)
  else
    L5_2 = A1_2
    L4_2 = A1_2.on_init
    L6_2 = {}
    L4_2(L5_2, L6_2)
  end
end

L3_1.init_quest_line_team = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L5_2 = 0
  L6_2 = pairs
  L7_2 = A0_2.ds
  L7_2 = L7_2.heroes
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.is_unlocked
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L12_2 = L10_2
      L11_2 = L10_2.dump
      L11_2 = L11_2(L12_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L2_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
      L12_2 = L11_2.level
      if L4_2 < L12_2 then
        L4_2 = L11_2.level
      end
      L12_2 = L11_2.stars
      if L3_2 < L12_2 then
        L3_2 = L11_2.stars
      end
      L12_2 = L11_2.rank
      if L5_2 < L12_2 then
        L5_2 = L11_2.rank
      end
    end
  end
  L6_2 = 0
  L7_2 = ipairs
  L8_2 = A1_2.def
  L8_2 = L8_2.line_quest
  L8_2 = L8_2.by_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L1_1
    L13_2 = L12_2
    L12_2 = L12_2.get_extra_data
    L14_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2)
    if not L12_2 then
      break
    end
    L13_2 = L12_2.level
    if not (L4_2 >= L13_2) then
      break
    end
    L13_2 = L12_2.stars
    if L3_2 >= L13_2 then
      L13_2 = L12_2.rank
      if L5_2 >= L13_2 then
        L13_2 = ipairs
        L14_2 = L2_2
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          L18_2 = L12_2.level
          L19_2 = L17_2.level
          if L18_2 <= L19_2 then
            L18_2 = L12_2.stars
            L19_2 = L17_2.stars
            if L18_2 <= L19_2 then
              L18_2 = L12_2.rank
              L19_2 = L17_2.rank
              if L18_2 <= L19_2 then
                L6_2 = L11_2.id
                break
              end
            end
          end
        end
      else
        break
      end
    else
      break
    end
  end
  if 0 < L6_2 then
    L8_2 = A1_2
    L7_2 = A1_2.on_init
    L9_2 = {}
    L10_2 = L2_1.quest_state
    L10_2 = L10_2.complete
    L9_2.state = L10_2
    L9_2.step = L6_2
    L7_2(L8_2, L9_2)
  else
    L8_2 = A1_2
    L7_2 = A1_2.on_init
    L9_2 = {}
    L7_2(L8_2, L9_2)
  end
end

L3_1.init_quest_line_evolve = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2.ds
  L4_2 = L4_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_unlocked
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = tonumber
      L9_2 = L7_2.id
      L8_2 = L8_2(L9_2)
      L2_2[L8_2] = true
    end
  end
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = A1_2.def
  L5_2 = L5_2.line_quest
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L1_1
    L10_2 = L9_2
    L9_2 = L9_2.get_extra_data
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      break
    end
    L10_2 = L9_2.unit_id
    if not L10_2 then
      break
    end
    L10_2 = L9_2.unit_id
    L10_2 = L2_2[L10_2]
    if L10_2 then
      L3_2 = L8_2.id
    else
      break
    end
  end
  if 0 < L3_2 then
    L5_2 = A1_2
    L4_2 = A1_2.on_init
    L6_2 = {}
    L7_2 = L2_1.quest_state
    L7_2 = L7_2.complete
    L6_2.state = L7_2
    L6_2.step = L3_2
    L4_2(L5_2, L6_2)
  else
    L5_2 = A1_2
    L4_2 = A1_2.on_init
    L6_2 = {}
    L4_2(L5_2, L6_2)
  end
end

L3_1.init_quest_line_unit = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2[A2_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_active
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.do_start
    L6_2 = A1_2.exec_time
    L4_2(L5_2, L6_2)
  end
end

L3_1.on_quest_accepted = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.config
  L1_2 = L1_2.created_at
  if L1_2 == 0 then
    L1_2 = false
    return L1_2
  end
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.extra_fields
    L6_2 = L6_2[L4_2]
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.is_active
      L6_2 = L6_2(L7_2)
      if not L6_2 then
        L7_2 = L5_2
        L6_2 = L5_2.is_complete
        L6_2 = L6_2(L7_2)
        if not L6_2 then
          goto lbl_25
        end
      end
      L6_2 = true
      return L6_2
    end
    ::lbl_25::
  end
  L1_2 = false
  return L1_2
end

L3_1.is_active = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2[A3_2]
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A1_2.throw
    L6_2 = "quest not active"
    L5_2(L6_2)
  end
  L6_2 = L4_2
  L5_2 = L4_2.do_start
  L7_2 = A2_2.exec_time
  L5_2(L6_2, L7_2)
end

L3_1.do_start_quest = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.isometric_quests_map
  L5_2 = A2_2.type
  if L5_2 then
    L5_2 = "process_"
    L6_2 = A2_2.type
    L5_2 = L5_2 .. L6_2
    L5_2 = L3_1[L5_2]
    if L5_2 then
      L5_2 = "process_"
      L6_2 = A2_2.type
      L5_2 = L5_2 .. L6_2
      L5_2 = L3_1[L5_2]
      L6_2 = A2_2
      L7_2 = A1_2
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
    end
  end
  L5_2 = A2_2.killed_monsters
  if L5_2 then
    L5_2 = A2_2.killed_monsters
    L5_2 = L5_2[1]
    if L5_2 then
      L5_2 = ipairs
      L6_2 = A2_2.killed_monsters
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L9_2.island_id
        L11_2 = ipairs
        L12_2 = L9_2.units
        if not L12_2 then
          L12_2 = {}
        end
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = "island_"
          L17_2 = L10_2
          L18_2 = "_enemy_"
          L19_2 = L15_2
          L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2
          L17_2 = L4_2[L16_2]
          L18_2 = L3_1.item_is_available
          L19_2 = A1_2
          L20_2 = A1_2.exec_time
          L21_2 = L17_2
          L18_2 = L18_2(L19_2, L20_2, L21_2)
          if L18_2 then
            L18_2 = A1_2.exec_time
            L17_2.collected_at = L18_2
          end
        end
      end
    end
  end
  L5_2 = A2_2.killed_battle_monsters
  if L5_2 then
    L5_2 = A2_2.killed_battle_monsters
    L5_2 = L5_2[1]
    if L5_2 then
      L5_2 = ipairs
      L6_2 = A2_2.killed_battle_monsters
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L9_2.island_id
        L11_2 = ipairs
        L12_2 = L9_2.units
        if not L12_2 then
          L12_2 = {}
        end
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = "island_"
          L17_2 = L10_2
          L18_2 = "_battle_"
          L19_2 = L15_2
          L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2
          L17_2 = L4_2[L16_2]
          L18_2 = L3_1.item_is_available
          L19_2 = A1_2
          L20_2 = A1_2.exec_time
          L21_2 = L17_2
          L18_2 = L18_2(L19_2, L20_2, L21_2)
          if L18_2 then
            L18_2 = A1_2.exec_time
            L17_2.collected_at = L18_2
          end
        end
      end
    end
  end
  L5_2 = A2_2.money_collected
  if L5_2 then
    L5_2 = A2_2.money_collected
    L6_2 = L5_2.island_id
    L7_2 = L5_2.money_item_id
    L8_2 = "island_"
    L9_2 = L6_2
    L10_2 = "_money_"
    L11_2 = L7_2
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
    L9_2 = L4_2[L8_2]
    L10_2 = L3_1.item_is_available
    L11_2 = A1_2
    L12_2 = A1_2.exec_time
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L10_2 = A1_2.exec_time
      L9_2.collected_at = L10_2
      L10_2 = L3_1.process_money_collected
      L11_2 = L6_2
      L12_2 = L7_2
      L13_2 = A1_2
      L14_2 = A3_2
      L10_2(L11_2, L12_2, L13_2, L14_2)
    end
  end
end

L3_1.save_map_state = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.collected_at
  if A1_2 <= L3_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_begin_of_local_day
  L5_2 = 0
  L6_2 = A2_2.collected_at
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_begin_of_local_day
  L6_2 = 0
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2 < L4_2
  return L5_2
end

L3_1.item_is_available = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L1_1
  L4_2 = L3_2
  L3_2 = L3_2.get_extra_data
  L5_2 = A0_2.def
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.assert
  L5_2 = type
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L5_2 = A1_2 % 1
  L5_2 = L3_2 or L5_2
  if L3_2 then
    L5_2 = L3_2.runes
    if L5_2 then
      L5_2 = L3_2.runes
      L5_2 = L5_2 == "number" and L5_2
    end
  end
  L6_2 = "unknown quest rune"
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.load_progress_data
  return L4_2(L5_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2.attach_quest
  L4_2 = A2_2.assert
  L5_2 = type
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 == "table"
  L6_2 = "invalid attached quest"
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.isometric_quests
  L5_2 = L3_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.def
  L6_2 = L5_2.line_type
  if L6_2 == "star" then
    L6_2 = A2_2.assert
    L8_2 = L4_2
    L7_2 = L4_2.is_complete
    L7_2 = L7_2(L8_2)
    L8_2 = "quest not ready"
    L6_2(L7_2, L8_2)
    L6_2 = A2_2.assert
    L7_2 = L5_2.line_quest
    L7_2 = L7_2.by_id
    L8_2 = L4_2.step
    L7_2 = L7_2[L8_2]
    L8_2 = "unknown quest step"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L1_1
    L8_2 = L7_2
    L7_2 = L7_2.get_extra_data
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A2_2.assert
    L9_2 = L7_2 or L9_2
    if L7_2 then
      L9_2 = L7_2.battle_id
      if L9_2 then
        L9_2 = L7_2.battle_id
        L10_2 = A0_2.battle_id
        L9_2 = L9_2 == L10_2
      end
    end
    L10_2 = "wrong quest battle"
    L8_2(L9_2, L10_2)
    L8_2 = L3_2.progress
    L9_2 = L4_1
    L10_2 = L4_2
    L11_2 = L8_2
    L12_2 = A2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = A2_2.assert
    L11_2 = L9_2[L8_2]
    L11_2 = L11_2 == "battle"
    L12_2 = "quest rune not active"
    L10_2(L11_2, L12_2)
  end
  return L4_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = A0_2.battle_id
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A0_2.result_code
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = L2_1.battle_result_code
    L5_2 = L5_2.win
    L5_2 = L4_2 == L5_2
  end
  L6_2 = L1_1.isometric_tutorial_battles_rewards
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L3_2]
  L7_2 = A0_2.heroes
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = nil
  if L5_2 then
    L9_2 = A0_2.attach_quest
    if L9_2 ~= nil then
      L9_2 = L5_1
      L10_2 = A0_2
      L11_2 = A1_2
      L12_2 = A2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L8_2 = L9_2
    end
  end
  L9_2 = L3_1.set_squad
  L10_2 = A1_2
  L11_2 = L7_2
  L12_2 = A2_2
  L9_2(L10_2, L11_2, L12_2)
  if L6_2 and L5_2 then
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L11_2 = L9_2
    L10_2 = L9_2.get_energy
    L12_2 = A1_2.exec_time
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = math
    L11_2 = L11_2.min
    L12_2 = L6_2.purchases
    if not L12_2 then
      L12_2 = 1
    end
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L9_2
    L12_2 = L9_2.spend_energy
    L14_2 = L11_2
    L15_2 = A1_2.exec_time
    L16_2 = A2_2
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = {}
    A2_2.dnt_show_spent = L12_2
    L12_2 = A2_2.dnt_show_spent
    L12_2.energy = true
    L12_2 = {}
    L13_2 = {}
    L12_2.loot = L13_2
    A2_2.battle_result = L12_2
    L12_2 = ipairs
    L13_2 = L6_2.rewards
    L13_2 = L13_2.by_num_sorted
    if not L13_2 then
      L13_2 = {}
    end
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L16_2.type
      L18_2 = L2_1.reward_type
      L18_2 = L18_2.exp
      if L17_2 == L18_2 then
        L18_2 = L9_2
        L17_2 = L9_2.add_team_exp
        L19_2 = L16_2.amount
        L20_2 = A2_2
        L17_2(L18_2, L19_2, L20_2)
        L17_2 = A2_2.battle_result
        L18_2 = L16_2.amount
        L17_2.add_exp = L18_2
      else
        L17_2 = L16_2.type
        L18_2 = L2_1.reward_type
        L18_2 = L18_2.none
        if L17_2 == L18_2 then
          L17_2 = L16_2.tag
          if L17_2 == "unit_exp" then
            L17_2 = A2_2.battle_result
            L18_2 = L16_2.amount
            L17_2.unit_exp = L18_2
            L17_2 = ipairs
            L18_2 = L7_2
            L17_2, L18_2, L19_2 = L17_2(L18_2)
            for L20_2, L21_2 in L17_2, L18_2, L19_2 do
              L22_2 = A1_2.ds
              L22_2 = L22_2.heroes
              L22_2 = L22_2[L21_2]
              L24_2 = L22_2
              L23_2 = L22_2.is_unlocked
              L23_2 = L23_2(L24_2)
              if L23_2 then
                L24_2 = L22_2
                L23_2 = L22_2.add_exp
                L25_2 = L16_2.amount
                L23_2(L24_2, L25_2)
              end
            end
        end
        else
          L17_2 = L16_2.type
          L18_2 = L2_1.reward_type
          L18_2 = L18_2.item
          if L17_2 == L18_2 then
            L18_2 = A2_2
            L17_2 = A2_2.add_item
            L19_2 = A1_2
            L20_2 = L16_2
            L21_2 = {}
            L17_2(L18_2, L19_2, L20_2, L21_2)
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = A2_2.battle_result
            L18_2 = L18_2.loot
            L19_2 = L16_2
            L17_2(L18_2, L19_2)
          else
            L17_2 = L16_2.type
            L18_2 = L2_1.reward_type
            L18_2 = L18_2.money
            if L17_2 == L18_2 then
              L18_2 = A2_2
              L17_2 = A2_2.add_item
              L19_2 = A1_2
              L20_2 = L16_2
              L21_2 = {}
              L17_2(L18_2, L19_2, L20_2, L21_2)
              L17_2 = A2_2.battle_result
              L18_2 = L16_2.amount
              L17_2.add_gold = L18_2
            end
          end
        end
      end
    end
    if L8_2 then
      L13_2 = L8_2
      L12_2 = L8_2.do_next_step
      L14_2 = A2_2
      L15_2 = A1_2
      L16_2 = {}
      L12_2(L13_2, L14_2, L15_2, L16_2)
      L12_2 = A0_2.attach_quest
      A2_2.attach_quest = L12_2
      L12_2 = A2_2.attach_quest
      L13_2 = {}
      L12_2.rewards = L13_2
      L12_2 = ipairs
      L13_2 = A2_2.rewards
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = A2_2.attach_quest
        L17_2 = L17_2.rewards
        L18_2 = {}
        L19_2 = L16_2.type
        L18_2.type = L19_2
        L19_2 = L16_2.id
        L18_2.id = L19_2
        L19_2 = L16_2.amount
        L18_2.amount = L19_2
        L17_2[L15_2] = L18_2
      end
      L12_2 = A2_2.attach_quest
      L13_2 = A2_2.aproved_hero
      L12_2.aproved_hero = L13_2
      L12_2 = A2_2.attach_quest
      L13_2 = A2_2.had_aproved_hero
      L12_2.had_aproved_hero = L13_2
      L12_2 = L8_2.def
      L12_2 = L12_2.line_type
      if L12_2 == "star" then
        L12_2 = A1_2.ds
        L12_2 = L12_2.campaign_trophy_road
        L13_2 = L12_2
        L12_2 = L12_2.calc_all_stars
        L12_2 = L12_2(L13_2)
        L14_2 = L8_2
        L13_2 = L8_2.process
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
        L14_2 = L8_2
        L13_2 = L8_2.do_star_step
        L15_2 = A2_2
        L16_2 = A1_2
        L17_2 = {}
        L18_2 = A0_2.attach_quest
        L18_2 = L18_2.progress
        L17_2.rune_id = L18_2
        L18_2 = "complete"
        L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
      end
    end
  end
end

L3_1.process_normal_battle_complete = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = A1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L1_1.units
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    L12_2 = L11_2.unit_type
    L13_2 = L2_1.unit_type
    L13_2 = L13_2.pet
    if L12_2 == L13_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    else
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    end
    L12_2 = {}
    L12_2.id = L10_2
    L13_2 = L11_2.unit_type
    L12_2.type = L13_2
    L3_2[L9_2] = L12_2
  end
  L6_2 = #L4_2
  if 5 < L6_2 then
    L6_2 = A2_2.throw
    L7_2 = "too many heroes"
    L6_2(L7_2)
  end
  L6_2 = #L5_2
  if 1 < L6_2 then
    L6_2 = A2_2.throw
    L7_2 = "too many pets"
    L6_2(L7_2)
  end
  L6_2 = A0_2.ds
  L6_2 = L6_2.squad
  L6_2 = L6_2.isometric_quest
  L7_2 = L6_2
  L6_2 = L6_2.set
  L8_2 = L3_2
  L9_2 = A2_2.throw
  L6_2(L7_2, L8_2, L9_2)
end

L3_1.set_squad = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L1_1.isometric_quests_map_config
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A0_2]
  if L4_2 then
    L5_2 = L4_2.collectables
    if L5_2 then
      L5_2 = L4_2.collectables
      L5_2 = L5_2.by_id
      L5_2 = L5_2[A1_2]
      if L5_2 then
        L6_2 = L5_2.collectable_id
        if L6_2 then
          L6_2 = L1_1.isometric_tutorial_collectables
          L6_2 = L6_2.by_id
          L7_2 = L5_2.collectable_id
          L6_2 = L6_2[L7_2]
          if L6_2 then
            L7_2 = L6_2.money
            if not L7_2 then
              L7_2 = 0
            end
            if 0 < L7_2 then
              L9_2 = A3_2
              L8_2 = A3_2.add_item
              L10_2 = A2_2
              L11_2 = {}
              L12_2 = L2_1.reward_type
              L12_2 = L12_2.money
              L11_2.type = L12_2
              L11_2.amount = L7_2
              L12_2 = {}
              L8_2(L9_2, L10_2, L11_2, L12_2)
            end
          end
        end
      end
    end
  end
end

L3_1.process_money_collected = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L3_2.hp = 1
  L3_2.start_island = 7
  L4_2 = {}
  L5_2 = {}
  L4_2.enemy = L5_2
  L5_2 = {}
  L4_2.interest = L5_2
  L5_2 = {}
  L4_2.chests = L5_2
  L5_2 = {}
  L4_2.collectable = L5_2
  L5_2 = A0_2.root
  L5_2 = L5_2.isometric_quests_map
  L6_2 = pairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L3_1.item_is_available
    L12_2 = A1_2
    L13_2 = A2_2
    L14_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if not L11_2 then
      L11_2 = string
      L11_2 = L11_2.find
      L12_2 = L9_2
      L13_2 = "_enemy_"
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L12_2 = L9_2
        L11_2 = L9_2.match
        L13_2 = "^island_(%d+)_enemy_(%d+)$"
        L11_2, L12_2 = L11_2(L12_2, L13_2)
        L13_2 = tonumber
        L14_2 = L11_2
        L13_2 = L13_2(L14_2)
        L11_2 = L13_2
        L13_2 = tonumber
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        L12_2 = L13_2
        L13_2 = L4_2.enemy
        L13_2 = L13_2[L11_2]
        if not L13_2 then
          L13_2 = L4_2.enemy
          L14_2 = {}
          L13_2[L11_2] = L14_2
        end
        L13_2 = L4_2.enemy
        L13_2 = L13_2[L11_2]
        L13_2[L12_2] = true
      else
        L11_2 = string
        L11_2 = L11_2.find
        L12_2 = L9_2
        L13_2 = "_battle_"
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          L12_2 = L9_2
          L11_2 = L9_2.match
          L13_2 = "^island_(%d+)_battle_(%d+)$"
          L11_2, L12_2 = L11_2(L12_2, L13_2)
          L13_2 = tonumber
          L14_2 = L11_2
          L13_2 = L13_2(L14_2)
          L11_2 = L13_2
          L13_2 = tonumber
          L14_2 = L12_2
          L13_2 = L13_2(L14_2)
          L12_2 = L13_2
          L13_2 = L4_2.interest
          L13_2 = L13_2[L11_2]
          if not L13_2 then
            L13_2 = L4_2.interest
            L14_2 = {}
            L13_2[L11_2] = L14_2
          end
          L13_2 = L4_2.interest
          L13_2 = L13_2[L11_2]
          L13_2[L12_2] = true
        else
          L11_2 = string
          L11_2 = L11_2.find
          L12_2 = L9_2
          L13_2 = "_money_"
          L11_2 = L11_2(L12_2, L13_2)
          if L11_2 then
            L12_2 = L9_2
            L11_2 = L9_2.match
            L13_2 = "^island_(%d+)_money_(%d+)$"
            L11_2, L12_2 = L11_2(L12_2, L13_2)
            L13_2 = tonumber
            L14_2 = L11_2
            L13_2 = L13_2(L14_2)
            L11_2 = L13_2
            L13_2 = tonumber
            L14_2 = L12_2
            L13_2 = L13_2(L14_2)
            L12_2 = L13_2
            L13_2 = L4_2.collectable
            L13_2 = L13_2[L11_2]
            if not L13_2 then
              L13_2 = L4_2.collectable
              L14_2 = {}
              L13_2[L11_2] = L14_2
            end
            L13_2 = L4_2.collectable
            L13_2 = L13_2[L11_2]
            L13_2[L12_2] = true
          end
        end
      end
    end
  end
  L3_2.complete = L4_2
  return L3_2
end

L3_1.get_progress_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1.isometric_quests
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    L7_2 = A0_2[L7_2]
    L9_2 = L7_2
    L8_2 = L7_2.is_active
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.is_complete
      L8_2 = L8_2(L9_2)
      if not L8_2 then
        goto lbl_23
      end
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L11_2 = L7_2
    L10_2 = L7_2.dump
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
    ::lbl_23::
  end
  return L1_2
end

L3_1.dump_active_quests = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.extra_fields
    L7_2 = L7_2[L5_2]
    if not L7_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.line_type
      if L7_2 == "star" then
        L8_2 = L6_2
        L7_2 = L6_2.is_active
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = A1_2.ds
          L7_2 = L7_2.campaign_trophy_road
          L9_2 = L7_2
          L8_2 = L7_2.calc_all_stars
          L8_2 = L8_2(L9_2)
          L10_2 = L6_2
          L9_2 = L6_2.process
          L11_2 = L8_2
          L9_2(L10_2, L11_2)
        end
        break
      end
    end
  end
end

L3_1.process_stage_battle_win = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A3_2.quest_id
  L4_2 = A0_2[L4_2]
  L6_2 = L4_2
  L5_2 = L4_2.is_complete
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A1_2.throw
    L6_2 = "quest not ready"
    L5_2(L6_2)
  end
  L5_2 = L4_2.def
  L5_2 = L5_2.line_type
  if L5_2 == "star" then
    L5_2 = L4_1
    L6_2 = L4_2
    L7_2 = A3_2.rune_id
    L8_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = A1_2.assert
    L7_2 = A3_2.rune_id
    L7_2 = L5_2[L7_2]
    L7_2 = L7_2 ~= "complete"
    L8_2 = "quest rune already complete"
    L6_2(L7_2, L8_2)
    L6_2 = pairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A1_2.assert
      L12_2 = A3_2.rune_id
      L12_2 = L9_2 == L12_2 or L10_2 ~= "battle"
      L13_2 = "quest rune already active"
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = L4_2
  L5_2 = L4_2.do_step
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L3_1.do_quest_step = L6_1
return L3_1
