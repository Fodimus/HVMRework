local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.random"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.attribs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = {}

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = 1
  end
  L7_2 = L1_1._runes_types
  L8_2 = L0_1.copy
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = nil
  if A3_2 then
    L9_2 = A3_2
  else
    L10_2 = A0_2.ds
    L10_2 = L10_2.user
    L11_2 = L10_2
    L10_2 = L10_2.get_rnd_rune_seed
    L12_2 = A0_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L2_1
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    L9_2 = L11_2
    L11_2 = A0_2.ds
    L11_2 = L11_2.user
    L12_2 = L11_2
    L11_2 = L11_2.update_rnd_rune_seed
    L13_2 = A0_2
    L11_2(L12_2, L13_2)
  end
  L10_2 = 0
  L11_2 = 0
  L12_2 = math
  L12_2 = L12_2.floor
  L13_2 = #L8_2
  L13_2 = A2_2 / L13_2
  L12_2 = L12_2(L13_2)
  L10_2 = L12_2
  L12_2 = math
  L12_2 = L12_2.fmod
  L13_2 = A2_2
  L14_2 = #L8_2
  L12_2 = L12_2(L13_2, L14_2)
  L11_2 = L12_2
  if 0 < L10_2 then
    L12_2 = ipairs
    L13_2 = L8_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L1_1._runes_by_type_quality
      L17_2 = L17_2[L16_2]
      L17_2 = L17_2[L6_2]
      L19_2 = L9_2
      L18_2 = L9_2.random
      L20_2 = 1
      L21_2 = #L17_2
      L18_2 = L18_2(L19_2, L20_2, L21_2)
      L19_2 = L17_2[L18_2]
      L20_2 = L19_2.id
      L21_2 = L19_2.id
      L21_2 = L5_2[L21_2]
      if not L21_2 then
        L21_2 = 0
      end
      L21_2 = L21_2 + L10_2
      L5_2[L20_2] = L21_2
      L21_2 = L9_2
      L20_2 = L9_2.rand32
      L20_2(L21_2)
    end
  end
  L12_2 = 1
  L13_2 = L11_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = L9_2
    L16_2 = L9_2.random
    L18_2 = 1
    L19_2 = #L8_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = L8_2[L16_2]
    L18_2 = table
    L18_2 = L18_2.remove
    L19_2 = L8_2
    L20_2 = L16_2
    L18_2(L19_2, L20_2)
    L18_2 = L1_1._runes_by_type_quality
    L18_2 = L18_2[L17_2]
    L18_2 = L18_2[L6_2]
    L20_2 = L9_2
    L19_2 = L9_2.random
    L21_2 = 1
    L22_2 = #L18_2
    L19_2 = L19_2(L20_2, L21_2, L22_2)
    L20_2 = L18_2[L19_2]
    L21_2 = L20_2.id
    L22_2 = L20_2.id
    L22_2 = L5_2[L22_2]
    if not L22_2 then
      L22_2 = 0
    end
    L22_2 = L22_2 + 1
    L5_2[L21_2] = L22_2
    L22_2 = L9_2
    L21_2 = L9_2.rand32
    L21_2(L22_2)
  end
  L12_2 = pairs
  L13_2 = L5_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = L4_2
    L19_2 = {}
    L19_2.id = L15_2
    L19_2.amount = L16_2
    L20_2 = L4_1.reward_type
    L20_2 = L20_2.rune
    L19_2.type = L20_2
    L17_2(L18_2, L19_2)
  end
  L12_2 = table
  L12_2 = L12_2.sort
  L13_2 = L4_2
  
  function L14_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L12_2(L13_2, L14_2)
  return L4_2
end

