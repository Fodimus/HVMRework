local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_apply_icon
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_all_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.add_effect
    L11_2 = {}
    L12_2 = Defs
    L12_2 = L12_2.effects
    L12_2 = L12_2.by_name
    L12_2 = L12_2.HeroSorceress_epic_2_sp1_goal
    L11_2.def = L12_2
    L11_2.external = true
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.remove_invincibility_buff
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      L11_2 = L8_2
      L10_2 = L8_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = Buff
        L10_2 = L10_2.create
        L11_2 = A0_2.def
        L11_2 = L11_2.skill
        L11_2 = L11_2.buff
        L12_2 = L8_2
        L13_2 = L2_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L12_2 = L8_2
        L11_2 = L8_2.add_buff
        L13_2 = L10_2
        L14_2 = L2_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
      L2_2 = relic
      L2_2.trigger_counter = 1
      return
    end
  end
  L2_2 = relic
  L2_2 = L2_2.trigger_counter
  L3_2 = relic
  L4_2 = L3_2
  L3_2 = L3_2.get_arg0
  L3_2 = L3_2(L4_2)
  if not (L2_2 >= L3_2) then
    L2_2 = A1_2.unit
    L3_2 = L2_2
    L2_2 = L2_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_30
    end
  end
  do return end
  ::lbl_30::
  L2_2 = L0_1
  L3_2 = relic
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = relic
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  L3_2 = L3_2 + 1
  L2_2.trigger_counter = L3_2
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
  local L2_2, L3_2, L4_2
  L2_2 = L0_1
  L3_2 = A0_2
  L4_2 = nil
  L2_2(L3_2, L4_2)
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
  L5_2 = L5_2.green_magic_aura
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSorceress_epic_2_sp1_goal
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
