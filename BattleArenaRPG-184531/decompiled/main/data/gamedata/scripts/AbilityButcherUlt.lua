local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    return
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affect_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L6_2.buff_effects
    L7_2 = L7_2.untargetable
    if L7_2 then
    else
      L7_2 = Engine
      L7_2 = L7_2.calc_distance_sq
      L8_2 = L6_2.position
      L9_2 = A1_2.position
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 ^ 0.5
      L8_2 = A1_2.aoe
      if L7_2 < L8_2 then
        L8_2 = A1_2.affected_unit
        L8_2 = L8_2[L6_2]
        if not L8_2 then
          L8_2 = A1_2.affected_unit
          L8_2[L6_2] = true
          L8_2 = 403
          L9_2 = A1_2.damage
          L10_2 = common
          L10_2 = L10_2.wraptable
          L11_2 = Defs
          L11_2 = L11_2.buffs
          L11_2 = L11_2.by_id
          L11_2 = L11_2[L8_2]
          L12_2 = {}
          L12_2.HEALTH_SUPPLY = L9_2
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = Buff
          L11_2 = L11_2.create
          L12_2 = L10_2
          L13_2 = L6_2
          L14_2 = A1_2.unit
          L11_2 = L11_2(L12_2, L13_2, L14_2)
          L13_2 = L6_2
          L12_2 = L6_2.add_buff
          L14_2 = L11_2
          L15_2 = A1_2.unit
          L12_2(L13_2, L14_2, L15_2)
          L12_2 = Defs
          L12_2 = L12_2.buffs
          L12_2 = L12_2.by_id
          L10_2 = L12_2[404]
          L13_2 = L6_2
          L12_2 = L6_2.add_buff
          L14_2 = L10_2
          L15_2 = A1_2.unit
          L12_2(L13_2, L14_2, L15_2)
        end
      else
        L8_2 = A1_2.affected_unit
        L8_2 = L8_2[L6_2]
        if L8_2 then
          L8_2 = A1_2.affected_unit
          L8_2[L6_2] = nil
          L9_2 = L6_2
          L8_2 = L6_2.remove_buff_by_id
          L10_2 = 403
          L8_2(L9_2, L10_2)
          L9_2 = L6_2
          L8_2 = L6_2.remove_buff_by_id
          L10_2 = 404
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.affect_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.remove_buff_by_id
    L8_2 = 403
    L6_2(L7_2, L8_2)
    L7_2 = L5_2
    L6_2 = L5_2.remove_buff_by_id
    L8_2 = 404
    L6_2(L7_2, L8_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = common
  L6_2 = L6_2.copy
  L7_2 = A2_2.position
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.unit
  L8_2 = {}
  L9_2 = L7_2.opp_camp
  L8_2.affected_camp = L9_2
  L8_2.position = L6_2
  L8_2.effect = "HeroButcher#animation_HeroButcher_Sp1_pool"
  L9_2 = L5_2 + 1
  L8_2.interval = L9_2
  L8_2.time = L5_2
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[3]
  L8_2.effect_scale = L9_2
  L8_2.z = -300
  L9_2 = {}
  L9_2.aoe = L4_2
  L9_2.start_damage = 0
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[4]
  L9_2.damage = L10_2
  L10_2 = L0_1.create
  L11_2 = L7_2
  L12_2 = L8_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.update
  L13_2 = L1_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.update = L11_2
  L11_2 = override_method
  L12_2 = L10_2.terminate
  L13_2 = L2_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.terminate = L11_2
  L11_2 = {}
  L10_2.affected_unit = L11_2
  L11_2 = L7_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

L4_1 = ability
L5_1 = L4_1
L4_1 = L4_1.register_additional_effect
L6_1 = Defs
L6_1 = L6_1.effects
L6_1 = L6_1.by_name
L6_1 = L6_1.HeroButcher_Sp1_pool
L4_1(L5_1, L6_1)
L4_1 = ability
L5_1 = override_method
L6_1 = ability
L6_1 = L6_1.take_effect_on
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.take_effect_on = L5_1
