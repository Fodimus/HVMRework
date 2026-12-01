local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = Buff
  L2_2 = L2_2.create
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.buff
  L4_2 = L1_2
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L1_2
  L3_2 = L1_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroIncognito_epic_5_sp2_goal
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L3_2 = L1_2.add_buff
  L5_2 = L2_2
  L6_2 = L1_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.search_all_targets
  L5_2 = L1_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_sq
    L10_2 = L8_2.position
    L11_2 = L1_2.position
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2 ^ 0.5
    L10_2 = A0_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    if L9_2 < L10_2 then
      L10_2 = L8_2.config
      L10_2 = L10_2.is_boss
      if not L10_2 then
        L10_2 = L8_2.sentinel_island_boss
        if not L10_2 then
          L10_2 = L8_2.company_boss
          if not L10_2 then
            L10_2 = L1_2.position
            L10_2 = L10_2[1]
            L11_2 = L8_2.position
            L11_2 = L11_2[1]
            if L10_2 > L11_2 then
              L10_2 = -1
              if L10_2 then
                goto lbl_69
              end
            end
            L10_2 = 1
            ::lbl_69::
            L12_2 = L8_2
            L11_2 = L8_2.knock_up
            L13_2 = A0_2.def
            L13_2 = L13_2.skill
            L13_2 = L13_2.script_args
            L13_2 = L13_2[3]
            L14_2 = {}
            L15_2 = A0_2.def
            L15_2 = L15_2.skill
            L15_2 = L15_2.script_args
            L15_2 = L15_2[2]
            L15_2 = L10_2 * L15_2
            L16_2 = 0
            L14_2[1] = L15_2
            L14_2[2] = L16_2
            L11_2(L12_2, L13_2, L14_2)
          end
        end
      end
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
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
  L4_2 = L3_2
  L3_2 = L3_2.get_arg0
  L3_2 = L3_2(L4_2)
  L4_2 = relic
  L4_2 = L4_2.trigger_counter
  if not (L3_2 <= L4_2) then
    L5_2 = L2_2
    L4_2 = L2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_27
    end
  end
  do return end
  ::lbl_27::
  L4_2 = L0_1
  L5_2 = relic
  L4_2(L5_2)
  L4_2 = relic
  L5_2 = relic
  L5_2 = L5_2.trigger_counter
  L5_2 = L5_2 + 1
  L4_2.trigger_counter = L5_2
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroIncognito_epic_5_sp2_goal
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Shield_universal
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.apply_start_change
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
