local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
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
  L3_2 = nil
  L4_2 = L2_2[1]
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_random_target
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.search_camp_targets
    L6_2 = L1_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L7_2.is_boss = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  end
  if L3_2 then
    L4_2 = L1_2.battle
    if L4_2 then
      L4_2 = L1_2.battle
      L4_2 = L4_2.rand
      L6_2 = L4_2
      L5_2 = L4_2.random
      L7_2 = 1
      L8_2 = 5
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = A0_2.def
      L6_2 = L6_2.skill
      L6_2 = L6_2.script_args
      L6_2 = L6_2[L5_2]
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L6_2]
      if L7_2 then
        L8_2 = common
        L8_2 = L8_2.wraptable
        L9_2 = L7_2
        L10_2 = {}
        L12_2 = A0_2
        L11_2 = A0_2.get_arg0
        L11_2 = L11_2(L12_2)
        L10_2.time = L11_2
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = nil
        if L5_2 == 5 then
          L10_2 = L0_1.create
          L11_2 = L8_2
          L12_2 = L3_2
          L13_2 = L1_2
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L9_2 = L10_2
        else
          L10_2 = Buff
          L10_2 = L10_2.create
          L11_2 = L8_2
          L12_2 = L3_2
          L13_2 = L1_2
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L9_2 = L10_2
        end
        L11_2 = L3_2
        L10_2 = L3_2.add_buff
        L12_2 = L9_2
        L13_2 = L1_2
        L10_2(L11_2, L12_2, L13_2)
        L11_2 = L3_2
        L10_2 = L3_2.add_effect
        L12_2 = {}
        L13_2 = Defs
        L13_2 = L13_2.effects
        L13_2 = L13_2.by_name
        L13_2 = L13_2.Leech_aura
        L12_2.def = L13_2
        L12_2.external = true
        L12_2.loop_off = true
        L10_2(L11_2, L12_2)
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
    L3_2 = L3_2 + A2_2
    A1_2.tick_time = L3_2
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.def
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
      L4_2 = A1_2.def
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
  L3_2 = A0_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Leech_aura
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroExorcist_smoke
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Harpy_smoke
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Fairy_root
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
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
L7_1 = L7_1.update
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = relic
L5_1.update_all_time = true
L5_1 = relic
L5_1.tick_time = 0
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
