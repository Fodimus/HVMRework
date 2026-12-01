local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = 0.5
L1_1 = 1018
L2_1 = 36
L3_1 = "MonsFrekiWolf_epic_1"

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and A2_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L7_2 = L2_1
      L6_2 = L6_2[L7_2]
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = A2_2
      L10_2 = A1_2.unit
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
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

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.attribs
  L2_2.MAGICAL_IMMUNE = 100
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L3_2 = L1_1
  L2_2.id = L3_2
  L3_2 = L1_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L3_2.hp_mod = 1
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.attribs
  L5_2 = L5_2.HP
  L6_2 = L3_2.hp_mod
  L5_2 = L5_2 / L6_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2 / L5_2
  L8_2 = math
  L8_2 = L8_2.ceil
  L9_2 = L7_2 * 100
  L8_2 = L8_2(L9_2)
  L7_2 = L8_2 / 100
  L8_2 = {}
  L8_2.is_monster = true
  L8_2.estimate_rank = true
  L9_2 = L1_2.config
  L9_2 = L9_2.hp_mod
  if not L9_2 then
    L9_2 = 1
  end
  L9_2 = L9_2 * L7_2
  L8_2.hp_mod = L9_2
  L9_2 = L1_2.config
  L9_2 = L9_2.dps_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.dps_mod = L9_2
  L3_2 = L8_2
  L8_2 = Unit
  L8_2 = L8_2.create
  L9_2 = L2_2
  L10_2 = L1_2.self_camp
  L11_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L4_2 = L8_2
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = L4_2.def
  L10_2 = {}
  L11_2 = L3_1
  L10_2.skelet = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.def = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.change_unit_skeleton
  L10_2 = 1
  L11_2 = L3_1
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L1_2.self_camp
  L4_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L4_2.on_end_battle
  L10_2 = L6_1
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.on_end_battle = L8_2
  L8_2 = override_method
  L9_2 = L4_2.update
  L10_2 = L10_1
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.update = L8_2
  L8_2 = L4_2.skills
  L8_2 = L8_2.MonsWolf_HeroWolf_atk
  L9_2 = override_method
  L10_2 = L8_2.take_effect_on
  L11_2 = L7_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_on = L9_2
  L10_2 = L4_2
  L9_2 = L4_2.add_must_die
  L11_2 = {}
  L11_2.caster = A0_2
  L9_2(L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L4_2.handle_unit_die_event
  L11_2 = L8_1
  L9_2 = L9_2(L10_2, L11_2)
  L4_2.handle_unit_die_event = L9_2
  L9_2 = override_method
  L10_2 = L4_2.init_attribs
  L11_2 = L9_1
  L9_2 = L9_2(L10_2, L11_2)
  L4_2.init_attribs = L9_2
  L10_2 = L4_2
  L9_2 = L4_2.rebuild
  L9_2(L10_2)
  return L4_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L11_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = L2_2.position
  L5_2 = L5_2[1]
  L5_2 = L5_2 + 50
  L6_2 = L2_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = L2_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.summon_unit
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = L2_2
  L10_2 = "Idle"
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = L3_2
  L5_2 = L3_2.add_effect
  L7_2 = {}
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.ForestPriestess_crab_disappear
  L7_2.def = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = L5_2
  L8_2 = L3_2
  L9_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L3_2
  L7_2 = L3_2.add_buff
  L9_2 = L6_2
  L10_2 = L2_2
  L7_2(L8_2, L9_2, L10_2)
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_unit
  L5_2 = L1_1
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
  L3_2 = L3_2.register_additional_skelet
  L5_2 = L3_1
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
  L5_2 = L5_2.ForestPriestess_crab_disappear
  L3_2(L4_2, L5_2)
end

L14_1 = relic
L15_1 = override_method
L16_1 = relic
L16_1 = L16_1.preload_resources
L17_1 = L13_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.preload_resources = L15_1
L14_1 = relic
L15_1 = override_method
L16_1 = relic
L16_1 = L16_1.apply_start_change
L17_1 = L5_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.apply_start_change = L15_1
L14_1 = relic
L15_1 = {}
L16_1 = {}
L16_1.time = 0.5
L16_1.name = "wait"
L17_1 = {}
L17_1.time = 0
L17_1.name = "apply"
L17_1.on_start = L12_1
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.stages = L15_1
