local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 30
L1_1 = 0.375

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 - A2_2
  while L3_2 <= 0 do
    L4_2 = L1_1
    L3_2 = L3_2 + L4_2
    L4_2 = A1_2.source_relic
    L5_2 = L4_2
    L4_2 = L4_2.search_all_targets
    L6_2 = A1_2.unit
    L6_2 = L6_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = #L4_2
    if 0 < L5_2 then
      L5_2 = A1_2.unit
      L5_2 = L5_2.battle
      L5_2 = L5_2.rand
      L7_2 = L5_2
      L6_2 = L5_2.random
      L8_2 = 1
      L9_2 = #L4_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = L4_2[L6_2]
      L8_2 = {}
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.magic
      L8_2.damage_type = L9_2
      L8_2.field = "hp"
      L9_2 = A1_2.unit
      L8_2.source = L9_2
      L9_2 = A1_2.damage
      L8_2.amount = L9_2
      L9_2 = A1_2.source_relic
      L10_2 = L9_2
      L9_2 = L9_2.do_damage
      L11_2 = L7_2
      L12_2 = L8_2
      L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 and L10_2 then
        L11_2 = A1_2.total_times
        L11_2 = L11_2 + 1
        A1_2.total_times = L11_2
        L11_2 = 1
        L12_2 = A1_2.total_times
        if 2 < L12_2 then
          L11_2 = 0.8
        end
        L12_2 = A1_2.total_dmg
        L13_2 = L10_2 * L11_2
        L12_2 = L12_2 + L13_2
        A1_2.total_dmg = L12_2
      end
    end
  end
  A1_2.attack_timer = L3_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A3_2
  L4_2 = A3_2.do_heal
  L6_2 = A0_2
  L7_2 = A2_2
  L8_2 = "hp"
  L9_2 = A1_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
  L4_2.def = L5_2
  L4_2.external = true
  L6_2 = A0_2
  L5_2 = A0_2.is_alive
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.add_effect
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.battle_effect_ref
  if L2_2 then
    L2_2 = A1_2.battle_effect_ref
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    A1_2.battle_effect_ref = nil
  end
  L2_2 = L3_1
  L3_2 = A1_2.caster
  L4_2 = A1_2.caster
  L5_2 = A1_2.total_dmg
  L5_2 = L5_2 * 0.5
  L6_2 = A1_2.source_relic
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.buff
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = L2_2
  L5_2 = A0_2.unit
  L6_2 = A0_2.unit
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2.source_relic = A0_2
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.damage = L4_2
  L4_2 = L1_1
  L3_2.attack_timer = L4_2
  L3_2.total_dmg = 0
  L3_2.total_times = 0
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L2_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L4_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Bats
  L4_2.def = L5_2
  L5_2 = {}
  L6_2 = 400
  L7_2 = -20
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.origin = L5_2
  L5_2 = A0_2.unit
  L5_2 = L5_2.direction
  L4_2.dir = L5_2
  L5_2 = A0_2.unit
  L6_2 = L5_2
  L5_2 = L5_2.add_buff
  L7_2 = L3_2
  L8_2 = A0_2.unit
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.delegate
  if L5_2 then
    L5_2 = A0_2.unit
    L5_2 = L5_2.battle
    L5_2 = L5_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.battle_effect_ref = L5_2
  end
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Bats
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.update
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
