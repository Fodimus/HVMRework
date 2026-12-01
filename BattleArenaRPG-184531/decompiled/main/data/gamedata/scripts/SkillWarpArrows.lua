local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = relic
  L5_2 = L5_2.active_in_battle
  if not L5_2 then
    L5_2 = relic
    L5_2 = L5_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if L4_2 <= L5_2 then
      L5_2 = relic
      L5_2.cast_after_death = true
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = Constants
  L4_2 = L4_2.camp
  L4_2 = L4_2.both
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L6_2 = Constants
  L6_2 = L6_2.unit_type
  L6_2 = L6_2.hero
  L5_2.unit_type = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = nil
  L4_2 = nil
  L5_2 = #L2_2
  if 0 < L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L2_2
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    L4_2 = L6_2
    L3_2 = L5_2
  else
    L6_2 = A0_2
    L5_2 = A0_2.search_all_targets
    L7_2 = L1_2.opp_camp
    L8_2 = {}
    L8_2.enchanted = true
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L5_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L4_2 = L7_2
    L3_2 = L6_2
  end
  if not L3_2 then
    return
  end
  L5_2 = L1_2.opp_camp
  L6_2 = L3_2.self_camp
  if L5_2 == L6_2 then
    L6_2 = L3_2
    L5_2 = L3_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroOdin_epic_4_sp1_goal
    L7_2.def = L8_2
    L5_2(L6_2, L7_2)
    L5_2 = {}
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.holy
    L5_2.damage_type = L6_2
    L5_2.field = "hp"
    L5_2.source = L1_2
    L7_2 = A0_2
    L6_2 = A0_2.get_arg0
    L6_2 = L6_2(L7_2)
    L5_2.amount = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.do_damage
    L8_2 = L3_2
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A0_2.affected_unit
    L6_2 = L6_2[L3_2]
    if L6_2 then
      L6_2 = A0_2.affected_unit
      L6_2 = L6_2[L3_2]
      L7_2 = L6_2.timer
      L8_2 = A0_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.script_args
      L8_2 = L8_2[2]
      L7_2 = L7_2 + L8_2
      L6_2.timer = L7_2
    else
      L6_2 = Buff
      L6_2 = L6_2.create
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L8_2 = A0_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.script_args
      L8_2 = L8_2[3]
      L7_2 = L7_2[L8_2]
      L8_2 = L3_2
      L9_2 = L1_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L8_2 = L3_2
      L7_2 = L3_2.add_buff
      L9_2 = L6_2
      L10_2 = L1_2
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = A0_2.affected_unit
      L7_2[L3_2] = L6_2
    end
  else
    L6_2 = L3_2
    L5_2 = L3_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroOdin_epic_14_sp1_goal
    L7_2.def = L8_2
    L5_2(L6_2, L7_2)
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = assert
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L8_2 = A0_2.def
    L8_2 = L8_2.skill
    L8_2 = L8_2.script_args
    L8_2 = L8_2[5]
    L7_2 = L7_2[L8_2]
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L9_2 = A0_2
    L8_2 = A0_2.get_arg0
    L8_2 = L8_2(L9_2)
    L7_2.shield_value = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = L3_2
    L9_2 = L1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.apply_buff
    L9_2 = L3_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A0_2.affected_unit
    L7_2 = L7_2[L3_2]
    if L7_2 then
      L7_2 = A0_2.affected_unit
      L7_2 = L7_2[L3_2]
      L8_2 = L7_2.timer
      L9_2 = A0_2.def
      L9_2 = L9_2.skill
      L9_2 = L9_2.script_args
      L9_2 = L9_2[2]
      L8_2 = L8_2 + L9_2
      L7_2.timer = L8_2
    else
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = Defs
      L8_2 = L8_2.buffs
      L8_2 = L8_2.by_id
      L9_2 = A0_2.def
      L9_2 = L9_2.skill
      L9_2 = L9_2.script_args
      L9_2 = L9_2[4]
      L8_2 = L8_2[L9_2]
      L9_2 = L3_2
      L10_2 = L1_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L3_2
      L8_2 = L3_2.add_buff
      L10_2 = L7_2
      L11_2 = L1_2
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = A0_2.affected_unit
      L8_2[L3_2] = L7_2
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.tick_time
  if L3_2 then
    L3_2 = relic
    L4_2 = relic
    L4_2 = L4_2.tick_time
    L4_2 = L4_2 + A2_2
    L3_2.tick_time = L4_2
    L3_2 = relic
    L3_2 = L3_2.tick_time
    L4_2 = relic
    L4_2 = L4_2.relic_tick_time
    if L3_2 >= L4_2 then
      L3_2 = L2_1
      L4_2 = relic
      L3_2(L4_2)
      L3_2 = relic
      L4_2 = relic
      L4_2 = L4_2.spears_count
      L4_2 = L4_2 + 1
      L3_2.spears_count = L4_2
      L3_2 = relic
      L3_2 = L3_2.spears_count
      if 10 <= L3_2 then
        L3_2 = relic
        L3_2.tick_time = nil
        return
      end
      L3_2 = relic
      L4_2 = relic
      L4_2 = L4_2.tick_time
      L5_2 = relic
      L5_2 = L5_2.relic_tick_time
      L4_2 = L4_2 - L5_2
      L3_2.tick_time = L4_2
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.tick_time = 0
  A0_2.relic_tick_time = 0.5
  A0_2.spears_count = 0
  L2_2 = {}
  A0_2.affected_unit = L2_2
  L2_2 = A0_2.unit
  L3_2 = override_method
  L4_2 = A0_2.unit
  L4_2 = L4_2.do_delay_damage
  L5_2 = L3_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.do_delay_damage = L3_2
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroOdin_epic_14_sp1_goal
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroOdin_epic_4_sp1_goal
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.apply_start_change
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
