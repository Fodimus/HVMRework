local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 400
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.buffs.fear"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L3_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.unit
    L5_2 = A1_2.source_relic
    L6_2 = 1
    L7_2 = false
    L8_2 = common
    L8_2 = L8_2.is_element_in_table
    L9_2 = A2_2.def
    L9_2 = L9_2.tags
    L10_2 = "elf"
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L6_2 = 2
      L7_2 = true
    end
    if L7_2 then
      L8_2 = common
      L8_2 = L8_2.is_element_in_table
      L9_2 = A1_2.elfs_list
      L10_2 = A2_2
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L8_2 = L4_2.battle
        L8_2 = L8_2.rand
        L9_2 = L8_2
        L8_2 = L8_2.random
        L10_2 = 1
        L11_2 = 100
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L8_2 = L8_2 % 2
        if L8_2 == 0 then
          L8_2 = 1
          if L8_2 then
            goto lbl_43
          end
        end
        L8_2 = -1
        ::lbl_43::
        L9_2 = L2_1.create
        L10_2 = L5_2.def
        L10_2 = L10_2.skill
        L10_2 = L10_2.buff
        L11_2 = A2_2
        L12_2 = L4_2
        L13_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
        L11_2 = L5_2
        L10_2 = L5_2.apply_buff
        L12_2 = A2_2
        L13_2 = L9_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        if L10_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = A1_2.elfs_list
          L12_2 = A2_2
          L10_2(L11_2, L12_2)
        end
      end
    end
    L8_2 = {}
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "hp"
    L8_2.source = L4_2
    L10_2 = L5_2
    L9_2 = L5_2.get_arg0
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2 * L6_2
    L8_2.amount = L9_2
    L10_2 = L5_2
    L9_2 = L5_2.do_damage
    L11_2 = A2_2
    L12_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L10_2 = A2_2
      L9_2 = A2_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.Flame_hit
      L11_2.def = L12_2
      L11_2.external = true
      L9_2(L10_2, L11_2)
    end
  end
  return L3_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.source_relic
  L5_2 = L3_2
  L4_2 = L3_2.search_camp_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_summoned = false
  L7_2.is_boss = false
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L2_2.battle
  L5_2 = L5_2.delegate
  if L5_2 then
    L5_2 = L2_2.battle
    L5_2 = L5_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.BossHorn_lava
    L7_2.def = L8_2
    L8_2 = {}
    L9_2 = L0_1
    L10_2 = 0
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L7_2.origin = L8_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_linear
    L11_2 = L9_2.position
    L12_2 = A1_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = A1_2.aoe
    if L10_2 <= L11_2 then
      L12_2 = A1_2
      L11_2 = A1_2.take_effect_on
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L4_2 = L0_1
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = L2_2.opp_camp
  L4_2.affected_camp = L5_2
  L4_2.position = L3_2
  L4_2.interval = 1
  L4_2.time = 5
  L4_2.z = -1
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.velocity = L6_2
  L5_2.caster = L2_2
  L6_2 = L0_1
  L6_2 = L6_2 * 0.85
  L5_2.aoe = L6_2
  L5_2.damage = nil
  L6_2 = {}
  L5_2.elfs_list = L6_2
  L5_2.source_relic = A0_2
  L6_2 = L1_1.create
  L7_2 = L2_2
  L8_2 = L4_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.take_effect_at
  L9_2 = L6_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.take_effect_at = L7_2
  L7_2 = override_method
  L8_2 = L6_2.take_effect_on
  L9_2 = L5_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.take_effect_on = L7_2
  L7_2 = L2_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.add_area
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = L2_2.battle
  L7_2 = L7_2.delegate
  if L7_2 then
    L7_2 = L2_2.battle
    L7_2 = L7_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.BossHorn_lava
    L9_2.def = L10_2
    L10_2 = {}
    L11_2 = L0_1
    L12_2 = 0
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.origin = L10_2
    L7_2(L8_2, L9_2)
  end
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
  L5_2 = L5_2.BossHorn_lava
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Flame_hit
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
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
L11_1 = L11_1.apply_start_change
L12_1 = L4_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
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
