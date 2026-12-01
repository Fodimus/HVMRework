local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 4004
L1_1 = 50

function L2_1(A0_2, A1_2, A2_2)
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
      A1_2.update_all_time = false
      L3_2 = A1_2.unit
      L4_2 = L3_2
      L3_2 = L3_2.add_must_die
      L5_2 = {}
      L5_2.caster = A1_2
      L3_2(L4_2, L5_2)
      L3_2 = A1_2.unit
      L4_2 = L3_2
      L3_2 = L3_2.do_die
      L3_2(L4_2)
      L3_2 = A1_2.unit
      L4_2 = L3_2
      L3_2 = L3_2.delete_must_die
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
end

function L3_1(A0_2, A1_2)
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.do_idle
  L3_2(L4_2)
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
          L6_2 = L3_2.attribs
          L6_2 = L6_2.HP
          L4_2(L5_2, L6_2)
          L5_2 = L3_2
          L4_2 = L3_2.remove_all_buffs
          L4_2(L5_2)
          L4_2 = common
          L4_2 = L4_2.wraptable
          L5_2 = Defs
          L5_2 = L5_2.buffs
          L5_2 = L5_2.by_id
          L6_2 = L0_1
          L5_2 = L5_2[L6_2]
          L6_2 = {}
          L6_2.not_need_mod = true
          L4_2 = L4_2(L5_2, L6_2)
          L5_2 = Buff
          L5_2 = L5_2.create
          L6_2 = L4_2
          L7_2 = L3_2
          L8_2 = L3_2
          L5_2 = L5_2(L6_2, L7_2, L8_2)
          L6_2 = override_method
          L7_2 = L5_2.on_removed
          L8_2 = L4_1
          L6_2 = L6_2(L7_2, L8_2)
          L5_2.on_removed = L6_2
          L6_2 = override_method
          L7_2 = L5_2.is_conflict_with_unctontrolable
          L8_2 = L5_1
          L6_2 = L6_2(L7_2, L8_2)
          L5_2.is_conflict_with_unctontrolable = L6_2
          L6_2 = L4_2.time
          L5_2.timer = L6_2
          L7_2 = L3_2
          L6_2 = L3_2.add_buff
          L8_2 = L5_2
          L9_2 = L3_2
          L6_2(L7_2, L8_2, L9_2)
          L7_2 = L3_2
          L6_2 = L3_2.change_state
          L8_2 = Constants
          L8_2 = L8_2.unit_state
          L8_2 = L8_2.birth
          L6_2(L7_2, L8_2)
          L6_2 = true
          return L6_2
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

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.resurrection_by_relic
  L3_2 = L3_2[A0_2]
  if not L3_2 then
    return
  end
  L3_2 = L3_1
  L4_2 = L2_2
  L5_2 = "Idle"
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.do_summon
  L5_2 = "Idle"
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.add_info_popup
  L5_2 = {}
  L5_2.field = "cure"
  L5_2.key = "battle.popup.resurrection"
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = L0_1
  L3_2(L4_2, L5_2)
  L3_2 = common
  L3_2 = L3_2.is_element_in_table
  L4_2 = L2_2.def
  L4_2 = L4_2.tags
  L5_2 = "robot"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L1_1
    if L3_2 then
      goto lbl_34
    end
  end
  L3_2 = 0
  ::lbl_34::
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.blue_magick_fog
  L6_2.effect = L7_2
  L6_2.effect_name = "blue_magick_fog"
  L6_2.MAGIC_SPEEDER = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L2_2
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L2_2
  L6_2 = L2_2.add_buff
  L8_2 = L5_2
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
  A0_2.update_all_time = true
  A0_2.tick_time = 0
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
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

function L9_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.blue_magick_fog
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Mark_death
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.deactivate
L13_1 = L8_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.deactivate = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.revival_hero
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.revival_hero = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.update
L13_1 = L2_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L7_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
