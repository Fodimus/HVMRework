local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L2_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = L0_1.merge
  L7_2 = A2_2 or L7_2
  if not A2_2 then
    L7_2 = {}
  end
  L8_2 = {}
  L8_2.estimate_rank = false
  L8_2.estimate_skill = false
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.will_cast_manual_skill = false
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.init_attribs
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.apply_depths_chaos_attribs
  L1_2(L2_2)
end

L2_1.init_attribs = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.battle
  if not L1_2 then
    return
  end
  L1_2 = A0_2.def_attrib_trans
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.battle
  L4_2 = L4_2.active_buffs
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = assert
    L9_2 = L7_2.passive_attr
    L8_2 = L8_2(L9_2)
    L9_2 = L2_2[L8_2]
    if not L9_2 then
      L9_2 = {}
      L2_2[L8_2] = L9_2
    end
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2[L8_2]
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
  end
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.attribs
    L8_2 = L8_2[L6_2]
    L9_2 = 0
    L10_2 = ipairs
    L11_2 = L7_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.add
      if L15_2 then
        L15_2 = L0_1.str_round
        L16_2 = L14_2.value
        L15_2 = L15_2(L16_2)
        L9_2 = L9_2 + L15_2
      else
        L15_2 = L0_1.str_round
        L16_2 = L14_2.value
        L16_2 = L16_2 / 100
        L16_2 = L8_2 * L16_2
        L15_2 = L15_2(L16_2)
        L9_2 = L9_2 + L15_2
      end
    end
    L10_2 = A0_2.attribs
    L11_2 = L0_1.str_round
    L12_2 = A0_2.attribs
    L12_2 = L12_2[L6_2]
    if not L12_2 then
      L12_2 = 0
    end
    L11_2 = L11_2(L12_2)
    L11_2 = L11_2 + L9_2
    L10_2[L6_2] = L11_2
    L10_2 = L1_2[L6_2]
    if L10_2 then
      L10_2 = L1_2[L6_2]
      L11_2 = pairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = A0_2.attribs
        L17_2 = L0_1.str_round
        L18_2 = A0_2.attribs
        L18_2 = L18_2[L14_2]
        L19_2 = L0_1.str_round
        L20_2 = L9_2 * L15_2
        L19_2 = L19_2(L20_2)
        L18_2 = L18_2 + L19_2
        L17_2 = L17_2(L18_2)
        L16_2[L14_2] = L17_2
      end
    end
  end
  L3_2 = ipairs
  L4_2 = A0_2.battle
  L4_2 = L4_2.active_debuffs
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = assert
    L9_2 = L7_2.tag
    L8_2 = L8_2(L9_2)
    if L8_2 == "SPEED_MOD" then
      L9_2 = A0_2.attribs
      L10_2 = L0_1.str_round
      L11_2 = L0_1.str_round
      L12_2 = L7_2.value
      L12_2 = L12_2 / 100
      L12_2 = 1 - L12_2
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L11_2(L12_2)
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L9_2[L8_2] = L10_2
    else
      L9_2 = A0_2.attribs
      L9_2 = L9_2[L8_2]
      if L9_2 == 0 then
        L9_2 = 1
        if L9_2 then
          goto lbl_124
        end
      end
      L9_2 = A0_2.attribs
      L9_2 = L9_2[L8_2]
      ::lbl_124::
      L10_2 = L0_1.str_round
      L11_2 = L7_2.value
      L11_2 = L11_2 / 100
      L11_2 = L9_2 * L11_2
      L10_2 = L10_2(L11_2)
      L11_2 = A0_2.attribs
      L12_2 = L0_1.str_round
      L13_2 = A0_2.attribs
      L13_2 = L13_2[L8_2]
      if not L13_2 then
        L13_2 = 0
      end
      L12_2 = L12_2(L13_2)
      L12_2 = L12_2 - L10_2
      L11_2[L8_2] = L12_2
    end
  end
end

L2_1.apply_depths_chaos_attribs = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.hp_inited
  if L2_2 then
    return
  end
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.init_hp_mp_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.hp
  if L2_2 == 0 then
    L2_2 = A0_2.battle
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.add_must_die
      L4_2 = {}
      L4_2.caster = A0_2
      L2_2(L3_2, L4_2)
      L3_2 = A0_2
      L2_2 = A0_2.do_die
      L4_2 = A0_2
      L2_2(L3_2, L4_2)
    end
  end
end

L2_1.init_hp_mp_info = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.proto
  L1_2 = L1_2.hp_percent
  if L1_2 then
    L1_2 = A0_2.proto
    L1_2 = L1_2.hp_percent
    if L1_2 <= 0 then
      return
    end
  end
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.init_relic
  L2_2 = A0_2
  L1_2(L2_2)
end

L2_1.init_relic = L3_1
return L2_1
