local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 5

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = #L2_2
  if L3_2 == 0 then
    return
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.mp
    L3_3 = A1_3.mp
    L4_3 = L2_3 > L3_3
    return L4_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L2_2[1]
  L4_2 = L3_2.mp
  if 0 < L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_arg0
    L4_2 = L4_2(L5_2)
    L5_2 = L3_2.mp
    L4_2 = L4_2 * L5_2
    L4_2 = L4_2 / 100
    L5_2 = {}
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.holy
    L5_2.damage_type = L6_2
    L5_2.field = "mp"
    L5_2.source = L1_2
    L5_2.amount = L4_2
    L7_2 = A0_2
    L6_2 = A0_2.do_damage
    L8_2 = L3_2
    L9_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = nil
    L8_2 = pairs
    L9_2 = L3_2.def
    L9_2 = L9_2.tags
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      if L12_2 == "sea_guards" then
        L14_2 = A0_2
        L13_2 = A0_2.get_arg0
        L13_2 = L13_2(L14_2)
        L14_2 = L3_2.hp
        L13_2 = L13_2 * L14_2
        L4_2 = L13_2 / 100
        L13_2 = {}
        L14_2 = Constants
        L14_2 = L14_2.damage_type
        L14_2 = L14_2.holy
        L13_2.damage_type = L14_2
        L13_2.field = "hp"
        L13_2.source = L1_2
        L13_2.amount = L4_2
        L5_2 = L13_2
        L14_2 = A0_2
        L13_2 = A0_2.do_damage
        L15_2 = L3_2
        L16_2 = L5_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L7_2 = L13_2
        break
      end
    end
    if L7_2 or L6_2 then
      L9_2 = L3_2
      L8_2 = L3_2.add_effect
      L10_2 = {}
      L11_2 = Defs
      L11_2 = L11_2.effects
      L11_2 = L11_2.by_name
      L11_2 = L11_2.HeroWilder_epic_2_sp2_goal
      L10_2.def = L11_2
      L8_2(L9_2, L10_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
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
    L3_2 = relic
    L3_2.trigger_counter = 1
    return
  end
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  L4_2 = L0_1
  if not (L3_2 >= L4_2) then
    L4_2 = L2_2
    L3_2 = L2_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_25
    end
  end
  do return end
  ::lbl_25::
  L3_2 = L1_1
  L4_2 = relic
  L3_2(L4_2)
  L3_2 = relic
  L4_2 = relic
  L4_2 = L4_2.trigger_counter
  L4_2 = L4_2 + 1
  L3_2.trigger_counter = L4_2
end

function L3_1(A0_2, A1_2)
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2(L4_2)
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
  L5_2 = L5_2.HeroWilder_epic_2_sp2_goal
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
