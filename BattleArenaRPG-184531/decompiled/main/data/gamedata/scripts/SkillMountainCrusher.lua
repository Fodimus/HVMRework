local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 0.5
L1_1 = 4127
L2_1 = 550

function L3_1(A0_2, A1_2, A2_2)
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = A0_2.unit
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L3_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = #L4_2
  if 0 < L5_2 then
    L5_2 = {}
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.holy
    L5_2.damage_type = L6_2
    L5_2.field = "hp"
    L5_2.source = L3_2
    L7_2 = A0_2
    L6_2 = A0_2.get_arg0
    L6_2 = L6_2(L7_2)
    L5_2.amount = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L4_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = 1
    L9_2 = L3_2.position
    L9_2 = L9_2[1]
    L10_2 = L6_2.position
    L10_2 = L10_2[1]
    if L9_2 > L10_2 then
      L8_2 = -1
    end
    L9_2 = L2_2.delegate
    if L9_2 then
      L9_2 = L2_2.delegate
      L10_2 = L9_2
      L9_2 = L9_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.HeroFourhand_epic_2_Sp1_crag
      L11_2.def = L12_2
      L12_2 = L3_2.position
      L11_2.origin = L12_2
      L11_2.dir = L8_2
      L11_2.external = true
      L9_2(L10_2, L11_2)
    end
    L9_2 = ipairs
    L10_2 = L4_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = false
      if L8_2 == 1 then
        L15_2 = L3_2.position
        L15_2 = L15_2[1]
        L16_2 = L13_2.position
        L16_2 = L16_2[1]
        L14_2 = L15_2 < L16_2
        if L14_2 then
          L15_2 = L13_2.position
          L15_2 = L15_2[1]
          L16_2 = L3_2.position
          L16_2 = L16_2[1]
          L15_2 = L15_2 - L16_2
          L16_2 = L2_1
          L14_2 = L15_2 < L16_2
        end
      else
        L15_2 = L3_2.position
        L15_2 = L15_2[1]
        L16_2 = L13_2.position
        L16_2 = L16_2[1]
        L14_2 = L15_2 > L16_2
        if L14_2 then
          L15_2 = L3_2.position
          L15_2 = L15_2[1]
          L16_2 = L13_2.position
          L16_2 = L16_2[1]
          L15_2 = L15_2 - L16_2
          L16_2 = L2_1
          L14_2 = L15_2 < L16_2
        end
      end
      if L14_2 then
        L16_2 = A0_2
        L15_2 = A0_2.do_damage
        L17_2 = L13_2
        L18_2 = L5_2
        L15_2 = L15_2(L16_2, L17_2, L18_2)
        if L15_2 then
          L15_2 = Buff
          L15_2 = L15_2.create
          L16_2 = Defs
          L16_2 = L16_2.buffs
          L16_2 = L16_2.by_id
          L17_2 = L1_1
          L16_2 = L16_2[L17_2]
          L17_2 = L13_2
          L18_2 = L3_2
          L15_2 = L15_2(L16_2, L17_2, L18_2)
          L17_2 = A0_2
          L16_2 = A0_2.apply_buff
          L18_2 = L13_2
          L19_2 = L15_2
          L16_2(L17_2, L18_2, L19_2)
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroFourhand_epic_2_Sp1_crag
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Harpy_smoke
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.apply_start_change
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
L7_1 = relic
L7_1.cast_after_death = true
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
