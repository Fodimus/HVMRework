local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 5
L1_1 = 0.5
L2_1 = 200
L3_1 = require
L4_1 = "model.battle.buffs.fear"
L3_1 = L3_1(L4_1)
L4_1 = 627

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2.def
  L2_2 = L2_2.tags
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 == "unholy" then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.active_in_battle
    if L4_2 then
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
        goto lbl_29
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_29::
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

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.add_effect
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroDeathAngel_sp3_area
  L4_2.def = L5_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.search_all_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_sq
    L9_2 = L7_2.position
    L10_2 = L1_2.position
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L8_2 ^ 0.5
    L9_2 = L2_1
    if L8_2 < L9_2 then
      L9_2 = L3_1.create
      L10_2 = A0_2.def
      L10_2 = L10_2.skill
      L10_2 = L10_2.buff
      L11_2 = L7_2
      L12_2 = L1_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L11_2 = L7_2
      L10_2 = L7_2.add_buff
      L12_2 = L9_2
      L13_2 = L1_2
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = L5_1
      L11_2 = L7_2
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = Buff
        L10_2 = L10_2.create
        L11_2 = Defs
        L11_2 = L11_2.buffs
        L11_2 = L11_2.by_id
        L12_2 = L4_1
        L11_2 = L11_2[L12_2]
        L12_2 = L7_2
        L13_2 = L1_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L12_2 = L7_2
        L11_2 = L7_2.add_buff
        L13_2 = L10_2
        L14_2 = L1_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.active_in_battle
  if L3_2 then
    L3_2 = A1_2.tick_time
    L3_2 = L3_2 + A2_2
    A1_2.tick_time = L3_2
    L3_2 = A1_2.time
    L3_2 = L3_2 - A2_2
    A1_2.time = L3_2
    L3_2 = A1_2.tick_time
    L4_2 = L0_1
    if L3_2 >= L4_2 then
      L3_2 = L7_1
      L4_2 = A1_2
      L3_2(L4_2)
      L3_2 = A1_2.tick_time
      L4_2 = L0_1
      L3_2 = L3_2 - L4_2
      A1_2.tick_time = L3_2
    end
    L3_2 = A1_2.time
    if L3_2 <= 0 then
      A1_2.update_all_time = false
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  A1_2.tick_time = 0
  L4_2 = A1_2
  L3_2 = A1_2.get_arg0
  L3_2 = L3_2(L4_2)
  A1_2.time = L3_2
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L6_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L7_1
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.update_all_time = true
end

function L11_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroDeathAngel_sp3_area
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMoonWitch_ring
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
L14_1 = L14_1.apply_start_change
L15_1 = L9_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.update
L15_1 = L8_1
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
