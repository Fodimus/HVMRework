local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = string
  L1_2 = L1_2.match
  L2_2 = A0_2.name
  L3_2 = "^battle_pass_([%w_]+)"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = tonumber
  L3_2 = L1_2
  return L2_2(L3_2)
end

L1_1.get_id = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_id
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.guild_bp_settings
  L3_2 = L3_2.cache_seasons
  L4_2 = A1_2 - L2_2
  if L3_2 < L4_2 then
    L4_2 = A0_2
    L6_2 = L4_2
    L5_2 = L4_2.clear
    L5_2(L6_2)
  end
end

L1_1.clear_old = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2.stat
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = tonumber
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L1_2 = L1_2 + L7_2
  end
  return L1_2
end

L1_1.get_progress = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2.stat
  L3_2 = L3_2[A2_2]
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 + A1_2
  L4_2 = A0_2.stat
  L4_2[A2_2] = L3_2
end

L1_1.add_progress = L2_1
return L1_1
