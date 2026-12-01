local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 150
L1_1 = 50
L2_1 = 0.2

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = A0_2.buff_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.def
    L6_2 = L6_2.shield_type
    if L6_2 then
      L7_2 = L5_2.shield
      L6_2 = L7_2 or L6_2
      if L7_2 then
        L7_2 = L5_2.shield
        L6_2 = 0 < L7_2
      end
    end
    if L6_2 then
      L7_2 = L5_2.def
      L7_2 = L7_2.shield_with_charges
      L6_2 = not L7_2
    end
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.remove_buff
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
      L8_2 = A0_2
      L7_2 = A0_2.add_info_popup
      L9_2 = {}
      L9_2.field = "buff"
      L9_2.key = "battle.popup.buff_removed"
      L7_2(L8_2, L9_2)
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.buff_effects
  L4_2 = L4_2.stun
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L6_2 = L6_2.HeroWizard_epic_4_sp2_goal
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = {}
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.holy
  L4_2.damage_type = L5_2
  L4_2.field = "hp"
  L4_2.source = L2_2
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.amount = L5_2
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_linear
    L11_2 = L9_2.position
    L12_2 = L2_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L0_1
    if L10_2 <= L11_2 then
      L11_2 = L2_2.position
      L11_2 = L11_2[1]
      L12_2 = L9_2.position
      L12_2 = L12_2[1]
      if L11_2 > L12_2 then
        L11_2 = -1
        if L11_2 then
          goto lbl_54
        end
      end
      L11_2 = 1
      ::lbl_54::
      L12_2 = L3_1
      L13_2 = L9_2
      L12_2(L13_2)
      L13_2 = A0_2
      L12_2 = A0_2.do_damage
      L14_2 = L9_2
      L15_2 = L4_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      if L12_2 then
        L13_2 = L9_2
        L12_2 = L9_2.is_stable
        L12_2 = L12_2(L13_2)
        if not L12_2 then
          L13_2 = L9_2
          L12_2 = L9_2.hurt
          L12_2(L13_2)
          L13_2 = L9_2
          L12_2 = L9_2.knock_up
          L14_2 = L2_1
          L15_2 = {}
          L16_2 = L1_1
          L16_2 = L11_2 * L16_2
          L17_2 = 0
          L15_2[1] = L16_2
          L15_2[2] = L17_2
          L12_2(L13_2, L14_2, L15_2)
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroWizard_epic_4_sp2_goal
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.update
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "apply"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
