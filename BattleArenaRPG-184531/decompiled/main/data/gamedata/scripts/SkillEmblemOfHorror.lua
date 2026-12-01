local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 4098
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.buffs.fear"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  if L3_2 == L4_2 then
    L3_2 = A1_2.active_in_battle
    if not L3_2 then
      L3_2 = A2_2.config
      L3_2 = L3_2.is_summoned
      if not L3_2 then
        L4_2 = A1_2
        L3_2 = A1_2.activate
        L3_2(L4_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.affect_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = Engine
    L6_2 = L6_2.calc_distance_linear
    L7_2 = L5_2.position
    L8_2 = A1_2.position
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_2.buff_effects
    L7_2 = L7_2.untargetable
    L7_2 = not L7_2
    if L7_2 then
      L9_2 = A1_2
      L8_2 = A1_2.take_effect_on
      L10_2 = L5_2
      L8_2(L9_2, L10_2)
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.source_relic
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 or not L2_2 then
    return
  end
  L4_2 = A1_2.timer
  if L4_2 < 0 then
    A1_2.timer = 0
  end
  L4_2 = A1_2.timer
  L6_2 = L2_2
  L5_2 = L2_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 + L5_2
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L2_2.triggered_units_list
  L7_2 = {}
  L7_2.unit = L3_2
  L7_2.time = L4_2
  L5_2(L6_2, L7_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.is_element_in_table
    L5_2 = A1_2.targets
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = A1_2.targets
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.unit
      L5_2 = L2_1.create
      L6_2 = A1_2.source_relic
      L6_2 = L6_2.def
      L6_2 = L6_2.skill
      L6_2 = L6_2.buff
      L7_2 = A2_2
      L8_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = A1_2.source_relic
      L5_2.source_relic = L6_2
      L6_2 = override_method
      L7_2 = L5_2.on_removed_damage
      L8_2 = L5_1
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.on_removed_damage = L6_2
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = L4_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_init_dir
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.stage_rect
  L3_2 = L3_2.maxX
  L3_2 = L3_2 * 0.5
  L4_2 = {}
  L5_2 = L3_2 + 50
  L5_2 = L5_2 * L2_2
  L5_2 = L3_2 - L5_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_init_dir
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.stage_rect
  L3_2 = L3_2.maxX
  L3_2 = L3_2 * 0.5
  L4_2 = {}
  L5_2 = L3_2 + 50
  L5_2 = L5_2 * L2_2
  L5_2 = L3_2 + L5_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.source_relic
  L5_2 = L4_2.triggered_units_list
  if L5_2 then
    L5_2 = L4_2.triggered_units_list
    L5_2 = #L5_2
    if 0 < L5_2 then
      L5_2 = ipairs
      L6_2 = L4_2.triggered_units_list
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = common
        L10_2 = L10_2.wraptable
        L11_2 = assert
        L12_2 = Defs
        L12_2 = L12_2.buffs
        L12_2 = L12_2.by_id
        L13_2 = L0_1
        L12_2 = L12_2[L13_2]
        L11_2 = L11_2(L12_2)
        L12_2 = {}
        L13_2 = L9_2.time
        L12_2.time = L13_2
        L12_2.not_need_mod = true
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = Buff
        L11_2 = L11_2.create
        L12_2 = L10_2
        L13_2 = L9_2.unit
        L14_2 = L3_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = L10_2.time
        L11_2.timer = L12_2
        L12_2 = L9_2.unit
        L13_2 = L12_2
        L12_2 = L12_2.add_buff
        L14_2 = L11_2
        L15_2 = L3_2
        L12_2(L13_2, L14_2, L15_2)
      end
      L5_2 = {}
      L4_2.triggered_units_list = L5_2
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L4_2 = L7_1
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L8_1
  L6_2 = L2_2
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L2_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.position = L4_2
  L6_2.effect = "HeroVlad#animation_HeroJackVlad_sp1_bullet"
  L6_2.interval = 0
  L6_2.time = 10
  L8_2 = L2_2
  L7_2 = L2_2.get_init_dir
  L7_2 = L7_2(L8_2)
  L7_2 = 350 * L7_2
  L9_2 = L2_2
  L8_2 = L2_2.get_init_dir
  L8_2 = L8_2(L9_2)
  if L8_2 == 1 then
    L6_2.reflection = false
  else
    L6_2.reflection = true
  end
  L8_2 = {}
  L9_2 = {}
  L10_2 = L7_2
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.velocity = L9_2
  L8_2.start_position = L4_2
  L8_2.end_position = L5_2
  L8_2.aoe = 50
  L8_2.start_damage = 0
  L8_2.damage = nil
  L8_2.source_relic = A0_2
  L9_2 = L1_1.create
  L10_2 = L2_2
  L11_2 = L6_2
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = override_method
  L11_2 = L9_2.take_effect_at
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_at = L10_2
  L10_2 = override_method
  L11_2 = L9_2.take_effect_on
  L12_2 = L6_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_on = L10_2
  L10_2 = {}
  L9_2.targets = L10_2
  L11_2 = L3_2
  L10_2 = L3_2.add_area
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L10_2 = L1_1.create
  L11_2 = L2_2
  L12_2 = L6_2
  L13_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.update
  L13_2 = L9_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.update = L11_2
  L11_2 = L2_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  L11_2 = {}
  A0_2.triggered_units_list = L11_2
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
  L5_2 = L5_2.Harpy_smoke
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroJackVlad_sp1_bullet"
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
L14_1 = L14_1.on_unit_die
L15_1 = L3_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.on_unit_die = L13_1
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "apply"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
