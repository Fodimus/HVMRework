local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.random"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1()
  local L0_2, L1_2
  L0_2 = L0_1.pets_settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L3_1.day_reset_time = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "assignments"
  return L1_2(L2_2, L3_2)
end

L3_1.is_unlocked = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L0_1.pets_settings
  L2_2 = L2_2.donate_pass_id
  L3_2 = L0_1.pets_settings
  L3_2 = L3_2.donate_pass_life_time
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L4_2 = L4_2[L2_2]
  L4_2 = L4_2.last_purchased_at
  if 0 < L4_2 then
    if 0 < L3_2 then
      L5_2 = L4_2 + L3_2
      L5_2 = A1_2 < L5_2
      L6_2 = L4_2 + L3_2
      return L5_2, L6_2
    else
      L5_2 = true
      L6_2 = nil
      return L5_2, L6_2
    end
  end
  L5_2 = nil
  L6_2 = nil
  return L5_2, L6_2
end

L3_1.have_pass = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.need_reset
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.need_generate
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L3_1.need_reset = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L0_1.pets_settings
  L2_2 = L2_2.assignments_task_count
  L4_2 = A0_2
  L3_2 = A0_2.have_pass
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L0_1.pets_settings
    L3_2 = L3_2.assignments_task_pass_count
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = 0
  ::lbl_13::
  L4_2 = L2_2 + L3_2
  L5_2 = L2_2
  L6_2 = L3_2
  return L4_2, L5_2, L6_2
end

L3_1.get_task_limits = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_task_limits
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.is_generated
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L3_2 = L3_2 + 1
    end
  end
  L4_2 = L2_2 > L3_2
  return L4_2
end

L3_1.need_generate = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.get_task_limits
  L4_2 = A1_2.exec_time
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_active_tasks
  L5_2 = L5_2(L6_2)
  L6_2 = 0
  L7_2 = pairs
  L8_2 = L5_2.free
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L6_2 = L6_2 + L11_2
  end
  L7_2 = 0
  L8_2 = pairs
  L9_2 = L5_2.donate
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L7_2 = L7_2 + L12_2
  end
  L8_2 = 1
  L9_2 = L3_2 - L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = A0_2
    L12_2 = A0_2.create_task
    L14_2 = A1_2
    L15_2 = false
    L16_2 = L5_2
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
  L8_2 = 1
  L9_2 = L4_2 - L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = A0_2
    L12_2 = A0_2.create_task
    L14_2 = A1_2
    L15_2 = true
    L16_2 = L5_2
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.update_last_action
  L10_2 = A1_2.exec_time
  L8_2(L9_2, L10_2)
end

L3_1.generate_tasks = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.tutor
  L1_2 = L1_2 == 0
  return L1_2
end

L3_1.need_tutor_task = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2.tutor = 1
end

L3_1.check_tutor_task = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = {}
  L1_2.donate = L2_2
  L2_2 = {}
  L1_2.free = L2_2
  L2_2 = {}
  L1_2.places = L2_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_generated
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = L1_2.places
      L8_2 = L6_2.place
      L7_2[L8_2] = true
      L7_2 = L6_2.complexity
      L9_2 = L6_2
      L8_2 = L6_2.is_donate_type
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = "donate"
        if L8_2 then
          goto lbl_28
        end
      end
      L8_2 = "free"
      ::lbl_28::
      L9_2 = L1_2[L8_2]
      L9_2 = L9_2[L7_2]
      if not L9_2 then
        L9_2 = L1_2[L8_2]
        L9_2[L7_2] = 1
      else
        L9_2 = L1_2[L8_2]
        L10_2 = L1_2[L8_2]
        L10_2 = L10_2[L7_2]
        L10_2 = L10_2 + 1
        L9_2[L7_2] = L10_2
      end
    end
  end
  return L1_2
end

