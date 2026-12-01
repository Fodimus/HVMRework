local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 30
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.buffs.fear"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L1_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
    return
  end
  L3_2 = A1_2.timer
  L3_2 = L3_2 + A2_2
  A1_2.timer = L3_2
  L3_2 = A1_2.time
  L3_2 = L3_2 - A2_2
  A1_2.time = L3_2
  L3_2 = A1_2.timer
  L4_2 = A1_2.interval
  if L3_2 >= L4_2 then
    L3_2 = A1_2.source_relic
    if L3_2 then
      L3_2 = A1_2.position
      L4_2 = A1_2.unit
      L4_2 = L4_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.foreach_alive_unit
      L6_2 = A1_2.affect_camp
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      for L7_2 in L4_2, L5_2, L6_2 do
        L8_2 = L7_2.def
        L8_2 = L8_2.unit_type
        L9_2 = Constants
        L9_2 = L9_2.unit_type
        L9_2 = L9_2.hero
        L8_2 = L7_2.config
        L8_2 = L8_2.is_boss
        L8_2 = L7_2.config
        L8_2 = L8_2.is_summoned
        L8_2 = L7_2.config
        L8_2 = L8_2.relic_untargetable
        L8_2 = A1_2.source_relic
        L8_2 = L8_2.targets
        L8_2 = L8_2[L7_2]
        L8_2 = L8_2 == L9_2 and L8_2
        if L8_2 then
          L9_2 = Engine
          L9_2 = L9_2.calc_distance_sq
          L10_2 = L7_2.position
          L11_2 = L3_2
          L9_2 = L9_2(L10_2, L11_2)
          L9_2 = L9_2 ^ 0.5
          L10_2 = A1_2.aoe
          if L9_2 <= L10_2 then
            L11_2 = A1_2
            L10_2 = A1_2.take_effect_on
            L12_2 = L7_2
            L10_2(L11_2, L12_2)
          end
        end
      end
      L5_2 = A1_2
      L4_2 = A1_2.terminate
      L4_2(L5_2)
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.source_relic
  if L2_2 then
    L2_2 = A1_2.source_relic
    L2_2 = L2_2.targets
    L3_2 = A1_2.unit
    L2_2[L3_2] = true
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.unit
      L5_2 = L4_2.battle
      L5_2 = L5_2.rand
      L6_2 = A1_2.debuff_list
      L8_2 = L5_2
      L7_2 = L5_2.random
      L9_2 = 1
      L10_2 = A1_2.debuff_list
      L10_2 = #L10_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L6_2 = L6_2[L7_2]
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = assert
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L6_2]
      L8_2 = L8_2(L9_2)
      L9_2 = {}
      L10_2 = A1_2.source_relic
      L11_2 = L10_2
      L10_2 = L10_2.get_arg0
      L10_2 = L10_2(L11_2)
      L9_2.time = L10_2
      L9_2.not_need_mod = true
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = nil
      if L6_2 ~= 4077 then
        L9_2 = Buff
        L9_2 = L9_2.create
        L10_2 = L7_2
        L11_2 = A2_2
        L12_2 = L4_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L8_2 = L9_2
      else
        L9_2 = L2_1.create
        L10_2 = L7_2
        L11_2 = A2_2
        L12_2 = L4_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L8_2 = L9_2
      end
      L9_2 = A1_2.source_relic
      L10_2 = L9_2
      L9_2 = L9_2.get_arg0
      L9_2 = L9_2(L10_2)
      L8_2.timer = L9_2
      L9_2 = A1_2.source_relic
      L8_2.source_relic = L9_2
      L9_2 = override_method
      L10_2 = L8_2.on_added
      L11_2 = L5_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.on_added = L9_2
      L10_2 = A2_2
      L9_2 = A2_2.add_buff
      L11_2 = L8_2
      L12_2 = L4_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_summoned = false
  L7_2.is_boss = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = L9_2.position
    L11_2 = L11_2[1]
    L12_2 = L9_2.position
    L12_2 = L12_2[2]
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L11_2 = {}
    L12_2 = L9_2.position
    L12_2 = L12_2[1]
    L13_2 = L9_2.position
    L13_2 = L13_2[2]
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L12_2 = {}
    L13_2 = L2_2.opp_camp
    L12_2.affected_camp = L13_2
    L12_2.position = L10_2
    L12_2.effect = "HeroMoonWitch#animation_HeroMoonWitch_Sp3"
    L12_2.interval = 1.5
    L12_2.time = 3
    L12_2.z = -1
    L13_2 = {}
    L14_2 = {}
    L15_2 = 0
    L16_2 = 0
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.velocity = L14_2
    L13_2.start_position = L10_2
    L13_2.end_position = L11_2
    L13_2.caster = L2_2
    L13_2.aoe = 50
    L14_2 = {}
    L15_2 = 4076
    L16_2 = 4077
    L17_2 = 4078
    L18_2 = 4079
    L19_2 = 4080
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L14_2[3] = L17_2
    L14_2[4] = L18_2
    L14_2[5] = L19_2
    L13_2.debuff_list = L14_2
    L13_2.damage = nil
    L14_2 = L1_1.create
    L15_2 = L2_2
    L16_2 = L12_2
    L17_2 = L13_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L14_2.source_relic = A0_2
    L15_2 = override_method
    L16_2 = L14_2.update
    L17_2 = L4_1
    L15_2 = L15_2(L16_2, L17_2)
    L14_2.update = L15_2
    L15_2 = override_method
    L16_2 = L14_2.take_effect_on
    L17_2 = L6_1
    L15_2 = L15_2(L16_2, L17_2)
    L14_2.take_effect_on = L15_2
    L16_2 = L3_2
    L15_2 = L3_2.add_area
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
  L5_2 = {}
  A0_2.targets = L5_2
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroMoonWitch_Sp3
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.update
L12_1 = L3_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "activate"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
