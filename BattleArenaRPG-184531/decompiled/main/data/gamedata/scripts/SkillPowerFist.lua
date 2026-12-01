local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 1
L1_1 = 150
L2_1 = 80
L3_1 = 0.2
L4_1 = 5

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.triggered_counter
    L5_2 = L4_1
    if L4_2 >= L5_2 then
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
        goto lbl_30
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_30::
    L5_2 = ipairs
    L6_2 = L4_2.def
    L6_2 = L6_2.control_effects
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      if L9_2 == "stun" then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = relic
        L11_2 = L11_2.control_effects
        L12_2 = L4_2
        L10_2(L11_2, L12_2)
      end
    end
    L5_2 = true
    return L5_2
  end
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.add_effect
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMerlin_sp1_explosion
  L4_2.def = L5_2
  L4_2.external = true
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_boss = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_linear
    L9_2 = L7_2.position
    L10_2 = L1_2.position
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L1_1
    if L8_2 <= L9_2 then
      L9_2 = common
      L9_2 = L9_2.wraptable
      L10_2 = assert
      L11_2 = A0_2.def
      L11_2 = L11_2.skill
      L11_2 = L11_2.buff
      L10_2 = L10_2(L11_2)
      L11_2 = {}
      L13_2 = A0_2
      L12_2 = A0_2.get_arg0
      L12_2 = L12_2(L13_2)
      L11_2.time = L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = L9_2
      L12_2 = L7_2
      L13_2 = A0_2.unit
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L9_2.time
      L10_2.timer = L11_2
      L12_2 = A0_2
      L11_2 = A0_2.apply_buff
      L13_2 = L7_2
      L14_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L13_2 = L7_2
        L12_2 = L7_2.is_stable
        L12_2 = L12_2(L13_2)
        if not L12_2 then
          L12_2 = L1_2.position
          L12_2 = L12_2[1]
          L13_2 = L7_2.position
          L13_2 = L13_2[1]
          if L12_2 > L13_2 then
            L12_2 = -1
            if L12_2 then
              goto lbl_74
            end
          end
          L12_2 = 1
          ::lbl_74::
          L14_2 = L7_2
          L13_2 = L7_2.knock_up
          L15_2 = L3_1
          L16_2 = {}
          L17_2 = L2_1
          L17_2 = L12_2 * L17_2
          L18_2 = 0
          L16_2[1] = L17_2
          L16_2[2] = L18_2
          L13_2(L14_2, L15_2, L16_2)
        end
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = {}
    A1_2.control_effects = L3_2
    A1_2.triggered_counter = 0
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A1_2.triggered_counter
    L5_2 = L4_1
    if not (L4_2 >= L5_2) then
      goto lbl_16
    end
  end
  A1_2.update_all_time = nil
  do return end
  ::lbl_16::
  L4_2 = A1_2.cd_time
  if L4_2 then
    L4_2 = A1_2.cd_time
    L4_2 = L4_2 + A2_2
    A1_2.cd_time = L4_2
    L4_2 = A1_2.cd_time
    L5_2 = L0_1
    if L4_2 >= L5_2 then
      A1_2.cast_ready = true
      A1_2.cd_time = nil
    end
  end
  L4_2 = A1_2.control_effects
  L4_2 = L4_2[1]
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
      L4_2 = A1_2.active_in_battle
      if L4_2 then
        L4_2 = table
        L4_2 = L4_2.remove
        L5_2 = A1_2.control_effects
        L6_2 = 1
        L4_2(L5_2, L6_2)
        A1_2.triggered_counter = 1
        A1_2.cast_ready = false
        A1_2.cd_time = 0
      end
    else
      L4_2 = A1_2.cast_ready
      if L4_2 then
        L4_2 = L6_1
        L5_2 = A1_2
        L4_2(L5_2)
        L4_2 = A1_2.triggered_counter
        L4_2 = L4_2 + 1
        A1_2.triggered_counter = L4_2
        L4_2 = table
        L4_2 = L4_2.remove
        L5_2 = A1_2.control_effects
        L6_2 = 1
        L4_2(L5_2, L6_2)
        A1_2.cast_ready = false
        A1_2.cd_time = 0
      end
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroMerlin_sp1_explosion
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.update
L14_1 = L8_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.update = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.apply_start_change
L14_1 = L7_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply_start_change = L12_1
L11_1 = relic
L11_1.update_all_time = true
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "apply"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
