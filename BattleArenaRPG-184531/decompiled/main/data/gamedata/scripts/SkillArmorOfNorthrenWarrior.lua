local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 30
L1_1 = 1
L2_1 = 100
L3_1 = 4069
L4_1 = require
L5_1 = "model.battle.buffs.defend"
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.triggered_units
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.parent_buff
  L2_2 = L2_2.triggered_units
  if L2_2 then
    L2_2 = A1_2.parent_buff
    L2_2 = L2_2.triggered_units
    L3_2 = A1_2.unit
    L2_2[L3_2] = A1_2
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.parent_buff
  L2_2 = L2_2.triggered_units
  if L2_2 then
    L2_2 = A1_2.parent_buff
    L2_2 = L2_2.triggered_units
    L3_2 = A1_2.unit
    L2_2[L3_2] = nil
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A1_2.source_relic
  if L3_2 then
    L3_2 = A1_2.caster
    L4_2 = pairs
    L5_2 = A1_2.triggered_units
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = Engine
      L9_2 = L9_2.calc_distance_linear
      L10_2 = L7_2.position
      L11_2 = L3_2.position
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L2_1
      if L9_2 > L10_2 then
        L11_2 = L7_2
        L10_2 = L7_2.remove_buff
        L12_2 = L8_2
        L10_2(L11_2, L12_2)
      end
    end
    L4_2 = A1_2.source_relic
    L5_2 = L4_2
    L4_2 = L4_2.search_camp_targets
    L6_2 = L3_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L7_2.is_summoned = true
    L7_2.is_boss = true
    L8_2 = Constants
    L8_2 = L8_2.unit_type
    L8_2 = L8_2.hero
    L7_2.unit_type = L8_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = assert
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L8_2 = L3_1
    L7_2 = L7_2[L8_2]
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L7_2.not_need_mod = true
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroKerrigan_epic_2_Sp1_Smoke
    L7_2.effect = L8_2
    L7_2.effect_name = "HeroKerrigan_epic_2_Sp1_Smoke"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = ipairs
    L7_2 = L4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = Engine
      L11_2 = L11_2.calc_distance_linear
      L12_2 = L10_2.position
      L13_2 = L3_2.position
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L2_1
      if L11_2 <= L12_2 then
        L12_2 = A1_2.triggered_units
        L12_2 = L12_2[L10_2]
        if not L12_2 then
          L12_2 = Buff
          L12_2 = L12_2.create
          L13_2 = L5_2
          L14_2 = L10_2
          L15_2 = L3_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L12_2.parent_buff = A1_2
          L13_2 = override_method
          L14_2 = L12_2.on_added
          L15_2 = L7_1
          L13_2 = L13_2(L14_2, L15_2)
          L12_2.on_added = L13_2
          L13_2 = override_method
          L14_2 = L12_2.on_removed
          L15_2 = L8_1
          L13_2 = L13_2(L14_2, L15_2)
          L12_2.on_removed = L13_2
          L14_2 = L10_2
          L13_2 = L10_2.add_buff
          L15_2 = L12_2
          L16_2 = L3_2
          L13_2(L14_2, L15_2, L16_2)
        end
      end
    end
    L6_2 = A1_2.tick_time
    L6_2 = L6_2 + A2_2
    A1_2.tick_time = L6_2
    L6_2 = A1_2.tick_time
    L7_2 = L1_1
    if L6_2 >= L7_2 then
      L6_2 = {}
      L7_2 = Constants
      L7_2 = L7_2.damage_type
      L7_2 = L7_2.holy
      L6_2.damage_type = L7_2
      L6_2.field = "hp"
      L6_2.source = L3_2
      L7_2 = A1_2.triggered_damage
      L6_2.amount = L7_2
      L7_2 = pairs
      L8_2 = A1_2.triggered_units
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = A1_2.source_relic
        L13_2 = L12_2
        L12_2 = L12_2.do_damage
        L14_2 = L10_2
        L15_2 = L6_2
        L12_2(L13_2, L14_2, L15_2)
      end
      L7_2 = A1_2.tick_time
      L8_2 = L1_1
      L7_2 = L7_2 - L8_2
      A1_2.tick_time = L7_2
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L4_1.create
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L5_2 = L2_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = {}
  L3_2.triggered_units = L4_2
  L3_2.tick_time = 0
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.triggered_damage = L4_2
  L3_2.source_relic = A0_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L6_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.add_buff
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

function L11_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroArthas_Sp3_Pool
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroKerrigan_epic_2_Sp1_Smoke
  L3_2(L4_2, L5_2)
end

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.update
L15_1 = L5_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.update = L13_1
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "activate"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
