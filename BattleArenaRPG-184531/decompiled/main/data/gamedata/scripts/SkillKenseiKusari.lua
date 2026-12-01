local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 0.75
L1_1 = 4195
L2_1 = 4
L3_1 = 5

function L4_1(A0_2, A1_2, A2_2)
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

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = relic
  L4_2 = L4_2.created_buffs
  if L4_2 then
    L4_2 = ipairs
    L5_2 = relic
    L5_2 = L5_2.created_buffs
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.unit
      L10_2 = L9_2
      L9_2 = L9_2.remove_buff
      L11_2 = L8_2.buff
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.do_die
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_die = L3_2
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.unit
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L1_2.opp_camp
  L5_2 = -L5_2
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_sq
    L10_2 = L8_2.position
    L11_2 = L1_2.position
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2 ^ 0.5
    if L2_2 > L9_2 then
      L10_2 = common
      L10_2 = L10_2.wraptable
      L11_2 = assert
      L12_2 = A0_2.def
      L12_2 = L12_2.skill
      L12_2 = L12_2.buff
      L11_2 = L11_2(L12_2)
      L12_2 = {}
      L14_2 = A0_2
      L13_2 = A0_2.get_arg0
      L13_2 = L13_2(L14_2)
      L12_2.shield_value = L13_2
      L13_2 = A0_2.relic_effect_buff
      L13_2 = L13_2.timer
      if not L13_2 then
        L13_2 = L2_1
        L14_2 = A0_2.triggered_counter
        L13_2 = L13_2 - L14_2
        L13_2 = L13_2 + 1
        L14_2 = L3_1
        L13_2 = L13_2 * L14_2
      end
      L12_2.time = L13_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L10_2
      L13_2 = L8_2
      L14_2 = L1_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2.created_buffs
      L14_2 = {}
      L14_2.unit = L8_2
      L14_2.buff = L11_2
      L12_2(L13_2, L14_2)
      L13_2 = L8_2
      L12_2 = L8_2.add_buff
      L14_2 = L11_2
      L15_2 = L1_2
      L12_2(L13_2, L14_2, L15_2)
      L13_2 = L8_2
      L12_2 = L8_2.add_effect
      L14_2 = {}
      L15_2 = Defs
      L15_2 = L15_2.effects
      L15_2 = L15_2.by_name
      L15_2 = L15_2.HeroSorceress_sp3_goal
      L14_2.def = L15_2
      L14_2.external = true
      L12_2(L13_2, L14_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.tick_time
    L3_2 = L3_2 + A2_2
    A1_2.tick_time = L3_2
    L3_2 = A1_2.tick_time
    L4_2 = L3_1
    if L3_2 >= L4_2 then
      L3_2 = A1_2.triggered_counter
      L4_2 = L2_1
      if L3_2 >= L4_2 then
        A1_2.update_all_time = false
        A1_2.created_buffs = nil
        return
      end
      L3_2 = L7_1
      L4_2 = A1_2
      L3_2(L4_2)
      L3_2 = A1_2.triggered_counter
      L3_2 = L3_2 + 1
      A1_2.triggered_counter = L3_2
      L3_2 = A1_2.tick_time
      L4_2 = L3_1
      L3_2 = L3_2 - L4_2
      A1_2.tick_time = L3_2
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L1_1
  L4_2 = L4_2[L5_2]
  L5_2 = L2_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invulnerable
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invulnerable = L4_2
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invincible
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invincible = L4_2
  A0_2.relic_effect_buff = L3_2
  L5_2 = L2_2
  L4_2 = L2_2.add_buff
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.tick_time = 0
  L4_2 = {}
  A0_2.created_buffs = L4_2
  A0_2.triggered_counter = 1
  A0_2.update_all_time = true
  L4_2 = L7_1
  L5_2 = A0_2
  L4_2(L5_2)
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
  L5_2 = L5_2.HeroBard_epic_1_sp1_goal_big
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSorceress_sp3_goal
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
L15_1 = L6_1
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
