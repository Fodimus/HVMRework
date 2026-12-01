local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 10

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.cast_after_death = true
  A1_2.bombs_count = 0
  L3_2 = A1_2
  L2_2 = A1_2.activate
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 >= L4_2 then
    L3_2 = A1_2.source_relic
    L4_2 = {}
    L5_2 = Constants
    L5_2 = L5_2.damage_type
    L5_2 = L5_2.holy
    L4_2.damage_type = L5_2
    L4_2.field = "hp"
    L5_2 = A1_2.unit
    L4_2.source = L5_2
    L5_2 = A1_2.damage
    L4_2.amount = L5_2
    L6_2 = L3_2
    L5_2 = L3_2.do_damage
    L7_2 = A1_2.unit
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A1_2.unit
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroWizard_epic_4_sp2_goal
    L7_2.def = L8_2
    L7_2.external = true
    L5_2(L6_2, L7_2)
    L6_2 = L3_2
    L5_2 = L3_2.search_camp_targets
    L7_2 = A1_2.caster
    L7_2 = L7_2.self_camp
    L8_2 = {}
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = #L5_2
    if L6_2 == 0 then
      return
    end
    L7_2 = L3_2
    L6_2 = L3_2.get_random_target
    L8_2 = L5_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L9_2 = L3_2
    L8_2 = L3_2.do_heal
    L10_2 = L6_2
    L11_2 = A1_2.damage
    L12_2 = "hp"
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = A1_2.tick_time
    L9_2 = L0_1
    L8_2 = L8_2 - L9_2
    A1_2.tick_time = L8_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L6_2 = L2_2.attribs
  L6_2 = L6_2.HP
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 * L7_2
  L6_2 = L6_2 / 100
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = A0_2.def
  L8_2 = L8_2.skill
  L8_2 = L8_2.buff
  L9_2 = L4_2
  L10_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L7_2.damage = L6_2
  L8_2 = L0_1
  L7_2.tick_time = L8_2
  L7_2.source_relic = A0_2
  L8_2 = override_method
  L9_2 = L7_2.is_conflict_invulnerable
  L10_2 = L2_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.is_conflict_invulnerable = L8_2
  L8_2 = override_method
  L9_2 = L7_2.is_conflict_invincible
  L10_2 = L2_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.is_conflict_invincible = L8_2
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.add_buff
  L10_2 = L7_2
  L11_2 = L2_2
  L8_2(L9_2, L10_2, L11_2)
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
  L5_2 = L5_2.HeroWizard_epic_4_sp2_goal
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
L8_1 = L8_1.on_die
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.on_die = L7_1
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
