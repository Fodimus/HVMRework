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
L3_1 = {}

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.buffs
  L1_2 = L1_2.by_name
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = #L1_2
  if L2_2 == 1 then
    L2_2 = L1_2[1]
    return L2_2
  end
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    if L7_2 < 10000 then
      return L6_2
    end
  end
  L2_2 = nil
  return L2_2
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.key
    L8_2 = L6_2.value
    L1_2[L7_2] = L8_2
  end
  return L1_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = assert
  L3_2 = L4_1
  L4_2 = A1_2.param
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = A1_2.modify
  if L3_2 then
    L3_2 = setmetatable
    L4_2 = L5_1
    L5_2 = A1_2.modify
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L5_2.__index = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.foreach_alive_unit
  L5_2 = L2_1.camp
  L5_2 = L5_2.right
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L8_2 = L6_2
    L7_2 = L6_2.add_buff
    L9_2 = L2_2
    L7_2(L8_2, L9_2)
  end
end

L3_1.monster_add_buff = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = assert
  L3_2 = L4_1
  L4_2 = A1_2.param
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = A1_2.modify
  if L3_2 then
    L3_2 = setmetatable
    L4_2 = L5_1
    L5_2 = A1_2.modify
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L5_2.__index = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.foreach_alive_unit
  L5_2 = L2_1.camp
  L5_2 = L5_2.left
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L8_2 = L6_2
    L7_2 = L6_2.add_buff
    L9_2 = L2_2
    L7_2(L8_2, L9_2)
  end
end

L3_1.hero_add_buff = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = assert
  L3_2 = L4_1
  L4_2 = A1_2.param
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = A1_2.modify
  if L3_2 then
    L3_2 = setmetatable
    L4_2 = L5_1
    L5_2 = A1_2.modify
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L5_2.__index = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.foreach_alive_unit
  L5_2 = L2_1.camp
  L5_2 = L5_2.right
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L6_2.config
    L7_2 = L7_2.is_boss
    if L7_2 == true then
      L8_2 = L6_2
      L7_2 = L6_2.add_buff
      L9_2 = L2_2
      L7_2(L8_2, L9_2)
    end
  end
end

L3_1.monster_boss_add_buff = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    return
  end
  L2_2 = A1_2["function"]
  L2_2 = L3_1[L2_2]
  if L2_2 then
    L3_2 = L2_2
    L4_2 = A0_2
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "not found buff class func"
    L5_2 = A1_2["function"]
    L3_2(L4_2, L5_2)
  end
end

L3_1.check_apply_buffs = L6_1
return L3_1
