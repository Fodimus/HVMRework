local L0_1, L1_1, L2_1, L3_1, L4_1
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
  local L2_2
  L2_2 = A1_2.state
  if not L2_2 then
    L2_2 = L2_1.quest_state
    L2_2 = L2_2.active
  end
  A0_2.state = L2_2
  L2_2 = A1_2.step
  if not L2_2 then
    L2_2 = 1
  end
  A0_2.step = L2_2
  A0_2.prev_step = 1
end

L3_1.on_init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L2_1.quest_state
  L2_2 = L2_2.active
  L1_2 = L1_2 == L2_2
  return L1_2
end

L3_1.is_active = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.started_at
  L1_2 = L1_2 ~= 0
  return L1_2
end

L3_1.is_accepted = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L2_1.quest_state
  L2_2 = L2_2.complete
  L1_2 = L1_2 == L2_2
  return L1_2
end

L3_1.is_complete = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L2_1.quest_state
  L2_2 = L2_2.taken
  L1_2 = L1_2 == L2_2
  return L1_2
end

L3_1.is_taken = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_active
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_complete
    L1_2 = L1_2(L2_2)
  end
  return L1_2
end

L3_1.is_visible = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L2_1.quest_state
  L2_2 = L2_2.active
  L1_2 = L1_2 == L2_2
  return L1_2
end

L3_1.need_start = L4_1

function L4_1(A0_2, A1_2)
  A0_2.started_at = A1_2
end

L3_1.do_start = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.state
  L2_2 = L2_1.quest_state
  L2_2 = L2_2.inactive
  if L1_2 == L2_2 then
    L1_2 = ipairs
    L2_2 = A0_2.def
    L2_2 = L2_2.lock
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = A0_2.parent
      L6_2 = L6_2[L5_2]
      L7_2 = L6_2.state
      L8_2 = L2_1.quest_state
      L8_2 = L8_2.taken
      if L7_2 ~= L8_2 then
        L7_2 = false
        return L7_2
      end
    end
    L1_2 = true
    return L1_2
  end
  L1_2 = false
  return L1_2
end

L3_1.can_start = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.id
  L1_2.id = L2_2
  L2_2 = A0_2.def
  L1_2.def = L2_2
  L2_2 = A0_2.state
  L1_2.state = L2_2
  L2_2 = A0_2.step
  L1_2.step = L2_2
  L2_2 = A0_2.prev_step
  L1_2.prev_step = L2_2
  L2_2 = A0_2.started_at
  L1_2.started_at = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_progress_data
  L2_2 = L2_2(L3_2)
  L1_2.progress_data = L2_2
  return L1_2
end

L3_1.dump = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L6_2
    L11_2 = ":"
    L12_2 = L7_2
    L10_2 = L10_2 .. L11_2 .. L12_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = L2_2
  L5_2 = ";"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.progress_data = L3_2
end

L3_1.set_progress_data = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = type
  L3_2 = A0_2.progress_data
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" then
    L2_2 = A0_2.progress_data
    if L2_2 == 0 then
      goto lbl_13
    end
  end
  L2_2 = A0_2.progress_data
  ::lbl_13::
  if L2_2 == "" then
    return L1_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.progress_data
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L5_2
    L8_2 = "^(%d+):([^:;]+)$"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    if L6_2 and L7_2 then
      L8_2 = tonumber
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      L1_2[L8_2] = L7_2
    end
  end
  return L1_2
end

L3_1.load_progress_data = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.def
  L3_2 = L3_2.line_quest
  L3_2 = L3_2.by_id
  L4_2 = L2_2.step
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L4_2 = L2_1.quest_state
    L4_2 = L4_2.taken
    A0_2.state = L4_2
    return
  end
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_extra_data
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.amount
    if L5_2 then
      goto lbl_27
    end
  end
  L5_2 = L2_1.quest_state
  L5_2 = L5_2.taken
  A0_2.state = L5_2
  do return end
  ::lbl_27::
  L5_2 = L4_2.amount
  if A1_2 >= L5_2 then
    L6_2 = L2_1.quest_state
    L6_2 = L6_2.complete
    A0_2.state = L6_2
  end
