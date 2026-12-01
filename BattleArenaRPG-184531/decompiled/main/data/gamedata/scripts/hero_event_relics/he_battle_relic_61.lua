local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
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
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.life_time
    if L3_2 >= L4_2 then
      L4_2 = A1_2
      L3_2 = A1_2.do_die
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  if not L4_2 then
    return
  end
  L5_2 = L4_2.battle
  L6_2 = L0_1.get_ideal_bot
  L7_2 = A0_2.relic_def
  L7_2 = L7_2.skill
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L8_2 = L4_2.level
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = A0_2.relic_def
  L8_2 = L8_2.skill
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L7_2.id = L8_2
  L8_2 = L4_2.level
  L7_2.level = L8_2
  L8_2 = L4_2.stars
  L7_2.stars = L8_2
  L8_2 = L4_2.rank
  L7_2.rank = L8_2
  L8_2 = L6_2.equip
  L7_2.equip = L8_2
  L8_2 = L6_2.skills
  L7_2.skills = L8_2
  L8_2 = L4_2.proto
  L8_2 = L8_2.selected_at
  L7_2.selected_at = L8_2
  L8_2 = {}
  L8_2.is_monster = true
  L9_2 = L4_2.config
  L9_2 = L9_2.hp_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.hp_mod = L9_2
  L9_2 = L4_2.config
  L9_2 = L9_2.dps_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.dps_mod = L9_2
  L9_2 = {}
  L10_2 = L5_2.stage_rect
  L10_2 = L10_2.maxX
  L10_2 = L10_2 * 0.5
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = Defs
  L11_2 = L11_2.effects
  L11_2 = L11_2.by_name
  L11_2 = L11_2.shader_blue
  L10_2.def = L11_2
  L10_2.unremovable_effect = true
  L10_2.external = true
  L11_2 = Unit
  L11_2 = L11_2.create
  L12_2 = L7_2
  L13_2 = L4_2.self_camp
  L14_2 = L8_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.on_end_battle
  L14_2 = L1_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.on_end_battle = L12_2
  L12_2 = L4_2.self_camp
  L11_2.direction = L12_2
  L12_2 = override_method
  L13_2 = L11_2.handle_unit_die_event
  L14_2 = L2_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.handle_unit_die_event = L12_2
  L12_2 = override_method
  L13_2 = L11_2.update
  L14_2 = L3_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.update = L12_2
  L13_2 = L5_2
  L12_2 = L5_2.summon_unit
  L14_2 = L11_2
  L15_2 = L9_2
  L16_2 = L4_2
  L17_2 = "Idle"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L13_2 = L11_2
  L12_2 = L11_2.add_effect
  L14_2 = L10_2
  L12_2(L13_2, L14_2)
  L12_2 = A0_2.relic_def
  L12_2 = L12_2.skill
  L12_2 = L12_2.script_args
  L12_2 = L12_2[2]
  L11_2.life_time = L12_2
  L11_2.tick_time = 0
  L11_2.manual_skill = nil
  L13_2 = L11_2
  L12_2 = L11_2.add_must_die
  L14_2 = {}
  L14_2.caster = A0_2
  L12_2(L13_2, L14_2)
  return L11_2
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L5_2 = L4_1
  L6_2 = A0_2
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = common
    L11_2 = L11_2.wraptable
    L12_2 = assert
    L13_2 = A0_2.relic_def
    L13_2 = L13_2.skill
    L13_2 = L13_2.buff
    L12_2 = L12_2(L13_2)
    L13_2 = {}
    L15_2 = A0_2
    L14_2 = A0_2.get_arg0
    L14_2 = L14_2(L15_2)
    L13_2.time = L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = Buff
    L12_2 = L12_2.create
    L13_2 = L11_2
    L14_2 = L10_2
    L15_2 = L4_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = L10_2
    L13_2 = L10_2.add_buff
    L15_2 = L12_2
    L16_2 = L4_2
    L13_2(L14_2, L15_2, L16_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.self_camp
  L6_2 = {}
  L6_2.summoned_check = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  if not L6_2 then
    return
  end
  L7_2 = L6_2 or L7_2
  if L6_2 then
    L7_2 = A2_2.self_camp
    L8_2 = L6_2.self_camp
    L7_2 = A2_2.def
    L7_2 = L7_2.unit_type
    L8_2 = Constants
    L8_2 = L8_2.unit_type
    L8_2 = L8_2.hero
    L7_2 = A2_2.config
    L7_2 = L7_2.is_summoned
    L7_2 = L7_2 == L8_2 and L7_2
  end
  if L7_2 then
    L8_2 = A1_2.knockback_timer
    if not L8_2 then
      L8_2 = A1_2.active_in_battle
      if L8_2 then
        L9_2 = L6_2
        L8_2 = L6_2.is_alive
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L8_2 = L5_1
          L9_2 = A1_2
          L8_2(L9_2)
        end
      end
      L8_2 = A1_2.active_in_battle
      if not L8_2 then
        L9_2 = A1_2
        L8_2 = A1_2.activate
        L8_2(L9_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.BossShipGuard_explosion
  L3_2(L4_2, L5_2)
end

L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.on_unit_die
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.on_unit_die = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.apply
L12_1 = L7_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply = L10_1
