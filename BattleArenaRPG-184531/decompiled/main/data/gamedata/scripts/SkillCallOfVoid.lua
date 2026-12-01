local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 4004

function L1_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.triggered_unit
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L3_2 = A0_2
  L2_2 = A0_2.get_arg0
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.add_info_popup
  L5_2 = {}
  L5_2.field = "cure"
  L5_2.key = "battle.popup.resurrection"
  L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L3_2 = L1_2.remove_all_buffs
  L3_2(L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.set_hp
  L5_2 = L1_2.attribs
  L5_2 = L5_2.HP
  L5_2 = L5_2 * 0.01
  L5_2 = L5_2 * L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L3_2 = L1_2.change_state
  L5_2 = Constants
  L5_2 = L5_2.unit_state
  L5_2 = L5_2.idle
  L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L3_2 = L1_2.set_action
  L5_2 = "Idle"
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L1_2
  L6_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L1_2
  L4_2 = L1_2.add_buff
  L6_2 = L3_2
  L7_2 = L1_2
  L4_2(L5_2, L6_2, L7_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
  L4_2 = relic
  L4_2 = L4_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A1_2.was_ressurected
    if not L4_2 then
      L4_2 = relic
      L4_2 = L4_2.deactivated
      if not L4_2 then
        L4_2 = relic
        L5_2 = L4_2
        L4_2 = L4_2.activate
        L4_2(L5_2)
        L4_2 = relic
        L4_2 = L4_2.active_in_battle
        if L4_2 then
          L4_2 = relic
          L5_2 = L4_2
          L4_2 = L4_2.is_valid
          L4_2 = L4_2(L5_2)
          if L4_2 then
            L4_2 = A1_2.current_skill
            if L4_2 then
              L4_2 = A1_2.current_skill
              L5_2 = L4_2
              L4_2 = L4_2.interrupt
              L4_2(L5_2)
            end
            L4_2 = relic
            L4_2.triggered_unit = A1_2
            L4_2 = relic
            L4_2.triggered_unit_killer = A2_2
            L4_2 = relic
            L4_2 = L4_2.unit
            L6_2 = L4_2
            L5_2 = L4_2.get_affected_camp
            L7_2 = L4_2.self_camp
            L5_2 = L5_2(L6_2, L7_2)
            L6_2 = ipairs
            L7_2 = L5_2
            L6_2, L7_2, L8_2 = L6_2(L7_2)
            for L9_2, L10_2 in L6_2, L7_2, L8_2 do
              L12_2 = L10_2
              L11_2 = L10_2.on_relic_started
              L13_2 = relic
              L11_2(L12_2, L13_2)
            end
            L7_2 = A1_2
            L6_2 = A1_2.change_state
            L8_2 = Constants
            L8_2 = L8_2.unit_state
            L8_2 = L8_2.dying
            L6_2(L7_2, L8_2)
            L6_2 = {}
            L7_2 = 0
            L8_2 = 0
            L6_2[1] = L7_2
            L6_2[2] = L8_2
            A1_2.walk_velocity = L6_2
            A1_2.mp = 0
            A1_2.can_cast_manual = false
            A1_2.disable_cast_manual_reason = "die"
            L7_2 = A1_2
            L6_2 = A1_2.remove_all_buffs
            L6_2(L7_2)
            L6_2 = Defs
            L6_2 = L6_2.buffs
            L6_2 = L6_2.by_id
            L7_2 = L0_1
            L6_2 = L6_2[L7_2]
            L7_2 = Buff
            L7_2 = L7_2.create
            L8_2 = L6_2
            L9_2 = A1_2
            L10_2 = A1_2
            L7_2 = L7_2(L8_2, L9_2, L10_2)
            L8_2 = override_method
            L9_2 = L7_2.is_conflict_with_unctontrolable
            L10_2 = L1_1
            L8_2 = L8_2(L9_2, L10_2)
            L7_2.is_conflict_with_unctontrolable = L8_2
            L9_2 = A1_2
            L8_2 = A1_2.add_buff
            L10_2 = L7_2
            L11_2 = A1_2
            L8_2(L9_2, L10_2, L11_2)
            L9_2 = A1_2
            L8_2 = A1_2.change_state
            L10_2 = Constants
            L10_2 = L10_2.unit_state
            L10_2 = L10_2.birth
            L8_2(L9_2, L10_2)
            A1_2.was_ressurected = true
            L8_2 = true
            return L8_2
        end
        else
          L4_2 = log
          L4_2 = L4_2.info
          L5_2 = "skip apply SkillCallOfVoid"
          L4_2(L5_2)
          L4_2 = A0_2
          L5_2 = A1_2
          L6_2 = A2_2
          L7_2 = A3_2
          L4_2(L5_2, L6_2, L7_2)
        end
    end
  end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.relic_applied
  if L2_2 then
    return
  end
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.self_camp
  L3_2 = L3_2(L4_2, L5_2)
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
    end
  end
  A1_2.relic_applied = true
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Owl_funnel
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.reset
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.reset = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
