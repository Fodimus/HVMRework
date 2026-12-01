local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 5
L1_1 = 150
L2_1 = 0.3
L3_1 = 60

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.get_affected_camp
  L4_2 = L1_2.opp_camp
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.holy
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L3_2.source = L1_2
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.amount = L4_2
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_linear
    L10_2 = L8_2.position
    L11_2 = L1_2.position
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L1_1
    if L9_2 <= L10_2 then
      L10_2 = L1_2.position
      L10_2 = L10_2[1]
      L11_2 = L8_2.position
      L11_2 = L11_2[1]
      if L10_2 > L11_2 then
        L10_2 = -1
        if L10_2 then
          goto lbl_37
        end
      end
      L10_2 = 1
      ::lbl_37::
      L12_2 = A0_2
      L11_2 = A0_2.do_damage
      L13_2 = L8_2
      L14_2 = L3_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L12_2 = L8_2
        L11_2 = L8_2.hurt
        L11_2(L12_2)
        L12_2 = L8_2
        L11_2 = L8_2.knock_up
        L13_2 = L2_1
        L14_2 = {}
        L15_2 = L3_1
        L15_2 = L10_2 * L15_2
        L16_2 = 0
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L11_2(L12_2, L13_2, L14_2)
        L12_2 = L8_2
        L11_2 = L8_2.add_effect
        L13_2 = {}
        L14_2 = Defs
        L14_2 = L14_2.effects
        L14_2 = L14_2.by_name
        L14_2 = L14_2.HeroZeus_sp2
        L13_2.def = L14_2
        L13_2.external = true
        L11_2(L12_2, L13_2)
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.triggered_counter
    if L4_2 then
      L4_2 = relic
      L4_2 = L4_2.triggered_counter
      L5_2 = L0_1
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
          goto lbl_34
        end
      end
      L5_2 = Buff
      L6_2 = A2_2
      L7_2 = A1_2
      L8_2 = A3_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L4_2 = L5_2
      ::lbl_34::
      L6_2 = L4_2
      L5_2 = L4_2.has_negative_controll_effect
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = table
        L5_2 = L5_2.insert
        L6_2 = relic
        L6_2 = L6_2.control_effects
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
      end
      L5_2 = true
      return L5_2
    end
  end
end

function L6_1(A0_2, A1_2)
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

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
    L5_2 = L0_1
    if not (L4_2 >= L5_2) then
      goto lbl_16
    end
  end
  A1_2.update_all_time = nil
  do return end
  ::lbl_16::
  L4_2 = A1_2.active_in_battle
  if L4_2 then
    L4_2 = A1_2.control_effects
    L4_2 = #L4_2
    L5_2 = 1
    L6_2 = -1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = A1_2.triggered_counter
      L9_2 = L0_1
      if L8_2 < L9_2 then
        L8_2 = L4_1
        L9_2 = A1_2
        L8_2(L9_2)
        L8_2 = table
        L8_2 = L8_2.remove
        L9_2 = A1_2.control_effects
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
        L8_2 = A1_2.triggered_counter
        L8_2 = L8_2 + 1
        A1_2.triggered_counter = L8_2
      else
        return
      end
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
        A1_2.triggered_counter = 1
      end
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.control_effects
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = table
    L3_2 = L3_2.remove
    L4_2 = A0_2.control_effects
    L5_2 = 1
    L3_2(L4_2, L5_2)
    L3_2 = L4_1
    L4_2 = A0_2
    L3_2(L4_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroZeus_sp2
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.update
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.apply_start_change
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L10_1.update_all_time = true
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
