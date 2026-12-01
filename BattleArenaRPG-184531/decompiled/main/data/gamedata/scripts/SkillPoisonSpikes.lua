local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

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
  L5_2 = L5_2.hp_crit_coef
  if L5_2 then
    L5_2 = relic
    L5_2 = L5_2.dead_units_count
    if L5_2 then
      L5_2 = relic
      L5_2 = L5_2.active_in_battle
      if not L5_2 then
        L5_2 = relic
        L5_2 = L5_2.hp_crit_coef
        if L4_2 <= L5_2 then
          L5_2 = relic
          L5_2 = L5_2.dead_units_count
          L6_2 = relic
          L6_2 = L6_2.def
          L6_2 = L6_2.skill
          L6_2 = L6_2.script_args
          L6_2 = L6_2[1]
          if L5_2 >= L6_2 then
            L5_2 = relic
            L6_2 = L5_2
            L5_2 = L5_2.activate
            L5_2(L6_2)
          end
        end
      end
    end
  end
  return L3_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  if L3_2 == L4_2 then
    L3_2 = A2_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L3_2 = A1_2.dead_units_count
      L3_2 = L3_2 + 1
      A1_2.dead_units_count = L3_2
      L3_2 = A1_2.dead_units_count
      L4_2 = A1_2.def
      L4_2 = L4_2.skill
      L4_2 = L4_2.script_args
      L4_2 = L4_2[1]
      if L3_2 >= L4_2 then
        L3_2 = A1_2.unit
        L3_2 = L3_2.hp
        L4_2 = A1_2.unit
        L4_2 = L4_2.attribs
        L4_2 = L4_2.HP
        L3_2 = L3_2 / L4_2
        L4_2 = A1_2.hp_crit_coef
        if L3_2 <= L4_2 then
          L4_2 = A1_2.active_in_battle
          if not L4_2 then
            L5_2 = A1_2
            L4_2 = A1_2.activate
            L4_2(L5_2)
          end
        end
      end
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.get_arg0
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 * 0.01
  A1_2.hp_crit_coef = L2_2
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L4_2 = L3_2[1]
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.search_camp_targets
    L6_2 = L2_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L7_2.is_summoned = true
    L7_2.is_boss = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L4_2
  end
  L4_2 = L3_2[1]
  if not L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.is_invulnerable
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.add_invulnerable_popup
    L5_2(L6_2)
    return
  end
  L6_2 = L4_2
  L5_2 = L4_2.do_die
  L5_2(L6_2)
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroPoison_Sp1_cloud
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.on_unit_die
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.apply_start_change
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L5_1.dead_units_count = 0
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
