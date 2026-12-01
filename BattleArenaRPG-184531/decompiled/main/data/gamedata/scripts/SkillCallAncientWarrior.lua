local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 5621

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = relic
  L5_2 = L5_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A1_2
  L4_2 = A1_2.handle_unit_die_event_for_summon
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.timer
  if L3_2 then
    L3_2 = A1_2.timer
    L3_2 = L3_2 - A2_2
    A1_2.timer = L3_2
    L3_2 = A1_2.timer
    if L3_2 <= 0 then
      A1_2.timer = nil
      L4_2 = A1_2
      L3_2 = A1_2.do_die
      L3_2(L4_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.check_alive_ally
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A1_2.summon_relic
    if L5_2 then
      L5_2 = A1_2.battle
      L5_2 = L5_2.delegate
      if L5_2 then
        L5_2 = {}
        L6_2 = Defs
        L6_2 = L6_2.effects
        L6_2 = L6_2.by_name
        L6_2 = L6_2.HeroBeast_ult
        L5_2.def = L6_2
        L6_2 = common
        L6_2 = L6_2.copy
        L7_2 = A1_2.position
        L6_2 = L6_2(L7_2)
        L5_2.origin = L6_2
        L6_2 = A1_2.battle
        L6_2 = L6_2.delegate
        L7_2 = L6_2
        L6_2 = L6_2.add_effect
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
      end
      L5_2 = A1_2.summon_relic
      L6_2 = L5_2
      L5_2 = L5_2.get_arg0
      L5_2 = L5_2(L6_2)
      L5_2 = L5_2 * 0.01
      L6_2 = A1_2.summon_relic
      L6_2 = L6_2.def
      L6_2 = L6_2.skill
      L6_2 = L6_2.script_args
      L6_2 = L6_2[4]
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[4014]
      L8_2 = A1_2.summon_relic
      L8_2 = L8_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.script_args
      L8_2 = L8_2[5]
      L9_2 = A1_2.battle
      L10_2 = L9_2
      L9_2 = L9_2.foreach_alive_unit
      L11_2 = A1_2.self_camp
      L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
      for L12_2 in L9_2, L10_2, L11_2 do
        L13_2 = Engine
        L13_2 = L13_2.calc_distance_linear
        L14_2 = A1_2.position
        L15_2 = L12_2.position
        L13_2 = L13_2(L14_2, L15_2)
        if L8_2 >= L13_2 then
          L14_2 = common
          L14_2 = L14_2.wraptable
          L15_2 = L7_2
          L16_2 = {}
          L17_2 = math
          L17_2 = L17_2.max
          L18_2 = L12_2.attribs
          L18_2 = L18_2.PHYSICAL_DAMAGE
          L18_2 = L18_2 * L5_2
          L19_2 = 0
          L17_2 = L17_2(L18_2, L19_2)
          L16_2.PHYSICAL_DAMAGE = L17_2
          L17_2 = math
          L17_2 = L17_2.max
          L18_2 = L12_2.attribs
          L18_2 = L18_2.MAGIC_STRENGTH
          L18_2 = L18_2 * L5_2
          L19_2 = 0
          L17_2 = L17_2(L18_2, L19_2)
          L16_2.MAGIC_STRENGTH = L17_2
          L16_2.time = L6_2
          L16_2.effect_name = "HeroGryphon_epic_7_sp2"
          L17_2 = Defs
          L17_2 = L17_2.effects
          L17_2 = L17_2.by_name
          L17_2 = L17_2.HeroGryphon_epic_7_sp2
          L16_2.effect = L17_2
          L14_2 = L14_2(L15_2, L16_2)
          L15_2 = Buff
          L15_2 = L15_2.create
          L16_2 = L14_2
          L17_2 = L12_2
          L18_2 = A1_2
          L15_2 = L15_2(L16_2, L17_2, L18_2)
          L17_2 = L12_2
          L16_2 = L12_2.add_buff
          L18_2 = L15_2
          L19_2 = A1_2
          L16_2(L17_2, L18_2, L19_2)
        end
      end
    end
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.unit
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[2]
  L3_2 = Defs
  L3_2 = L3_2.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = L3_2.unit_type
    L5_2 = Constants
    L5_2 = L5_2.unit_type
    L5_2 = L5_2.hero
    if L4_2 == L5_2 then
      goto lbl_19
    end
  end
  do return end
  ::lbl_19::
  L5_2 = L1_2
  L4_2 = L1_2.get_position_near_target
  L6_2 = L1_2.position
  L7_2 = L1_2.direction
  L8_2 = 0
  L9_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  if not L4_2 then
    return
  end
  L5_2 = L0_1.get_ideal_bot
  L6_2 = L2_2
  L7_2 = L1_2.level
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2.skills
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L1_2.level
    if L10_2 > L11_2 then
      L11_2 = L5_2.skills
      L12_2 = L1_2.level
      L11_2[L9_2] = L12_2
    end
  end
  L6_2 = {}
  L6_2.id = L2_2
  L7_2 = L1_2.level
  L6_2.level = L7_2
  L7_2 = L1_2.stars
  L6_2.stars = L7_2
  L7_2 = L5_2.rank
  L6_2.rank = L7_2
  L7_2 = L5_2.equip
  L6_2.equip = L7_2
  L7_2 = L5_2.skills
  L6_2.skills = L7_2
  L7_2 = L1_2.proto
  L7_2 = L7_2.selected_at
  L6_2.selected_at = L7_2
  L7_2 = L1_1
  L6_2.active_skin = L7_2
  L7_2 = L1_2.config
  L7_2 = L7_2.hp_mod
  if not L7_2 then
    L7_2 = 1
  end
  L7_2 = L7_2 * 0.6
  L8_2 = {}
  L8_2.is_monster = true
  L8_2.hp_mod = L7_2
  L9_2 = L1_2.config
  L9_2 = L9_2.dps_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.dps_mod = L9_2
  L9_2 = Unit
  L9_2 = L9_2.create
  L10_2 = L6_2
  L11_2 = L1_2.self_camp
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L1_2.direction
  if not L10_2 then
    L10_2 = L1_2.self_camp
  end
  L9_2.direction = L10_2
  L10_2 = override_method
  L11_2 = L9_2.update
  L12_2 = L6_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.update = L10_2
  L10_2 = override_method
  L11_2 = L9_2.on_end_battle
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.on_end_battle = L10_2
  L10_2 = override_method
  L11_2 = L9_2.handle_unit_die_event
  L12_2 = L5_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.handle_unit_die_event = L10_2
  L10_2 = override_method
  L11_2 = L9_2.do_die
  L12_2 = L7_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.do_die = L10_2
  L10_2 = L1_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.summon_unit
  L12_2 = L9_2
  L13_2 = L4_2
  L14_2 = L1_2
  L15_2 = "Idle"
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = A0_2.def
  L10_2 = L10_2.skill
  L10_2 = L10_2.script_args
  L10_2 = L10_2[3]
  if not L10_2 then
    L10_2 = 1
  end
  L9_2.timer = L10_2
  L9_2.manual_skill = nil
  L11_2 = L9_2
  L10_2 = L9_2.add_must_die
  L12_2 = {}
  L12_2.caster = A0_2
  L10_2(L11_2, L12_2)
  L9_2.summon_relic = A0_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.check_alive_ally
  L5_2 = true
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L8_1
    L5_2 = A0_2
    L4_2(L5_2)
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = Defs
  L3_2 = L3_2.skins
  L3_2 = L3_2.by_id
  L4_2 = L1_1
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.register_additional_skelet
    L6_2 = L3_2.skelet
    L7_2 = {}
    L8_2 = "Death"
    L9_2 = "Damaged"
    L10_2 = "Move"
    L11_2 = "Idle"
    L12_2 = "atk"
    L13_2 = "atk2"
    L14_2 = "atk3"
    L15_2 = "ult"
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L7_2[4] = L11_2
    L7_2[5] = L12_2
    L7_2[6] = L13_2
    L7_2[7] = L14_2
    L7_2[8] = L15_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.register_additional_effect
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroGryphon_epic_7_sp2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.register_additional_effect
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroBeast_ult
  L4_2(L5_2, L6_2)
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
L13_1 = L13_1.apply_start_change
L14_1 = L3_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply_start_change = L12_1
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "apply"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
