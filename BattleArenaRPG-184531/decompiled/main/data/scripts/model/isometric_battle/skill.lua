local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.engine"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.skill"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_battle.projectile"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.start
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L5_1.start = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.optional_type
  if not L3_2 then
    L3_2 = A0_2.def
    L3_2 = L3_2.target_type
  end
  L4_2 = L3_1.skill_target_type
  L4_2 = L4_2.unknown
  if L3_2 == L4_2 then
    L4_2 = false
    L5_2 = "unknown target type"
    return L4_2, L5_2
  end
  L4_2 = false
  L5_2 = A0_2.def
  L6_2 = A0_2.unit
  L7_2 = nil
  L9_2 = A0_2
  L8_2 = A0_2.get_cost_mp
  L8_2 = L8_2(L9_2)
  L9_2 = L6_2.attribs
  L9_2 = L9_2.REDUCE_ENERGY_CONSUMPTION
  L9_2 = L9_2 * 0.01
  L9_2 = 1 - L9_2
  L8_2 = L8_2 * L9_2
  L9_2 = L6_2.mp
  if L8_2 > L9_2 then
    L9_2 = false
    L10_2 = "mp"
    return L9_2, L10_2
  end
  L9_2 = A0_2.paused
  if L9_2 then
    L9_2 = false
    L10_2 = "paused"
    return L9_2, L10_2
  end
  L9_2 = A0_2.cd_remaining
  if 0 < L9_2 then
    L9_2 = false
    L10_2 = "cd"
    return L9_2, L10_2
  end
  L9_2 = A0_2.def
  L9_2 = L9_2.damage_type
  L10_2 = A0_2.unit
  L10_2 = L10_2.buff_effects
  L10_2 = L10_2.fear
  if L10_2 then
    L10_2 = false
    L11_2 = "fear"
    return L10_2, L11_2
  end
  L10_2 = L3_1.damage_type
  L10_2 = L10_2.phisical
  if L9_2 == L10_2 then
    L10_2 = A0_2.unit
    L10_2 = L10_2.buff_effects
    L10_2 = L10_2.disarm
    if L10_2 then
      L10_2 = false
      L11_2 = "disarm"
      return L10_2, L11_2
    end
  end
  L10_2 = L3_1.damage_type
  L10_2 = L10_2.phisical
  if L9_2 ~= L10_2 then
    L10_2 = A0_2.unit
    L10_2 = L10_2.buff_effects
    L10_2 = L10_2.silence
    if L10_2 then
      L10_2 = false
      L11_2 = "silence"
      return L10_2, L11_2
    end
  end
  L10_2 = L3_1.damage_type
  L10_2 = L10_2.heal
  if L9_2 == L10_2 then
    L10_2 = A0_2.unit
    L10_2 = L10_2.buff_effects
    L10_2 = L10_2.silenceHeal
    if L10_2 then
      L10_2 = false
      L11_2 = "silenceHeal"
      return L10_2, L11_2
    end
  end
  L10_2 = L6_2.manual_skill
  if A0_2 == L10_2 then
    L10_2 = A0_2.unit
    L10_2 = L10_2.buff_effects
    L10_2 = L10_2.no_cast_ult
    if L10_2 then
      L10_2 = false
      L11_2 = "no_cast_ult"
      return L10_2, L11_2
    end
  end
  L10_2 = L6_2.basic_skill
  if A0_2 ~= L10_2 then
    L10_2 = L6_2.buff_effects
    L10_2 = L10_2.death_bringer
    if not L10_2 then
      L10_2 = L6_2.buff_effects
      L10_2 = L10_2.onlyatk
      if not L10_2 then
        goto lbl_120
      end
    end
    L10_2 = false
    L11_2 = L6_2.buff_effects
    L11_2 = L11_2.death_bringer
    if L11_2 then
      L11_2 = "death_bringer"
      if L11_2 then
        goto lbl_119
      end
    end
    L11_2 = "onlyatk"
    ::lbl_119::
    return L10_2, L11_2
  end
  ::lbl_120::
  if not A2_2 then
    L10_2 = L5_2.target_type
    L11_2 = L3_1.skill_target_type
    L11_2 = L11_2.self
    if L10_2 == L11_2 then
      L11_2 = A0_2
      L10_2 = A0_2.select_target
      L12_2 = A1_2
      L10_2 = L10_2(L11_2, L12_2)
      A1_2 = L10_2
    else
      L11_2 = A0_2
      L10_2 = A0_2.target_selector
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L11_2 = A0_2
        L10_2 = A0_2.select_target
        L12_2 = A1_2
        L10_2 = L10_2(L11_2, L12_2)
        A1_2 = L10_2
      end
    end
    if A1_2 then
      L11_2 = A1_2
      L10_2 = A1_2.is_alive
      L10_2 = L10_2(L11_2)
      if not L10_2 then
        L11_2 = A0_2
        L10_2 = A0_2.select_target
        L12_2 = nil
        L10_2 = L10_2(L11_2, L12_2)
        A1_2 = L10_2
        L7_2 = A1_2
      end
    end
    if not A1_2 then
      L10_2 = false
      L11_2 = "no target"
      return L10_2, L11_2
    end
    L10_2 = A1_2.buff_effects
    L10_2 = L10_2.untargetable
    if L10_2 then
      L10_2 = false
      L11_2 = "untargetable"
      return L10_2, L11_2
    end
    L10_2 = A1_2.self_camp
    L12_2 = A0_2
    L11_2 = A0_2.target_camp
    L11_2 = L11_2(L12_2)
    L10_2 = L10_2 * L11_2
    if L10_2 < 0 then
      L10_2 = false
      L11_2 = "target camp"
      return L10_2, L11_2
    end
    L10_2 = A1_2.define_out_of_view
    if L10_2 then
      L10_2 = false
      L11_2 = "out_of_view"
      return L10_2, L11_2
    end
    L10_2 = L1_1.calc_distance_sq
    L11_2 = A1_2.position
    L12_2 = A0_2.unit
    L12_2 = L12_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2 ^ 0.5
    L11_2 = A0_2.unit
    L12_2 = L11_2
    L11_2 = L11_2.is_in_attack_range
    L13_2 = A1_2.position
    L14_2 = A0_2.max_range
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if not L11_2 then
      L11_2 = false
      L12_2 = "too far"
      return L11_2, L12_2
    end
    L11_2 = A0_2.min_range
    if L10_2 < L11_2 then
      L11_2 = false
      L12_2 = "too near"
      return L11_2, L12_2
    end
  end
  L10_2 = L5_2.outside_screen
  if not L10_2 then
    L11_2 = L6_2
    L10_2 = L6_2.is_out_of_view
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = false
      L11_2 = "outside stage"
      return L10_2, L11_2
    end
  end
  L10_2 = true
  L11_2 = nil
  L12_2 = L7_2
  return L10_2, L11_2, L12_2
