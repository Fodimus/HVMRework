local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.buffs.retract"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.active_in_battle
  if not L3_2 then
    L3_2 = relic
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L3_2(L4_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_TitanSkillDivineHarpoon_debuff
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.need_TitanSkillDivineHarpoon_debuff
      L4_2 = L3_2
      L3_2 = L3_2.is_alive
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = Buff
        L3_2 = L3_2.create
        L4_2 = relic
        L4_2 = L4_2.def
        L4_2 = L4_2.skill
        L4_2 = L4_2.buff
        L5_2 = A1_2.need_TitanSkillDivineHarpoon_debuff
        L6_2 = relic
        L6_2 = L6_2.unit
        L3_2 = L3_2(L4_2, L5_2, L6_2)
        L4_2 = A1_2.need_TitanSkillDivineHarpoon_debuff
        L5_2 = L4_2
        L4_2 = L4_2.add_buff
        L6_2 = L3_2
        L7_2 = A1_2
        L4_2(L5_2, L6_2, L7_2)
      end
    end
  end
  A1_2.need_TitanSkillDivineHarpoon_debuff = nil
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.unit
  L2_2.need_TitanSkillDivineHarpoon_debuff = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A2_2.def
  L3_2 = L3_2.no_retraction
  L5_2 = A2_2
  L4_2 = A2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if not L3_2 and not L4_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = A0_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.script_args
    L6_2 = L6_2[3]
    L5_2 = L5_2[L6_2]
    L6_2 = L0_1.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = A1_2
    L10_2 = 120
    L11_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    L7_2 = override_method
    L8_2 = L6_2.on_removed
    L9_2 = L3_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.on_removed = L7_2
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.holy
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L3_2.source = L2_2
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.amount = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L2_2.self_camp
  L6_2 = -L6_2
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_boss = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2[1]
  if not L5_2 then
    return
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = Engine
    L2_3 = L2_3.calc_distance_linear
    L3_3 = A0_3.position
    L4_3 = L2_2.position
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = Engine
    L3_3 = L3_3.calc_distance_linear
    L4_3 = A1_3.position
    L5_3 = L2_2.position
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L2_3 > L3_3
    return L4_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L4_2[1]
  L7_2 = A0_2
  L6_2 = A0_2.do_damage
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L7_2 = L5_2
    L6_2 = L5_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = L4_1
      L7_2 = A0_2
      L8_2 = L2_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
      L7_2 = L5_2
      L6_2 = L5_2.add_effect
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.Alchemist_stars
      L8_2.def = L9_2
      L8_2.external = true
      L8_2.loop_off = true
      L6_2(L7_2, L8_2)
    end
  end
end

function L6_1(A0_2, A1_2)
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
    L6_2 = L1_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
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
  L5_2 = L5_2.Alchemist_stars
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
L11_1 = L6_1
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
L11_1.on_start = L5_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
