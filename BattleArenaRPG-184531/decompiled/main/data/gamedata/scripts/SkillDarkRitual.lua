local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 0.35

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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = A0_2.unit
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = A0_2.unit
  L6_2 = L6_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_summoned = true
  L7_2.is_boss = true
  L8_2 = Constants
  L8_2 = L8_2.unit_type
  L8_2 = L8_2.hero
  L7_2.unit_type = L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = #L4_2
  if L5_2 == 0 then
    return
  end
  L5_2 = L4_2[1]
  if L3_2 then
    L7_2 = L3_2
    L6_2 = L3_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = L5_2.hp
      L7_2 = L5_2.attribs
      L7_2 = L7_2.HP
      L6_2 = L6_2 / L7_2
      L7_2 = L3_2.hp
      L8_2 = L3_2.attribs
      L8_2 = L8_2.HP
      L7_2 = L7_2 / L8_2
      L9_2 = L5_2
      L8_2 = L5_2.is_invulnerable
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = L5_2
        L8_2 = L5_2.add_invulnerable_popup
        L8_2(L9_2)
        L9_2 = L3_2
        L8_2 = L3_2.add_miss_popup
        L8_2(L9_2)
        return
      end
      if L6_2 > L7_2 then
        L9_2 = L3_2
        L8_2 = L3_2.add_effect
        L10_2 = {}
        L11_2 = Defs
        L11_2 = L11_2.effects
        L11_2 = L11_2.by_name
        L11_2 = L11_2.lightning
        L10_2.def = L11_2
        L11_2 = L3_2.position
        L10_2.origin = L11_2
        L8_2(L9_2, L10_2)
        L9_2 = L5_2
        L8_2 = L5_2.add_effect
        L10_2 = {}
        L11_2 = Defs
        L11_2 = L11_2.effects
        L11_2 = L11_2.by_name
        L11_2 = L11_2.lightning
        L10_2.def = L11_2
        L11_2 = L5_2.position
        L10_2.origin = L11_2
        L8_2(L9_2, L10_2)
        L9_2 = L5_2
        L8_2 = L5_2.set_hp
        L10_2 = L5_2.attribs
        L10_2 = L10_2.HP
        L10_2 = L7_2 * L10_2
        L8_2(L9_2, L10_2)
        L9_2 = L3_2
        L8_2 = L3_2.set_hp
        L10_2 = L3_2.attribs
        L10_2 = L10_2.HP
        L10_2 = L6_2 * L10_2
        L8_2(L9_2, L10_2)
      end
    end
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
  L5_2 = L5_2.lightning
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
