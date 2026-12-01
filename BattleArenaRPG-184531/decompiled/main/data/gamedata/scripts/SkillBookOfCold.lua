local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 20
L1_1 = 4069
L2_1 = -30
L3_1 = require
L4_1 = "model.battle.area"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}

function L6_1(A0_2, A1_2, A2_2)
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

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L5_1[L2_2]
  if L3_2 then
    L5_1[L2_2] = nil
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L4_1
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L5_1[L2_2] = true
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroFrozenHeart_Sp3_Explosion
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = L4_1
  L3_2 = #L3_2
  if L3_2 < 1 then
    return
  end
  L3_2 = A1_2.caster
  L4_2 = ipairs
  L5_2 = L4_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = A1_2.buff_def
    L11_2 = L8_2
    L12_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = L8_2
    L10_2 = L8_2.add_buff
    L12_2 = L9_2
    L13_2 = L3_2
    L10_2(L11_2, L12_2, L13_2)
    L4_1[L7_2] = nil
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = A0_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.buff
    L11_2 = L8_2
    L12_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = A0_2
    L10_2 = A0_2.get_arg0
    L10_2 = L10_2(L11_2)
    L9_2.timer = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_removed
    L12_2 = L7_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_removed = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_added
    L12_2 = L8_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_added = L10_2
    L11_2 = L8_2
    L10_2 = L8_2.add_buff
    L12_2 = L9_2
    L13_2 = L2_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L4_2 = {}
  L5_2 = L2_2.opp_camp
  L4_2.affected_camp = L5_2
  L4_2.interval = 0
  L4_2.time = 999
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L5_2 = {}
  L5_2.name = ""
  L5_2.target = nil
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = assert
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L9_2 = L1_1
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L8_2.not_need_mod = true
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.time = L9_2
  L9_2 = L2_1
  L8_2.MAGIC_SPEEDER = L9_2
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.shader_light_blue
  L8_2.effect = L9_2
  L8_2.effect_name = "shader_light_blue"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.buff_def = L6_2
  L5_2.caster = L2_2
  L6_2 = L3_1.create
  L7_2 = L2_2
  L8_2 = L4_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.update
  L9_2 = L9_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.update = L7_2
  L7_2 = L2_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.add_area
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

function L11_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroFrozenHeart_Sp3_Explosion
  L3_2(L4_2, L5_2)
end

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.update
L15_1 = L6_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.update = L13_1
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "activate"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
