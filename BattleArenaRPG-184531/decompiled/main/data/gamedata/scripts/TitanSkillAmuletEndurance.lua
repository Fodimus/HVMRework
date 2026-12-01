local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.source_relic
  if L2_2 then
    L2_2 = A1_2.unit
    L3_2 = A1_2.source_relic
    L3_2 = L3_2.def
    L3_2 = L3_2.skill
    L3_2 = L3_2.script_args
    L3_2 = L3_2[2]
    L3_2 = L3_2 * 0.01
    L4_2 = L2_2.attribs
    L4_2 = L4_2.HP
    L4_2 = L4_2 * L3_2
    L6_2 = L2_2
    L5_2 = L2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.source_relic
      L6_2 = L5_2
      L5_2 = L5_2.do_heal
      L7_2 = L2_2
      L8_2 = L4_2
      L9_2 = "hp"
      L5_2(L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = common
  L2_2 = L2_2.wraptable
  L3_2 = assert
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.shield_value = L5_2
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L4_2.time = L5_2
  L4_2.effect_name = "HeroMadam_epic_7_sp3_shield"
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMadam_epic_7_sp3_shield
  L4_2.effect = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = L2_2
  L5_2 = L1_2
  L6_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2.source_relic = A0_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L5_2 = L1_2
  L4_2 = L1_2.add_buff
  L6_2 = L3_2
  L7_2 = L1_2
  L4_2(L5_2, L6_2, L7_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.active_in_battle
  if not L3_2 then
    L3_2 = relic
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L3_2(L4_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L2_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroMadam_epic_7_sp3_shield
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.apply_start_change
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L3_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
