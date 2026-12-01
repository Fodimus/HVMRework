local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 4086

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.action_loop = false
  A0_2.action_name = A1_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = 0
  L4_2 = A0_2.action_elapsed
  L5_2 = A0_2.action_duration
  L4_2 = L4_2 - L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.action_elapsed = L2_2
  L2_2 = Defs
  L3_2 = L2_2
  L2_2 = L2_2.get_animations_info
  L4_2 = A0_2.def
  L4_2 = L4_2.skelet
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.anim
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.duration
  A0_2.action_duration = L2_2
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

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.set_unit_revival_filds
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.resurrection_by_relic
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L4_2 = L3_2.resurrection_relic_deactivate
    L4_2 = L4_2[A1_2]
    if not L4_2 then
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
      L4_2 = A1_2.active_in_battle
      if L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.is_valid
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L5_2 = L3_2
          L4_2 = L3_2.change_state
          L6_2 = Constants
          L6_2 = L6_2.unit_state
          L6_2 = L6_2.dying
          L4_2(L5_2, L6_2)
          L4_2 = L3_2.resurrection_by_relic
          L4_2[A1_2] = true
          L4_2 = {}
          L5_2 = 0
          L6_2 = 0
          L4_2[1] = L5_2
          L4_2[2] = L6_2
          L3_2.walk_velocity = L4_2
          L3_2.hp = 0
          L3_2.mp = 0
          L3_2.can_cast_manual = false
          L3_2.disable_cast_manual_reason = "die"
          L5_2 = L3_2
          L4_2 = L3_2.set_hp
          L6_2 = 1
          L4_2(L5_2, L6_2)
          L5_2 = L3_2
          L4_2 = L3_2.remove_all_buffs
          L4_2(L5_2)
          L5_2 = L3_2
          L4_2 = L3_2.add_revival_defend_buff
          L6_2 = A1_2
          L4_2(L5_2, L6_2)
          L5_2 = L3_2
          L4_2 = L3_2.change_state
          L6_2 = Constants
          L6_2 = L6_2.unit_state
          L6_2 = L6_2.birth
          L4_2(L5_2, L6_2)
          L4_2 = L1_1
          L5_2 = L3_2
          L6_2 = "Idle"
          L4_2(L5_2, L6_2)
          L5_2 = L3_2
          L4_2 = L3_2.do_summon
          L6_2 = "Idle"
          L4_2(L5_2, L6_2)
          L5_2 = L3_2
          L4_2 = L3_2.add_info_popup
          L6_2 = {}
          L6_2.field = "cure"
          L6_2.key = "battle.popup.resurrection"
          L4_2(L5_2, L6_2)
          L4_2 = true
          return L4_2
        end
      end
  end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  if A2_2 then
    L5_2 = A1_2
    L4_2 = A1_2.set_unit_revival_filds
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = L3_2.resurrection_by_relic
    L4_2 = L4_2[A1_2]
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.remove_buff_by_id
      L6_2 = L0_1
      L4_2(L5_2, L6_2)
      L5_2 = L3_2
      L4_2 = L3_2.do_die
      L4_2(L5_2)
    else
      L4_2 = L3_2.resurrection_relic_deactivate
      L4_2[A1_2] = true
    end
  else
    L4_2 = {}
    L5_2 = A1_2.unit
    L5_2 = L5_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.foreach_alive_unit
    L7_2 = A1_2.unit
    L7_2 = L7_2.self_camp
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L9_2 = A1_2.unit
      if L8_2 ~= L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L4_2
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = L9_2
      L10_2 = L9_2.check_my_relics
      
      function L12_2(A0_3)
        local L1_3, L2_3
        L1_3 = A1_2.def
        L1_3 = L1_3.skill
        L1_3 = L1_3.name
        L2_3 = A0_3.def
        L2_3 = L2_3.skill
        L2_3 = L2_3.name
        if L1_3 == L2_3 then
          L1_3 = A0_3.deactivated
          if L1_3 then
            L1_3 = true
            return L1_3
          end
        end
      end
      
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = L3_2
        L10_2 = L3_2.remove_buff_by_id
        L12_2 = L0_1
        L10_2(L11_2, L12_2)
        L11_2 = L3_2
        L10_2 = L3_2.do_die
        L10_2(L11_2)
        A1_2.delete_from_order = true
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Goat_heal
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  if A2_2 == L3_2 then
    L3_2 = common
    L3_2 = L3_2.wraptable
    L4_2 = relic
    L4_2 = L4_2.def
    L4_2 = L4_2.skill
    L4_2 = L4_2.buff
    L5_2 = {}
    L6_2 = relic
    L7_2 = L6_2
    L6_2 = L6_2.get_arg0
    L6_2 = L6_2(L7_2)
    L5_2.time = L6_2
    L5_2.not_need_mod = true
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = L3_2
    L6_2 = A1_2
    L7_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = L3_2.time
    L4_2.timer = L5_2
    L6_2 = A1_2
    L5_2 = A1_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.on_remove_revival_defend
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.on_remove_revival_defend = L3_2
  end
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.deactivate
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.deactivate = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.revival_hero
L10_1 = L2_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.revival_hero = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.apply_start_change
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L8_1[1] = L9_1
L7_1.stages = L8_1