L3_1.get_active_tasks = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.get_free_id
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2[L4_2]
  if A2_2 then
    L6_2 = "donate"
    if L6_2 then
      goto lbl_10
    end
  end
  L6_2 = "free"
  ::lbl_10::
  L7_2 = L2_1.assignments_complexity
  L7_2 = L7_2.easy
  L8_2 = ipairs
  L9_2 = L2_1.assignments_complexity
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L2_1.assignments_complexity
    L13_2 = L13_2[L12_2]
    L14_2 = L2_1.assignments_complexity
    L14_2 = L14_2.none
    if L13_2 ~= L14_2 then
      L14_2 = A3_2[L6_2]
      L14_2 = L14_2[L13_2]
      if not L14_2 then
        L14_2 = 0
      end
      L15_2 = L0_1.pets_settings
      L16_2 = "assignments_task_"
      L17_2 = L12_2
      L18_2 = "_count"
      L16_2 = L16_2 .. L17_2 .. L18_2
      L15_2 = L15_2[L16_2]
      if not L15_2 then
        L15_2 = 0
      end
      if L14_2 < L15_2 then
        L7_2 = L13_2
        L16_2 = A3_2[L6_2]
        L17_2 = L14_2 + 1
        L16_2[L13_2] = L17_2
        break
      end
    end
  end
  L9_2 = A0_2
  L8_2 = A0_2.get_seed
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 0
  L10_2 = pairs
  L11_2 = A3_2.places
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L9_2 = L9_2 + 1
  end
  L10_2 = L0_1.pets_settings
  L10_2 = L10_2.assignments_max_place
  if L9_2 >= L10_2 then
    L10_2 = log
    L10_2 = L10_2.error
    L11_2 = "can not find place for new task"
    L10_2(L11_2)
    return
  end
  L11_2 = L5_2
  L10_2 = L5_2.generate
  L12_2 = A1_2
  L13_2 = A2_2
  L14_2 = L7_2
  L15_2 = A3_2.places
  L16_2 = L8_2
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L11_2 = A0_2
  L10_2 = A0_2.update_seed
  L12_2 = A1_2
  L10_2(L11_2, L12_2)
end

L3_1.create_task = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = 1
  while true do
    L2_2 = A0_2[L1_2]
    L3_2 = L2_2
    L2_2 = L2_2.is_generated
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      break
    end
    L1_2 = L1_2 + 1
  end
  return L1_2
end

L3_1.get_free_id = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.info
  L2_2 = L2_2.task_seed
  if L2_2 == 0 then
    L2_2 = A1_2.rand
    L3_2 = L2_2
    L2_2 = L2_2.rand32
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.info
    L3_2.task_seed = L2_2
  end
  L2_2 = A0_2.info
  L2_2 = L2_2.task_seed
  return L2_2
end

L3_1.get_task_seed = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.info
  L2_2 = L2_2.seed
  if L2_2 == 0 then
    L2_2 = A1_2.rand
    L3_2 = L2_2
    L2_2 = L2_2.rand32
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.info
    L3_2.seed = L2_2
  end
  L2_2 = A0_2.info
  L2_2 = L2_2.seed
  return L2_2
end

L3_1.get_seed = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_seed
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.rand32
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.info
  L5_2.seed = L4_2
end

L3_1.update_seed = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.last_action_at
  return L1_2
end

L3_1.get_last_action = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.info
  L2_2 = L2_2.last_action_at
  if A1_2 > L2_2 then
    L2_2 = A0_2.info
    L2_2.last_action_at = A1_2
  end
end

