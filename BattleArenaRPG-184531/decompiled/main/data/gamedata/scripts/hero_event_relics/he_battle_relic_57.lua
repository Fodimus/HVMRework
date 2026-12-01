local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
  L6_2 = nil
  L7_2 = L5_2[1]
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.get_random_target
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
  else
    L8_2 = A0_2
    L7_2 = A0_2.get_affected_camp
    L9_2 = L4_2.opp_camp
    L10_2 = {}
    L10_2.enchanted = true
    L10_2.is_boss = true
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = A0_2
    L8_2 = A0_2.get_random_target
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2 = L8_2
  end
  if L6_2 then
    L7_2 = L4_2.battle
    if L7_2 then
      L7_2 = L4_2.battle
      L7_2 = L7_2.rand
      L9_2 = L7_2
      L8_2 = L7_2.random
      L10_2 = 1
      L11_2 = 5
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = A0_2.relic_def
      L9_2 = L9_2.skill
      L9_2 = L9_2.script_args
      L9_2 = L9_2[L8_2]
      L10_2 = Defs
      L10_2 = L10_2.buffs
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L9_2]
      if L10_2 then
        L11_2 = common
        L11_2 = L11_2.wraptable
        L12_2 = L10_2
        L13_2 = {}
        L15_2 = A0_2
        L14_2 = A0_2.get_arg0
        L14_2 = L14_2(L15_2)
        L13_2.time = L14_2
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = nil
        if L8_2 == 5 then
          L13_2 = L0_1.create
          L14_2 = L11_2
          L15_2 = L6_2
          L16_2 = L4_2
          L13_2 = L13_2(L14_2, L15_2, L16_2)
          L12_2 = L13_2
        else
          L13_2 = Buff
          L13_2 = L13_2.create
          L14_2 = L11_2
          L15_2 = L6_2
          L16_2 = L4_2
          L13_2 = L13_2(L14_2, L15_2, L16_2)
          L12_2 = L13_2
        end
        L14_2 = L6_2
        L13_2 = L6_2.add_buff
        L15_2 = L12_2
        L16_2 = L4_2
        L13_2(L14_2, L15_2, L16_2)
        L14_2 = L6_2
        L13_2 = L6_2.add_effect
        L15_2 = {}
        L16_2 = Defs
        L16_2 = L16_2.effects
        L16_2 = L16_2.by_name
        L16_2 = L16_2.Leech_aura
        L15_2.def = L16_2
        L15_2.external = true
        L15_2.loop_off = true
        L13_2(L14_2, L15_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.relic_def
    L4_2 = L4_2.skill
    L4_2 = L4_2.script_args
    L4_2 = L4_2[6]
    if L3_2 > L4_2 then
      L3_2 = A1_2.active_in_battle
      if L3_2 then
        L3_2 = L1_1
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
      L4_2 = L4_2[6]
      L3_2 = L3_2 - L4_2
      A1_2.tick_time = L3_2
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
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Leech_aura
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroExorcist_smoke
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Harpy_smoke
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Fairy_root
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroArchmage_ring_atk3
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = nil
end

L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.put_in_battle
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.put_in_battle = L7_1
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.preload_resources
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.update
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = he_relic
L6_1.update_all_time = true
L6_1 = he_relic
L6_1.tick_time = 0
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.apply
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply = L7_1