L5_1.get_rnd_runes = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L2_2[L8_2] = L6_2
  end
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L8_2 = L2_2[L8_2]
    if L8_2 then
      L8_2 = L7_2.id
      L8_2 = L2_2[L8_2]
      L8_2 = A0_2[L8_2]
      L9_2 = L8_2.amount
      L10_2 = L7_2.amount
      L9_2 = L9_2 + L10_2
      L8_2.amount = L9_2
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L8_2 = L7_2.id
      L9_2 = #A0_2
      L2_2[L8_2] = L9_2
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.drop_rune_rnd
  if not L2_2 then
    L2_2 = {}
    A0_2.drop_rune_rnd = L2_2
  end
  L2_2 = L6_1
  L3_2 = A0_2.drop_rune_rnd
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.register_rnd_runes = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  if not A0_2 or not A1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L1_1._runes_by_type_quality
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2[1]
  return L3_2
end

L5_1.get_rune_by_tq = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 0
  L3_2 = A0_2
  L4_2 = 2
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L1_1.runes_levelup
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.spark
    L2_2 = L2_2 + L9_2
  end
  L4_2 = L1_1.items
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L4_2.enhance_value
  L6_2 = L2_2 / L6_2
  L6_2 = L6_2 / 5
  L5_2 = L5_2(L6_2)
  L2_2 = L5_2
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = L2_2
  L7_2 = 1
  return L5_2(L6_2, L7_2)
end

L5_1.calc_spark_refund = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if 0 < L6_2 then
      L7_2 = string
      L7_2 = L7_2.match
      L8_2 = L5_2
      L9_2 = "^(%d+)_rune_(%d+)"
      L7_2, L8_2 = L7_2(L8_2, L9_2)
      L9_2 = tonumber
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      L10_2 = tonumber
      L11_2 = L7_2
      L10_2 = L10_2(L11_2)
      if L9_2 then
        L11_2 = L1_1.runes
        L11_2 = L11_2.by_id
        L11_2 = L11_2[L9_2]
        if L11_2 then
          L12_2 = {}
          L12_2.id = L9_2
          L12_2.def = L11_2
          L12_2.count = 1
          L12_2.level = L6_2
          L1_2[L10_2] = L12_2
        end
      end
    end
  end
  return L1_2
end

L5_1.parse_hero_rune = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if 0 < L6_2 then
      L7_2 = string
      L7_2 = L7_2.match
      L8_2 = L5_2
      L9_2 = "^(%d+)_rune_(%d+)"
      L7_2, L8_2 = L7_2(L8_2, L9_2)
      L9_2 = tonumber
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      L10_2 = tonumber
      L11_2 = L7_2
      L10_2 = L10_2(L11_2)
      if L9_2 then
        L11_2 = L1_1.titans_runes
        L11_2 = L11_2.by_id
        L11_2 = L11_2[L9_2]
        if L11_2 then
          L12_2 = {}
          L12_2.id = L9_2
          L12_2.def = L11_2
          L12_2.count = 1
          L12_2.level = L6_2
          L1_2[L10_2] = L12_2
        end
      end
    end
  end
  return L1_2
end

L5_1.parse_titans_rune = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  if A1_2 then
    L3_2 = A1_2.level
    if L3_2 then
      goto lbl_8
    end
  end
  L3_2 = 0
  ::lbl_8::
  if 0 < L3_2 then
    L4_2 = A0_2.rune_template_def
    L4_2 = L4_2.levels
    L4_2 = L4_2[L3_2]
    if L4_2 then
      L5_2 = L3_1.attrib_names
      L6_2 = ipairs
      L7_2 = L5_2
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = L10_2
        L12_2 = "_INC"
        L11_2 = L11_2 .. L12_2
        L11_2 = L4_2[L11_2]
        if not L11_2 then
          L11_2 = 0
        end
        L12_2 = L10_2
        L13_2 = "_MIN"
        L12_2 = L12_2 .. L13_2
        L12_2 = L4_2[L12_2]
        if not L12_2 then
          L12_2 = 0
        end
        if 0 < L11_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L2_2
          L15_2 = {}
          L15_2.n = L10_2
          L15_2.p = L11_2
          L15_2.m = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
  end
  return L2_2
end

L5_1.get_rune_args = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  if not A0_2 or not A1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L1_1._titans_runes_by_type_quality
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2[1]
  return L3_2
end

