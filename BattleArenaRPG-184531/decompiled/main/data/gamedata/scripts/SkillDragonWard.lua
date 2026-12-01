local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 10
L1_1 = 150
L2_1 = 0.25

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L6_2 = Constants
  L6_2 = L6_2.unit_type
  L6_2 = L6_2.hero
  L5_2.unit_type = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = #L2_2
  if L3_2 == 0 then
    return
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.role
    L9_2 = Constants
    L9_2 = L9_2.unit_role
    L9_2 = L9_2.killer
    if L8_2 == L9_2 then
      return L7_2
    end
  end
  L3_2 = L2_2[1]
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if not A2_2 then
    return
  end
  L3_2 = Engine
  L3_2 = L3_2.calc_distance_sq
  L4_2 = A2_2
  L5_2 = A1_2.position
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 ^ 0.5
  L4_2 = L1_1
  if L3_2 < L4_2 then
    L4_2 = A1_2.need_taunt
    if L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = false
  return L4_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.need_taunt = true
end

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  L6_2 = A1_2
  L5_2 = A1_2.add_absorb_stat
  L7_2 = L2_1
  L7_2 = 1 - L7_2
  L7_2 = A2_2 * L7_2
  L5_2(L6_2, L7_2)
  L5_2 = L2_1
  L5_2 = A2_2 * L5_2
  return L5_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.need_taunt = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.buff_effects
  L1_2 = L1_2.teleport_defend
  L1_2 = A0_2.buff_effects
  L1_2 = L1_2.imprisonment
  L1_2 = not L1_2 and L1_2
  return L1_2
end

function L9_1(A0_2, A1_2, A2_2)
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
      L5_2 = L8_1
      L6_2 = A1_2.unit
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = A1_2
        L5_2 = A1_2.activate
        L5_2(L6_2)
      end
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L8_1
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_12
    end
  end
  do return end
  ::lbl_12::
  L3_2 = L3_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.battle
  L4_2 = L4_2.delegate
  if L3_2 then
    L6_2 = L2_2
    L5_2 = L2_2.is_stable
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      if L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.add_effect
        L7_2 = {}
        L8_2 = Defs
        L8_2 = L8_2.effects
        L8_2 = L8_2.by_name
        L8_2 = L8_2.HeroScorpion_teleport_start
        L7_2.def = L8_2
        L8_2 = L2_2.position
        L7_2.origin = L8_2
        L5_2(L6_2, L7_2)
      end
      L6_2 = L2_2
      L5_2 = L2_2.set_position_near_target
      L7_2 = L3_2
      L8_2 = 65
      L9_2 = 1
      L10_2 = 100
      L11_2 = 1
      L12_2 = L2_2.direction
      L12_2 = -L12_2
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      if L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.add_effect
        L7_2 = {}
        L8_2 = Defs
        L8_2 = L8_2.effects
        L8_2 = L8_2.by_name
        L8_2 = L8_2.HeroScorpion_teleport_end
        L7_2.def = L8_2
        L8_2 = L2_2.position
        L7_2.origin = L8_2
        L5_2(L6_2, L7_2)
      end
    end
  end
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L5_2
  L8_2 = {}
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.time = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2 = L6_2
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = L5_2
  L8_2 = L2_2
  L9_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.on_removed
  L9_2 = L7_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_removed = L7_2
  L7_2 = override_method
  L8_2 = L6_2.on_damaged
  L9_2 = L6_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_damaged = L7_2
  L7_2 = override_method
  L8_2 = L6_2.on_added
  L9_2 = L5_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_added = L7_2
  L8_2 = L2_2
  L7_2 = L2_2.add_buff
  L9_2 = L6_2
  L10_2 = L2_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = override_method
  L8_2 = L2_2.is_force_target
  L9_2 = L4_1
  L7_2 = L7_2(L8_2, L9_2)
  L2_2.is_force_target = L7_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroScorpion_teleport_start
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroScorpion_teleport_end
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.purple_effect
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.update
L15_1 = L9_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.update = L13_1
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "activate"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
