local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = relic
  L5_2 = L5_2.active_in_battle
  if not L5_2 then
    L5_2 = relic
    L5_2 = L5_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if L4_2 <= L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L6_2 = Constants
  L6_2 = L6_2.unit_type
  L6_2 = L6_2.hero
  L5_2.unit_type = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2[1]
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.search_camp_targets
    L5_2 = L1_2.opp_camp
    L6_2 = {}
    L6_2.enchanted = true
    L6_2.is_boss = true
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2 = L3_2
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.attribs
    L2_3 = L2_3.HP
    L3_3 = A1_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L2_2[1]
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L5_2 = L2_2
    L4_2 = L2_2.is_stable
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = L2_2.battle
      L4_2 = L4_2.delegate
      if L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.add_effect
        L7_2 = {}
        L8_2 = Defs
        L8_2 = L8_2.effects
        L8_2 = L8_2.by_name
        L8_2 = L8_2.HeroScorpion_teleport_start
        L7_2.def = L8_2
        L8_2 = L2_2.position
        L7_2.origin = L8_2
        L5_2(L6_2, L7_2)
      end
      L6_2 = L2_2
      L5_2 = L2_2.set_position_near_target
      L7_2 = L3_2
      L8_2 = 65
      L9_2 = 1
      L10_2 = 100
      L11_2 = 1
      L12_2 = L2_2.direction
      L12_2 = -L12_2
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      if L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.add_effect
        L7_2 = {}
        L8_2 = Defs
        L8_2 = L8_2.effects
        L8_2 = L8_2.by_name
        L8_2 = L8_2.HeroScorpion_teleport_end
        L7_2.def = L8_2
        L8_2 = L2_2.position
        L7_2.origin = L8_2
        L5_2(L6_2, L7_2)
      end
    end
    L4_2 = {}
    L5_2 = Constants
    L5_2 = L5_2.damage_type
    L5_2 = L5_2.holy
    L4_2.damage_type = L5_2
    L4_2.field = "mp"
    L4_2.source = L2_2
    L5_2 = L3_2.attribs
    L5_2 = L5_2.MP
    L7_2 = A0_2
    L6_2 = A0_2.get_arg0
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 * L6_2
    L5_2 = L5_2 * 0.01
    L4_2.amount = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.do_damage
    L7_2 = L3_2
    L8_2 = L4_2
    L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = {}
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.holy
    L7_2.damage_type = L8_2
    L7_2.field = "hp"
    L7_2.source = L2_2
    L8_2 = L3_2.attribs
    L8_2 = L8_2.HP
    L10_2 = A0_2
    L9_2 = A0_2.get_arg0
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 * L9_2
    L8_2 = L8_2 * 0.01
    L7_2.amount = L8_2
    L4_2 = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.do_damage
    L9_2 = L3_2
    L10_2 = L4_2
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 or L5_2 then
      if 0 < L8_2 then
        L10_2 = A0_2
        L9_2 = A0_2.do_heal
        L11_2 = L2_2
        L12_2 = L8_2
        L13_2 = "hp"
        L14_2 = L2_2
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
        L10_2 = L2_2
        L9_2 = L2_2.add_effect
        L11_2 = {}
        L12_2 = Defs
        L12_2 = L12_2.effects
        L12_2 = L12_2.by_name
        L12_2 = L12_2.heal_plus
        L11_2.def = L12_2
        L11_2.external = true
        L9_2(L10_2, L11_2)
      end
      if 0 < L6_2 then
        L10_2 = A0_2
        L9_2 = A0_2.do_heal
        L11_2 = L2_2
        L12_2 = L6_2
        L13_2 = "mp"
        L14_2 = L2_2
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
      end
      L10_2 = L3_2
      L9_2 = L3_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.HeroMech_Grenade_Explosion
      L11_2.def = L12_2
      L11_2.external = true
      L9_2(L10_2, L11_2)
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
  L5_2 = L5_2.HeroScorpion_teleport_start
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroScorpion_teleport_end
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMech_Grenade_Explosion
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
L8_1 = L1_1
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
