local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 606

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.active_in_battle
    if not L4_2 then
      L4_2 = A2_2
      L5_2 = A2_2.is_a
      if L5_2 then
        L5_2 = A2_2.is_a
        L6_2 = Buff
        L5_2 = L5_2[L6_2]
        if L5_2 then
          goto lbl_27
        end
      end
      L5_2 = Buff
      L6_2 = A2_2
      L7_2 = A1_2
      L8_2 = A3_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L4_2 = L5_2
      ::lbl_27::
      L6_2 = L4_2
      L5_2 = L4_2.has_negative_controll_effect
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = relic
        L6_2 = L5_2
        L5_2 = L5_2.activate
        L5_2(L6_2)
      end
    end
    L4_2 = true
    return L4_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.attribs
  L2_2.MAGICAL_IMMUNE = 100
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.attribs
  L2_2.PHYSICAL_IMMUNE = 100
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.source_relic
  L4_2 = L4_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 > L4_2 then
    L3_2 = A1_2.config
    L3_2 = L3_2.summoner
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = common
      L3_2 = L3_2.wraptable
      L4_2 = Defs
      L4_2 = L4_2.buffs
      L4_2 = L4_2.by_id
      L5_2 = A1_2.source_relic
      L5_2 = L5_2.def
      L5_2 = L5_2.skill
      L5_2 = L5_2.script_args
      L5_2 = L5_2[2]
      L4_2 = L4_2[L5_2]
      L5_2 = {}
      L6_2 = A1_2.source_relic
      L7_2 = L6_2
      L6_2 = L6_2.get_arg0
      L6_2 = L6_2(L7_2)
      L5_2.shield_value = L6_2
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = Buff
      L4_2 = L4_2.create
      L5_2 = L3_2
      L6_2 = A1_2.config
      L6_2 = L6_2.summoner
      L7_2 = A1_2.config
      L7_2 = L7_2.summoner
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L5_2 = A1_2.source_relic
      L6_2 = L5_2
      L5_2 = L5_2.apply_buff
      L7_2 = A1_2.config
      L7_2 = L7_2.summoner
      L8_2 = L4_2
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = A1_2.tick_time
      L6_2 = A1_2.source_relic
      L6_2 = L6_2.def
      L6_2 = L6_2.skill
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.source_relic
  L4_2 = L4_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 > L4_2 then
    L3_2 = A1_2.config
    L3_2 = L3_2.summoner
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.source_relic
      L4_2 = L3_2
      L3_2 = L3_2.do_heal
      L5_2 = A1_2.config
      L5_2 = L5_2.summoner
      L6_2 = A1_2.source_relic
      L7_2 = L6_2
      L6_2 = L6_2.get_arg0
      L6_2 = L6_2(L7_2)
      L7_2 = "hp"
      L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = A1_2.tick_time
      L4_2 = A1_2.source_relic
      L4_2 = L4_2.def
      L4_2 = L4_2.skill
      L4_2 = L4_2.script_args
      L4_2 = L4_2[1]
      L3_2 = L3_2 - L4_2
      A1_2.tick_time = L3_2
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L3_2 = L0_1.get_ideal_bot
  L4_2 = L1_1
  L5_2 = L2_2.level
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L1_1
  L4_2.id = L5_2
  L5_2 = L2_2.level
  L4_2.level = L5_2
  L5_2 = L2_2.stars
  L4_2.stars = L5_2
  L5_2 = L2_2.rank
  L4_2.rank = L5_2
  L5_2 = L3_2.equip
  L4_2.equip = L5_2
  L5_2 = L3_2.skills
  L4_2.skills = L5_2
  L5_2 = L2_2.proto
  L5_2 = L5_2.selected_at
  L4_2.selected_at = L5_2
  if A1_2 then
    L5_2 = 5011
    if L5_2 then
      goto lbl_28
    end
  end
  L5_2 = 499
  ::lbl_28::
  L4_2.active_skin = L5_2
  L5_2 = {}
  L5_2.is_monster = true
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[3]
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.hp_mod = L6_2
  L6_2 = L2_2.config
  L6_2 = L6_2.dps_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.dps_mod = L6_2
  L6_2 = Unit
  L6_2 = L6_2.create
  L7_2 = L4_2
  L8_2 = L2_2.self_camp
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L2_2.self_camp
  L6_2.direction = L7_2
  L6_2.source_relic = A0_2
  L6_2.tick_time = 0
  L6_2.manual_skill = nil
  L7_2 = override_method
  L8_2 = L6_2.on_end_battle
  L9_2 = L4_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_end_battle = L7_2
  L7_2 = override_method
  L8_2 = L6_2.handle_unit_die_event
  L9_2 = L5_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.handle_unit_die_event = L7_2
  L8_2 = L6_2
  L7_2 = L6_2.add_must_die
  L9_2 = {}
  L9_2.caster = A0_2
  L7_2(L8_2, L9_2)
  if A1_2 then
    L7_2 = override_method
    L8_2 = L6_2.update
    L9_2 = L9_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.update = L7_2
    L7_2 = override_method
    L8_2 = L6_2.init_attribs
    L9_2 = L6_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.init_attribs = L7_2
    L8_2 = L6_2
    L7_2 = L6_2.rebuild
    L7_2(L8_2)
  else
    L7_2 = override_method
    L8_2 = L6_2.update
    L9_2 = L8_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.update = L7_2
    L7_2 = override_method
    L8_2 = L6_2.init_attribs
    L9_2 = L7_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.init_attribs = L7_2
    L8_2 = L6_2
    L7_2 = L6_2.rebuild
    L7_2(L8_2)
  end
  return L6_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = Unit
  L4_2 = L3_2
  L3_2 = L3_2.get_position_near_target
  L5_2 = L2_2.position
  L6_2 = L2_2.direction
  L7_2 = 70
  L8_2 = 0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  if L3_2 then
    L4_2 = L2_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.summon_unit
    L6_2 = L10_1
    L7_2 = A0_2
    L8_2 = false
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L3_2
    L8_2 = L2_2
    L9_2 = "Idle"
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  end
  L4_2 = Unit
  L5_2 = L4_2
  L4_2 = L4_2.get_position_near_target
  L6_2 = L2_2.position
  L7_2 = L2_2.direction
  L8_2 = -70
  L9_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = L4_2
  if L3_2 then
    L4_2 = L2_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.summon_unit
    L6_2 = L10_1
    L7_2 = A0_2
    L8_2 = true
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L3_2
    L8_2 = L2_2
    L9_2 = "Idle"
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "HeroPolice"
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
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "HeroPolice_epic_2"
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
end

L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.preload_resources
L16_1 = L12_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.preload_resources = L14_1
L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.apply_start_change
L16_1 = L3_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.apply_start_change = L14_1
L13_1 = relic
L13_1.update_all_time = true
L13_1 = relic
L14_1 = {}
L15_1 = {}
L15_1.time = 0.5
L15_1.name = "wait"
L16_1 = {}
L16_1.time = 0
L16_1.name = "activate"
L16_1.on_start = L11_1
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.stages = L14_1
