local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 3

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.do_heal
  L3_2 = A0_2.unit
  L4_2 = A0_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.MP
  L5_2 = "mp"
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.add_effect
  L3_2 = {}
  L4_2 = Defs
  L4_2 = L4_2.effects
  L4_2 = L4_2.by_name
  L4_2 = L4_2.HeroMech_Grenade_Explosion
  L3_2.def = L4_2
  L3_2.external = true
  L1_2(L2_2, L3_2)
  A0_2.trigger_counter = 0
  L1_2 = A0_2.activation_counter
  if L1_2 then
    L1_2 = A0_2.activation_counter
    L1_2 = L1_2 + 1
    if L1_2 then
      goto lbl_27
    end
  end
  L1_2 = 1
  ::lbl_27::
  A0_2.activation_counter = L1_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = relic
  L3_2 = L3_2.activation_counter
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.activation_counter
    L4_2 = relic
    L5_2 = L4_2
    L4_2 = L4_2.get_arg0
    L4_2 = L4_2(L5_2)
    if L3_2 == L4_2 then
  end
  else
    L3_2 = A1_2.self_camp
    L4_2 = A2_2.self_camp
    if L3_2 ~= L4_2 then
      L3_2 = relic
      L3_2 = L3_2.trigger_counter
      if not L3_2 then
        L3_2 = relic
        L3_2.trigger_counter = 0
      end
      L3_2 = relic
      L4_2 = relic
      L4_2 = L4_2.trigger_counter
      L4_2 = L4_2 + 1
      L3_2.trigger_counter = L4_2
      L3_2 = relic
      L3_2 = L3_2.trigger_counter
      L4_2 = L0_1
      if L3_2 == L4_2 then
        L3_2 = relic
        L3_2 = L3_2.active_in_battle
        if L3_2 then
          L3_2 = L1_1
          L4_2 = relic
          L3_2(L4_2)
        else
          L3_2 = relic
          L4_2 = L3_2
          L3_2 = L3_2.activate
          L3_2(L4_2)
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.handle_unit_ult_casting_event
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.handle_unit_ult_casting_event = L3_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1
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
  L5_2 = L5_2.HeroMech_Grenade_Explosion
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
L9_1 = L3_1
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
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
