local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 4141
L2_1 = require
L3_1 = "model.battle.buffs.retract"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = A2_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L3_2 = A1_2.dead_units_count
      L3_2 = L3_2 + 1
      A1_2.dead_units_count = L3_2
      L3_2 = A1_2.dead_units_count
      if 2 <= L3_2 then
        L3_2 = common
        L3_2 = L3_2.copy
        L4_2 = A2_2.position
        L3_2 = L3_2(L4_2)
        A1_2.position = L3_2
        L4_2 = A1_2
        L3_2 = A1_2.activate
        L3_2(L4_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A1_2.pulled_targets
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.take_damage
    L9_2 = A1_2.damage
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  if not L4_2 then
    return
  end
  L5_2 = L4_2.battle
  L6_2 = A0_2.relic_def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = A0_2.position
  if not L7_2 then
    L7_2 = {}
    L8_2 = L5_2.stage_rect
    L8_2 = L8_2.maxX
    L8_2 = L8_2 * 0.5
    L9_2 = 0
    L7_2[1] = L8_2
    L7_2[2] = L9_2
  end
  L8_2 = {}
  L9_2 = L4_2.opp_camp
  L8_2.affect_camp = L9_2
  L8_2.position = L7_2
  L8_2.effect_scale = 0.14
  L8_2.effect = "TitanBones#animation_TitanBones_funnel"
  L9_2 = L6_2 + 1
  L8_2.interval = L9_2
  L8_2.time = L6_2
  L9_2 = {}
  L10_2 = Constants
  L10_2 = L10_2.damage_type
  L10_2 = L10_2.holy
  L9_2.damage_type = L10_2
  L9_2.field = "hp"
  L9_2.source = L4_2
  L11_2 = A0_2
  L10_2 = A0_2.get_arg0
  L10_2 = L10_2(L11_2)
  L9_2.amount = L10_2
  L10_2 = {}
  L11_2 = L4_2.opp_camp
  L10_2.affected_camp = L11_2
  L10_2.damage = L9_2
  L10_2.caster = L4_2
  L11_2 = L0_1.create
  L12_2 = L4_2
  L13_2 = L8_2
  L14_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.terminate
  L14_2 = L4_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.terminate = L12_2
  L12_2 = {}
  L11_2.pulled_targets = L12_2
  L12_2 = L4_2.battle
  L13_2 = L12_2
  L12_2 = L12_2.add_area
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
  return L11_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.self_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  if not L5_2 then
    return
  end
  L6_2 = L5_1
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.relic_def
  L7_2 = L7_2.skill
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L9_2 = A1_2
  L8_2 = A1_2.get_affected_camp
  L10_2 = L5_2.opp_camp
  L11_2 = {}
  L11_2.summoned_check = true
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = Engine
    L14_2 = L14_2.calc_distance_sq
    L15_2 = L13_2.position
    L16_2 = L6_2.position
    L14_2 = L14_2(L15_2, L16_2)
    L14_2 = L14_2 ^ 0.5
    if L7_2 > L14_2 then
      L16_2 = L13_2
      L15_2 = L13_2.is_stable
      L15_2 = L15_2(L16_2)
      if not L15_2 then
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L6_2.pulled_targets
        L17_2 = L13_2
        L15_2(L16_2, L17_2)
        L15_2 = L2_1.create
        L16_2 = Defs
        L16_2 = L16_2.buffs
        L16_2 = L16_2.by_id
        L17_2 = L1_1
        L16_2 = L16_2[L17_2]
        L17_2 = L13_2
        L18_2 = L5_2
        L19_2 = 70
        L20_2 = L6_2
        L21_2 = 5
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
        L17_2 = L13_2
        L16_2 = L13_2.add_buff
        L18_2 = L15_2
        L19_2 = L5_2
        L16_2(L17_2, L18_2, L19_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.TitanBones_funnel
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.dead_units_count = 0
end

L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.preload_resources
L12_1 = L7_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.on_unit_die
L12_1 = L3_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.on_unit_die = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.put_in_battle
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.put_in_battle = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.apply
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply = L10_1
