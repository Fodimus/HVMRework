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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = #A0_2
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = common
    L8_2 = L8_2.is_element_in_table
    L9_2 = A0_2[L7_2]
    L9_2 = L9_2.def
    L9_2 = L9_2.tags
    L10_2 = "ordu"
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = A0_2[L7_2]
      L8_2(L9_2, L10_2)
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = A0_2[L7_2]
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = L1_2
  L5_2 = L2_2
  return L4_2, L5_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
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
  L6_2 = L2_1
  L7_2 = L4_2
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = 1
  L9_2 = L3_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = A0_2
    L12_2 = A0_2.get_random_target
    L14_2 = L6_2
    L12_2, L13_2 = L12_2(L13_2, L14_2)
    if not L12_2 then
      L15_2 = A0_2
      L14_2 = A0_2.get_random_target
      L16_2 = L7_2
      L14_2, L15_2 = L14_2(L15_2, L16_2)
      L13_2 = L15_2
      L12_2 = L14_2
      if not L12_2 then
        L15_2 = A0_2
        L14_2 = A0_2.get_random_target
        L16_2 = L5_2
        L14_2, L15_2 = L14_2(L15_2, L16_2)
        L13_2 = L15_2
        L12_2 = L14_2
        if not L12_2 then
          return
        else
          L14_2 = table
          L14_2 = L14_2.remove
          L15_2 = L5_2
          L16_2 = L13_2
          L14_2(L15_2, L16_2)
        end
      else
        L14_2 = table
        L14_2 = L14_2.remove
        L15_2 = L7_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
      L14_2 = {}
      L15_2 = Constants
      L15_2 = L15_2.damage_type
      L15_2 = L15_2.holy
      L14_2.damage_type = L15_2
      L14_2.field = "hp"
      L14_2.source = L2_2
      L16_2 = A0_2
      L15_2 = A0_2.get_arg0
      L15_2 = L15_2(L16_2)
      L14_2.amount = L15_2
      L16_2 = A0_2
      L15_2 = A0_2.do_damage
      L17_2 = L12_2
      L18_2 = L14_2
      L15_2, L16_2 = L15_2(L16_2, L17_2, L18_2)
      if L15_2 then
        L18_2 = L12_2
        L17_2 = L12_2.add_effect
        L19_2 = {}
        L20_2 = Defs
        L20_2 = L20_2.effects
        L20_2 = L20_2.by_name
        L20_2 = L20_2.HeroApprentice_epic_5_atk_goal
        L19_2.def = L20_2
        L19_2.external = true
        L17_2(L18_2, L19_2)
      end
    else
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L6_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
      L14_2 = {}
      L15_2 = Constants
      L15_2 = L15_2.damage_type
      L15_2 = L15_2.holy
      L14_2.damage_type = L15_2
      L14_2.field = "hp"
      L14_2.source = L2_2
      L16_2 = A0_2
      L15_2 = A0_2.get_arg0
      L15_2 = L15_2(L16_2)
      L15_2 = L15_2 * 2
      L14_2.amount = L15_2
      L16_2 = A0_2
      L15_2 = A0_2.do_damage
      L17_2 = L12_2
      L18_2 = L14_2
      L15_2, L16_2 = L15_2(L16_2, L17_2, L18_2)
      if L15_2 then
        L18_2 = L12_2
        L17_2 = L12_2.add_effect
        L19_2 = {}
        L20_2 = Defs
        L20_2 = L20_2.effects
        L20_2 = L20_2.by_name
        L20_2 = L20_2.HeroApprentice_epic_5_atk_goal
        L19_2.def = L20_2
        L19_2.external = true
        L17_2(L18_2, L19_2)
        L17_2 = Buff
        L17_2 = L17_2.create
        L18_2 = A0_2.def
        L18_2 = L18_2.skill
        L18_2 = L18_2.buff
        L19_2 = L12_2
        L20_2 = L2_2
        L17_2 = L17_2(L18_2, L19_2, L20_2)
        L19_2 = L12_2
        L18_2 = L12_2.add_buff
        L20_2 = L17_2
        L21_2 = L2_2
        L18_2(L19_2, L20_2, L21_2)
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
  L5_2 = L5_2.HeroApprentice_epic_5_atk_goal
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
