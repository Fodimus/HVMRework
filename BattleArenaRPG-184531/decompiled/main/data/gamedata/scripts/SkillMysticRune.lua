local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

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
    L5_2 = L5_2[3]
    if L4_2 <= L5_2 then
      L5_2 = relic
      L5_2.cast_after_death = true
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

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = Constants
  L5_2 = L5_2.camp
  L5_2 = L5_2.both
  L6_2 = {}
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.self_camp
    L10_2 = L2_2.opp_camp
    if L9_2 == L10_2 then
      L9_2 = common
      L9_2 = L9_2.wraptable
      L10_2 = assert
      L11_2 = Defs
      L11_2 = L11_2.buffs
      L11_2 = L11_2.by_id
      L12_2 = A0_2.def
      L12_2 = L12_2.skill
      L12_2 = L12_2.script_args
      L12_2 = L12_2[1]
      L11_2 = L11_2[L12_2]
      L10_2 = L10_2(L11_2)
      L11_2 = {}
      L13_2 = A0_2
      L12_2 = A0_2.get_arg0
      L12_2 = L12_2(L13_2)
      L11_2.time = L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = L9_2
      L12_2 = L8_2
      L13_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = L8_2
      L11_2 = L8_2.add_buff
      L13_2 = L10_2
      L14_2 = L2_2
      L11_2(L12_2, L13_2, L14_2)
    else
      L9_2 = common
      L9_2 = L9_2.wraptable
      L10_2 = assert
      L11_2 = Defs
      L11_2 = L11_2.buffs
      L11_2 = L11_2.by_id
      L12_2 = A0_2.def
      L12_2 = L12_2.skill
      L12_2 = L12_2.script_args
      L12_2 = L12_2[2]
      L11_2 = L11_2[L12_2]
      L10_2 = L10_2(L11_2)
      L11_2 = {}
      L12_2 = A0_2.def
      L12_2 = L12_2.skill
      L12_2 = L12_2.script_args
      L12_2 = L12_2[4]
      L11_2.MAGIC_SPEEDER = L12_2
      L12_2 = L2_2.attribs
      L12_2 = L12_2.MAGIC_STRENGTH
      L11_2.MAGIC_STRENGTH = L12_2
      L13_2 = A0_2
      L12_2 = A0_2.get_arg0
      L12_2 = L12_2(L13_2)
      L11_2.time = L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = L9_2
      L12_2 = L8_2
      L13_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = L8_2
      L11_2 = L8_2.add_buff
      L13_2 = L10_2
      L14_2 = L2_2
      L11_2(L12_2, L13_2, L14_2)
    end
    L10_2 = L8_2
    L9_2 = L8_2.add_effect
    L11_2 = {}
    L12_2 = Defs
    L12_2 = L12_2.effects
    L12_2 = L12_2.by_name
    L12_2 = L12_2.HeroGoggles_sp3_area
    L11_2.def = L12_2
    L11_2.external = true
    L9_2(L10_2, L11_2)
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
  L5_2 = L5_2.BossHeroShaman_ring
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGoggles_sp3_area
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
L6_1 = L6_1.apply_start_change
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply_start_change = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0.55
L7_1.name = "activate"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
