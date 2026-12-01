local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.cast_after_death = true
  L3_2 = A1_2
  L2_2 = A1_2.activate
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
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
        L12_2 = L2_1
        L10_2 = L10_2(L11_2, L12_2)
        L9_2.on_added = L10_2
        L10_2 = override_method
        L11_2 = L9_2.on_removed
        L12_2 = L3_1
        L10_2 = L10_2(L11_2, L12_2)
        L9_2.on_removed = L10_2
        L11_2 = L7_2
        L10_2 = L7_2.add_buff
        L12_2 = L9_2
        L13_2 = A1_2.unit
        L10_2(L11_2, L12_2, L13_2)
        L10_2 = A1_2.affected_unit
        L10_2[L7_2] = L9_2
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L4_2 = L2_2.self_camp
  L3_2.affected_camp = L4_2
  L4_2 = L2_2.position
  L3_2.position = L4_2
  L3_2.effect = "HeroLizard_epic_1#animation_HeroLizard_epic_1_sp2_goal"
  L3_2.effect_scale = 0.25
  L3_2.time = 999
  L4_2 = L3_2.time
  L3_2.interval = L4_2
  L3_2.z = -1
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L7_2 = -L7_2
  L6_2.HEALTH_SUPPLY = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.velocity = L6_2
  L5_2.caster = L2_2
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2.aoe = L6_2
  L5_2.buff = L4_2
  L6_2 = {}
  L5_2.affected_unit = L6_2
  L6_2 = L2_2.self_camp
  L6_2 = -L6_2
  L5_2.affected_camp = L6_2
  L6_2 = L0_1.create
  L7_2 = L2_2
  L8_2 = L3_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.update
  L9_2 = L4_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.update = L7_2
  L7_2 = {}
  L6_2.affected_unit = L7_2
  L7_2 = L2_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.add_area
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Smoke_green
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroLizard_epic_1_sp2_goal
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.on_die
L10_1 = L1_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.on_die = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
