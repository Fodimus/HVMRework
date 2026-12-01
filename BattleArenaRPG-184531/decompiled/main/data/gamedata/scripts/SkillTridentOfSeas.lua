local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 0.75
L1_1 = 200

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L6_2 = false
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_affected_camp
  L6_2 = L2_2.self_camp
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2.hp
  L8_2 = A0_2
  L7_2 = A0_2.do_heal
  L9_2 = L2_2
  L10_2 = L5_2
  L11_2 = "hp"
  L12_2 = L2_2
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = L2_2.hp
  if L6_2 < L7_2 then
    L8_2 = L2_2
    L7_2 = L2_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.HeroSeaLord_ult_splash
    L9_2.def = L10_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.holy
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L7_2.source = L2_2
  L7_2.amount = L5_2
  L8_2 = ipairs
  L9_2 = L3_2 or L9_2
  if not L3_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = Engine
    L13_2 = L13_2.calc_distance_linear
    L14_2 = L12_2.position
    L15_2 = L2_2.position
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L1_1
    if L13_2 <= L14_2 then
      L15_2 = L12_2
      L14_2 = L12_2.take_damage
      L16_2 = L7_2
      L14_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        L15_2 = L12_2
        L14_2 = L12_2.add_effect
        L16_2 = {}
        L17_2 = Defs
        L17_2 = L17_2.effects
        L17_2 = L17_2.by_name
        L17_2 = L17_2.HeroSeaWolf_sp2
        L16_2.def = L17_2
        L16_2.external = true
        L14_2(L15_2, L16_2)
      end
    end
  end
  L8_2 = ipairs
  L9_2 = L4_2 or L9_2
  if not L4_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = Engine
    L13_2 = L13_2.calc_distance_linear
    L14_2 = L12_2.position
    L15_2 = L2_2.position
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L1_1
    if L13_2 <= L14_2 then
      L14_2 = L12_2.hp
      L16_2 = A0_2
      L15_2 = A0_2.do_heal
      L17_2 = L12_2
      L18_2 = L5_2
      L19_2 = "hp"
      L20_2 = L2_2
      L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
      L15_2 = L12_2.hp
      if L14_2 < L15_2 then
        L16_2 = L12_2
        L15_2 = L12_2.add_effect
        L17_2 = {}
        L18_2 = Defs
        L18_2 = L18_2.effects
        L18_2 = L18_2.by_name
        L18_2 = L18_2.heal_plus
        L17_2.def = L18_2
        L17_2.external = true
        L15_2(L16_2, L17_2)
        L16_2 = L12_2
        L15_2 = L12_2.add_effect
        L17_2 = {}
        L18_2 = Defs
        L18_2 = L18_2.effects
        L18_2 = L18_2.by_name
        L18_2 = L18_2.HeroSeaWolf_sp2
        L17_2.def = L18_2
        L17_2.external = true
        L15_2(L16_2, L17_2)
      end
    end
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
  L5_2 = L5_2.HeroSeaLord_ult_splash
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaWolf_sp2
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
L9_1 = L3_1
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
L9_1.name = "apply"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
