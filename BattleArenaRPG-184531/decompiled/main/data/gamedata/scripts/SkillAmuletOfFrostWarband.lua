local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 0.75
L1_1 = 10
L2_1 = 4069
L3_1 = -50

function L4_1(A0_2, A1_2, A2_2)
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L6_1(A0_2, A1_2)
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
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L2_1
  L6_2 = L6_2[L7_2]
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L6_2.not_need_mod = true
  L7_2 = L1_1
  L6_2.time = L7_2
  L7_2 = L3_1
  L6_2.MAGIC_SPEEDER = L7_2
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.shader_light_blue
  L6_2.effect = L7_2
  L6_2.effect_name = "shader_light_blue"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  A0_2.triggered_units = L5_2
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Buff
    L10_2 = L10_2.create
    L11_2 = L4_2
    L12_2 = L9_2
    L13_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = L9_2
    L11_2 = L9_2.add_buff
    L13_2 = L10_2
    L14_2 = L2_2
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.triggered_units
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
    L12_2 = L9_2
    L11_2 = L9_2.add_effect
    L13_2 = {}
    L14_2 = Defs
    L14_2 = L14_2.effects
    L14_2 = L14_2.by_name
    L14_2 = L14_2.HeroFrostninja_Sp1_Clone
    L13_2.def = L14_2
    L13_2.external = true
    L11_2(L12_2, L13_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.holy
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L3_2.source = L2_2
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.amount = L4_2
  L4_2 = ipairs
  L5_2 = A0_2.triggered_units
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.do_damage
    L11_2 = L8_2
    L12_2 = L3_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroFrostninja_Sp1_Clone
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L5_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0.55
L12_1.name = "activate"
L12_1.on_start = L6_1
L13_1 = {}
L13_1.time = 0
L13_1.name = "deal_damage"
L13_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L9_1.stages = L10_1
