local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = 86400

function L3_1()
  local L0_2, L1_2
  L0_2 = L0_1.guild_boss_settings
  L0_2 = L0_2.reset_time
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L1_1.get_reset_time = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_resurrect_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.get_reset_time
  L4_2 = L4_2()
  L6_2 = A1_2
  L5_2 = A1_2.get_begin_of_the_day
  L7_2 = L4_2
  L8_2 = L2_1
  L8_2 = A2_2 + L8_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L3_2 > L5_2 then
    L5_2 = L3_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.need_reset
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.clear_units
    L6_2(L7_2)
  end
  L6_2 = A0_2.info
  L6_2.next_resurrect_at = L5_2
end

L1_1.set_resurrect_time = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.next_resurrect_at
  return L1_2
end

L1_1.get_resurrect_time = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_resurrect_time
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 >= L2_2
  return L3_2
end

L1_1.need_reset = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_resurrect_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 - A1_2
  return L3_2
end

L1_1.time_to_reset = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.extra_fields
    L6_2 = L6_2[L4_2]
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.clear
      L6_2(L7_2)
    end
  end
end

L1_1.clear_units = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2
  L2_2 = 1
  L3_2 = -1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L0_1.pricing_system
    L5_2 = L5_2.by_times
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L6_2 = L5_2.guild_boss_reset
      if L6_2 then
        return L6_2
      end
    end
  end
end

L1_1.find_max_reset_price = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_resets
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.pricing_system
  L3_2 = L3_2.by_times
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = L3_2.guild_boss_reset
    if L4_2 then
      goto lbl_14
    end
  end
  L4_2 = nil
  ::lbl_14::
  if not L4_2 then
    L5_2 = L1_1.find_max_reset_price
    L6_2 = L2_2 + 1
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  L5_2 = L4_2
  L6_2 = L2_2
  return L5_2, L6_2
end

L1_1.get_units_reset_cost = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = L0_1.settings
  L5_2 = L5_2.day_reset
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.info
  L4_2 = L4_2.last_units_reset_at
  if L3_2 > L4_2 then
    L4_2 = 0
    return L4_2
  end
  L4_2 = A0_2.info
  L4_2 = L4_2.units_resets
  return L4_2
end

L1_1.get_resets = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_resets
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.info
  L4_2 = L2_2 + 1
  L3_2.units_resets = L4_2
  L3_2 = A0_2.info
  L3_2.last_units_reset_at = A1_2
end

L1_1.add_units_resets = L3_1
return L1_1
