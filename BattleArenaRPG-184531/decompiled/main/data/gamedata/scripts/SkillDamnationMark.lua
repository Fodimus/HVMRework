local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A1_2.cast_after_death = true
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L2_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A1_2.buff_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.def
    L7_2 = L7_2.id
    if L7_2 == 4019 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.target
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_14
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.terminate
  L4_2(L5_2)
  ::lbl_14::
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.affect_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = ipairs
    L7_2 = L5_2.buff_list
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.def
      L11_2 = L11_2.id
      if L11_2 == 4018 then
        L12_2 = L5_2
        L11_2 = L5_2.remove_buff_by_id
        L13_2 = 4018
        L11_2(L12_2, L13_2)
      end
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.affect_camp
  if L3_2 ~= L4_2 then
    return
  end
  L3_2 = A2_2.config
  L3_2 = L3_2.summoner
  L4_2 = A1_2.terminated
  if not L4_2 and L3_2 then
    L4_2 = L3_2.buff_effects
    L4_2 = L4_2.enchanted
    if L4_2 then
      L4_2 = common
      L4_2 = L4_2.wraptable
      L5_2 = A1_2.buff_def
      L6_2 = {}
      L7_2 = A1_2.time
      L6_2.time = L7_2
      L6_2.not_need_mod = true
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = Buff
      L5_2 = L5_2.create
      L6_2 = L4_2
      L7_2 = A2_2
      L8_2 = A1_2.unit
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = L4_2.time
      L5_2.timer = L6_2
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = A0_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.check_alive_opponent
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.check_alive_ally
  L3_2 = L3_2(L4_2)
  if not L3_2 or not L2_2 then
    return
  end
  L4_2 = A0_2.unit
  L4_2 = L4_2.battle
  L6_2 = A0_2
  L5_2 = A0_2.search_all_targets
  L7_2 = A0_2.unit
  L7_2 = L7_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L8_2.is_summoned = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = #L5_2
  if 0 < L6_2 then
    L6_2 = L4_2.rand
    L7_2 = L6_2
    L6_2 = L6_2.random
    L8_2 = 1
    L9_2 = #L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L5_2[L6_2]
    L8_2 = 4019
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    L10_2 = common
    L10_2 = L10_2.wraptable
    L11_2 = L9_2
    L12_2 = {}
    L14_2 = A0_2
    L13_2 = A0_2.get_arg0
    L13_2 = L13_2(L14_2)
    L12_2.time = L13_2
    L12_2.not_need_mod = true
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L10_2
    L13_2 = L7_2
    L14_2 = A0_2.unit
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L10_2.time
    L11_2.timer = L12_2
    L13_2 = A0_2
    L12_2 = A0_2.apply_buff
    L14_2 = L7_2
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = L7_2
    L12_2 = L7_2.add_effect
    L14_2 = {}
    L15_2 = Defs
    L15_2 = L15_2.effects
    L15_2 = L15_2.by_name
    L15_2 = L15_2.HeroVoodoo_Sp2_Explosion
    L14_2.def = L15_2
    L12_2(L13_2, L14_2)
    L12_2 = override_method
    L13_2 = L7_2.is_force_target
    L14_2 = L2_1
    L12_2 = L12_2(L13_2, L14_2)
    L7_2.is_force_target = L12_2
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L5_2
    L14_2 = L6_2
    L12_2(L13_2, L14_2)
    L12_2 = A0_2.def
    L12_2 = L12_2.skill
    L12_2 = L12_2.buff
    L13_2 = common
    L13_2 = L13_2.wraptable
    L14_2 = A0_2.def
    L14_2 = L14_2.skill
    L14_2 = L14_2.buff
    L15_2 = {}
    L17_2 = A0_2
    L16_2 = A0_2.get_arg0
    L16_2 = L16_2(L17_2)
    L15_2.time = L16_2
    L15_2.not_need_mod = true
    L13_2 = L13_2(L14_2, L15_2)
    L12_2 = L13_2
    L13_2 = 2
    L14_2 = math
    L14_2 = L14_2.min
    L15_2 = L13_2
    L16_2 = #L5_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = 1
    L16_2 = L14_2
    L17_2 = 1
    for L18_2 = L15_2, L16_2, L17_2 do
      L19_2 = L4_2.rand
      L20_2 = L19_2
      L19_2 = L19_2.random
      L21_2 = 1
      L22_2 = #L5_2
      L19_2 = L19_2(L20_2, L21_2, L22_2)
      L20_2 = L5_2[L19_2]
      L21_2 = Buff
      L21_2 = L21_2.create
      L22_2 = L12_2
      L23_2 = L20_2
      L24_2 = A0_2.unit
      L21_2 = L21_2(L22_2, L23_2, L24_2)
      L22_2 = L12_2.time
      L21_2.timer = L22_2
      L23_2 = L20_2
      L22_2 = L20_2.add_buff
      L24_2 = L21_2
      L25_2 = A0_2.unit
      L22_2(L23_2, L24_2, L25_2)
      L22_2 = table
      L22_2 = L22_2.remove
      L23_2 = L5_2
      L24_2 = L19_2
      L22_2(L23_2, L24_2)
    end
    L15_2 = {}
    L16_2 = A0_2.unit
    L16_2 = L16_2.opp_camp
    L15_2.affected_camp = L16_2
    L15_2.interval = 0
    L17_2 = A0_2
    L16_2 = A0_2.get_arg0
    L16_2 = L16_2(L17_2)
    L15_2.time = L16_2
    L16_2 = {}
    L17_2 = 0
    L18_2 = 0
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L15_2.position = L16_2
    L16_2 = {}
    L16_2.name = "SkillDamnationMark"
    L16_2.target = L7_2
    L17_2 = A0_2.def
    L17_2 = L17_2.skill
    L17_2 = L17_2.buff
    L16_2.buff_def = L17_2
    L17_2 = L0_1.create
    L18_2 = A0_2.unit
    L19_2 = L15_2
    L20_2 = L16_2
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    L18_2 = override_method
    L19_2 = L17_2.update
    L20_2 = L3_1
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.update = L18_2
    L18_2 = override_method
    L19_2 = L17_2.terminate
    L20_2 = L4_1
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.terminate = L18_2
    L18_2 = override_method
    L19_2 = L17_2.handle_summon_unit_event
    L20_2 = L5_1
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.handle_summon_unit_event = L18_2
    L18_2 = A0_2.unit
    L18_2 = L18_2.battle
    L19_2 = L18_2
    L18_2 = L18_2.add_area
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
  end
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroHeartbreaker_heart
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Damnation_mark
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroVoodoo_Sp2_Explosion
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.on_die
L11_1 = L1_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.on_die = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
