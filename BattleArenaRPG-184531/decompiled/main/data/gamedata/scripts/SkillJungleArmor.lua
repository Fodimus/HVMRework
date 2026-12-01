local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 0.5
L1_1 = 4143

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.config
  L4_2 = L4_2.is_summoned
  if L4_2 then
    return L3_2
  end
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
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
  local L2_2
  L2_2 = false
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  if not (A2_2 and A3_2) or not A4_2 then
    return
  end
  L7_2 = A1_2
  L6_2 = A1_2.get_buff_by_id
  L8_2 = L1_1
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L6_2
  L7_2 = L7_2 or A2_2 ~= A1_2
  if L7_2 then
    return
  end
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = L6_2.heal_captured
  L10_2 = {}
  L10_2.amount = A4_2
  L10_2.source = A3_2
  L10_2.is_periodic = A5_2
  L8_2(L9_2, L10_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.heal_captured
  L4_2 = #L4_2
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2.heal_captured
    L9_2 = L9_2[L8_2]
    L11_2 = L3_2
    L10_2 = L3_2.set_hp
    L12_2 = L3_2.hp
    L13_2 = L9_2.amount
    L12_2 = L12_2 + L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L3_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.add_heal_statistics
    L13_2 = L9_2.source
    L14_2 = L3_2
    L15_2 = L10_2
    L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = L9_2.is_periodic
    if not L11_2 and L10_2 then
      L11_2 = L3_2.hp
      L12_2 = L3_2.attribs
      L12_2 = L12_2.HP
      L11_2 = L11_2 >= L12_2
      if 1 < L10_2 then
        if L11_2 then
          L13_2 = L3_2
          L12_2 = L3_2.add_info_popup
          L14_2 = {}
          L14_2.field = "cure"
          L14_2.key = "battle.popup.hp_full"
          L12_2(L13_2, L14_2)
        else
          L12_2 = "+"
          L13_2 = math
          L13_2 = L13_2.floor
          L14_2 = L10_2 + 0.5
          L13_2 = L13_2(L14_2)
          L12_2 = L12_2 .. L13_2
          L14_2 = L3_2
          L13_2 = L3_2.add_info_popup
          L15_2 = {}
          L15_2.field = "cure"
          L15_2.str = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
    L11_2 = table
    L11_2 = L11_2.remove
    L12_2 = A1_2.heal_captured
    L13_2 = L8_2
    L11_2(L12_2, L13_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.unsubscribe_on_heal_event
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.time = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2.time
  L4_2.timer = L5_2
  L4_2.tick_time = 0
  L5_2 = {}
  L4_2.heal_captured = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invulnerable
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invulnerable = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invincible
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invincible = L5_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_removed
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L2_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.subscribe_on_heal_event
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = override_method
  L6_2 = L2_2.handle_on_heal_event
  L7_2 = L5_1
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.handle_on_heal_event = L5_2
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
  L5_2 = L5_2.Vampire_aura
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
L12_1 = L12_1.apply_start_change
L13_1 = L3_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "apply"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
