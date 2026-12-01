local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 4004
L1_1 = 0.5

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
  L5_2 = L1_1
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.action_loop = true
  A0_2.action_name = A1_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = 0
  L4_2 = A0_2.action_elapsed
  L5_2 = A0_2.action_duration
  L4_2 = L4_2 - L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.action_elapsed = L2_2
  A0_2.action_duration = 0
  L2_2 = A0_2.delegate
  if L2_2 and A1_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.do_action
    L4_2 = A1_2
    L5_2 = false
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.do_idle
  L3_2(L4_2)
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.walk_velocity = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_hp
  L4_2 = A0_2.attribs
  L4_2 = L4_2.HP
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_mp
  L4_2 = A0_2.attribs
  L4_2 = L4_2.MP
  L2_2(L3_2, L4_2)
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L3_2 = A0_2
  L2_2 = A0_2.remove_all_buffs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_revival_defend_buff
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.birth
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_summon
  L4_2 = "Idle"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_info_popup
  L4_2 = {}
  L4_2.field = "cure"
  L4_2.key = "battle.popup.resurrection"
  L2_2(L3_2, L4_2)
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.SkillAbyssKnowledge_valid
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.active_in_battle
    if L6_2 then
      L6_2 = L5_2.primed
      if L6_2 then
        L6_2 = L5_2.unit
        L7_2 = L5_2
        return L6_2, L7_2
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = A1_2.SkillAbyssKnowledge_valid
  if L4_2 then
    L4_2 = L7_1
    L5_2 = A1_2
    L4_2, L5_2 = L4_2(L5_2)
    if L4_2 and L5_2 then
      L7_2 = L4_2
      L6_2 = L4_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = L6_1
        L7_2 = A1_2
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
        L7_2 = A1_2
        L6_2 = A1_2.remove_buff_by_id
        L8_2 = L0_1
        L6_2(L7_2, L8_2)
        L6_2 = L5_2.aura_effect
        if L6_2 then
          L6_2 = L5_2.aura_effect
          L7_2 = L6_2
          L6_2 = L6_2.destroy
          L6_2(L7_2)
          L5_2.aura_effect = nil
        end
        L5_2.primed = nil
        L5_2.update_all_time = false
        L6_2 = L5_2.ally_affected
        L7_2 = ipairs
        L8_2 = L6_2
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L11_2.SkillAbyssKnowledge_valid
          if L12_2 then
            L11_2.SkillAbyssKnowledge_valid = nil
          end
        end
    end
    else
      L6_2 = A0_2
      L7_2 = A1_2
      L8_2 = A2_2
      L9_2 = A3_2
      L6_2(L7_2, L8_2, L9_2)
    end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.relic_setup
  if L2_2 then
    return
  end
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.self_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  A1_2.ally_affected = L4_2
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.SkillAbyssKnowledge_valid
    if not L9_2 then
      L9_2 = override_method
      L10_2 = L8_2.do_die
      L11_2 = L8_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.do_die = L9_2
      L9_2 = {}
      L8_2.SkillAbyssKnowledge_valid = L9_2
    end
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L8_2.SkillAbyssKnowledge_valid
    L11_2 = A1_2
    L9_2(L10_2, L11_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A1_2.ally_affected
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  A1_2.relic_setup = true
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.tick_time
    L3_2 = L3_2 + A2_2
    A1_2.tick_time = L3_2
    L3_2 = A1_2.tick_time
    L5_2 = A1_2
    L4_2 = A1_2.get_arg0
    L4_2 = L4_2(L5_2)
    if L3_2 >= L4_2 then
      L3_2 = A1_2.aura_effect
      if L3_2 then
        L3_2 = A1_2.aura_effect
        L4_2 = L3_2
        L3_2 = L3_2.destroy
        L3_2(L4_2)
        A1_2.aura_effect = nil
      end
      A1_2.primed = nil
      A1_2.update_all_time = false
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroCthulhu_heroic_2_sp1_mark
  L5_2.def = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.aura_effect = L3_2
  A0_2.primed = true
  A0_2.tick_time = 0
  A0_2.update_all_time = true
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroCthulhu_heroic_2_sp1_mark
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.green_magic_aura
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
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
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.update
L16_1 = L10_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.update = L14_1
L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.reset
L16_1 = L9_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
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
