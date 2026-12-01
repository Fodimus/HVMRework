local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 4004
L1_1 = 1
L2_1 = 5
L3_1 = 0.3
L4_1 = 0.3

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.battle_tick_time
  if not L3_2 then
    A1_2.battle_tick_time = 0
    L3_2 = A1_2.unit
    L3_2 = L3_2.attribs
    L3_2 = L3_2.HP
    L4_2 = L3_1
    L3_2 = L3_2 * L4_2
    L4_2 = A1_2.unit
    L4_2 = L4_2.attribs
    L4_2 = L4_2.MP
    L5_2 = L4_1
    L4_2 = L4_2 * L5_2
    L5_2 = {}
    A1_2.hero_data = L5_2
    L5_2 = 0
    L6_2 = L2_1
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = A1_2.hero_data
      L10_2 = {}
      L10_2.hp = L3_2
      L10_2.mp = L4_2
      L9_2[L8_2] = L10_2
    end
    A1_2.current_tick = 0
  end
  L3_2 = A1_2.battle_tick_time
  L3_2 = L3_2 + A2_2
  A1_2.battle_tick_time = L3_2
  L3_2 = A1_2.battle_tick_time
  L4_2 = L1_1
  if L3_2 >= L4_2 then
    L3_2 = A1_2.active_in_battle
    if not L3_2 then
      L3_2 = A1_2.hero_data
      L4_2 = math
      L4_2 = L4_2.fmod
      L5_2 = A1_2.current_tick
      L6_2 = L2_1
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = {}
      L6_2 = A1_2.unit
      L6_2 = L6_2.hp
      L5_2.hp = L6_2
      L6_2 = A1_2.unit
      L6_2 = L6_2.mp
      L5_2.mp = L6_2
      L3_2[L4_2] = L5_2
      L3_2 = A1_2.battle_tick_time
      L4_2 = L1_1
      L3_2 = L3_2 - L4_2
      A1_2.battle_tick_time = L3_2
      L3_2 = A1_2.current_tick
      L3_2 = L3_2 + 1
      A1_2.current_tick = L3_2
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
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
      if not L4_2 then
        goto lbl_119
      end
      L5_2 = A1_2
      L4_2 = A1_2.is_valid
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        goto lbl_119
      end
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
      L4_2 = A1_2.hero_data
      if L4_2 then
        L4_2 = A1_2.hero_data
        L5_2 = L2_1
        L5_2 = L5_2 - 1
        L4_2 = L4_2[L5_2]
        L4_2 = L4_2.hp
        if L4_2 then
          goto lbl_65
        end
      end
      L4_2 = L3_2.attribs
      L4_2 = L4_2.HP
      L5_2 = L3_1
      L4_2 = L4_2 * L5_2
      ::lbl_65::
      L5_2 = A1_2.hero_data
      if L5_2 then
        L5_2 = A1_2.hero_data
        L6_2 = L2_1
        L6_2 = L6_2 - 1
        L5_2 = L5_2[L6_2]
        L5_2 = L5_2.mp
        if L5_2 then
          goto lbl_79
        end
      end
      L5_2 = L3_2.attribs
      L5_2 = L5_2.MP
      L6_2 = L4_1
      L5_2 = L5_2 * L6_2
      ::lbl_79::
      L7_2 = L3_2
      L6_2 = L3_2.set_hp
      L8_2 = L4_2
      L6_2(L7_2, L8_2)
      L7_2 = L3_2
      L6_2 = L3_2.set_mp
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
      L7_2 = L3_2
      L6_2 = L3_2.remove_all_buffs
      L6_2(L7_2)
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L7_2 = L0_1
      L6_2 = L6_2[L7_2]
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = L3_2
      L10_2 = L3_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = override_method
      L9_2 = L7_2.is_conflict_with_unctontrolable
      L10_2 = L5_1
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.is_conflict_with_unctontrolable = L8_2
      L9_2 = L3_2
      L8_2 = L3_2.add_buff
      L10_2 = L7_2
      L11_2 = L3_2
      L8_2(L9_2, L10_2, L11_2)
      L9_2 = L3_2
      L8_2 = L3_2.change_state
      L10_2 = Constants
      L10_2 = L10_2.unit_state
      L10_2 = L10_2.birth
      L8_2(L9_2, L10_2)
      L8_2 = true
      return L8_2
  end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
  ::lbl_119::
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.resurrection_by_relic
  L3_2 = L3_2[A0_2]
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L4_2 = L2_2
  L3_2 = L2_2.remove_all_buffs
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.change_state
  L5_2 = Constants
  L5_2 = L5_2.unit_state
  L5_2 = L5_2.idle
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.set_action
  L5_2 = "Idle"
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = L2_2
  L3_2 = L2_2.add_info_popup
  L5_2 = {}
  L5_2.field = "cure"
  L5_2.key = "battle.popup.resurrection"
  L3_2(L4_2, L5_2)
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.time = L6_2
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.SkillMagickClock_spin
  L5_2.effect = L6_2
  L5_2.effect_name = "SkillMagickClock_spin"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
end

function L9_1(A0_2, A1_2, A2_2)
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

function L10_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.SkillMagickClock_spin
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.deactivate
L14_1 = L9_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.deactivate = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.revival_hero
L14_1 = L7_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.revival_hero = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.update
L14_1 = L6_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.update = L12_1
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "activate"
L14_1.on_start = L8_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
