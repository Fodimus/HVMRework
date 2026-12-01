local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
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

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L2_1(A0_2, A1_2, A2_2)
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L4_2 = {}
  L5_2 = A1_2.proto
  L5_2 = L5_2.id
  L4_2.id = L5_2
  L5_2 = A1_2.level
  L4_2.level = L5_2
  L5_2 = A1_2.stars
  L4_2.stars = L5_2
  L5_2 = A1_2.rank
  L4_2.rank = L5_2
  L5_2 = A1_2.active_skin
  L4_2.active_skin = L5_2
  L5_2 = A1_2.proto
  L5_2 = L5_2.equip
  L4_2.equip = L5_2
  L5_2 = A1_2.proto
  L5_2 = L5_2.skills
  if not L5_2 then
    L5_2 = {}
  end
  L4_2.skills = L5_2
  L5_2 = A1_2.proto
  L5_2 = L5_2.selected_at
  L4_2.selected_at = L5_2
  L5_2 = A1_2.proto
  L5_2 = L5_2.runes
  L4_2.runes = L5_2
  L5_2 = {}
  L5_2.is_monster = true
  L6_2 = A1_2.config
  L6_2 = L6_2.hp_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.hp_mod = L6_2
  L6_2 = A1_2.config
  L6_2 = L6_2.estimate_skill
  if not L6_2 then
    L6_2 = L4_2.skills
    L6_2 = L6_2[1]
    L6_2 = not L6_2
  end
  L5_2.estimate_skill = L6_2
  L6_2 = Unit
  L7_2 = L6_2
  L6_2 = L6_2.get_position_near_target
  L8_2 = A1_2.position
  L9_2 = A1_2.direction
  L10_2 = 70
  L11_2 = 0
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  if not L6_2 then
    L7_2 = nil
    return L7_2
  end
  L7_2 = Unit
  L7_2 = L7_2.create
  L8_2 = L4_2
  L9_2 = L2_2.self_camp
  L10_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_end_battle
  L10_2 = L1_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_end_battle = L8_2
  L8_2 = L2_2.self_camp
  L7_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L7_2.handle_unit_die_event
  L10_2 = L0_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.handle_unit_die_event = L8_2
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L2_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = A0_2.def
  L8_2 = L8_2.skill
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L7_2.timer = L8_2
  L7_2.manual_skill = nil
  L9_2 = L3_2
  L8_2 = L3_2.summon_unit
  L10_2 = L7_2
  L11_2 = L6_2
  L12_2 = L2_2
  L13_2 = "Idle"
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = L7_2
  L8_2 = L7_2.add_effect
  L10_2 = {}
  L11_2 = Defs
  L11_2 = L11_2.effects
  L11_2 = L11_2.by_name
  L11_2 = L11_2.HeroGerda_rare_1_meteor_explosion
  L10_2.def = L11_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.get_arg0
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2 * 0.01
  L9_2 = common
  L9_2 = L9_2.wraptable
  L10_2 = assert
  L11_2 = A0_2.def
  L11_2 = L11_2.skill
  L11_2 = L11_2.buff
  L10_2 = L10_2(L11_2)
  L11_2 = {}
  L12_2 = L7_2.attribs
  L12_2 = L12_2.PHYSICAL_DAMAGE
  L12_2 = L12_2 * L8_2
  L11_2.PHYSICAL_DAMAGE = L12_2
  L12_2 = L7_2.attribs
  L12_2 = L12_2.MAGIC_STRENGTH
  L12_2 = L12_2 * L8_2
  L11_2.MAGIC_STRENGTH = L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = Buff
  L10_2 = L10_2.create
  L11_2 = L9_2
  L12_2 = L7_2
  L13_2 = L2_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L12_2 = L7_2
  L11_2 = L7_2.add_buff
  L13_2 = L10_2
  L14_2 = L2_2
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = L7_2
  L11_2 = L7_2.add_must_die
  L13_2 = {}
  L13_2.caster = A0_2
  L11_2(L12_2, L13_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = relic
    L3_2 = L3_2.active_in_battle
    if L3_2 then
      L3_2 = relic
      L3_2 = L3_2.triggered_counter
      L4_2 = relic
      L4_2 = L4_2.def
      L4_2 = L4_2.skill
      L4_2 = L4_2.script_args
      L4_2 = L4_2[2]
      if L3_2 < L4_2 then
        L3_2 = L3_1
        L4_2 = relic
        L5_2 = A2_2
        L3_2(L4_2, L5_2)
        L3_2 = relic
        L4_2 = relic
        L4_2 = L4_2.triggered_counter
        L4_2 = L4_2 + 1
        L3_2.triggered_counter = L4_2
      end
    end
    L3_2 = relic
    L3_2 = L3_2.active_in_battle
    if not L3_2 then
      L3_2 = relic
      L3_2.trigger_unit = A2_2
      L3_2 = relic
      L4_2 = L3_2
      L3_2 = L3_2.activate
      L3_2(L4_2)
      L3_2 = relic
      L3_2 = L3_2.active_in_battle
      if L3_2 then
        L3_2 = relic
        L3_2.triggered_counter = 1
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.handle_unit_ult_casting_event
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.handle_unit_ult_casting_event = L3_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1
  L3_2 = A0_2
  L4_2 = A0_2.trigger_unit
  L2_2(L3_2, L4_2)
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroGerda_rare_1_meteor_explosion
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
