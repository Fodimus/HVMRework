local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 0.5

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = A1_2.stop_working
  if not L3_2 then
    L3_2 = A1_2.think_time
    L3_2 = L3_2 + A2_2
    A1_2.think_time = L3_2
    L3_2 = A1_2.think_time
    L5_2 = A1_2
    L4_2 = A1_2.get_arg0
    L4_2 = L4_2(L5_2)
    if L3_2 >= L4_2 then
      A1_2.stop_working = true
      A1_2.update_all_time = false
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A1_2.stop_working = true
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.stop_working
  if not L4_2 then
    L4_2 = A1_2.unit
    L6_2 = A1_2
    L5_2 = A1_2.search_camp_targets
    L7_2 = L4_2.self_camp
    L8_2 = {}
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = common
    L6_2 = L6_2.remove
    L7_2 = L5_2
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
    L6_2 = common
    L6_2 = L6_2.filter
    L7_2 = L5_2
    
    function L8_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.hp
      L2_3 = A0_3.attribs
      L2_3 = L2_3.HP
      L1_3 = L1_3 / L2_3
      L2_3 = A0_3
      L1_3 = A0_3.is_invulnerable
      L1_3 = L1_3(L2_3)
      L1_3 = L1_3 < 1 and L1_3
      return L1_3
    end
    
    L6_2(L7_2, L8_2)
    L7_2 = A1_2
    L6_2 = A1_2.get_random_target
    L8_2 = L5_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L9_2 = A1_2
      L8_2 = A1_2.do_heal
      L10_2 = L6_2
      L11_2 = A2_2
      L12_2 = "hp"
      L8_2(L9_2, L10_2, L11_2, L12_2)
      L9_2 = L6_2
      L8_2 = L6_2.add_effect
      L10_2 = {}
      L11_2 = Defs
      L11_2 = L11_2.effects
      L11_2 = L11_2.by_name
      L11_2 = L11_2.HeroArchmage_pillar_atk2
      L10_2.def = L11_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.think_time = 0
  A0_2.update_all_time = true
  A0_2.stop_working = false
  L2_2 = override_method
  L3_2 = A0_2.on_hp_damaged
  L4_2 = L5_1
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.on_hp_damaged = L2_2
  L2_2 = override_method
  L3_2 = A0_2.update
  L4_2 = L3_1
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.update = L2_2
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
  L5_2 = L5_2.HeroArchmage_pillar_atk2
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
L10_1 = L10_1.apply_start_change
L11_1 = L2_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.revival_hero
L11_1 = L4_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.revival_hero = L9_1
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
