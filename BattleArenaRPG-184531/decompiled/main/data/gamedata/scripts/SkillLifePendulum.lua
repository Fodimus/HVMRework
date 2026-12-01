local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L3_2 = A0_2.heal_next
  if L3_2 then
    L3_2 = L2_2.self_camp
    if L3_2 then
      goto lbl_18
    end
  end
  L3_2 = L2_2.opp_camp
  ::lbl_18::
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L3_2
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_summoned = true
  L7_2.is_boss = true
  L8_2 = Constants
  L8_2 = L8_2.unit_type
  L8_2 = L8_2.hero
  L7_2.unit_type = L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 * 0.01
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.attribs
    L11_2 = L11_2.HP
    L11_2 = L11_2 * L5_2
    L12_2 = A0_2.heal_next
    if L12_2 then
      L13_2 = L10_2
      L12_2 = L10_2.is_invulnerable
      L12_2 = L12_2(L13_2)
      L12_2 = not L12_2
      L14_2 = A0_2
      L13_2 = A0_2.do_heal
      L15_2 = L10_2
      L16_2 = L11_2
      L17_2 = "hp"
      L13_2(L14_2, L15_2, L16_2, L17_2)
      if L12_2 then
        L14_2 = L10_2
        L13_2 = L10_2.add_effect
        L15_2 = {}
        L16_2 = Defs
        L16_2 = L16_2.effects
        L16_2 = L16_2.by_name
        L16_2 = L16_2.HeroGinger_sp2_heal
        L15_2.def = L16_2
        L15_2.external = true
        L13_2(L14_2, L15_2)
      end
    else
      L12_2 = {}
      L13_2 = Constants
      L13_2 = L13_2.damage_type
      L13_2 = L13_2.holy
      L12_2.damage_type = L13_2
      L12_2.field = "hp"
      L12_2.source = L2_2
      L12_2.amount = L11_2
      L14_2 = A0_2
      L13_2 = A0_2.do_damage
      L15_2 = L10_2
      L16_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      if L13_2 then
        L14_2 = L10_2
        L13_2 = L10_2.add_effect
        L15_2 = {}
        L16_2 = Defs
        L16_2 = L16_2.effects
        L16_2 = L16_2.by_name
        L16_2 = L16_2.Dawn_red_explosion
        L15_2.def = L16_2
        L15_2.external = true
        L13_2(L14_2, L15_2)
      end
    end
  end
  L6_2 = A0_2.heal_next
  L6_2 = not L6_2
  A0_2.heal_next = L6_2
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L7_2 = A0_2.heal_next
  if L7_2 then
    L7_2 = 2
    if L7_2 then
      goto lbl_100
    end
  end
  L7_2 = 1
  ::lbl_100::
  L6_2 = L6_2[L7_2]
  A0_2.interval = L6_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A1_2.disabled
  if not L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L3_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.is_finished
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        goto lbl_19
      end
    end
  end
  do return end
  ::lbl_19::
  L4_2 = A1_2.active_in_battle
  if L4_2 then
    L4_2 = A1_2.applied
    if not L4_2 then
      return
    end
  end
  L4_2 = A1_2.elapsed
  L4_2 = L4_2 + A2_2
  A1_2.elapsed = L4_2
  L4_2 = A1_2.elapsed
  L5_2 = A1_2.interval
  if L4_2 < L5_2 then
    return
  end
  L4_2 = A1_2.active_in_battle
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.activate
    L4_2(L5_2)
  else
    L4_2 = A1_2.elapsed
    L5_2 = A1_2.interval
    L4_2 = L4_2 - L5_2
    A1_2.elapsed = L4_2
    L4_2 = L0_1
    L5_2 = A1_2
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  if A2_2 then
    A1_2.disabled = true
    A1_2.update_all_time = nil
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.elapsed = 0
  A0_2.applied = true
  A0_2.update_all_time = true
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
  L5_2 = L5_2.Dawn_red_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGinger_sp2_heal
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L5_1.elapsed = 0
L5_1 = relic
L5_1.heal_next = false
L5_1 = relic
L6_1 = relic
L6_1 = L6_1.def
L6_1 = L6_1.skill
L6_1 = L6_1.script_args
L6_1 = L6_1[1]
L5_1.interval = L6_1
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
L7_1 = L7_1.update
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.deactivate
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.deactivate = L6_1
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
