local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 14

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
    L7_2 = A0_2
    L6_2 = A0_2.get_affected_camp
    L8_2 = L4_2.opp_camp
    L9_2 = {}
    L9_2.enchanted = true
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2 = L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_random_target
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.HeroArchangel_epic_1_sp1
    L9_2.def = L10_2
    L9_2.external = true
    L7_2(L8_2, L9_2)
    L7_2 = {}
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.holy
    L7_2.damage_type = L8_2
    L7_2.field = "hp"
    L7_2.source = L4_2
    L9_2 = A0_2
    L8_2 = A0_2.get_arg0
    L8_2 = L8_2(L9_2)
    L7_2.amount = L8_2
    L9_2 = A0_2
    L8_2 = A0_2.do_damage
    L10_2 = L6_2
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L10_2 = L6_2
      L9_2 = L6_2.is_alive
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L9_2 = common
        L9_2 = L9_2.wraptable
        L10_2 = Defs
        L10_2 = L10_2.buffs
        L10_2 = L10_2.by_id
        L11_2 = L0_1
        L10_2 = L10_2[L11_2]
        L11_2 = {}
        L12_2 = A0_2.relic_def
        L12_2 = L12_2.skill
        L12_2 = L12_2.script_args
        L12_2 = L12_2[1]
        L11_2.time = L12_2
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = Buff
        L10_2 = L10_2.create
        L11_2 = L9_2
        L12_2 = L6_2
        L13_2 = L4_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L12_2 = L6_2
        L11_2 = L6_2.add_buff
        L13_2 = L10_2
        L14_2 = L4_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.self_camp
  L6_2 = {}
  L6_2.summoned_check = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  if not L6_2 then
    return
  end
  L7_2 = A2_2.self_camp
  L8_2 = L6_2.self_camp
  if L7_2 == L8_2 then
    L7_2 = A2_2.config
    L7_2 = L7_2.is_summoned
    if not L7_2 then
      L7_2 = A2_2.config
      L7_2 = L7_2.relic_untargetable
      if not L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.is_alive
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = A1_2.active_in_battle
          if L7_2 then
            L7_2 = L1_1
            L8_2 = A1_2
            L7_2(L8_2)
          else
            L8_2 = A1_2
            L7_2 = A1_2.activate
            L7_2(L8_2)
          end
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroArchangel_epic_1_sp1
  L3_2(L4_2, L5_2)
end

L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.on_unit_die
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.apply
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply = L6_1
