local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.buff_effects
  L4_2 = L4_2.stun
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L4_2 = L3_2.relic_ban
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
  L4_2 = A1_2.heal_delay
  if L4_2 then
    L4_2 = A1_2.heal_delay
    L4_2 = L4_2 - A2_2
    A1_2.heal_delay = L4_2
    L4_2 = A1_2.heal_delay
    if L4_2 <= 0 then
      L5_2 = A1_2
      L4_2 = A1_2.search_all_targets
      L6_2 = L3_2.opp_camp
      L6_2 = -L6_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = ipairs
      L6_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = {}
        L11_2 = Defs
        L11_2 = L11_2.effects
        L11_2 = L11_2.by_name
        L11_2 = L11_2.heal_plus
        L10_2.def = L11_2
        L10_2.external = true
        L12_2 = L9_2
        L11_2 = L9_2.add_effect
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
        L12_2 = A1_2
        L11_2 = A1_2.do_heal
        L13_2 = L9_2
        L15_2 = A1_2
        L14_2 = A1_2.get_arg0
        L14_2 = L14_2(L15_2)
        L15_2 = "hp"
        L16_2 = L3_2
        L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
      end
      A1_2.update_all_time = nil
      A1_2.heal_delay = nil
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.holy
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L3_2.source = L2_2
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.amount = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L2_2.opp_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.do_damage
    L12_2 = L9_2
    L13_2 = L3_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.hurt
      L10_2(L11_2)
    end
  end
  L5_2 = A0_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.delegate
  if L5_2 then
    L5_2 = A0_2.unit
    L5_2 = L5_2.battle
    L5_2 = L5_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroAngel_souls_ult
    L7_2.def = L8_2
    L8_2 = {}
    L9_2 = 400
    L10_2 = -20
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L7_2.origin = L8_2
    L8_2 = L2_2.direction
    L7_2.dir = L8_2
    L5_2(L6_2, L7_2)
  end
  A0_2.update_all_time = true
  A0_2.heal_delay = 6
end

function L2_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroAngel_souls_ult
  L3_2(L4_2, L5_2)
end

L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.update
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.update = L4_1
L3_1 = relic
L4_1 = {}
L5_1 = {}
L5_1.time = 0.5
L5_1.name = "wait"
L6_1 = {}
L6_1.time = 0
L6_1.name = "activate"
L6_1.on_start = L1_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.stages = L4_1
