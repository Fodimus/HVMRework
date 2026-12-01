local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 0.6
L2_1 = 602

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L1_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.check_alive_ally
      L7_2 = true
      L5_2 = L5_2(L6_2, L7_2)
      if 0 < L4_2 or L5_2 then
        L6_2 = relic
        L7_2 = L6_2
        L6_2 = L6_2.activate
        L6_2(L7_2)
      end
    end
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
    A1_2.should_trigger_relic = false
  end
end

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.buff_effects
  L1_2 = L1_2.teleport_defend
  L1_2 = A0_2.buff_effects
  L1_2 = L1_2.imprisonment
  L2_2 = A0_2
  L1_2 = A0_2.is_invulnerable
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2 and L1_2
  return L1_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A1_2.active_in_battle
  if not L4_2 then
    L4_2 = A1_2.should_trigger_relic
    if L4_2 then
      L4_2 = L5_1
      L5_2 = L3_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
        A1_2.should_trigger_relic = false
      end
    end
  end
  L4_2 = A1_2.active_in_battle
  if L4_2 then
    L4_2 = A1_2.summon_mobs
    if L4_2 then
      L4_2 = A1_2.summon_mobs
      L4_2 = #L4_2
      if L4_2 < 1 then
        L4_2 = A1_2.banishment_buff
        if L4_2 then
          L5_2 = L3_2
          L4_2 = L3_2.remove_buff
          L6_2 = A1_2.banishment_buff
          L4_2(L5_2, L6_2)
          L5_2 = L3_2
          L4_2 = L3_2.add_effect
          L6_2 = {}
          L7_2 = Defs
          L7_2 = L7_2.effects
          L7_2 = L7_2.by_name
          L7_2 = L7_2.ForestPriestess_crab_disappear
          L6_2.def = L7_2
          L4_2(L5_2, L6_2)
          A1_2.update_all_time = false
        end
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.config
  L4_2 = L4_2.caster_relic
  L5_2 = ipairs
  L6_2 = L4_2.summon_mobs
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 == A1_2 then
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = L4_2.summon_mobs
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      break
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.handle_unit_die_event_for_summon
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L2_2 = L0_1.get_ideal_bot
  L3_2 = L2_1
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = {}
  L4_2 = L2_1
  L3_2.id = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.level = L4_2
  L4_2 = L2_2.stars
  L3_2.stars = L4_2
  L4_2 = L2_2.rank
  L3_2.rank = L4_2
  L4_2 = L2_2.equip
  L3_2.equip = L4_2
  L4_2 = L2_2.skills
  L3_2.skills = L4_2
  L4_2 = L1_2.proto
  L4_2 = L4_2.selected_at
  L3_2.selected_at = L4_2
  L3_2.active_skin = 488
  L4_2 = {}
  L4_2.is_monster = true
  L4_2.hp_mod = 0.5
  L5_2 = L1_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L4_2.caster_relic = A0_2
  L5_2 = Unit
  L5_2 = L5_2.create
  L6_2 = L3_2
  L7_2 = L1_2.self_camp
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L1_2.self_camp
  L5_2.direction = L6_2
  L6_2 = override_method
  L7_2 = L5_2.on_end_battle
  L8_2 = L8_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_end_battle = L6_2
  L6_2 = override_method
  L7_2 = L5_2.do_die
  L8_2 = L7_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.do_die = L6_2
  L6_2 = override_method
  L7_2 = L5_2.handle_unit_die_event
  L8_2 = L9_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.handle_unit_die_event = L6_2
  L5_2.manual_skill = nil
  L7_2 = L5_2
  L6_2 = L5_2.add_must_die
  L8_2 = {}
  L8_2.caster = A0_2
  L6_2(L7_2, L8_2)
  return L5_2
end

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.check_alive_ally
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.check_alive_opponent
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.is_alive
  L5_2 = L5_2(L6_2)
  if not L5_2 and not L3_2 then
    return
  end
  if not L4_2 then
    return
  end
  L5_2 = {}
  A0_2.summon_mobs = L5_2
  L5_2 = 1
  L6_2 = 2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L10_1
    L10_2 = A0_2
    L9_2 = L9_2(L10_2)
    if L8_2 == 1 then
      L10_2 = 1
      if L10_2 then
        goto lbl_31
      end
    end
    L10_2 = -1
    ::lbl_31::
    L11_2 = {}
    L12_2 = L2_2.position
    L12_2 = L12_2[1]
    L12_2 = L12_2 + 50
    L13_2 = L2_2.position
    L13_2 = L13_2[2]
    L14_2 = L9_2.direction
    L14_2 = L10_2 * L14_2
    L14_2 = L14_2 * 30
    L13_2 = L13_2 + L14_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L12_2 = L2_2.battle
    L13_2 = L12_2
    L12_2 = L12_2.summon_unit
    L14_2 = L9_2
    L15_2 = L11_2
    L16_2 = L2_2
    L17_2 = "Idle"
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
    L13_2 = L9_2
    L12_2 = L9_2.add_effect
    L14_2 = {}
    L15_2 = Defs
    L15_2 = L15_2.effects
    L15_2 = L15_2.by_name
    L15_2 = L15_2.ForestPriestess_crab_disappear
    L14_2.def = L15_2
    L12_2(L13_2, L14_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.summon_mobs
    L14_2 = L9_2
    L12_2(L13_2, L14_2)
  end
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L7_2 = L2_2
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2.delegate
  if L6_2 then
    L6_2 = L2_2.delegate
    L7_2 = L6_2
    L6_2 = L6_2.make_visible
    L8_2 = {}
    L8_2.alpha = 0
    L8_2.time = 0.5
    L6_2(L7_2, L8_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.add_hide_hp
  L6_2(L7_2)
  L6_2 = override_method
  L7_2 = L5_2.on_removed
  L8_2 = L12_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed = L6_2
  L6_2 = override_method
  L7_2 = L5_2.is_conflict_invulnerable
  L8_2 = L11_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_conflict_invulnerable = L6_2
  L6_2 = override_method
  L7_2 = L5_2.is_conflict_invincible
  L8_2 = L11_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_conflict_invincible = L6_2
  A0_2.banishment_buff = L5_2
  L7_2 = L2_2
  L6_2 = L2_2.add_buff
  L8_2 = L5_2
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "HeroCatWarrior_rare_1"
  L6_2 = {}
  L7_2 = "Death"
  L8_2 = "Move"
  L9_2 = "Damaged"
  L10_2 = "Idle"
  L11_2 = "atk"
  L12_2 = "atk2"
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
  L5_2 = L5_2.ForestPriestess_crab_disappear
  L3_2(L4_2, L5_2)
end

L15_1 = relic
L16_1 = override_method
L17_1 = relic
L17_1 = L17_1.preload_resources
L18_1 = L14_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.preload_resources = L16_1
L15_1 = relic
L16_1 = override_method
L17_1 = relic
L17_1 = L17_1.apply_start_change
L18_1 = L4_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.apply_start_change = L16_1
L15_1 = relic
L16_1 = override_method
L17_1 = relic
L17_1 = L17_1.update
L18_1 = L6_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.update = L16_1
L15_1 = relic
L15_1.update_all_time = true
L15_1 = relic
L16_1 = {}
L17_1 = {}
L17_1.time = 0.5
L17_1.name = "wait"
L18_1 = {}
L18_1.time = 0
L18_1.name = "activate"
L18_1.on_start = L13_1
L16_1[1] = L17_1
L16_1[2] = L18_1
L15_1.stages = L16_1
