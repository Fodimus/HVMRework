local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
  L3_2 = A1_2.active_in_battle
  if not L3_2 then
    L3_2 = A2_2.self_camp
    L4_2 = A1_2.unit
    L4_2 = L4_2.self_camp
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = A0_2.position
  if not L4_2 then
    L4_2 = {}
    L5_2 = L2_2.stage_rect
    L5_2 = L5_2.maxX
    L5_2 = L5_2 * 0.5
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
  end
  L5_2 = {}
  L6_2 = L1_2.opp_camp
  L5_2.affect_camp = L6_2
  L5_2.position = L4_2
  L5_2.effect_scale = 0.14
  L5_2.effect = "TitanBones#animation_TitanBones_funnel"
  L6_2 = L3_2 + 1
  L5_2.interval = L6_2
  L5_2.time = L3_2
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L6_2.source = L1_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L7_2 = {}
  L8_2 = L1_2.opp_camp
  L7_2.affected_camp = L8_2
  L7_2.damage = L6_2
  L7_2.caster = L1_2
  L8_2 = L0_1.create
  L9_2 = L1_2
  L10_2 = L5_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.terminate
  L11_2 = L4_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.terminate = L9_2
  L9_2 = {}
  L8_2.pulled_targets = L9_2
  L9_2 = L1_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.add_area
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  return L8_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.unit
  L3_2 = L5_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L6_2 = A0_2
  L5_2 = A0_2.search_all_targets
  L7_2 = L2_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = Engine
    L11_2 = L11_2.calc_distance_sq
    L12_2 = L10_2.position
    L13_2 = L3_2.position
    L11_2 = L11_2(L12_2, L13_2)
    L11_2 = L11_2 ^ 0.5
    if L4_2 > L11_2 then
      L13_2 = L10_2
      L12_2 = L10_2.is_stable
      L12_2 = L12_2(L13_2)
      if not L12_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L3_2.pulled_targets
        L14_2 = L10_2
        L12_2(L13_2, L14_2)
        L12_2 = L2_1.create
        L13_2 = Defs
        L13_2 = L13_2.buffs
        L13_2 = L13_2.by_id
        L14_2 = L1_1
        L13_2 = L13_2[L14_2]
        L14_2 = L10_2
        L15_2 = L2_2
        L16_2 = 70
        L17_2 = L3_2
        L18_2 = 5
        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
        L14_2 = L10_2
        L13_2 = L10_2.add_buff
        L15_2 = L12_2
        L16_2 = L2_2
        L13_2(L14_2, L15_2, L16_2)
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
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.TitanBones_funnel
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.on_unit_die
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.on_unit_die = L9_1
L8_1 = relic
L8_1.dead_units_count = 0
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
