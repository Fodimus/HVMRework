local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 15

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.thrown_unit
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.thrown_unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = relic
      L3_2.thrown_unit = nil
    else
      L3_2 = relic
      L3_2 = L3_2.thrown_unit
      L3_2 = L3_2.knock_up_time
      if L3_2 <= 0 then
        L3_2 = common
        L3_2 = L3_2.wraptable
        L4_2 = assert
        L5_2 = relic
        L5_2 = L5_2.def
        L5_2 = L5_2.skill
        L5_2 = L5_2.buff
        L4_2 = L4_2(L5_2)
        L5_2 = {}
        L6_2 = relic
        L7_2 = L6_2
        L6_2 = L6_2.get_arg0
        L6_2 = L6_2(L7_2)
        L5_2.time = L6_2
        L3_2 = L3_2(L4_2, L5_2)
        L4_2 = relic
        L4_2 = L4_2.thrown_unit
        L5_2 = L4_2
        L4_2 = L4_2.add_buff
        L6_2 = L3_2
        L7_2 = A1_2
        L4_2(L5_2, L6_2, L7_2)
        L4_2 = relic
        L4_2.thrown_unit = nil
      end
    end
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_boss = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = Engine
    L2_3 = L2_3.calc_distance_linear
    L3_3 = A0_3.position
    L4_3 = L1_2.position
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = Engine
    L3_3 = L3_3.calc_distance_linear
    L4_3 = A1_3.position
    L5_3 = L1_2.position
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L2_2[1]
  if not L3_2 then
    return
  end
  L5_2 = L3_2
  L4_2 = L3_2.is_stable
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A0_2.def
    L4_2 = L4_2.skill
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L5_2 = A0_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[2]
    L6_2 = {}
    L7_2 = L1_2.position
    L7_2 = L7_2[1]
    L8_2 = L3_2.position
    L8_2 = L8_2[1]
    if L7_2 <= L8_2 then
      L7_2 = 1
      if L7_2 then
        goto lbl_45
      end
    end
    L7_2 = -1
    ::lbl_45::
    L8_2 = 0
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L8_2 = L3_2
    L7_2 = L3_2.knock_up
    L9_2 = L5_2
    L10_2 = Engine
    L10_2 = L10_2.vec_mult
    L11_2 = L6_2
    L12_2 = L4_2
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  A0_2.thrown_unit = L3_2
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = A1_2.tick_time
  if L5_2 then
    L5_2 = A1_2.tick_time
    L5_2 = L5_2 + A2_2
    A1_2.tick_time = L5_2
    L5_2 = A1_2.tick_time
    L6_2 = L0_1
    if L5_2 >= L6_2 then
      L5_2 = A1_2.unit
      L6_2 = L5_2
      L5_2 = L5_2.is_alive
      L5_2 = L5_2(L6_2)
      if not L5_2 then
        A1_2.update_all_time = false
        return
      else
        L5_2 = L2_1
        L6_2 = A1_2
        L5_2(L6_2)
      end
      L5_2 = A1_2.tick_time
      L6_2 = L0_1
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.tick_time = 0
  L2_2 = A0_2.unit
  L3_2 = override_method
  L4_2 = A0_2.unit
  L4_2 = L4_2.do_delay_damage
  L5_2 = L1_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.do_delay_damage = L3_2
  L2_2 = L2_1
  L3_2 = A0_2
  L2_2(L3_2)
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
  L5_2 = L5_2.HeroPrincess_epic_4_sp3_ice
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
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = relic
L6_1.update_all_time = true
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "apply"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
