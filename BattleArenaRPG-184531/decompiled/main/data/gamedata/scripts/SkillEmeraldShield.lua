local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2)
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

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.do_idle
  L3_2(L4_2)
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L2_1(A0_2, A1_2)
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
  A0_2.mp = 0
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L3_2 = A0_2
  L2_2 = A0_2.remove_all_buffs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_revival_defend_buff
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.birth
  L2_2(L3_2, L4_2)
  L2_2 = L0_1
  L3_2 = A0_2
  L4_2 = "Idle"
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

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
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
  L4_2 = A1_2.SkillEmeraldShield_valid
  if L4_2 then
    L4_2 = A1_2.SkillEmeraldShield_valid
    L5_2 = A1_2.SkillEmeraldShield_valid
    L5_2 = #L5_2
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2.unit
    L6_2 = L2_1
    L7_2 = A1_2
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
    L6_2 = L4_2.active_in_battle
    if not L6_2 then
      L7_2 = L4_2
      L6_2 = L4_2.activate
      L6_2(L7_2)
    end
    L6_2 = L4_2.ally_affected
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      if L11_2 ~= L5_2 then
        L12_2 = L11_2.SkillEmeraldShield_valid
        if L12_2 then
          L12_2 = ipairs
          L13_2 = L11_2.SkillEmeraldShield_valid
          L12_2, L13_2, L14_2 = L12_2(L13_2)
          for L15_2, L16_2 in L12_2, L13_2, L14_2 do
            L17_2 = L16_2.unit
            if L17_2 == L5_2 then
              L17_2 = table
              L17_2 = L17_2.remove
              L18_2 = L11_2.SkillEmeraldShield_valid
              L19_2 = L15_2
              L17_2(L18_2, L19_2)
              L17_2 = L11_2.SkillEmeraldShield_valid
              L17_2 = #L17_2
              if L17_2 == 0 then
                L11_2.SkillEmeraldShield_valid = nil
              end
            end
          end
        end
      end
    end
    return
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  if A2_2 == L3_2 then
    L3_2 = common
    L3_2 = L3_2.wraptable
    L4_2 = A2_2.def
    L4_2 = L4_2.skill
    L4_2 = L4_2.buff
    L5_2 = {}
    L7_2 = A2_2
    L6_2 = A2_2.get_arg0
    L6_2 = L6_2(L7_2)
    L5_2.shield_value = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = L3_2
    L6_2 = A1_2
    L7_2 = A2_2.unit
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A1_2
    L5_2 = A1_2.add_buff
    L7_2 = L4_2
    L8_2 = A2_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = relic
  L4_2 = L4_2.ally_affected
  if L4_2 then
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      if L9_2 ~= A1_2 then
        L10_2 = L9_2.SkillEmeraldShield_valid
        if L10_2 then
          L10_2 = ipairs
          L11_2 = L9_2.SkillEmeraldShield_valid
          L10_2, L11_2, L12_2 = L10_2(L11_2)
          for L13_2, L14_2 in L10_2, L11_2, L12_2 do
            L15_2 = L14_2.unit
            if L15_2 == A1_2 then
              L15_2 = table
              L15_2 = L15_2.remove
              L16_2 = L9_2.SkillEmeraldShield_valid
              L17_2 = L13_2
              L15_2(L16_2, L17_2)
            end
          end
          L10_2 = L9_2.SkillEmeraldShield_valid
          L10_2 = #L10_2
          if L10_2 == 0 then
            L9_2.SkillEmeraldShield_valid = nil
          end
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2)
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
    if L8_2 ~= L2_2 then
      L9_2 = override_method
      L10_2 = L8_2.do_die
      L11_2 = L3_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.do_die = L9_2
      L9_2 = L8_2.SkillEmeraldShield_valid
      if not L9_2 then
        L9_2 = {}
        L8_2.SkillEmeraldShield_valid = L9_2
      end
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L8_2.SkillEmeraldShield_valid
      L11_2 = A1_2
      L9_2(L10_2, L11_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A1_2.ally_affected
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = override_method
  L5_2 = L2_2.do_die
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.do_die = L4_2
  L4_2 = override_method
  L5_2 = L2_2.on_remove_revival_defend
  L6_2 = L4_1
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.on_remove_revival_defend = L4_2
  A1_2.relic_setup = true
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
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
L10_1 = L10_1.reset
L11_1 = L6_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.reset = L9_1
L8_1 = relic
L8_1.update_all_time = true
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L9_1[1] = L10_1
L8_1.stages = L9_1
