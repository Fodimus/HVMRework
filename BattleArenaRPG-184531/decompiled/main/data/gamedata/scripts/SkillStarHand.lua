local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 15
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2)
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

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.caster
  L4_2 = L3_2.battle
  L5_2 = A1_2.battle_time
  if not L5_2 then
    L5_2 = L4_2.time
    L5_2 = L5_2 + A2_2
    A1_2.battle_time = L5_2
  end
  L5_2 = A1_2.battle_time
  L6_2 = L4_2.time
  L5_2 = L5_2 - L6_2
  L6_2 = ipairs
  L7_2 = A1_2.triggered_units
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.delay_effect
    if L11_2 then
      L11_2 = L10_2.delay_effect
      if L5_2 >= L11_2 then
        L11_2 = L10_2.unit
        L12_2 = L11_2
        L11_2 = L11_2.add_effect
        L13_2 = {}
        L14_2 = Defs
        L14_2 = L14_2.effects
        L14_2 = L14_2.by_name
        L14_2 = L14_2.HeroLordDemon_epic_3_Sp1_Meteor
        L13_2.def = L14_2
        L13_2.external = true
        L11_2(L12_2, L13_2)
        L10_2.delay_effect = nil
      end
    end
    L11_2 = L10_2.delay_damage
    if L11_2 then
      L11_2 = L10_2.delay_damage
      if L5_2 >= L11_2 then
        L11_2 = A1_2.source_relic
        L12_2 = L11_2
        L11_2 = L11_2.do_damage
        L13_2 = L10_2.unit
        L14_2 = A1_2.dmg_data
        L11_2(L12_2, L13_2, L14_2)
        L11_2 = Buff
        L11_2 = L11_2.create
        L12_2 = A1_2.source_relic
        L12_2 = L12_2.def
        L12_2 = L12_2.skill
        L12_2 = L12_2.buff
        L13_2 = L10_2.unit
        L14_2 = L3_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = L10_2.unit
        L13_2 = L12_2
        L12_2 = L12_2.add_buff
        L14_2 = L11_2
        L15_2 = L3_2
        L12_2(L13_2, L14_2, L15_2)
        L10_2.delay_damage = nil
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = #A0_2
  L3_2 = 2
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A1_2
    L6_2 = A1_2.random
    L8_2 = 1
    L9_2 = #A0_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = A0_2[L6_2]
    L8_2 = A0_2[L5_2]
    A0_2[L6_2] = L8_2
    A0_2[L5_2] = L7_2
  end
  return A0_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L2_2.battle
  L4_2 = L4_2.rand
  L5_2 = L4_1
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0.3
  L9_2 = 0.6
  L10_2 = 0.1
  L11_2 = 0.4
  L12_2 = 0.2
  L13_2 = 0.5
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L6_2[7] = L13_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 0.3
  L7_2 = {}
  L8_2 = L2_2.opp_camp
  L7_2.affected_camp = L8_2
  L7_2.interval = 0
  L7_2.time = 10
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L8_2 = {}
  L8_2.name = ""
  L8_2.target = nil
  L9_2 = {}
  L8_2.triggered_units = L9_2
  L8_2.caster = L2_2
  L9_2 = {}
  L10_2 = Constants
  L10_2 = L10_2.damage_type
  L10_2 = L10_2.holy
  L9_2.damage_type = L10_2
  L9_2.field = "hp"
  L9_2.source = L2_2
  L11_2 = A0_2
  L10_2 = A0_2.get_arg0
  L10_2 = L10_2(L11_2)
  L9_2.amount = L10_2
  L8_2.dmg_data = L9_2
  L8_2.source_relic = A0_2
  L9_2 = ipairs
  L10_2 = L3_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = L4_2
    L14_2 = L4_2.random
    L16_2 = 1
    L17_2 = #L5_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L14_2 = L5_2[L14_2]
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L8_2.triggered_units
    L17_2 = {}
    L17_2.delay_effect = L14_2
    L18_2 = L14_2 + L6_2
    L17_2.delay_damage = L18_2
    L17_2.unit = L13_2
    L15_2(L16_2, L17_2)
  end
  L9_2 = L1_1.create
  L10_2 = L2_2
  L11_2 = L7_2
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = override_method
  L11_2 = L9_2.update
  L12_2 = L3_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.update = L10_2
  L10_2 = L2_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.add_area
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroLordDemon_epic_3_Sp1_Meteor
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.update
L10_1 = L2_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0.3
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
