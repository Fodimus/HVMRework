local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 4005

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  A0_2.timer = 0.7
  L1_2 = A0_2.unit
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L1_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2[1]
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.search_all_targets
    L6_2 = L1_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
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
    L8_2 = L4_2
    L9_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L7_2 = L4_2
      L6_2 = L4_2.add_effect
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.HeroNightKing_sp3_explosion
      L8_2.def = L9_2
      L8_2.external = true
      L6_2(L7_2, L8_2)
    end
    L7_2 = L4_2
    L6_2 = L4_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L8_2 = L0_1
      L7_2 = L7_2[L8_2]
      L8_2 = {}
      L8_2.time = 999
      L9_2 = A0_2.def
      L9_2 = L9_2.skill
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L8_2.MAGIC_SPEEDER = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = L4_2
      L10_2 = L1_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L4_2
      L8_2 = L4_2.add_buff
      L10_2 = L7_2
      L11_2 = L1_2
      L8_2(L9_2, L10_2, L11_2)
    else
      L2_2 = true
    end
  end
  return L2_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.do_it_again
    if L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = relic
        L4_2 = relic
        L4_2 = L4_2.timer
        L4_2 = L4_2 - A2_2
        L3_2.timer = L4_2
        L3_2 = relic
        L3_2 = L3_2.timer
        if L3_2 < 0 then
          L3_2 = relic
          L4_2 = L1_1
          L5_2 = relic
          L4_2 = L4_2(L5_2)
          L3_2.do_it_again = L4_2
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.cast_after_death = true
  L3_2 = A1_2
  L2_2 = A1_2.activate
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.do_it_again = L2_2
  L2_2 = A0_2.do_it_again
  if L2_2 then
    L2_2 = A0_2.unit
    L3_2 = override_method
    L4_2 = A0_2.unit
    L4_2 = L4_2.do_delay_damage
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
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
  L5_2 = L5_2.HeroNightKing_sp3_explosion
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
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.on_die = L7_1
L6_1 = relic
L6_1.update_all_time = true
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
