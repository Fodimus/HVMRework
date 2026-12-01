local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L1_2 = L1_2.skill
  L1_2 = L1_2.script_args
  L2_2 = L1_2[2]
  if L2_2 ~= 0 then
    L2_2 = Defs
    L2_2 = L2_2.skins
    L2_2 = L2_2.by_id
    L3_2 = L1_2[2]
    L2_2 = L2_2[L3_2]
    if L2_2 then
      L3_2 = L2_2.hero_id
      L4_2 = L1_2[1]
      if L3_2 == L4_2 then
        return L2_2
      end
    end
  end
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  if A2_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A2_2.self_camp
      L6_2 = L4_2.opp_camp
      if L5_2 == L6_2 then
        L5_2 = L4_2.battle
        L6_2 = L5_2
        L5_2 = L5_2.is_finished
        L5_2 = L5_2(L6_2)
        if not L5_2 then
          goto lbl_18
        end
      end
    end
  end
  do return end
  ::lbl_18::
  L5_2 = relic
  L6_2 = L5_2
  L5_2 = L5_2.do_damage
  L7_2 = A2_2
  L8_2 = {}
  L9_2 = Constants
  L9_2 = L9_2.damage_type
  L9_2 = L9_2.holy
  L8_2.damage_type = L9_2
  L8_2.field = "hp"
  L8_2.source = L4_2
  L9_2 = relic
  L10_2 = L9_2
  L9_2 = L9_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.amount = L9_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L8_2 = A2_2
    L7_2 = A2_2.is_alive
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = relic
      L8_2 = L7_2
      L7_2 = L7_2.apply_buff
      L9_2 = A2_2
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = A1_2.buff_def
      L12_2 = A2_2
      L13_2 = L4_2
      L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2, L13_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
  L7_2 = L5_2
  L8_2 = L6_2
  return L7_2, L8_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.is_finished
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.check_alive_ally
    L5_2 = true
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_13
    end
  end
  do return end
  ::lbl_13::
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L4_2 = L0_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L3_2[1]
  L5_2.id = L6_2
  if L4_2 then
    L6_2 = L4_2.id
    if L6_2 then
      goto lbl_28
    end
  end
  L6_2 = 0
  ::lbl_28::
  L5_2.active_skin = L6_2
  L6_2 = L2_2.level
  L5_2.level = L6_2
  L6_2 = L2_2.stars
  L5_2.stars = L6_2
  L6_2 = L2_2.rank
  L5_2.rank = L6_2
  L6_2 = L2_2.proto
  L6_2 = L6_2.selected_at
  L5_2.selected_at = L6_2
  L6_2 = {}
  L6_2.is_monster = true
  L6_2.estimate_skill = true
  L7_2 = L3_2[7]
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.hp_mod = L7_2
  L7_2 = L2_2.config
  L7_2 = L7_2.dps_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.dps_mod = L7_2
  L7_2 = Unit
  L7_2 = L7_2.create
  L8_2 = L5_2
  L9_2 = L2_2.self_camp
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L2_2.direction
  L7_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L7_2.handle_unit_die_event
  L10_2 = L2_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.handle_unit_die_event = L8_2
  L8_2 = L7_2.skills
  L8_2 = L8_2.HeroRanger_ZombieBomb_atk
  if L8_2 then
    L9_2 = common
    L9_2 = L9_2.wraptable
    L10_2 = L8_2.def
    L11_2 = {}
    L12_2 = L3_2[3]
    L11_2.aoe_radius = L12_2
    L12_2 = Constants
    L12_2 = L12_2.skill_target_type
    L12_2 = L12_2.nearest
    L11_2.target_type = L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.def = L9_2
    L10_2 = L8_2
    L9_2 = L8_2.set_aoe_shape_function
    L9_2(L10_2)
    L9_2 = common
    L9_2 = L9_2.wraptable
    L10_2 = assert
    L11_2 = Defs
    L11_2 = L11_2.buffs
    L11_2 = L11_2.by_id
    L12_2 = L3_2[6]
    L11_2 = L11_2[L12_2]
    L10_2 = L10_2(L11_2)
    L11_2 = {}
    L12_2 = L3_2[4]
    L11_2.time = L12_2
    L12_2 = L3_2[5]
    L12_2 = -L12_2
    L11_2.MAGIC_SPEEDER = L12_2
    L11_2.name = "SkillDangerousSurprise_slow"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.buff_def = L9_2
    L9_2 = override_method
    L10_2 = L8_2.take_effect_on
    L11_2 = L1_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.take_effect_on = L9_2
  end
  L9_2 = {}
  L10_2 = L2_2.position
  L10_2 = L10_2[1]
  L11_2 = L7_2.direction
  L11_2 = L11_2 * 100
  L10_2 = L10_2 + L11_2
  L11_2 = L2_2.position
  L11_2 = L11_2[2]
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = L2_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.summon_unit
  L12_2 = L7_2
  L13_2 = L9_2
  L14_2 = L2_2
  L15_2 = "Birth"
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.active_in_battle
  if not L4_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.unit
    L5_2 = L5_2.self_camp
    if L4_2 == L5_2 then
      L4_2 = A2_2.config
      L4_2 = L4_2.is_summoned
      if not L4_2 then
        L5_2 = A2_2
        L4_2 = A2_2.is_hero
        L4_2 = L4_2(L5_2)
        if L4_2 then
          goto lbl_23
        end
      end
    end
  end
  do return end
  ::lbl_23::
  L5_2 = A1_2
  L4_2 = A1_2.activate
  L4_2(L5_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = {}
  L4_2 = "Death"
  L5_2 = "atk"
  L6_2 = "Move"
  L7_2 = "Idle"
  L8_2 = "Birth"
  L9_2 = "Damaged"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.register_additional_unit
  L6_2 = A1_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L0_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2
    L5_2 = L5_2.register_additional_skelet
    L7_2 = L4_2.skelet
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.on_unit_die
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.on_unit_die = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L3_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
