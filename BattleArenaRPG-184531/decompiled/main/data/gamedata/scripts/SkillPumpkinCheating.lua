local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = 0.25
L1_1 = 0.7
L2_1 = 0.53333
L3_1 = 1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.check_alive_ally
      L7_2 = true
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 or 0 < L4_2 then
        L6_2 = relic
        L7_2 = L6_2
        L6_2 = L6_2.activate
        L6_2(L7_2)
      end
    end
  end
  return L3_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L6_1(A0_2, A1_2)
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

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = {}
    L3_2 = A1_2.unit
    L3_2 = L3_2.position
    L3_2 = L3_2[1]
    L4_2 = A1_2.unit
    L4_2 = L4_2.position
    L4_2 = L4_2[2]
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L3_2 = {}
    L4_2 = Defs
    L4_2 = L4_2.effects
    L4_2 = L4_2.by_name
    L4_2 = L4_2.ForestPriestess_crab_disappear
    L3_2.def = L4_2
    L3_2.origin = L2_2
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L2_2 = A1_2.unit
  L2_2 = L2_2.def
  L2_2 = L2_2.skelet
  if L2_2 then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.change_unit_skeleton
    L5_2 = 1
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.reset_action
    L3_2(L4_2)
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.do_idle
    L3_2(L4_2)
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 1
    L5_2.time = 0.3
    L3_2(L4_2, L5_2)
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.disappear_start
  if not L3_2 then
    L3_2 = A1_2.timer
    L4_2 = L1_1
    if L3_2 <= L4_2 then
      A1_2.disappear_start = true
      L3_2 = L6_1
      L4_2 = A1_2.unit
      L5_2 = "Disappear"
      L6_2 = false
      L7_2 = true
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
  end
  L3_2 = A1_2.appear_finish
  if not L3_2 then
    L3_2 = A1_2.all_time
    if L3_2 then
      L3_2 = A1_2.timer
      L4_2 = A1_2.all_time
      L5_2 = L2_1
      L4_2 = L4_2 - L5_2
      if L3_2 <= L4_2 then
        A1_2.appear_finish = true
        L3_2 = A1_2.unit
        L4_2 = L3_2
        L3_2 = L3_2.do_idle
        L3_2(L4_2)
      end
    end
  end
  L3_2 = A1_2.timer
  if A2_2 >= L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.delegate
    if L3_2 then
      L3_2 = A1_2.unit
      L3_2 = L3_2.delegate
      L4_2 = L3_2
      L3_2 = L3_2.make_visible
      L5_2 = {}
      L5_2.alpha = 0
      L5_2.time = 0.1
      L3_2(L4_2, L5_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2)
  return
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.current_skill
  if L1_2 then
    L1_2 = A0_2.current_skill
    L2_2 = L1_2
    L1_2 = L1_2.interrupt
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.set_action
  L3_2 = "Idle"
  L4_2 = false
  L5_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.idle
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.walk_velocity = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_velocity
  L1_2(L2_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L10_1
  L4_2 = A1_2
  L3_2(L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.change_unit_skeleton
  L5_2 = 1
  L6_2 = "MonsPumpkin"
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L6_1
  L4_2 = A1_2
  L5_2 = "Birth"
  L6_2 = false
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L5_2.time = A2_2
  L5_2.not_need_mod = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = A1_2
  L7_2 = A0_2.unit
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2.time
  L4_2.timer = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_removed
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_added
  L7_2 = L9_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_added = L5_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L8_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = L4_2.timer
  L4_2.all_time = L5_2
  L6_2 = A1_2
  L5_2 = A1_2.add_buff
  L7_2 = L4_2
  L8_2 = A0_2.unit
  L5_2(L6_2, L7_2, L8_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.search_all_targets
  L4_2 = A0_2.unit
  L4_2 = L4_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = false
    L11_2 = L9_2.buff_effects
    L11_2 = L11_2.imprisonment
    if not L11_2 then
      L12_2 = L9_2
      L11_2 = L9_2.is_hexed
      L11_2 = L11_2(L12_2)
      if not L11_2 then
        goto lbl_23
      end
    end
    L10_2 = true
    ::lbl_23::
    if not L10_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = 1
  L6_2 = 2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get_random_target
    L11_2 = L3_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L12_2 = L9_2
      L11_2 = L9_2.is_invulnerable
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L12_2 = L9_2
        L11_2 = L9_2.add_invulnerable_popup
        L11_2(L12_2)
      else
        L11_2 = L9_2.buff_effects
        L11_2 = L11_2.uncontrollable
        if L11_2 then
          L12_2 = L9_2
          L11_2 = L9_2.add_immune_popup
          L11_2(L12_2)
        else
          L12_2 = L9_2
          L11_2 = L9_2.is_force_target
          L13_2 = A0_2.unit
          L13_2 = L13_2.position
          L11_2 = L11_2(L12_2, L13_2)
          if L11_2 then
          else
            L11_2 = table
            L11_2 = L11_2.insert
            L12_2 = L4_2
            L13_2 = L9_2
            L11_2(L12_2, L13_2)
          end
        end
      end
    end
  end
  L5_2 = #L4_2
  if L5_2 == 0 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L6_2 = #L4_2
  L7_2 = #L2_2
  if L6_2 == L7_2 then
    L6_2 = L3_1
    L7_2 = L1_1
    L6_2 = L6_2 + L7_2
    L7_2 = L2_1
    L5_2 = L6_2 + L7_2
  end
  L6_2 = 1
  L7_2 = #L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L4_2[L9_2]
    L11_2 = L11_1
    L12_2 = A0_2
    L13_2 = L10_2
    L14_2 = L5_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "MonsPumpkin"
  L6_2 = {}
  L7_2 = "Birth"
  L8_2 = "Disappear"
  L9_2 = "Damaged"
  L10_2 = "Move"
  L11_2 = "Death"
  L12_2 = "Idle"
  L13_2 = "atk"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L6_2[7] = L13_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.ForestPriestess_crab_disappear
  L3_2(L4_2, L5_2)
end

L14_1 = relic
L15_1 = override_method
L16_1 = relic
L16_1 = L16_1.preload_resources
L17_1 = L13_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.preload_resources = L15_1
L14_1 = relic
L15_1 = override_method
L16_1 = relic
L16_1 = L16_1.apply_start_change
L17_1 = L5_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.apply_start_change = L15_1
L14_1 = relic
L14_1.cast_after_death = true
L14_1 = relic
L15_1 = {}
L16_1 = {}
L16_1.time = 0.5
L16_1.name = "wait"
L17_1 = {}
L17_1.time = 0
L17_1.name = "activate"
L17_1.on_start = L12_1
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.stages = L15_1
