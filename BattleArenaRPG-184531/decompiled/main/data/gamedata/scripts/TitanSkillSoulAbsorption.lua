local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.titan_unit"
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

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.do_heal
  L4_2 = L1_2
  L5_2 = L1_2.attribs
  L5_2 = L5_2.MP
  L6_2 = "mp"
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = Unit
  L3_2 = L2_2
  L2_2 = L2_2.get_position_near_target
  L4_2 = L1_2.position
  L5_2 = L1_2.direction
  L6_2 = 120
  L7_2 = 0
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = {}
  L4_2 = A0_2.dead_unit
  L4_2 = L4_2.proto
  L4_2 = L4_2.id
  L3_2.id = L4_2
  L4_2 = A0_2.dead_unit
  L4_2 = L4_2.level
  L3_2.level = L4_2
  L4_2 = A0_2.dead_unit
  L4_2 = L4_2.stars
  L3_2.stars = L4_2
  L4_2 = A0_2.dead_unit
  L4_2 = L4_2.rank
  L3_2.rank = L4_2
  L4_2 = A0_2.dead_unit
  L4_2 = L4_2.active_skin
  L3_2.active_skin = L4_2
  L4_2 = A0_2.dead_unit
  L4_2 = L4_2.proto
  L4_2 = L4_2.equip
  L3_2.equip = L4_2
  L4_2 = A0_2.dead_unit
  L4_2 = L4_2.proto
  L4_2 = L4_2.skills
  if not L4_2 then
    L4_2 = {}
  end
  L3_2.skills = L4_2
  L4_2 = A0_2.dead_unit
  L4_2 = L4_2.proto
  L4_2 = L4_2.selected_at
  L3_2.selected_at = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L5_2 = A0_2.dead_unit
  L5_2 = L5_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.hp_mod = L5_2
  L5_2 = A0_2.dead_unit
  L5_2 = L5_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = A0_2.dead_unit
  L5_2 = L5_2.config
  L5_2 = L5_2.estimate_skill
  if not L5_2 then
    L5_2 = L3_2.skills
    L5_2 = L5_2[1]
    L5_2 = not L5_2
  end
  L4_2.estimate_skill = L5_2
  L5_2 = L0_1
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.set_camp
  L8_2 = L1_2.self_camp
  L6_2(L7_2, L8_2)
  L6_2 = L1_2.self_camp
  L5_2.direction = L6_2
  L6_2 = override_method
  L7_2 = L5_2.handle_unit_die_event
  L8_2 = L2_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.handle_unit_die_event = L6_2
  L6_2 = override_method
  L7_2 = L5_2.on_end_battle
  L8_2 = L1_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_end_battle = L6_2
  L6_2 = override_method
  L7_2 = L5_2.update
  L8_2 = L3_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.update = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.timer = L6_2
  L5_2.manual_skill = nil
  L6_2 = L1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.summon_unit
  L8_2 = L5_2
  L9_2 = L2_2
  L10_2 = L1_2
  L11_2 = "Idle"
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.shader_purple
  L6_2.def = L7_2
  L6_2.unremovable_effect = true
  L6_2.external = true
  L8_2 = L5_2
  L7_2 = L5_2.add_effect
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.add_effect
  L9_2 = {}
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L10_2 = L10_2.HeroCthulhu_sp2_goal
  L9_2.def = L10_2
  L7_2(L8_2, L9_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A1_2.acive_in_battle
  if not L4_2 then
    L4_2 = A2_2.self_camp
    L5_2 = L3_2.self_camp
    if L4_2 == L5_2 then
      L4_2 = A2_2.def
      L4_2 = L4_2.unit_type
      L5_2 = Constants
      L5_2 = L5_2.unit_type
      L5_2 = L5_2.titan
      if L4_2 == L5_2 then
        L4_2 = A2_2.config
        L4_2 = L4_2.is_summoned
        if not L4_2 then
          L4_2 = A2_2.config
          L4_2 = L4_2.relic_untargetable
          if not L4_2 then
            L5_2 = L3_2
            L4_2 = L3_2.is_alive
            L4_2 = L4_2(L5_2)
            if L4_2 then
              A1_2.dead_unit = A2_2
              L5_2 = A1_2
              L4_2 = A1_2.activate
              L4_2(L5_2)
            end
          end
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1
  L3_2 = A0_2
  L2_2(L3_2)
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
  L5_2 = L5_2.HeroCthulhu_sp2_goal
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
L10_1 = L10_1.on_unit_die
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.on_unit_die = L9_1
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
