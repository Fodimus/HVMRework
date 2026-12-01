local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
  L8_2.is_boss = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = #L5_2
  if L6_2 == 0 then
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_random_target
  L8_2 = L5_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L8_2 = L6_2.buff_effects
    L8_2 = L8_2.stun
    if not L8_2 then
      L8_2 = L6_2.buff_effects
      L8_2 = L8_2.immoblilize
      if not L8_2 then
        goto lbl_57
      end
    end
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L10_2 = A0_2.relic_def
    L10_2 = L10_2.skill
    L10_2 = L10_2.script_args
    L10_2 = L10_2[2]
    L9_2 = L9_2[L10_2]
    L10_2 = L6_2
    L11_2 = L4_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = L6_2
    L9_2 = L6_2.add_buff
    L11_2 = L8_2
    L12_2 = L4_2
    L9_2(L10_2, L11_2, L12_2)
    ::lbl_57::
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = assert
    L10_2 = A0_2.relic_def
    L10_2 = L10_2.skill
    L10_2 = L10_2.buff
    L9_2 = L9_2(L10_2)
    L10_2 = {}
    L12_2 = A0_2
    L11_2 = A0_2.get_arg0
    L11_2 = L11_2(L12_2)
    L10_2.time = L11_2
    L10_2.not_need_mod = true
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = L6_2
    L12_2 = L4_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = L6_2
    L10_2 = L6_2.add_buff
    L12_2 = L9_2
    L13_2 = L4_2
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L6_2
    L10_2 = L6_2.add_effect
    L12_2 = {}
    L13_2 = Defs
    L13_2 = L13_2.effects
    L13_2 = L13_2.by_name
    L13_2 = L13_2.HeroFrostninja_Sp3_fx
    L12_2.def = L13_2
    L12_2.external = true
    L10_2(L11_2, L12_2)
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.active_in_battle
  if L3_2 then
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.relic_def
    L4_2 = L4_2.skill
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    if L3_2 >= L4_2 then
      L3_2 = L0_1
      L4_2 = A1_2
      L3_2(L4_2)
      L3_2 = A1_2.tick_time
      L4_2 = A1_2.relic_def
      L4_2 = L4_2.skill
      L4_2 = L4_2.script_args
      L4_2 = L4_2[1]
      L3_2 = L3_2 - L4_2
      A1_2.tick_time = L3_2
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.tick_time = 0
  A1_2.active_in_battle = true
  L2_2 = L0_1
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroFrostninja_Sp3_fx
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroPrincess_epic_4_sp3_ice
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMoonWitch_ring
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = nil
end

L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.put_in_battle
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.put_in_battle = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.preload_resources
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.update
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = he_relic
L5_1.update_all_time = true
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.apply
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply = L6_1
