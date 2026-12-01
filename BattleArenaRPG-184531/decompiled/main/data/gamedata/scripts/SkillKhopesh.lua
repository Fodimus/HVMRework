local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.should_trigger_relic
    if not L4_2 then
      L4_2 = relic
      L4_2 = L4_2.active_in_battle
      if not L4_2 then
        goto lbl_18
      end
    end
    L4_2 = true
    do return L4_2 end
    ::lbl_18::
    L4_2 = A2_2
    L5_2 = A2_2.is_a
    if L5_2 then
      L5_2 = A2_2.is_a
      L6_2 = Buff
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_33
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_33::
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

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
    A1_2.active_in_battle = false
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroCthulhu_heroic_1_sp2_goal
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
  L3_2 = 0
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_sq
    L11_2 = L9_2.position
    L12_2 = L2_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2 ^ 0.5
    L11_2 = A0_2.def
    L11_2 = L11_2.skill
    L11_2 = L11_2.script_args
    L11_2 = L11_2[1]
    if L10_2 < L11_2 then
      L11_2 = {}
      L12_2 = Constants
      L12_2 = L12_2.damage_type
      L12_2 = L12_2.holy
      L11_2.damage_type = L12_2
      L11_2.field = "hp"
      L11_2.source = L2_2
      L12_2 = L9_2.attribs
      L12_2 = L12_2.HP
      L14_2 = A0_2
      L13_2 = A0_2.get_arg0
      L13_2 = L13_2(L14_2)
      L12_2 = L12_2 * L13_2
      L12_2 = L12_2 * 0.01
      L11_2.amount = L12_2
      L13_2 = A0_2
      L12_2 = A0_2.do_damage
      L14_2 = L9_2
      L15_2 = L11_2
      L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
      if L12_2 then
        L14_2 = Buff
        L14_2 = L14_2.create
        L15_2 = A0_2.def
        L15_2 = L15_2.skill
        L15_2 = L15_2.buff
        L16_2 = L9_2
        L17_2 = L2_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L16_2 = L9_2
        L15_2 = L9_2.add_buff
        L17_2 = L14_2
        L18_2 = L2_2
        L15_2(L16_2, L17_2, L18_2)
        L15_2 = L13_2 or L15_2
        if not L13_2 then
          L15_2 = 0
        end
        L3_2 = L3_2 + L15_2
      end
    end
  end
  if L3_2 and 0 < L3_2 then
    L6_2 = L2_2
    L5_2 = L2_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.heal_plus
    L7_2.def = L8_2
    L7_2.external = true
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.do_heal
    L7_2 = L2_2
    L8_2 = L3_2
    L9_2 = "hp"
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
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
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroCthulhu_heroic_1_sp2_goal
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
L6_1 = L6_1.apply_start_change
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply_start_change = L5_1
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