L5_1.get_titans_rune_by_tq = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 0
  L3_2 = A0_2
  L4_2 = 2
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L1_1.titans_runes_levelup
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.spark
    L2_2 = L2_2 + L9_2
  end
  L4_2 = L1_1.items
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L4_2.enhance_value
  L6_2 = L2_2 / L6_2
  L6_2 = L6_2 / 5
  L5_2 = L5_2(L6_2)
  L2_2 = L5_2
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = L2_2
  L7_2 = 1
  return L5_2(L6_2, L7_2)
end

L5_1.calc_titans_spark_refund = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = 1
  end
  L7_2 = L1_1._runes_types
  L8_2 = L0_1.copy
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = nil
  if A3_2 then
    L9_2 = A3_2
  else
    L10_2 = A0_2.ds
    L10_2 = L10_2.user
    L11_2 = L10_2
    L10_2 = L10_2.get_rnd_rune_seed
    L12_2 = A0_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L2_1
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    L9_2 = L11_2
    L11_2 = A0_2.ds
    L11_2 = L11_2.user
    L12_2 = L11_2
    L11_2 = L11_2.update_rnd_rune_seed
    L13_2 = A0_2
    L11_2(L12_2, L13_2)
  end
  L10_2 = 0
  L11_2 = 0
  L12_2 = math
  L12_2 = L12_2.floor
  L13_2 = #L8_2
  L13_2 = A2_2 / L13_2
  L12_2 = L12_2(L13_2)
  L10_2 = L12_2
  L12_2 = math
  L12_2 = L12_2.fmod
  L13_2 = A2_2
  L14_2 = #L8_2
  L12_2 = L12_2(L13_2, L14_2)
  L11_2 = L12_2
  if 0 < L10_2 then
    L12_2 = ipairs
    L13_2 = L8_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L1_1._titans_runes_by_type_quality
      L17_2 = L17_2[L16_2]
      L17_2 = L17_2[L6_2]
      L19_2 = L9_2
      L18_2 = L9_2.random
      L20_2 = 1
      L21_2 = #L17_2
      L18_2 = L18_2(L19_2, L20_2, L21_2)
      L19_2 = L17_2[L18_2]
      L20_2 = L19_2.id
      L21_2 = L19_2.id
      L21_2 = L5_2[L21_2]
      if not L21_2 then
        L21_2 = 0
      end
      L21_2 = L21_2 + L10_2
      L5_2[L20_2] = L21_2
      L21_2 = L9_2
      L20_2 = L9_2.rand32
      L20_2(L21_2)
    end
  end
  L12_2 = 1
  L13_2 = L11_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = L9_2
    L16_2 = L9_2.random
    L18_2 = 1
    L19_2 = #L8_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = L8_2[L16_2]
    L18_2 = table
    L18_2 = L18_2.remove
    L19_2 = L8_2
    L20_2 = L16_2
    L18_2(L19_2, L20_2)
    L18_2 = L1_1._titans_runes_by_type_quality
    L18_2 = L18_2[L17_2]
    L18_2 = L18_2[L6_2]
    L20_2 = L9_2
    L19_2 = L9_2.random
    L21_2 = 1
    L22_2 = #L18_2
    L19_2 = L19_2(L20_2, L21_2, L22_2)
    L20_2 = L18_2[L19_2]
    L21_2 = L20_2.id
    L22_2 = L20_2.id
    L22_2 = L5_2[L22_2]
    if not L22_2 then
      L22_2 = 0
    end
    L22_2 = L22_2 + 1
    L5_2[L21_2] = L22_2
    L22_2 = L9_2
    L21_2 = L9_2.rand32
    L21_2(L22_2)
  end
  L12_2 = pairs
  L13_2 = L5_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = L4_2
    L19_2 = {}
    L19_2.id = L15_2
    L19_2.amount = L16_2
    L20_2 = L4_1.reward_type
    L20_2 = L20_2.titans_rune
    L19_2.type = L20_2
    L17_2(L18_2, L19_2)
  end
  L12_2 = table
  L12_2 = L12_2.sort
  L13_2 = L4_2
  
  function L14_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L12_2(L13_2, L14_2)
  return L4_2
end

L5_1.get_titans_rnd_runes = L7_1
return L5_1