end

L3_1.process = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.def
  L4_2 = L4_2.line_type
  if L4_2 == "star" then
    L5_2 = A0_2
    L4_2 = A0_2.do_star_step
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L9_2 = "battle"
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.do_next_step
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L3_1.do_step = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A0_2
  L4_2 = A0_2.get_step_rewards
  L6_2 = A2_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L5_2[1]
    if L6_2 then
      L6_2 = ipairs
      L7_2 = L5_2
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A1_2.rewards
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L6_2 = A0_2.step
  L6_2 = L6_2 + 1
  L7_2 = A0_2.def
  L7_2 = L7_2.line_quest
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  if L7_2 then
    L8_2 = L2_1.quest_state
    L8_2 = L8_2.active
    A0_2.state = L8_2
    L8_2 = A0_2.step
    A0_2.prev_step = L8_2
    A0_2.step = L6_2
  else
    L8_2 = L2_1.quest_state
    L8_2 = L8_2.taken
    A0_2.state = L8_2
    L8_2 = A0_2.step
    A0_2.prev_step = L8_2
    A0_2.step = 0
    L8_2 = L1_1
    L9_2 = L8_2
    L8_2 = L8_2.get_extra_data
    L10_2 = A0_2.def
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L8_2.reward_unit
      if L9_2 then
        L9_2 = L8_2.reward_unit
        L10_2 = A2_2.ds
        L10_2 = L10_2.heroes
        L10_2 = L10_2[L9_2]
        L11_2 = A2_2.ds
        L11_2 = L11_2.inventory
        L12_2 = L11_2
        L11_2 = L11_2.get_hero_drop
        L13_2 = L10_2.def
        L13_2 = L13_2.id
        L11_2 = L11_2(L12_2, L13_2)
        L13_2 = L10_2
        L12_2 = L10_2.is_unlocked
        L12_2 = L12_2(L13_2)
        if L12_2 or 0 < L11_2 then
          L13_2 = L10_2
          L12_2 = L10_2.get_stone_item_def
          L12_2 = L12_2(L13_2)
          L14_2 = L10_2
          L13_2 = L10_2.get_stones_for_open
          L13_2 = L13_2(L14_2)
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = A1_2.rewards
          L16_2 = {}
          L17_2 = L2_1.reward_type
          L17_2 = L17_2.item
          L16_2.type = L17_2
          L17_2 = L12_2.id
          L16_2.id = L17_2
          L16_2.amount = L13_2
          L14_2(L15_2, L16_2)
          A1_2.had_aproved_hero = true
        else
          L10_2.level = 1
          L10_2.stars = 1
          L10_2.rank = 1
        end
        A1_2.aproved_hero = L9_2
      end
    end
  end
end

L3_1.do_next_step = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L6_2 = A0_2
  L5_2 = A0_2.load_progress_data
  L5_2 = L5_2(L6_2)
  L6_2 = A3_2.rune_id
  L5_2[L6_2] = A4_2
  L8_2 = A0_2
  L7_2 = A0_2.set_progress_data
  L9_2 = L5_2
  L7_2(L8_2, L9_2)
end

L3_1.do_star_step = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = true
  L4_2 = A0_2.def
  L4_2 = L4_2.line_time
  if L4_2 then
    L4_2 = A0_2.def
    L4_2 = L4_2.line_time
    if 0 < L4_2 then
      L4_2 = A0_2.started_at
      L5_2 = A0_2.def
      L5_2 = L5_2.line_time
      L4_2 = L4_2 + L5_2
      L3_2 = A1_2 <= L4_2
    end
  end
  L4_2 = A0_2.step
  L5_2 = A0_2.def
  L5_2 = L5_2.line_quest
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = L5_2.rewards
  if L6_2 then
    L6_2 = ipairs
    L7_2 = L5_2.rewards
    L7_2 = L7_2.rewards
    L7_2 = L7_2.by_num_sorted
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L2_2[L9_2] = L10_2
    end
  end
  L6_2 = L3_2
  L7_2 = L2_2
  return L6_2, L7_2
end

L3_1.get_step_rewards = L4_1
return L3_1
