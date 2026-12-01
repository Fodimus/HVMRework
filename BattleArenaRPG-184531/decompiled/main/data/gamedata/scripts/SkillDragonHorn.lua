local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 10

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = relic
  L3_2 = L3_2.active_in_battle
  if not L3_2 then
    L3_2 = relic
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L3_2(L4_2)
    return
  end
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  L4_2 = relic
  L5_2 = L4_2
  L4_2 = L4_2.get_arg0
  L4_2 = L4_2(L5_2)
  if L3_2 == L4_2 then
    return
  else
    L3_2 = relic
    L3_2 = L3_2.cast_ready
    if L3_2 then
      L3_2 = relic
      L3_2.cd_time = 0
      L3_2 = relic
      L3_2.cast_ready = false
      L3_2 = relic
      L4_2 = relic
      L4_2 = L4_2.trigger_counter
      L4_2 = L4_2 + 1
      L3_2.trigger_counter = L4_2
      L3_2 = relic
      L4_2 = L3_2
      L3_2 = L3_2.do_heal
      L5_2 = L2_2
      L6_2 = L2_2.attribs
      L6_2 = L6_2.MP
      L7_2 = "mp"
      L8_2 = L2_2
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
      L4_2 = L2_2
      L3_2 = L2_2.add_effect
      L5_2 = {}
      L6_2 = Defs
      L6_2 = L6_2.effects
      L6_2 = L6_2.by_name
      L6_2 = L6_2.HeroAvenger_epic_3_sp2_explosion
      L5_2.def = L6_2
      L5_2.external = true
      L3_2(L4_2, L5_2)
    end
  end
end

function L2_1(A0_2, A1_2)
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
    L6_2 = L1_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.cd_time
  if L3_2 then
    L3_2 = A1_2.cd_time
    L3_2 = L3_2 + A2_2
    A1_2.cd_time = L3_2
    L3_2 = A1_2.cd_time
    L4_2 = L0_1
    if L3_2 >= L4_2 then
      A1_2.cast_ready = true
      A1_2.cd_time = nil
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  A0_2.update_all_time = true
  A0_2.cd_time = 0
  A0_2.trigger_counter = 1
  L4_2 = A0_2
  L3_2 = A0_2.do_heal
  L5_2 = L2_2
  L6_2 = L2_2.attribs
  L6_2 = L6_2.MP
  L7_2 = "mp"
  L8_2 = L2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroAvenger_epic_3_sp2_explosion
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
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
  L5_2 = L5_2.HeroAvenger_epic_3_sp2_explosion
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
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.update
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
