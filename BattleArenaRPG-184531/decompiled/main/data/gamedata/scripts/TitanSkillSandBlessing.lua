local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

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
    L5_2 = true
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
  local L2_2
  L2_2 = false
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
          L4_2 = 4004
          L5_2 = common
          L5_2 = L5_2.wraptable
          L6_2 = Defs
          L6_2 = L6_2.buffs
          L6_2 = L6_2.by_id
          L6_2 = L6_2[L4_2]
          L7_2 = {}
          L7_2.not_need_mod = true
          L5_2 = L5_2(L6_2, L7_2)
          L6_2 = Buff
          L6_2 = L6_2.create
          L7_2 = L5_2
          L8_2 = L3_2
          L9_2 = L3_2
          L6_2 = L6_2(L7_2, L8_2, L9_2)
          L7_2 = override_method
          L8_2 = L6_2.on_removed
          L9_2 = L1_1
          L7_2 = L7_2(L8_2, L9_2)
          L6_2.on_removed = L7_2
          L7_2 = override_method
          L8_2 = L6_2.is_conflict_with_unctontrolable
          L9_2 = L2_1
          L7_2 = L7_2(L8_2, L9_2)
          L6_2.is_conflict_with_unctontrolable = L7_2
          L8_2 = L3_2
          L7_2 = L3_2.add_buff
          L9_2 = L6_2
          L10_2 = L3_2
          L7_2(L8_2, L9_2, L10_2)
          L8_2 = L3_2
          L7_2 = L3_2.change_state
          L9_2 = Constants
          L9_2 = L9_2.unit_state
          L9_2 = L9_2.birth
          L7_2(L8_2, L9_2)
          L7_2 = true
          return L7_2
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L4_2 = Defs
  L4_2 = L4_2.effects
  L4_2 = L4_2.by_name
  L4_2 = L4_2.HeroHorus_ult
  L3_2.def = L4_2
  L3_2.external = true
  L3_2.loop_off = true
  L4_2 = L0_1
  L5_2 = L2_2
  L6_2 = "Idle"
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.set_hp
  L6_2 = L2_2.attribs
  L6_2 = L6_2.HP
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 * L7_2
  L6_2 = L6_2 * 0.01
  if not L6_2 then
    L6_2 = 1
  end
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.do_summon
  L6_2 = "Idle"
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.add_effect
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.add_info_popup
  L6_2 = {}
  L6_2.field = "cure"
  L6_2.key = "battle.popup.resurrection"
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.remove_buff_by_id
  L6_2 = 4004
  L4_2(L5_2, L6_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
      L6_2 = 4004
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
        L12_2 = 4004
        L10_2(L11_2, L12_2)
        L11_2 = L3_2
        L10_2 = L3_2.do_die
        L10_2(L11_2)
        A1_2.delete_from_order = true
      end
    end
  end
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
  L5_2 = L5_2.HeroHorus_ult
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
L9_1 = L9_1.deactivate
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.deactivate = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.revival_hero
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.revival_hero = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L4_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
