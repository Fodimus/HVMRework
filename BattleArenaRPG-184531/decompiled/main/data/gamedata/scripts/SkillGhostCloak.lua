local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.need_cast
  if L3_2 then
    L3_2 = relic
    L4_2 = L3_2
    L3_2 = L3_2.search_camp_targets
    L5_2 = A1_2.opp_camp
    L6_2 = {}
    L6_2.enchanted = true
    L6_2.is_boss = true
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = table
    L4_2 = L4_2.sort
    L5_2 = L3_2
    
    function L6_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3
      L2_3 = Engine
      L2_3 = L2_3.calc_distance_linear
      L3_3 = A0_3.position
      L4_3 = A1_2.position
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = Engine
      L3_3 = L3_3.calc_distance_linear
      L4_3 = A1_3.position
      L5_3 = A1_2.position
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = L2_3 < L3_3
      return L4_3
    end
    
    L4_2(L5_2, L6_2)
    L4_2 = L3_2[1]
    if not L4_2 then
      return
    end
    L5_2 = {}
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.holy
    L5_2.damage_type = L6_2
    L5_2.field = "hp"
    L5_2.source = A1_2
    L6_2 = relic
    L7_2 = L6_2
    L6_2 = L6_2.get_arg0
    L6_2 = L6_2(L7_2)
    L5_2.amount = L6_2
    L6_2 = relic
    L7_2 = L6_2
    L6_2 = L6_2.do_damage
    L8_2 = L4_2
    L9_2 = L5_2
    L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L9_2 = L4_2
      L8_2 = L4_2.is_alive
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = relic
        L9_2 = L9_2.def
        L9_2 = L9_2.skill
        L9_2 = L9_2.buff
        L10_2 = L4_2
        L11_2 = A1_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = L4_2
        L9_2 = L4_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2
        L9_2(L10_2, L11_2, L12_2)
      end
    end
    L8_2 = relic
    L8_2.need_cast = nil
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.delegate
  if L3_2 then
    L3_2 = L2_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 1
    L5_2.time = 0.5
    L3_2(L4_2, L5_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.DarkLord_explosion
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.source_relic
  if L3_2 then
    L3_2 = A1_2.source_relic
    L3_2.need_cast = true
  end
  L2_2.is_invisible = nil
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.delegate
  if L3_2 then
    L3_2 = L2_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 0.5
    L5_2.time = 0.5
    L3_2(L4_2, L5_2)
  end
  L2_2.is_invisible = true
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.Dawn_grenade_explosion
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L1_2.is_invisible
  if not L2_2 then
    L2_2 = Buff
    L2_2 = L2_2.create
    L3_2 = Defs
    L3_2 = L3_2.buffs
    L3_2 = L3_2.by_id
    L4_2 = A0_2.def
    L4_2 = L4_2.skill
    L4_2 = L4_2.script_args
    L4_2 = L4_2[2]
    L3_2 = L3_2[L4_2]
    L4_2 = L1_2
    L5_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L2_2.source_relic = A0_2
    L3_2 = override_method
    L4_2 = L2_2.on_removed
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.on_removed = L3_2
    L3_2 = override_method
    L4_2 = L2_2.on_added
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.on_added = L3_2
    L4_2 = L1_2
    L3_2 = L1_2.add_buff
    L5_2 = L2_2
    L6_2 = L1_2
    L3_2(L4_2, L5_2, L6_2)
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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.DarkLord_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Dawn_grenade_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroKerrigan_epic_2_Sp1_Smoke
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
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
L11_1 = L4_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L6_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L8_1.update_all_time = true
L8_1 = relic
L8_1.tick_time = 0
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L5_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