L3_1.update_last_action = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.need_reset
    L9_2 = A1_2.exec_time
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.reset
      L7_2(L8_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_last_action
  L4_2 = A1_2.exec_time
  L2_2(L3_2, L4_2)
end

L3_1.reset_tasks = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_generated
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = {}
      L10_2 = tonumber
      L11_2 = L6_2.key
      L10_2 = L10_2(L11_2)
      L9_2.task_id = L10_2
      L10_2 = tonumber
      L11_2 = L6_2.place
      L10_2 = L10_2(L11_2)
      L9_2.place = L10_2
      L10_2 = tonumber
      L11_2 = L6_2.generated_at
      L10_2 = L10_2(L11_2)
      L9_2.generate_at = L10_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.place
    L3_3 = A1_3.place
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

L3_1.dump_tasks = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L3_1.get_task = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_accepted
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = L7_2.key
      if A1_2 ~= L8_2 then
        L9_2 = L7_2
        L8_2 = L7_2.get_defenders
        L8_2 = L8_2(L9_2)
        L9_2 = ipairs
        L10_2 = L8_2
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L2_2[L13_2] = true
        end
      end
    end
  end
  return L2_2
end

L3_1.get_used_defenders_map = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1
  L2_2 = L1_2
  L1_2 = L1_2.is_hero_disabled
  L3_2 = A0_2.def
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = not L1_2
  return L1_2
end

L3_1.is_hero_available = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = nil
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.get_state
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L2_1.assignments_state
    L9_2 = L9_2.rotten
    if L8_2 == L9_2 then
      return A1_2
    else
      L9_2 = L2_1.assignments_state
      L9_2 = L9_2.generated
      if L8_2 == L9_2 then
        if L2_2 then
          L9_2 = math
          L9_2 = L9_2.min
          L10_2 = L2_2
          L11_2 = L7_2.expires_at
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            goto lbl_29
            L2_2 = L9_2 or L2_2
          end
        end
        L2_2 = L7_2.expires_at
        ::lbl_29::
      else
        L9_2 = L2_1.assignments_state
        L9_2 = L9_2.rewarded
        if L8_2 == L9_2 then
        else
          L9_2 = L2_1.assignments_state
          L9_2 = L9_2.accepted
          if L8_2 == L9_2 then
            if L2_2 then
              L9_2 = math
              L9_2 = L9_2.min
              L10_2 = L2_2
              L11_2 = L7_2.finish_at
              L9_2 = L9_2(L10_2, L11_2)
              if L9_2 then
                goto lbl_49
                L2_2 = L9_2 or L2_2
              end
            end
            L2_2 = L7_2.finish_at
            ::lbl_49::
          else
            L9_2 = L2_1.assignments_state
            L9_2 = L9_2.completed
            if L8_2 == L9_2 then
            end
          end
        end
      end
    end
  end
  return L2_2
end

L3_1.get_next_update = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_accepted
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.is_completed
      L9_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = true
        return L7_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.have_completed = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A0_2
  L4_2 = A0_2.is_unlocked
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[assignments]: event not active"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.have_pass
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "[assignments]: pass is active now"
    L4_2(L5_2)
  end
end

L3_1.try_purchase = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L0_1.assignments_pass_rewards
  L4_2 = L4_2.by_donate_id
  L5_2 = L0_1.pets_settings
  L5_2 = L5_2.donate_pass_id
  L4_2 = L4_2[L5_2]
  L5_2 = ipairs
  L6_2 = L4_2.rewards
  L6_2 = L6_2.by_num_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.rewards
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
end

L3_1.do_purchase = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A0_2
  L4_2 = A0_2.need_generate
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.generate_tasks
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L3_1.on_purchase = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L0_1.pets_settings
  L3_2 = L3_2.start_pet_coins
  L4_2 = L0_1.pets_settings
  L4_2 = L4_2.start_pet_fragments
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.add_pet_coins
  L7_2 = L3_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.add_pet_fragments
  L7_2 = L4_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
end

L3_1.add_first_rewards = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = nil
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_accepted
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.is_completed
      L10_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        if L2_2 then
          L8_2 = L7_2.finish_at
          if not (L2_2 > L8_2) then
            goto lbl_21
          end
        end
        L2_2 = L7_2.finish_at
      end
    end
    ::lbl_21::
  end
  return L2_2
end

L3_1.find_next_completed = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_assignments_keys_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.current
  L4_2 = L2_2.max
  if L3_2 >= L4_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2.max_get_time
  L3_2 = A1_2 + L3_2
  return L3_2
end

L3_1.calc_keys_full = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.find_next_completed
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.calc_keys_full
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = nil
  L7_2 = A0_2.assignments
  L8_2 = L7_2
  L7_2 = L7_2.have_pass
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = 312
    L8_2 = L0_1.quests_daily
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L9_2 = ipairs
    L10_2 = L8_2.triggers
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.type
      L15_2 = L2_1.quest_trigger_type
      L15_2 = L15_2.daily_time_after
      if L14_2 == L15_2 then
        L14_2 = A0_2.root
        L15_2 = L14_2
        L14_2 = L14_2.get_context
        L14_2 = L14_2(L15_2)
        L16_2 = L14_2
        L15_2 = L14_2.get_begin_of_local_day
        L17_2 = 0
        L18_2 = A2_2
        L15_2 = L15_2(L16_2, L17_2, L18_2)
        L16_2 = L13_2.value
        L16_2 = L15_2 + L16_2
        L17_2 = A0_2.assignments
        L18_2 = L17_2
        L17_2 = L17_2.have_pass
        L19_2 = L16_2
        L17_2 = L17_2(L18_2, L19_2)
        if L17_2 then
          if A2_2 < L16_2 then
            L6_2 = L16_2
            break
          end
          L17_2 = A0_2.assignments
          L18_2 = L17_2
          L17_2 = L17_2.have_pass
          L19_2 = L16_2 + 86400
          L17_2 = L17_2(L18_2, L19_2)
          if L17_2 then
            L6_2 = L16_2 + 86400
          end
        end
        break
      end
    end
  end
  if L6_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A1_2
    L9_2 = {}
    L9_2.name = "assignments_quest"
    L9_2.time = L6_2
    L9_2.config = A3_2
    L9_2.is_night = false
    L7_2(L8_2, L9_2)
  end
  if L5_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A1_2
    L9_2 = {}
    L9_2.name = "assignments_keys"
    L9_2.time = L5_2
    L9_2.config = A3_2
    L9_2.is_night = false
    L7_2(L8_2, L9_2)
  end
  if L4_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A1_2
    L9_2 = {}
    L9_2.name = "assignments_task"
    L9_2.time = L4_2
    L9_2.config = A3_2
    L9_2.is_night = false
    L7_2(L8_2, L9_2)
  end
  return A1_2
end

L3_1.schedule_notifications = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_pass_mail
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.send_pass_mail
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L3_1.process_login = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.have_pass
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L0_1.pets_settings
  L2_2 = L2_2.donate_pass_id
  L3_2 = L0_1.pets_settings
  L3_2 = L3_2.donate_pass_life_time
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L4_2 = L4_2[L2_2]
  L4_2 = L4_2.last_purchased_at
  L5_2 = 0 < L4_2
  return L5_2
end

L3_1.need_pass_mail = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L0_1.pets_settings
  L2_2 = L2_2.donate_pass_id
  L3_2 = L0_1.pets_settings
  L3_2 = L3_2.donate_pass_life_time
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L4_2 = L4_2[L2_2]
  L4_2 = L4_2.last_purchased_at
  L5_2 = A0_2.info
  L6_2 = L4_2 + L3_2
  L5_2.pass_mail = L6_2
  L5_2 = {}
  L6_2 = L2_1.mail_type
  L6_2 = L6_2.default
  L5_2.type = L6_2
  L5_2.title = "assignments.pass_mail.title"
  L5_2.text = "assignments.pass_mail.text"
  L6_2 = A1_2.exec_time
  L5_2.created_at = L6_2
  L6_2 = A1_2.exec_time
  L6_2 = L6_2 + 86400
  L5_2.remove_at = L6_2
  L5_2.accept_action = "view_assignments_pass"
  L6_2 = {}
  L6_2.button = "action.beginner_booster.reminder_mail.bnt_text"
  L6_2.image_icon = "assignments_pass"
  L5_2.text_params = L6_2
  L6_2 = A1_2.ds
  L6_2 = L6_2.inbox
  L7_2 = L6_2
  L6_2 = L6_2.add_mail
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L3_1.send_pass_mail = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_generated
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L3_1.have_generated_task = L4_1
return L3_1
