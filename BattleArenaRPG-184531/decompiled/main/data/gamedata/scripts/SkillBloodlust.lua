local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 10

function L1_1(A0_2, A1_2, A2_2)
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

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroFisherKing_epic_1_sp1_area
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.self_camp
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_sq
    L10_2 = L8_2.position
    L11_2 = L2_2.position
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2 ^ 0.5
    L10_2 = A0_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    if L9_2 < L10_2 then
      L10_2 = common
      L10_2 = L10_2.wraptable
      L11_2 = assert
      L12_2 = A0_2.def
      L12_2 = L12_2.skill
      L12_2 = L12_2.buff
      L11_2 = L11_2(L12_2)
      L12_2 = {}
      L13_2 = L8_2.attribs
      L13_2 = L13_2.PHYSICAL_DAMAGE
      L13_2 = L13_2 * 0.3
      L12_2.PHYSICAL_DAMAGE = L13_2
      L13_2 = L8_2.attribs
      L13_2 = L13_2.MAGIC_STRENGTH
      L13_2 = L13_2 * 0.3
      L12_2.MAGIC_STRENGTH = L13_2
      L14_2 = A0_2
      L13_2 = A0_2.get_arg0
      L13_2 = L13_2(L14_2)
      L12_2.time = L13_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L10_2
      L13_2 = L8_2
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = L8_2
      L12_2 = L8_2.add_buff
      L14_2 = L11_2
      L15_2 = L2_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroFisherKing_epic_1_sp1_area
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.shader_red30
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.update
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "activate"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
