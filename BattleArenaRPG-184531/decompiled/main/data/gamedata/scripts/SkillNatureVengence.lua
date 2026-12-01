local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 0.5
L2_1 = 15
L3_1 = 999
L4_1 = 2

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.hp
    L4_2 = A1_2.unit
    L4_2 = L4_2.attribs
    L4_2 = L4_2.HP
    L3_2 = L3_2 / L4_2
    L4_2 = L1_1
    if L3_2 <= L4_2 then
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Engine
  L2_2 = L2_2.calc_distance_linear
  L3_2 = A1_2.triggered_unit
  L3_2 = L3_2.position
  L4_2 = A1_2.position
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.aoe
  if L2_2 <= L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.take_effect_on
    L5_2 = A1_2.triggered_unit
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    L5_2 = L4_2
    L4_2 = L4_2.do_damage
    L6_2 = A2_2
    L7_2 = A1_2.damage
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = A1_2.source_relic
    L6_2 = L6_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.buff
    L6_2 = L6_2.id
    L5_2 = L5_2[L6_2]
    L6_2 = {}
    L7_2 = common
    L7_2 = L7_2.is_element_in_table
    L8_2 = A2_2.def
    L8_2 = L8_2.tags
    L9_2 = "fly"
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L3_1
      if L7_2 then
        goto lbl_36
      end
    end
    L7_2 = L2_1
    ::lbl_36::
    L6_2.time = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = A2_2
    L8_2 = A1_2.caster
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = A2_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L4_2 = L2_2.position
  L4_2 = L4_2[2]
  L5_2 = A1_2.position
  L5_2 = L5_2[2]
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 * 0.5
  L5_2 = {}
  L6_2 = L2_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2 - 30
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = A1_2.position
  L7_2 = L7_2[1]
  L8_2 = L4_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = L2_2.opp_camp
  L7_2.affected_camp = L8_2
  L7_2.position = L5_2
  L7_2.effect = "animation_bullet_HeroWerewolf_atk"
  L7_2.interval = 0
  L7_2.time = 4
  L7_2.z = 5
  L8_2 = 300
  L9_2 = L2_2.position
  L9_2 = L9_2[1]
  L10_2 = A1_2.position
  L10_2 = L10_2[1]
  if L9_2 > L10_2 then
    L7_2.reflection = false
    L8_2 = -300
  else
    L7_2.reflection = true
  end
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
  L10_2 = {}
  L11_2 = {}
  L12_2 = L8_2
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.velocity = L11_2
  L10_2.start_position = L5_2
  L10_2.end_position = L6_2
  L10_2.aoe = 50
  L10_2.caster = L2_2
  L10_2.damage = L9_2
  L10_2.source_relic = A0_2
  L11_2 = L0_1.create
  L12_2 = L2_2
  L13_2 = L7_2
  L14_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.take_effect_at
  L14_2 = L6_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_at = L12_2
  L12_2 = override_method
  L13_2 = L11_2.take_effect_on
  L14_2 = L7_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_on = L12_2
  L11_2.triggered_unit = A1_2
  L13_2 = L3_2
  L12_2 = L3_2.add_area
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = L4_1
  L6_2 = #L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get_random_target
    L11_2 = L3_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    L11_2 = L8_1
    L12_2 = A0_2
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
    L11_2 = table
    L11_2 = L11_2.remove
    L12_2 = L3_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_bullet_HeroWerewolf_atk"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.BossForestGuard_sp5_root
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.update
L14_1 = L5_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.update = L12_1
L11_1 = relic
L11_1.dead_units_count = 0
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "activate"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
