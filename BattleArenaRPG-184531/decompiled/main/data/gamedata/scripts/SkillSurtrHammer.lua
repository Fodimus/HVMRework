local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 400
L1_1 = 0.5
L2_1 = require
L3_1 = "model.battle.area"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L1_1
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.caster
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.affected_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_sq
    L9_2 = L7_2.position
    L10_2 = A1_2.position
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L8_2 ^ 0.5
    L9_2 = A1_2.aoe
    if L8_2 < L9_2 then
      L9_2 = A1_2.affected_unit
      L9_2 = L9_2[L7_2]
      if not L9_2 then
        L9_2 = Buff
        L9_2 = L9_2.create
        L10_2 = A1_2.buff
        L11_2 = L7_2
        L12_2 = L3_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L9_2.area = A1_2
        L10_2 = override_method
        L11_2 = L9_2.on_added
        L12_2 = L5_1
        L10_2 = L10_2(L11_2, L12_2)
        L9_2.on_added = L10_2
        L10_2 = override_method
        L11_2 = L9_2.on_removed
        L12_2 = L6_1
        L10_2 = L10_2(L11_2, L12_2)
        L9_2.on_removed = L10_2
        L11_2 = L7_2
        L10_2 = L7_2.add_buff
        L12_2 = L9_2
        L13_2 = A1_2.unit
        L10_2(L11_2, L12_2, L13_2)
      end
    else
      L9_2 = A1_2.affected_unit
      L9_2 = L9_2[L7_2]
      if L9_2 then
        L10_2 = L7_2
        L9_2 = L7_2.remove_buff
        L11_2 = A1_2.affected_unit
        L11_2 = L11_2[L7_2]
        L9_2(L10_2, L11_2)
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.unit
      L5_2 = A1_2.source_relic
      L6_2 = L5_2
      L5_2 = L5_2.do_damage
      L7_2 = A2_2
      L8_2 = A1_2.dmg_data
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      if L5_2 then
        L6_2 = A2_2
        L5_2 = A2_2.add_effect
        L7_2 = {}
        L8_2 = Defs
        L8_2 = L8_2.effects
        L8_2 = L8_2.by_name
        L8_2 = L8_2.Flame_hit
        L7_2.def = L8_2
        L7_2.external = true
        L5_2(L6_2, L7_2)
      end
    end
  end
  return L3_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.source_relic
  if L3_2 then
    L3_2 = A1_2.source_relic
    L4_2 = L3_2
    L3_2 = L3_2.search_camp_targets
    L5_2 = L2_2.opp_camp
    L6_2 = {}
    L6_2.enchanted = true
    L6_2.is_summoned = false
    L6_2.is_boss = false
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L2_2.battle
    L4_2 = L4_2.delegate
    if L4_2 then
      L4_2 = L2_2.battle
      L4_2 = L4_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.BossHorn_lava
      L6_2.def = L7_2
      L7_2 = {}
      L8_2 = L0_1
      L9_2 = 0
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L6_2.origin = L7_2
      L4_2(L5_2, L6_2)
    end
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = Engine
      L9_2 = L9_2.calc_distance_linear
      L10_2 = L8_2.position
      L11_2 = A1_2.position
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = A1_2.aoe
      if L9_2 <= L10_2 then
        L11_2 = A1_2
        L10_2 = A1_2.take_effect_on
        L12_2 = L8_2
        L10_2(L11_2, L12_2)
      end
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L4_2 = L0_1
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = L2_2.opp_camp
  L4_2.affected_camp = L5_2
  L4_2.position = L3_2
  L4_2.interval = 1
  L4_2.time = 15
  L4_2.z = -1
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.holy
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L5_2.source = L2_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.amount = L6_2
  L6_2 = {}
  L7_2 = {}
  L8_2 = 0
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.velocity = L7_2
  L6_2.caster = L2_2
  L7_2 = L0_1
  L7_2 = L7_2 * 0.85
  L6_2.aoe = L7_2
  L6_2.dmg_data = L5_2
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2.buff = L7_2
  L7_2 = {}
  L6_2.affected_unit = L7_2
  L7_2 = L2_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.source_relic = A0_2
  L7_2 = L2_1.create
  L8_2 = L2_2
  L9_2 = L4_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L7_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = override_method
  L9_2 = L7_2.take_effect_at
  L10_2 = L9_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_at = L8_2
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L8_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L8_2 = L2_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = L2_2.battle
  L8_2 = L8_2.delegate
  if L8_2 then
    L8_2 = L2_2.battle
    L8_2 = L8_2.delegate
    L9_2 = L8_2
    L8_2 = L8_2.add_effect
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L11_2 = L11_2.BossHorn_lava
    L10_2.def = L11_2
    L11_2 = {}
    L12_2 = L0_1
    L13_2 = 0
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L10_2.origin = L11_2
    L8_2(L9_2, L10_2)
  end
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
  L5_2 = L5_2.BossHorn_lava
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Flame_hit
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
L14_1 = L14_1.apply_start_change
L15_1 = L4_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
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
