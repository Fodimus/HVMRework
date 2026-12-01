local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 20
L1_1 = 2

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.is_boss = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = 0
  L4_2 = #L2_2
  if 0 < L4_2 then
    L4_2 = ipairs
    L5_2 = L2_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = ipairs
      L10_2 = L8_2.buff_list
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L13_2.def
        L14_2 = L14_2.shield_type
        if L14_2 then
          L15_2 = L13_2.shield
          L14_2 = L15_2 or L14_2
          if L15_2 then
            L15_2 = L13_2.shield
            L14_2 = 0 < L15_2
          end
        end
        if L14_2 then
          L15_2 = L13_2.def
          L15_2 = L15_2.shield_with_charges
          L14_2 = not L15_2
        end
        if L14_2 then
          L15_2 = L13_2.shield
          L3_2 = L3_2 + L15_2
          L16_2 = L8_2
          L15_2 = L8_2.remove_buff
          L17_2 = L13_2
          L15_2(L16_2, L17_2)
          L16_2 = L8_2
          L15_2 = L8_2.add_effect
          L17_2 = {}
          L18_2 = Defs
          L18_2 = L18_2.effects
          L18_2 = L18_2.by_name
          L18_2 = L18_2.HeroArchmage_explosion_atk
          L17_2.def = L18_2
          L17_2.external = true
          L15_2(L16_2, L17_2)
          L16_2 = L8_2
          L15_2 = L8_2.add_info_popup
          L17_2 = {}
          L17_2.field = "buff"
          L17_2.key = "battle.popup.buff_removed"
          L15_2(L16_2, L17_2)
        end
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.do_heal
    L6_2 = L1_2
    L7_2 = L3_2
    L8_2 = "hp"
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L5_2 = L1_2
    L4_2 = L1_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.heal_plus
    L6_2.def = L7_2
    L6_2.external = true
    L4_2(L5_2, L6_2)
  end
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
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = L1_1
  if L3_2 >= L4_2 then
    L3_2 = L2_1
    L4_2 = A1_2.source_relic
    L3_2(L4_2)
    L3_2 = A1_2.tick_time
    L4_2 = L1_1
    L3_2 = L3_2 - L4_2
    A1_2.tick_time = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = #L3_2
  if not L4_2 then
    return
  end
  L4_2 = L2_1
  L5_2 = A0_2
  L4_2(L5_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.time = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L2_2
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2.time
  L5_2.timer = L6_2
  L5_2.tick_time = 0
  L5_2.source_relic = A0_2
  L6_2 = override_method
  L7_2 = L5_2.is_conflict_invulnerable
  L8_2 = L4_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_conflict_invulnerable = L6_2
  L6_2 = override_method
  L7_2 = L5_2.is_conflict_invincible
  L8_2 = L4_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_conflict_invincible = L6_2
  L6_2 = override_method
  L7_2 = L5_2.update
  L8_2 = L5_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.update = L6_2
  L7_2 = L2_2
  L6_2 = L2_2.add_buff
  L8_2 = L5_2
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroArchmage_explosion_atk
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.update
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "apply"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
