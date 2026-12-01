local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.skill"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.buff"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.unit"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.titan_chain"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.titan_projectile"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  if A1_2 and A2_2 then
    L3_2 = 100
    L4_2 = ipairs
    L5_2 = A1_2.def
    L5_2 = L5_2.element
    if not L5_2 then
      L5_2 = {}
    end
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L2_1.titans_elements
      L9_2 = L9_2.by_name
      L9_2 = L9_2[L8_2]
      L10_2 = ipairs
      L11_2 = A2_2.def
      L11_2 = L11_2.element
      if not L11_2 then
        L11_2 = {}
      end
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = ipairs
        L16_2 = L9_2.relation
        L16_2 = L16_2.by_id_sorted
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = L19_2.name
          if L20_2 == L14_2 then
            L20_2 = L19_2.value
            L3_2 = L3_2 + L20_2
            break
          end
        end
      end
    end
    L4_2 = L3_2 * 0.01
    return L4_2
  end
  L3_2 = 1
  return L3_2
end

L8_1.get_element_coeff = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L6_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

L8_1.create_chain = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L7_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

L8_1.create_projectile = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.power
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if A1_2 and A2_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_element_coeff
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L3_2 = L3_2 * L5_2
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L8_1.power = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.buff_def
  L3_2 = L2_2.HEALTH_SUPPLY
  if L3_2 then
    L3_2 = L2_2.HEALTH_SUPPLY
    if L3_2 < 0 then
      L4_2 = A0_2
      L3_2 = A0_2.get_element_coeff
      L5_2 = A0_2.unit
      L6_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L4_2 = L0_1.wraptable
      L5_2 = L2_2
      L6_2 = {}
      L7_2 = L2_2.HEALTH_SUPPLY
      L7_2 = L7_2 * L3_2
      L6_2.HEALTH_SUPPLY = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      L2_2 = L4_2
    end
  end
  L3_2 = L3_1
  L4_2 = L2_2
  L5_2 = A1_2
  L6_2 = A0_2.unit
  return L3_2(L4_2, L5_2, L6_2)
end

L8_1.create_buff = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.take_effect_on
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L8_1.base_take_effect_on = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.base_take_effect_on
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = A0_2.unit
    L6_2 = ipairs
    L7_2 = L5_2.support_skill_list
    if not L7_2 then
      L7_2 = {}
    end
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = string
      L11_2 = L11_2.find
      L12_2 = L10_2.name
      L13_2 = A0_2.name
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L12_2 = L10_2
        L11_2 = L10_2.take_effect_on
        L13_2 = A1_2
        L14_2 = A2_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L8_1.take_effect_on = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
end

L8_1.get_bonus_damage = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = 0
  L3_2 = A0_2.def
  L4_2 = A0_2.group_def
  L5_2 = A0_2.level
  L6_2 = assert
  L7_2 = L3_2.passive_attr
  L6_2 = L6_2(L7_2)
  L7_2 = L8_1.get_pasv_skill_value
  L8_2 = A0_2.def
  L9_2 = L4_2
  L10_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2[L6_2]
  if L8_2 then
    L8_2 = pairs
    L9_2 = A1_2[L6_2]
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L4_1.attribs_gs
      L13_2 = L13_2[L11_2]
      L13_2 = L7_2 * L13_2
      L13_2 = L13_2 * L12_2
      L13_2 = L13_2 * 3
      L2_2 = L2_2 + L13_2
    end
  else
    L8_2 = L4_1.attribs_gs
    L8_2 = L8_2[L6_2]
    if not L8_2 then
      L8_2 = 0
    end
    L8_2 = L7_2 * L8_2
    L2_2 = L8_2 * 3
  end
  L8_2 = L0_1.str_round
  L9_2 = L2_2 / 100
  return L8_2(L9_2)
end

L8_1.calc_passive_gs = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = 0
  L3_2 = A0_2.def
  L4_2 = A0_2.group_def
  L5_2 = A0_2.level
  L6_2 = 1
  L7_2 = 2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = "passive_"
    L11_2 = L9_2
    L10_2 = L10_2 .. L11_2
    L11_2 = L3_2[L10_2]
    if L11_2 and L11_2 ~= "" then
      L12_2 = L10_2
      L13_2 = "_base"
      L12_2 = L12_2 .. L13_2
      L13_2 = L3_2[L12_2]
      if not L13_2 then
        L13_2 = 0
      end
      L14_2 = 0
      L15_2 = ipairs
      L16_2 = L4_2.growths
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L20_2 = L19_2.field
        if L20_2 == L12_2 then
          L20_2 = L19_2.value
          L14_2 = L14_2 + L20_2
        end
      end
      L15_2 = L0_1.str_round
      L16_2 = L5_2 - 1
      L16_2 = L16_2 * L14_2
      L16_2 = L13_2 + L16_2
      L15_2 = L15_2(L16_2)
      L13_2 = L15_2
      L15_2 = A1_2[L11_2]
      if L15_2 then
        L15_2 = pairs
        L16_2 = A1_2[L11_2]
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = L4_1.attribs_gs
          L20_2 = L20_2[L18_2]
          L20_2 = L13_2 * L20_2
          L20_2 = L20_2 * L19_2
          L20_2 = L20_2 * 3
          L2_2 = L2_2 + L20_2
        end
      else
        L15_2 = L4_1.attribs_gs
        L15_2 = L15_2[L11_2]
        if not L15_2 then
          L15_2 = 0
        end
        L15_2 = L13_2 * L15_2
        L15_2 = L15_2 * 3
        L2_2 = L2_2 + L15_2
      end
    end
  end
  L6_2 = L0_1.str_round
  L7_2 = L2_2 / 100
  return L6_2(L7_2)
