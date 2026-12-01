local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 14

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.death_triggered
    if not L3_2 then
      return
    end
  end
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_apply_icon
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.acc_fang_ult_explosion
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.time = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.remove_invincibility_buff
    L10_2(L11_2)
    L10_2 = Buff
    L10_2 = L10_2.create
    L11_2 = L3_2
    L12_2 = L9_2
    L13_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = A0_2
    L11_2 = A0_2.apply_buff
    L13_2 = L9_2
    L14_2 = L10_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.hp_step
  L2_2 = L2_2 * 0.01
  L3_2 = A1_2.attribs
  L3_2 = L3_2.HP
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2.next_hp_value
  L4_2 = A1_2.hp
  L3_2 = L3_2 - L4_2
  L3_2 = L3_2 / L2_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L4_2 = 1 + L4_2
  L5_2 = A0_2.pending_triggers
  L5_2 = L5_2 + L4_2
  A0_2.pending_triggers = L5_2
  L5_2 = A0_2.next_hp_percent
  L6_2 = A0_2.hp_step
  L6_2 = L4_2 * L6_2
  L5_2 = L5_2 - L6_2
  A0_2.next_hp_percent = L5_2
  L5_2 = A0_2.next_hp_percent
  L5_2 = L5_2 * 0.01
  L6_2 = A1_2.attribs
  L6_2 = L6_2.HP
  L5_2 = L5_2 * L6_2
  A0_2.next_hp_value = L5_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 < 0 then
    L4_2 = relic
    L4_2 = L4_2.disabled
    if not L4_2 then
      L4_2 = relic
      L4_2 = L4_2.death_triggered
      if not L4_2 then
        L4_2 = A1_2.hp
        if 0 < L4_2 then
          L4_2 = A1_2.hp
          L5_2 = relic
          L5_2 = L5_2.next_hp_value
          if not L5_2 then
            L5_2 = 0
          end
          if L4_2 <= L5_2 then
            L4_2 = L2_1
            L5_2 = relic
            L6_2 = A1_2
            L4_2(L5_2, L6_2)
          end
        end
      end
    end
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.next_hp_percent
  if L2_2 then
    L2_2 = relic
    L3_2 = relic
    L3_2 = L3_2.next_hp_percent
    L3_2 = L3_2 * 0.01
    L4_2 = A1_2.attribs
    L4_2 = L4_2.HP
    L3_2 = L3_2 * L4_2
    L2_2.next_hp_value = L3_2
  end
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit
  L2_2 = A0_2.disabled
  if not L2_2 then
    L2_2 = L1_2.battle
    L3_2 = L2_2
    L2_2 = L2_2.is_finished
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      goto lbl_12
    end
  end
  A0_2.pending_triggers = 0
  do return end
  ::lbl_12::
  L2_2 = A0_2.active_in_battle
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.activate
    L2_2(L3_2)
    L2_2 = A0_2.pending_triggers
    L2_2 = L2_2 - 1
    A0_2.pending_triggers = L2_2
  else
    L2_2 = A0_2.apply_from_order
    if L2_2 then
      L2_2 = A0_2.pending_triggers
      L2_2 = L2_2 - 1
      A0_2.pending_triggers = L2_2
      L2_2 = L1_1
      L3_2 = A0_2
      L4_2 = true
      L2_2(L3_2, L4_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.disabled
  if not L3_2 then
    L3_2 = A1_2.death_triggered
    if not L3_2 then
      goto lbl_12
    end
  end
  do return end
  ::lbl_12::
  A1_2.death_triggered = true
  A1_2.cast_after_death = true
  L3_2 = L2_1
  L4_2 = A1_2
  L5_2 = A1_2.unit
  L3_2(L4_2, L5_2)
  L3_2 = L5_1
  L4_2 = A1_2
  L3_2(L4_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.pending_triggers
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.pending_triggers
    if 0 < L3_2 then
      L3_2 = L5_1
      L4_2 = relic
      L3_2(L4_2)
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = A1_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  A1_2.hp_step = L3_2
  L3_2 = A1_2.hp_step
  if L3_2 <= 0 then
    A1_2.hp_step = 100
  end
  L3_2 = A1_2.hp_step
  L3_2 = 100 - L3_2
  A1_2.next_hp_percent = L3_2
  A1_2.pending_triggers = 0
  L3_2 = override_method
  L4_2 = L2_2.set_hp
  L5_2 = L3_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.set_hp = L3_2
  L3_2 = override_method
  L4_2 = L2_2.apply_hp_change_mod
  L5_2 = L4_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.apply_hp_change_mod = L3_2
  L3_2 = override_method
  L4_2 = L2_2.do_delay_damage
  L5_2 = L7_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.do_delay_damage = L3_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  if A2_2 then
    A1_2.disabled = true
    A1_2.pending_triggers = 0
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.apply_from_order = true
end

function L11_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.acc_fang_ult_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.stun
  L3_2(L4_2, L5_2)
end

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.apply_start_change
L15_1 = L8_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.deactivate
L15_1 = L9_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.deactivate = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.on_die
L15_1 = L6_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.on_die = L13_1
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "activate"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
