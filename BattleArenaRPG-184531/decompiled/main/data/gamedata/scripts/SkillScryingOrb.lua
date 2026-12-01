local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2
  if not A2_2 then
    return
  end
  L3_2 = A1_2.need_taunt
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.need_taunt = true
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.need_taunt = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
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
  L3_2 = L2_2[1]
  if not L3_2 then
    return
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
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
  
  L3_2(L4_2, L5_2)
  L3_2 = L2_2[1]
  if L3_2 then
    L4_2 = A0_2.affected_targets
    L4_2 = L4_2[L3_2]
    if not L4_2 then
      L4_2 = override_method
      L5_2 = L3_2.is_force_target
      L6_2 = L0_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.is_force_target = L4_2
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = A0_2.affected_targets
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = assert
    L6_2 = A0_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.buff
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = L1_2.attribs
    L7_2 = L7_2.PHYSICAL_ARMOR
    L7_2 = -L7_2
    L7_2 = L7_2 * 0.01
    L9_2 = A0_2
    L8_2 = A0_2.get_arg0
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 * L8_2
    L6_2.PHYSICAL_ARMOR = L7_2
    L7_2 = L1_2.attribs
    L7_2 = L7_2.MAGIC_RESISTANCE
    L7_2 = -L7_2
    L7_2 = L7_2 * 0.01
    L9_2 = A0_2
    L8_2 = A0_2.get_arg0
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 * L8_2
    L6_2.MAGIC_RESISTANCE = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = L3_2
    L8_2 = L1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = override_method
    L7_2 = L5_2.on_removed
    L8_2 = L2_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_removed = L6_2
    L6_2 = override_method
    L7_2 = L5_2.on_added
    L8_2 = L1_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_added = L6_2
    L7_2 = L3_2
    L6_2 = L3_2.add_buff
    L8_2 = L5_2
    L9_2 = L1_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.def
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
    L4_2 = A1_2.def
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
  L3_2 = A0_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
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
L7_1.affected_targets = L8_1
L7_1 = relic
L7_1.update_all_time = true
L7_1 = relic
L7_1.tick_time = 0
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
