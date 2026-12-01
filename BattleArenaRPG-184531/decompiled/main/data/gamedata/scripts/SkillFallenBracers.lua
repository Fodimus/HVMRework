local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L1_2.attribs
  L2_2 = L2_2.MP
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L2_2 = L2_2 * L3_2
  L4_2 = A0_2
  L3_2 = A0_2.do_heal
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = "mp"
  L8_2 = L1_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.shield_value = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L1_2
  L7_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L1_2
  L5_2 = L1_2.add_buff
  L7_2 = L4_2
  L8_2 = L1_2
  L5_2(L6_2, L7_2, L8_2)
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A2_2.config
  L4_2 = L4_2.is_summoned
  if not L4_2 then
    L4_2 = A1_2.active_in_battle
    if L4_2 then
      L4_2 = L0_1
      L5_2 = A1_2
      L4_2(L5_2)
    end
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroMadam_epic_2_sp3_shield
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.on_unit_die
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.on_unit_die = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "activate"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
