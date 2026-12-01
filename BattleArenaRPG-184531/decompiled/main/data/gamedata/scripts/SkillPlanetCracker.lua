local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 400
L1_1 = 3
L2_1 = 30

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L2_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = false
  L6_2.is_boss = false
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L4_3 = L2_3 > L3_3
    return L4_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.holy
  L4_2.damage_type = L5_2
  L4_2.field = "hp"
  L4_2.source = L2_2
  L4_2.amount = 1
  L5_2 = 0
  L6_2 = L1_1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2[L8_2]
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = L9_2.buff_effects
        L10_2 = L10_2.noheal
        if not L10_2 then
          L10_2 = L9_2.attribs
          L10_2 = L10_2.HP
          L10_2 = L10_2 * 0.01
          L12_2 = A0_2
          L11_2 = A0_2.get_arg0
          L11_2 = L11_2(L12_2)
          L10_2 = L10_2 * L11_2
          L4_2.amount = L10_2
          L11_2 = A0_2
          L10_2 = A0_2.do_damage
          L12_2 = L9_2
          L13_2 = L4_2
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    end
  end
  L5_2 = L2_2.battle
  L5_2 = L5_2.delegate
  if L5_2 then
    L5_2 = L2_2.battle
    L5_2 = L5_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.Flame_sp1
    L7_2.def = L8_2
    L8_2 = {}
    L9_2 = L0_1
    L10_2 = 0
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L7_2.origin = L8_2
    L8_2 = {}
    L9_2 = 2
    L10_2 = 2
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L7_2.scale = L8_2
    L5_2(L6_2, L7_2)
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Flame_sp1
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.update
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
