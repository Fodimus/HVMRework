local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 0.7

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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.unit
  L3_2 = nil
  L4_2 = pairs
  L5_2 = L2_2.def
  L5_2 = L5_2.tags
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L8_2 == "hunter" then
      L3_2 = true
    end
  end
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_summoned = true
  L7_2.is_boss = true
  L8_2 = Constants
  L8_2 = L8_2.unit_type
  L8_2 = L8_2.hero
  L7_2.unit_type = L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.search_camp_targets
  L7_2 = L2_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L8_2.is_boss = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L6_2.source = L2_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L7_2 = 0
  L8_2 = A0_2.def
  L8_2 = L8_2.skill
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L9_2 = 1
  L10_2 = L8_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = A0_2
    L13_2 = A0_2.get_random_target
    L15_2 = L4_2
    L13_2, L14_2 = L13_2(L14_2, L15_2)
    if not L13_2 then
      L16_2 = A0_2
      L15_2 = A0_2.get_random_target
      L17_2 = L5_2
      L15_2, L16_2 = L15_2(L16_2, L17_2)
      L14_2 = L16_2
      L13_2 = L15_2
      if not L13_2 then
        break
      end
      L15_2 = table
      L15_2 = L15_2.remove
      L16_2 = L5_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    else
      L15_2 = table
      L15_2 = L15_2.remove
      L16_2 = L4_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
    L16_2 = A0_2
    L15_2 = A0_2.do_damage
    L17_2 = L13_2
    L18_2 = L6_2
    L15_2(L16_2, L17_2, L18_2)
    L16_2 = L13_2
    L15_2 = L13_2.add_effect
    L17_2 = {}
    L18_2 = Defs
    L18_2 = L18_2.effects
    L18_2 = L18_2.by_name
    L18_2 = L18_2.HeroSwordMaster_rare_1_sp2_goal
    L17_2.def = L18_2
    L17_2.external = true
    L15_2(L16_2, L17_2)
    if L3_2 then
      L15_2 = L13_2.mp
      if 0 < L15_2 then
        L15_2 = {}
        L16_2 = Constants
        L16_2 = L16_2.damage_type
        L16_2 = L16_2.holy
        L15_2.damage_type = L16_2
        L15_2.field = "mp"
        L15_2.source = L2_2
        L16_2 = L13_2.mp
        L15_2.amount = L16_2
        L17_2 = A0_2
        L16_2 = A0_2.do_damage
        L18_2 = L13_2
        L19_2 = L15_2
        L16_2, L17_2 = L16_2(L17_2, L18_2, L19_2)
        L18_2 = L17_2 or L18_2
        if not L17_2 then
          L18_2 = 0
        end
        L7_2 = L7_2 + L18_2
      end
    end
  end
  if L3_2 and 0 < L7_2 then
    L10_2 = A0_2
    L9_2 = A0_2.search_camp_targets
    L11_2 = L2_2.opp_camp
    L11_2 = -L11_2
    L12_2 = {}
    L12_2.is_summoned = true
    L12_2.is_boss = true
    L13_2 = Constants
    L13_2 = L13_2.unit_type
    L13_2 = L13_2.hero
    L12_2.unit_type = L13_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = A0_2
    L10_2 = A0_2.get_random_target
    L12_2 = L9_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L13_2 = A0_2
      L12_2 = A0_2.do_heal
      L14_2 = L10_2
      L15_2 = L7_2
      L16_2 = "mp"
      L12_2(L13_2, L14_2, L15_2, L16_2)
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
  L5_2 = L5_2.HeroSwordMaster_rare_1_sp2_goal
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
L8_1.name = "apply"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
