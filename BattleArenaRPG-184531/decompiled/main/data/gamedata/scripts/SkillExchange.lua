local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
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
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.self_camp
  L5_2 = -L5_2
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.remove_invincibility_buff
    L9_2(L10_2)
    L9_2 = {}
    L10_2 = Constants
    L10_2 = L10_2.damage_type
    L10_2 = L10_2.holy
    L9_2.damage_type = L10_2
    L9_2.field = "hp"
    L9_2.source = L2_2
    L10_2 = L8_2.attribs
    L10_2 = L10_2.HP
    L11_2 = A0_2.def
    L11_2 = L11_2.skill
    L11_2 = L11_2.script_args
    L11_2 = L11_2[2]
    L10_2 = L10_2 * L11_2
    L9_2.amount = L10_2
    L11_2 = A0_2
    L10_2 = A0_2.do_damage
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L8_2
    L10_2 = L8_2.add_effect
    L12_2 = {}
    L13_2 = Defs
    L13_2 = L13_2.effects
    L13_2 = L13_2.by_name
    L13_2 = L13_2.Destroyer_laser_explosion
    L12_2.def = L13_2
    L12_2.external = true
    L10_2(L11_2, L12_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L2_2.self_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_summoned = true
  L7_2.is_boss = true
  L8_2 = Constants
  L8_2 = L8_2.unit_type
  L8_2 = L8_2.hero
  L7_2.unit_type = L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = common
    L10_2 = L10_2.wraptable
    L11_2 = assert
    L12_2 = A0_2.def
    L12_2 = L12_2.skill
    L12_2 = L12_2.buff
    L11_2 = L11_2(L12_2)
    L12_2 = {}
    L14_2 = A0_2
    L13_2 = A0_2.get_arg0
    L13_2 = L13_2(L14_2)
    L12_2.time = L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L10_2
    L13_2 = L9_2
    L14_2 = L2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = A0_2
    L12_2 = A0_2.apply_buff
    L14_2 = L9_2
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
  end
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
  L5_2 = L5_2.Destroyer_laser_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBladesKing_ult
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