end

L8_1.calc_connection_gs = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = 0
  L3_2 = 1
  L4_2 = A0_2.group_def
  L5_2 = A0_2.def
  L6_2 = A0_2.level
  L7_2 = assert
  L8_2 = L5_2.passive_attr
  L7_2 = L7_2(L8_2)
  if L7_2 == "HEAL_MOD" then
    L3_2 = 100
  end
  L8_2 = L8_1.get_pasv_skill_value
  L9_2 = L5_2
  L10_2 = L4_2
  L11_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = A1_2[L7_2]
  if L9_2 then
    L9_2 = pairs
    L10_2 = A1_2[L7_2]
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L4_1.attribs_gs
      L14_2 = L14_2[L12_2]
      L14_2 = L8_2 * L14_2
      L14_2 = L14_2 * L13_2
      L14_2 = L14_2 * 3
      L2_2 = L2_2 + L14_2
    end
  else
    L9_2 = L4_1.attribs_gs
    L9_2 = L9_2[L7_2]
    if not L9_2 then
      L9_2 = 0
    end
    L9_2 = L8_2 * L9_2
    L2_2 = L9_2 * 3
  end
  L9_2 = L5_2.active_type
  L10_2 = L5_1.skill_active_type
  L10_2 = L10_2.negative_aura
  if L9_2 == L10_2 then
    L2_2 = -L2_2
  end
  L9_2 = L0_1.str_round
  L10_2 = L2_2 * L3_2
  L10_2 = L10_2 / 100
  return L9_2(L10_2)
end

L8_1.calc_gs_for_aura = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = A0_2.unit
  L2_2 = L2_2.skill_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.unit
    L6_2 = L6_2.basic_skill
    if L5_2 ~= L6_2 then
      L6_2 = L5_2.gs_cd
      if not L6_2 then
        L8_2 = L5_2
        L7_2 = L5_2.get_cost_mp
        L7_2 = L7_2(L8_2)
        if 0 < L7_2 then
          L8_2 = L5_2
          L7_2 = L5_2.get_waited_manulal_cd
          L7_2 = L7_2(L8_2)
          L6_2 = L7_2
        else
          L7_2 = math
          L7_2 = L7_2.max
          L8_2 = L5_2.def
          L8_2 = L8_2.cd
          L9_2 = L5_2.def
          L9_2 = L9_2.global_cd
          L7_2 = L7_2(L8_2, L9_2)
          L6_2 = L7_2
          if L6_2 <= 0 or 999 <= L6_2 then
            L6_2 = 12
          end
        end
        L5_2.gs_cd = L6_2
      end
    end
  end
  L1_2 = A0_2.gs_cd
  L1_2 = 5 / L1_2
  if L1_2 < 0.1 then
    L1_2 = 0.1
  end
  L2_2 = L1_2 - 0.1
  L2_2 = L2_2 * 0.2
  L2_2 = 0.2 + L2_2
  return L2_2
end

L8_1.calc_skill_portion = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = string
  L1_2 = L1_2.match
  L2_2 = A0_2.name
  L3_2 = "^([%w_]+)_support"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = ""
  end
  L2_2 = 0
  L3_2 = A0_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2[L1_2]
  if not L3_2 then
    return L2_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.gs_by_damage_type
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 + L4_2
  L5_2 = A0_2
  L4_2 = A0_2.gs_by_knock
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 + L4_2
  L5_2 = A0_2
  L4_2 = A0_2.gs_by_buff
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 + L4_2
  L5_2 = L3_2
  L4_2 = L3_2.calc_events_multiplier
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.calc_aoe_multiplier
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.calc_aoe_multiplier
  L6_2 = L6_2(L7_2)
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = L5_2
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2 = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.calc_track_multiplier
  L7_2 = L7_2(L8_2)
  L9_2 = L3_2
  L8_2 = L3_2.calc_track_multiplier
  L8_2 = L8_2(L9_2)
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = L7_2
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L7_2 = L9_2
  L9_2 = 0.2
  L10_2 = L3_2.gs_cd
  if L10_2 then
    L11_2 = L3_2
    L10_2 = L3_2.calc_skill_portion
    L10_2 = L10_2(L11_2)
    L9_2 = L10_2
  end
  L10_2 = L2_2 * L4_2
  L10_2 = L10_2 * L5_2
  L2_2 = L10_2 * L7_2
  return L2_2
end

L8_1.calc_support_gs = L9_1
return L8_1
