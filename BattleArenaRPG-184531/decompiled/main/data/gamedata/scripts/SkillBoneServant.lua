local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A1_2
  L4_2 = A1_2.handle_unit_die_event_for_summon
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.shield_effect
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.add_effect
      L5_2 = {}
      L6_2 = Defs
      L6_2 = L6_2.effects
      L6_2 = L6_2.by_name
      L6_2 = L6_2.Shield_magic
      L5_2.def = L6_2
      L5_2.unremovable_effect = true
      L3_2 = L3_2(L4_2, L5_2)
      A1_2.shield_effect = L3_2
    end
  end
  L3_2 = A1_2.timer
  if L3_2 then
    L3_2 = A1_2.timer
    L3_2 = L3_2 - A2_2
    A1_2.timer = L3_2
    L3_2 = A1_2.timer
    if L3_2 <= 0 then
      L3_2 = A1_2.timer
      L4_2 = A1_2.mp_dmg_cd
      L3_2 = L3_2 + L4_2
      A1_2.timer = L3_2
      L3_2 = 0
      L5_2 = A1_2
      L4_2 = A1_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.HeroGerda_rare_1_explosion
      L6_2.def = L7_2
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.foreach_alive_unit
      L6_2 = A1_2.config
      L6_2 = L6_2.summoner
      L6_2 = L6_2.self_camp
      L6_2 = -L6_2
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      for L7_2 in L4_2, L5_2, L6_2 do
        L8_2 = L7_2.mp
        if 0 < L8_2 then
          L9_2 = L7_2
          L8_2 = L7_2.take_damage
          L10_2 = {}
          L11_2 = L7_2.attribs
          L11_2 = L11_2.MP
          L12_2 = A1_2.mp_dmg_mod
          L11_2 = L11_2 * L12_2
          L10_2.amount = L11_2
          L11_2 = Constants
          L11_2 = L11_2.damage_type
          L11_2 = L11_2.holy
          L10_2.damage_type = L11_2
          L10_2.field = "mp"
          L11_2 = A1_2.config
          L11_2 = L11_2.summoner
          L10_2.source = L11_2
          L8_2 = L8_2(L9_2, L10_2)
          L9_2 = L8_2 or L9_2
          if not L8_2 then
            L9_2 = 0
          end
          L3_2 = L3_2 + L9_2
        end
      end
      if 0 < L3_2 then
        L4_2 = relic
        L5_2 = L4_2
        L4_2 = L4_2.search_camp_targets
        L6_2 = A1_2.config
        L6_2 = L6_2.summoner
        L6_2 = L6_2.self_camp
        L7_2 = {}
        L7_2.is_summoned = true
        L7_2.is_boss = true
        L8_2 = Constants
        L8_2 = L8_2.unit_type
        L8_2 = L8_2.hero
        L7_2.unit_type = L8_2
        L4_2 = L4_2(L5_2, L6_2, L7_2)
        L5_2 = relic
        L6_2 = L5_2
        L5_2 = L5_2.get_random_target
        L7_2 = L4_2
        L5_2, L6_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L7_2 = relic
          L8_2 = L7_2
          L7_2 = L7_2.do_heal
          L9_2 = L5_2
          L10_2 = L3_2
          L11_2 = "mp"
          L7_2(L8_2, L9_2, L10_2, L11_2)
        end
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.attribs
  L2_2.MAGICAL_IMMUNE = 100
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.def
  L1_2 = L1_2.skill
  L1_2 = L1_2.script_args
  L1_2 = L1_2[1]
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_position_near_target
  L5_2 = L2_2.position
  L6_2 = L2_2.direction
  L7_2 = 10
  L8_2 = 0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  if not L3_2 then
    return
  end
  L4_2 = L0_1.get_ideal_bot
  L5_2 = L1_2
  L6_2 = L2_2.level
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2.skills
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L2_2.level
    if L9_2 > L10_2 then
      L10_2 = L4_2.skills
      L11_2 = L2_2.level
      L10_2[L8_2] = L11_2
    end
  end
  L5_2 = {}
  L5_2.id = L1_2
  L6_2 = L2_2.level
  L5_2.level = L6_2
  L6_2 = L2_2.stars
  L5_2.stars = L6_2
  L6_2 = L4_2.rank
  L5_2.rank = L6_2
  L6_2 = L4_2.equip
  L5_2.equip = L6_2
  L6_2 = L4_2.skills
  L5_2.skills = L6_2
  L6_2 = L2_2.proto
  L6_2 = L6_2.selected_at
  L5_2.selected_at = L6_2
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L7_2 = L2_2.config
  L7_2 = L7_2.hp_mod
  if not L7_2 then
    L7_2 = 1
  end
  L7_2 = L7_2 * L6_2
  L8_2 = {}
  L8_2.is_monster = true
  L8_2.hp_mod = L7_2
  L9_2 = L2_2.config
  L9_2 = L9_2.dps_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.dps_mod = L9_2
  L9_2 = Unit
  L9_2 = L9_2.create
  L10_2 = L5_2
  L11_2 = L2_2.self_camp
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L2_2.direction
  if not L10_2 then
    L10_2 = L2_2.self_camp
  end
  L9_2.direction = L10_2
  L10_2 = override_method
  L11_2 = L9_2.update
  L12_2 = L3_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.update = L10_2
  L10_2 = override_method
  L11_2 = L9_2.on_end_battle
  L12_2 = L1_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.on_end_battle = L10_2
  L10_2 = override_method
  L11_2 = L9_2.handle_unit_die_event
  L12_2 = L2_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.handle_unit_die_event = L10_2
  L11_2 = A0_2
  L10_2 = A0_2.get_arg0
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 * 0.01
  L9_2.mp_dmg_mod = L10_2
  L10_2 = A0_2.def
  L10_2 = L10_2.skill
  L10_2 = L10_2.script_args
  L10_2 = L10_2[3]
  L9_2.timer = L10_2
  L10_2 = L9_2.timer
  L9_2.mp_dmg_cd = L10_2
  L9_2.manual_skill = nil
  L10_2 = override_method
  L11_2 = L9_2.init_attribs
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.init_attribs = L10_2
  L11_2 = L9_2
  L10_2 = L9_2.rebuild
  L10_2(L11_2)
  L10_2 = L2_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.summon_unit
  L12_2 = L9_2
  L13_2 = L3_2
  L14_2 = L2_2
  L15_2 = "Idle"
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = L9_2
  L10_2 = L9_2.add_must_die
  L12_2 = {}
  L12_2.caster = A0_2
  L10_2(L11_2, L12_2)
end

function L6_1(A0_2, A1_2)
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
      return
    end
  end
end

function L7_1(A0_2, A1_2)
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
    L6_2 = L6_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_unit
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L6_2 = {}
  L7_2 = "Appear"
  L8_2 = "Move"
  L9_2 = "Idle"
  L10_2 = "Damaged"
  L11_2 = "Death"
  L12_2 = "atk"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGerda_rare_1_explosion
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.apply_start_change
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
