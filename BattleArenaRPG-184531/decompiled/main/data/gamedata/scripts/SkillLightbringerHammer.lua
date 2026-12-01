local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 10
L1_1 = 15

function L2_1(A0_2, A1_2, A2_2)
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
      A1_2.update_all_time = true
    end
  end
  L5_2 = A1_2.active_in_battle
  if L5_2 then
    L5_2 = A1_2.active_time
    if L5_2 then
      L5_2 = A1_2.active_time
      L5_2 = L5_2 + A2_2
      A1_2.active_time = L5_2
      L5_2 = A1_2.active_time
      L6_2 = L1_1
      if L5_2 >= L6_2 then
        L5_2 = A1_2.active_effect
        if L5_2 then
          L5_2 = A1_2.active_effect
          L6_2 = L5_2
          L5_2 = L5_2.destroy
          L5_2(L6_2)
          A1_2.active_effect = nil
        end
        A1_2.update_all_time = false
        A1_2.active_time = nil
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if 0 < A3_2 then
    L4_2 = relic
    L4_2 = L4_2.active_time
    if L4_2 then
      L4_2 = relic
      L5_2 = L4_2
      L4_2 = L4_2.do_heal
      L6_2 = A1_2
      L7_2 = relic
      L8_2 = L7_2
      L7_2 = L7_2.get_arg0
      L7_2 = L7_2(L8_2)
      L8_2 = "hp"
      L9_2 = A1_2
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = override_method
  L4_2 = L2_2.notify_get_damage
  L5_2 = L3_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.notify_get_damage = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroGryphon_epic_2_sp2
  L5_2.def = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.active_effect = L3_2
  A0_2.active_time = 0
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
  L5_2 = L5_2.HeroGryphon_epic_2_sp2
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
L8_1 = L8_1.update
L9_1 = L2_1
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
