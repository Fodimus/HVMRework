local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 0.5

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.check_alive_ally
      L5_2 = L5_2(L6_2)
      if 0 < L4_2 or L5_2 then
        L6_2 = relic
        L7_2 = L6_2
        L6_2 = L6_2.activate
        L6_2(L7_2)
      end
    end
  end
  return L3_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.hp
  L4_2 = A1_2.start_health
  if L3_2 < L4_2 then
    L3_2 = A1_2.need_dmg
    L4_2 = A1_2.start_health
    L5_2 = A1_2.unit
    L5_2 = L5_2.hp
    L4_2 = L4_2 - L5_2
    L3_2 = L3_2 - L4_2
    A1_2.need_dmg = L3_2
    L3_2 = A1_2.unit
    L3_2 = L3_2.hp
    A1_2.start_health = L3_2
    L3_2 = A1_2.need_dmg
    if L3_2 < 0 then
      A1_2.timer = 0
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = A0_2.unit
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L3_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_summoned = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = #L4_2
  if L5_2 == 0 then
    return
  end
  L5_2 = L2_2.rand
  L7_2 = L5_2
  L6_2 = L5_2.random
  L8_2 = 1
  L9_2 = #L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L4_2[L6_2]
  L9_2 = L7_2
  L8_2 = L7_2.add_effect
  L10_2 = {}
  L11_2 = Defs
  L11_2 = L11_2.effects
  L11_2 = L11_2.by_name
  L11_2 = L11_2.Lily_sp2_impact_effect
  L10_2.def = L11_2
  L11_2 = L7_2.position
  L10_2.origin = L11_2
  L8_2(L9_2, L10_2)
  L8_2 = Buff
  L8_2 = L8_2.create
  L9_2 = A0_2.def
  L9_2 = L9_2.skill
  L9_2 = L9_2.buff
  L10_2 = L7_2
  L11_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.need_dmg = L9_2
  L9_2 = L7_2.hp
  L8_2.start_health = L9_2
  L9_2 = override_method
  L10_2 = L8_2.update
  L11_2 = L2_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.update = L9_2
  L10_2 = L7_2
  L9_2 = L7_2.add_buff
  L11_2 = L8_2
  L12_2 = L3_2
  L9_2(L10_2, L11_2, L12_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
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
  L5_2 = L5_2.Lily_sp2_impact_effect
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Sleep_green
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
L8_1 = L8_1.apply_start_change
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
L6_1 = relic
L6_1.cast_after_death = true
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L3_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
