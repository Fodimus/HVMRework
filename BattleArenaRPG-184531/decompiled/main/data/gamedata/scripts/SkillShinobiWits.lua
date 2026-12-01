local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.active_in_battle
    if L4_2 then
      L4_2 = true
      return L4_2
    end
    L4_2 = A2_2
    L5_2 = A2_2.is_a
    if L5_2 then
      L5_2 = A2_2.is_a
      L6_2 = Buff
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_29
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_29::
    L6_2 = L4_2
    L5_2 = L4_2.has_negative_controll_effect
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
    L5_2 = true
    return L5_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
    A1_2.active_in_battle = false
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
    return
  end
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
        L9_2 = common
        L9_2 = L9_2.wraptable
        L10_2 = A1_2.buff
        L11_2 = {}
        L12_2 = L7_2.attribs
        L12_2 = L12_2.DODGE
        L13_2 = A1_2.buff_mod
        L12_2 = L12_2 * L13_2
        L11_2.DODGE = L12_2
        L12_2 = A1_2.time
        L11_2.time = L12_2
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = Buff
        L10_2 = L10_2.create
        L11_2 = L9_2
        L12_2 = L7_2
        L13_2 = L3_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L10_2.area = A1_2
        L11_2 = override_method
        L12_2 = L10_2.on_added
        L13_2 = L3_1
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.on_added = L11_2
        L11_2 = override_method
        L12_2 = L10_2.on_removed
        L13_2 = L4_1
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.on_removed = L11_2
        L12_2 = L7_2
        L11_2 = L7_2.add_buff
        L13_2 = L10_2
        L14_2 = A1_2.unit
        L11_2(L12_2, L13_2, L14_2)
        L11_2 = A1_2.affected_unit
        L11_2[L7_2] = L10_2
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

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L4_2 = L2_2.self_camp
  L3_2.affected_camp = L4_2
  L4_2 = L2_2.position
  L3_2.position = L4_2
  L3_2.effect = "HeroLizard_rare_1#animation_HeroLizard_rare_1_sp2_goal"
  L3_2.effect_scale = 0.15
  L3_2.interval = 1
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.time = L4_2
  L3_2.z = -1
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.velocity = L5_2
  L4_2.caster = L2_2
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L4_2.aoe = L5_2
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2.buff = L5_2
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L4_2.buff_mod = L5_2
  L5_2 = {}
  L4_2.affected_unit = L5_2
  L5_2 = L2_2.self_camp
  L4_2.affected_camp = L5_2
  L5_2 = L0_1.create
  L6_2 = L2_2
  L7_2 = L3_2
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.update
  L8_2 = L6_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.update = L6_2
  L6_2 = override_method
  L7_2 = L5_2.terminate
  L8_2 = L5_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.terminate = L6_2
  L6_2 = {}
  L5_2.affected_unit = L6_2
  L6_2 = L2_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.add_area
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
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
  L5_2 = L5_2.HeroLizard_rare_1_sp2_goal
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
L12_1 = L2_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "activate"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
