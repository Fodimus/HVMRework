local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 15
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)
L2_1 = 494
L3_1 = require
L4_1 = "model.battle.buffs.retract"
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2)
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

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0.3 then
    L3_2 = A1_2.activated
    if not L3_2 then
      A1_2.activated = true
      L3_2 = ipairs
      L4_2 = A1_2.pulled_targets
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L7_2
        L8_2 = L7_2.take_damage
        L10_2 = A1_2.damage
        L8_2(L9_2, L10_2)
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = A1_2.buff
        L10_2 = L7_2
        L11_2 = A1_2.caster
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = L7_2
        L9_2 = L7_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2.caster
        L9_2(L10_2, L11_2, L12_2)
      end
  end
  else
    L3_2 = A1_2.time
    if L3_2 < 0 then
      L4_2 = A1_2
      L3_2 = A1_2.terminate
      L3_2(L4_2)
      return
    end
  end
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L3_2 = {}
  L4_2 = L2_2.stage_rect
  L4_2 = L4_2.maxX
  L4_2 = L4_2 * 0.5
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = L1_2.opp_camp
  L4_2.affect_camp = L5_2
  L4_2.position = L3_2
  L4_2.effect_scale = 0.14
  L4_2.effect = "HeroIceDwarf#animation_HeroIceDwarf_sp1_explosion"
  L5_2 = L0_1
  L5_2 = L5_2 + 1
  L4_2.interval = L5_2
  L4_2.time = 2
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.holy
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L5_2.source = L1_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.amount = L6_2
  L6_2 = {}
  L7_2 = L1_2.opp_camp
  L6_2.affected_camp = L7_2
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2.buff = L7_2
  L6_2.damage = L5_2
  L6_2.caster = L1_2
  L7_2 = L1_1.create
  L8_2 = L1_2
  L9_2 = L4_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L5_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = {}
  L7_2.pulled_targets = L8_2
  L8_2 = L1_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  return L7_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  L3_2 = L6_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L2_2.opp_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get_random_target
    L11_2 = L4_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      return
    end
    L11_2 = table
    L11_2 = L11_2.remove
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L12_2 = L9_2
    L11_2 = L9_2.is_stable
    L11_2 = L11_2(L12_2)
    if not L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2.pulled_targets
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      L11_2 = L3_1.create
      L12_2 = Defs
      L12_2 = L12_2.buffs
      L12_2 = L12_2.by_id
      L13_2 = L2_1
      L12_2 = L12_2[L13_2]
      L13_2 = L9_2
      L14_2 = L2_2
      L15_2 = 70
      L16_2 = L3_2
      L17_2 = 5
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L13_2 = L9_2
      L12_2 = L9_2.add_buff
      L14_2 = L11_2
      L15_2 = L2_2
      L12_2(L13_2, L14_2, L15_2)
    end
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
  L5_2 = L5_2.HeroIceDwarf_sp1_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGerda_tornado
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroExorcist_smoke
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
L11_1 = L11_1.update
L12_1 = L4_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "apply"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
