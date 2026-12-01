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

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.battle
  L2_2 = {}
  L3_2 = L1_2.stage_rect
  L3_2 = L3_2.maxX
  L3_2 = L3_2 * 0.5
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = {}
  L4_2 = A0_2.opp_camp
  L3_2.affect_camp = L4_2
  L3_2.position = L2_2
  L3_2.effect_scale = 0.14
  L3_2.effect = "HeroIceDwarf#animation_HeroIceDwarf_sp1_explosion"
  L3_2.interval = 3
  L3_2.time = 2
  L4_2 = {}
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.holy
  L4_2.damage_type = L5_2
  L4_2.field = "hp"
  L5_2 = A0_2.source
  L4_2.source = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.amount = L5_2
  L5_2 = {}
  L6_2 = A0_2.opp_camp
  L5_2.affected_camp = L6_2
  L6_2 = A0_2.relic_def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2.buff = L6_2
  L5_2.damage = L4_2
  L6_2 = A0_2.source
  L5_2.caster = L6_2
  L6_2 = L1_1.create
  L7_2 = A0_2.source
  L8_2 = L3_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.update
  L9_2 = L4_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.update = L7_2
  L7_2 = {}
  L6_2.pulled_targets = L7_2
  L8_2 = L1_2
  L7_2 = L1_2.add_area
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  return L6_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L5_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.opp_camp
  L6_2 = {}
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.get_random_target
    L10_2 = L3_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      return
    end
    L10_2 = table
    L10_2 = L10_2.remove
    L11_2 = L3_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L11_2 = L8_2
    L10_2 = L8_2.is_stable
    L10_2 = L10_2(L11_2)
    if not L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L2_2.pulled_targets
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      L10_2 = L3_1.create
      L11_2 = Defs
      L11_2 = L11_2.buffs
      L11_2 = L11_2.by_id
      L12_2 = L2_1
      L11_2 = L11_2[L12_2]
      L12_2 = L8_2
      L13_2 = A1_2.source
      L14_2 = 70
      L15_2 = L2_2
      L16_2 = 5
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      L12_2 = L8_2
      L11_2 = L8_2.add_buff
      L13_2 = L10_2
      L14_2 = A1_2.source
      L11_2(L12_2, L13_2, L14_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 > L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroIceDwarf_sp1_explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGerda_tornado
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroExorcist_smoke
  L3_2(L4_2, L5_2)
end

L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.update
L12_1 = L7_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.apply
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply = L10_1
