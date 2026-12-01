local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 0.5

function L1_1(A0_2, A1_2, A2_2)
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
  if L4_2 <= L5_2 and 0 < L4_2 then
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

function L2_1(A0_2, A1_2)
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L3_2 = 0
  if L2_2 then
    L5_2 = L2_2
    L4_2 = L2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.search_camp_targets
      L6_2 = L2_2.opp_camp
      L7_2 = {}
      L7_2.enchanted = true
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L5_2 = #L4_2
      if L5_2 == 0 then
        return
      end
      L5_2 = ipairs
      L6_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = {}
        L11_2 = Constants
        L11_2 = L11_2.damage_type
        L11_2 = L11_2.holy
        L10_2.damage_type = L11_2
        L10_2.field = "hp"
        L10_2.source = L2_2
        L12_2 = A0_2
        L11_2 = A0_2.get_arg0
        L11_2 = L11_2(L12_2)
        L10_2.amount = L11_2
        L12_2 = A0_2
        L11_2 = A0_2.do_damage
        L13_2 = L9_2
        L14_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if L11_2 then
          L12_2 = L9_2
          L11_2 = L9_2.add_effect
          L13_2 = {}
          L14_2 = Defs
          L14_2 = L14_2.effects
          L14_2 = L14_2.by_name
          L14_2 = L14_2.HeroFrozenHeart_epic_4_Sp1_Field
          L13_2.def = L14_2
          L13_2.external = true
          L11_2(L12_2, L13_2)
        end
        L12_2 = L9_2
        L11_2 = L9_2.is_alive
        L11_2 = L11_2(L12_2)
        if not L11_2 then
          L3_2 = L3_2 + 1
        end
      end
    end
  end
  if 0 < L3_2 then
    L4_2 = L3_2 * 0.2
    L5_2 = L2_2.attribs
    L5_2 = L5_2.HP
    L4_2 = L4_2 * L5_2
    L5_2 = Defs
    L5_2 = L5_2.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.heal_plus
    L7_2 = L2_2
    L6_2 = L2_2.add_effect
    L8_2 = {}
    L8_2.def = L5_2
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.do_heal
    L8_2 = L2_2
    L9_2 = L4_2
    L10_2 = "hp"
    L11_2 = L2_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroFrozenHeart_epic_4_Sp1_Field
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

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.apply_start_change
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
