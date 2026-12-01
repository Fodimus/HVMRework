local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A1_2.unit
    L4_2 = L2_2
    L3_2 = L2_2.get_affected_camp
    L5_2 = L2_2.opp_camp
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = #L3_2
    if L4_2 < 1 then
      return
    end
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if L4_2 > L5_2 then
      L6_2 = L2_2.battle
      L6_2 = L6_2.rand
      L7_2 = 1
      L8_2 = L5_2
      L9_2 = 1
      for L10_2 = L7_2, L8_2, L9_2 do
        L12_2 = L6_2
        L11_2 = L6_2.random
        L13_2 = 1
        L14_2 = #L3_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = L3_2[L11_2]
        A1_2.target = L12_2
        L12_2 = A0_2
        L13_2 = A1_2
        L12_2(L13_2)
        L12_2 = table
        L12_2 = L12_2.remove
        L13_2 = L3_2
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    else
      L6_2 = ipairs
      L7_2 = L3_2
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        A1_2.target = L10_2
        L11_2 = A0_2
        L12_2 = A1_2
        L11_2(L12_2)
      end
      L5_2 = L5_2 - L4_2
      L6_2 = L2_2.battle
      L6_2 = L6_2.rand
      L7_2 = 1
      L8_2 = L5_2
      L9_2 = 1
      for L10_2 = L7_2, L8_2, L9_2 do
        L12_2 = L6_2
        L11_2 = L6_2.random
        L13_2 = 1
        L14_2 = #L3_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = L3_2[L11_2]
        A1_2.target = L12_2
        L12_2 = A0_2
        L13_2 = A1_2
        L12_2(L13_2)
      end
    end
    L6_2 = L2_2.position
    L7_2 = L2_2.battle
    L7_2 = L7_2.stage_rect
    L7_2 = L7_2.maxX
    L7_2 = L7_2 * 0.5
    L6_2[1] = L7_2
  else
    L2_2 = A1_2.attack_counter
    if L2_2 == 2 then
      L2_2 = A1_2.unit
      L3_2 = L2_2.support_skills
      L3_2 = L3_2.TitanDragon_ult_support
      if L3_2 then
        L4_2 = L2_2.battle
        L5_2 = L4_2
        L4_2 = L4_2.foreach_alive_unit
        L7_2 = L3_2
        L6_2 = L3_2.affected_camp
        L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L6_2(L7_2)
        L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
        for L7_2 in L4_2, L5_2, L6_2 do
          L8_2 = Engine
          L8_2 = L8_2.calc_distance_sq
          L9_2 = L7_2.position
          L10_2 = L2_2.position
          L8_2 = L8_2(L9_2, L10_2)
          L8_2 = L8_2 ^ 0.5
          L9_2 = L3_2.def
          L9_2 = L9_2.aoe_radius
          if L8_2 < L9_2 then
            L10_2 = L3_2
            L9_2 = L3_2.take_effect_on
            L11_2 = L7_2
            L9_2(L10_2, L11_2)
          end
        end
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L6_2 = L6_2[L7_2]
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = L6_2
    L9_2 = A2_2
    L10_2 = L3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = A2_2
    L8_2 = A2_2.add_buff
    L10_2 = L7_2
    L11_2 = A1_2.caster
    L8_2(L9_2, L10_2, L11_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L3_2 = L2_2
  L2_2 = L2_2.add_buff
  L4_2 = A1_2.paired_buff
  L5_2 = A1_2.caster
  L2_2(L3_2, L4_2, L5_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff
  L4_2 = A1_2.paired_buff
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.skills
  L5_2 = L5_2.TitanDragon_pasv1
  L7_2 = L5_2
  L6_2 = L5_2.create_buff
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.paired_buff = L6_2
  L7_2 = override_method
  L8_2 = L6_2.on_added
  L9_2 = L6_1
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.on_added = L7_2
  L7_2 = override_method
  L8_2 = L6_2.on_removed
  L9_2 = L7_1
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.on_removed = L7_2
  return L4_2
end

L9_1 = titan
L9_1 = L9_1.skills
L9_1 = L9_1.TitanDragon_ult
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_buff
  L12_1 = L0_1
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.start
  L12_1 = L2_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.start = L10_1
  L10_1 = override_method
  L11_1 = L9_1.finish
  L12_1 = L3_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.finish = L10_1
  L10_1 = override_method
  L11_1 = L9_1.do_attack
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.do_attack = L10_1
end
L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanDragon_pasv1
L11_1 = titan
L11_1 = L11_1.support_skills
L11_1 = L11_1.TitanDragon_atk_support
if L10_1 then
  L12_1 = override_method
  L13_1 = L9_1.create_buff
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L9_1.create_buff = L12_1
  if L11_1 then
    L12_1 = override_method
    L13_1 = L11_1.create_buff
    L14_1 = L8_1
    L12_1 = L12_1(L13_1, L14_1)
    L11_1.create_buff = L12_1
  end
end
L12_1 = titan
L12_1 = L12_1.support_skills
L12_1 = L12_1.TitanDragon_ult_support
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
end