end

L5_1.can_cast_with_target = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L4_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

L5_1.create_projectile = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2.unit
  L4_2 = L3_2.position
  L5_2 = L3_2.buff_effects
  L5_2 = L5_2.enchanted
  L6_2 = nil
  if A1_2 then
    L7_2 = math
    L7_2 = L7_2.huge
    L7_2 = -L7_2
    L8_2 = nil
    L9_2 = L3_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.foreach_alive_unit
    L12_2 = A0_2
    L11_2 = A0_2.target_camp
    L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L11_2(L12_2)
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L12_2 in L9_2, L10_2, L11_2 do
      L13_2 = L12_2.buff_effects
      L13_2 = L13_2.untargetable
      if L13_2 then
      elseif L5_2 and L12_2 == L3_2 then
      else
        L14_2 = L12_2
        L13_2 = L12_2.is_force_target
        L15_2 = L3_2.position
        L13_2 = L13_2(L14_2, L15_2)
        if L13_2 then
          L8_2 = L12_2
          break
        else
          L13_2 = true
          L14_2 = A0_2.manual_position
          if L14_2 then
            L14_2 = L1_1.vec_sub
            L15_2 = L12_2.position
            L16_2 = A0_2.manual_position
            L14_2 = L14_2(L15_2, L16_2)
            L16_2 = A0_2
            L15_2 = A0_2.test_point_in_target_circle
            L17_2 = L14_2
            L15_2 = L15_2(L16_2, L17_2)
            L13_2 = L15_2
          end
          if L13_2 then
            L15_2 = L3_2
            L14_2 = L3_2.is_in_attack_range
            L16_2 = L12_2.position
            L17_2 = A0_2.max_range
            L14_2 = L14_2(L15_2, L16_2, L17_2)
            if L14_2 then
              L14_2 = A1_2
              L15_2 = L12_2
              L14_2 = L14_2(L15_2)
              if L7_2 < L14_2 then
                L7_2 = L14_2
                L8_2 = L12_2
              end
            end
          end
        end
      end
    end
    L6_2 = L8_2
  elseif A2_2 then
    L7_2 = nil
    L8_2 = L3_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A0_2
    L10_2 = A0_2.target_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L11_2.buff_effects
      L12_2 = L12_2.untargetable
      if L12_2 then
      elseif L5_2 and L11_2 == L3_2 then
      else
        L13_2 = L11_2
        L12_2 = L11_2.is_force_target
        L14_2 = L3_2.position
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L7_2 = L11_2
          break
        else
          L12_2 = true
          L13_2 = A0_2.manual_position
          if L13_2 then
            L13_2 = L1_1.vec_sub
            L14_2 = L11_2.position
            L15_2 = A0_2.manual_position
            L13_2 = L13_2(L14_2, L15_2)
            L15_2 = A0_2
            L14_2 = A0_2.test_point_in_target_circle
            L16_2 = L13_2
            L14_2 = L14_2(L15_2, L16_2)
            L12_2 = L14_2
          end
          if L12_2 then
            L13_2 = A0_2.unit
            L14_2 = L13_2
            L13_2 = L13_2.is_in_attack_range
            L15_2 = L11_2.position
            L16_2 = A0_2.max_range
            L13_2 = L13_2(L14_2, L15_2, L16_2)
            if L13_2 then
              L13_2 = A2_2
              L14_2 = L11_2
              L13_2 = L13_2(L14_2)
              if L13_2 then
                L7_2 = L11_2
              end
            end
          end
        end
      end
    end
    L6_2 = L7_2
  end
  return L6_2
end

L5_1.select_special_target = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.cd_remaining
  if L3_2 == 999 then
    return
  end
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L5_1.update = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.optional_type
  if not L1_2 then
    L1_2 = A0_2.def
    L1_2 = L1_2.target_type
  end
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.unknown
  if L1_2 == L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.select_target
  L3_2 = A0_2
  L4_2 = ...
  return L2_2(L3_2, L4_2)
end

L5_1.select_target = L6_1
return L5_1
