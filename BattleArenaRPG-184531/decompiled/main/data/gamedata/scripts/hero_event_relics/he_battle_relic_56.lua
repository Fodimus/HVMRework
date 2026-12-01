local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2
  if not A2_2 then
    return
  end
  L3_2 = A1_2.debuff_in_effect
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.debuff_in_effect = true
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.debuff_in_effect = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L6_2 = A0_2
  L5_2 = A0_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L8_2.is_summoned = true
  L8_2.is_boss = true
  L9_2 = Constants
  L9_2 = L9_2.unit_type
  L9_2 = L9_2.hero
  L8_2.unit_type = L9_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L5_2[1]
  if L6_2 then
    L7_2 = A0_2.affected_targets
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      L7_2 = override_method
      L8_2 = L6_2.is_force_target
      L9_2 = L0_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.is_force_target = L7_2
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.affected_targets
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = assert
    L9_2 = A0_2.relic_def
    L9_2 = L9_2.skill
    L9_2 = L9_2.buff
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L10_2 = L4_2.attribs
    L10_2 = L10_2.PHYSICAL_ARMOR
    L10_2 = -L10_2
    L10_2 = L10_2 * 0.01
    L12_2 = A0_2
    L11_2 = A0_2.get_arg0
    L11_2 = L11_2(L12_2)
    L10_2 = L10_2 * L11_2
    L9_2.PHYSICAL_ARMOR = L10_2
    L10_2 = L4_2.attribs
    L10_2 = L10_2.MAGIC_RESISTANCE
    L10_2 = -L10_2
    L10_2 = L10_2 * 0.01
    L12_2 = A0_2
    L11_2 = A0_2.get_arg0
    L11_2 = L11_2(L12_2)
    L10_2 = L10_2 * L11_2
    L9_2.MAGIC_RESISTANCE = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = L7_2
    L10_2 = L6_2
    L11_2 = L4_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = override_method
    L10_2 = L8_2.on_removed
    L11_2 = L2_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.on_removed = L9_2
    L9_2 = override_method
    L10_2 = L8_2.on_added
    L11_2 = L1_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.on_added = L9_2
    L10_2 = L6_2
    L9_2 = L6_2.add_buff
    L11_2 = L8_2
    L12_2 = L4_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.relic_def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 > L4_2 then
    L3_2 = A1_2.active_in_battle
    if L3_2 then
      L3_2 = L3_1
      L4_2 = A1_2
      L3_2(L4_2)
    else
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.relic_def
    L4_2 = L4_2.skill
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L3_2 = L3_2 - L4_2
    A1_2.tick_time = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L3_1
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroApprentice_sp3_aura
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = nil
end

L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.put_in_battle
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.put_in_battle = L9_1
L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.preload_resources
L11_1 = L6_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.update
L11_1 = L4_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = he_relic
L9_1 = {}
L8_1.affected_targets = L9_1
L8_1 = he_relic
L8_1.update_all_time = true
L8_1 = he_relic
L8_1.tick_time = 0
L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.apply
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply = L9_1
