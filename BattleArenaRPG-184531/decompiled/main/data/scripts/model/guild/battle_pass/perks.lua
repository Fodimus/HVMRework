local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.perks"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2)
  local L1_2
  L1_2 = {}
  return L1_2
end

L3_1.get_visible_perks = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = L2_1.guild_bp_perks
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.name
    L6_2 = A0_2[L6_2]
    L7_2 = L6_2
    L6_2 = L6_2.reset
    L6_2(L7_2)
  end
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.spaceport
  L2_2 = L1_2
  L1_2 = L1_2.reset_perk
  L1_2(L2_2)
end

L3_1.reset = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = assert
  L3_2 = L2_1.guild_bp_perks
  L3_2 = L3_2.by_name
  L3_2 = L3_2[A1_2]
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.levels
  L3_2 = #L3_2
  return L3_2
end

L3_1.get_max_level = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = L2_1.guild_bp_perks
  L2_2 = L2_2.by_name
  L2_2 = L2_2[A1_2]
  L2_2 = not L2_2
  L2_2 = not L2_2
  return L2_2
end

L3_1.exist = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L2_1.guild_bp_perks
  L3_2 = L3_2.by_name
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L4_2 = error
    L5_2 = "unknown guild perk "
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
  end
  L4_2 = A0_2[A1_2]
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = L4_2.level
  end
  if L5_2 ~= 0 then
    L6_2 = L3_2.levels
    L6_2 = L6_2[L5_2]
    if L6_2 then
      goto lbl_31
    end
  end
  L6_2 = L3_2.action
  if L6_2 == "multiply" then
    L6_2 = 100
    if L6_2 then
      goto lbl_30
    end
  end
  L6_2 = 0
  ::lbl_30::
  do return L6_2 end
  ::lbl_31::
  L6_2 = L3_2.levels
  L6_2 = L6_2[L5_2]
  L6_2 = L6_2.modifier
  return L6_2
end

L3_1.get_modifier = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = "golden"
  return L2_2
end

L3_1.get_request_pass = L4_1
return L3_1
