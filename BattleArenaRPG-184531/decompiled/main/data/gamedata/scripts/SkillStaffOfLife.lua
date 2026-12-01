local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 0.5
L1_1 = 1
L2_1 = 4115

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.config
  L4_2 = L4_2.is_summoned
  if not L4_2 then
    L4_2 = relic
    L4_2 = L4_2.active_in_battle
    if not L4_2 then
      goto lbl_14
    end
  end
  do return L3_2 end
  ::lbl_14::
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L6_2 = L5_2
    L5_2 = L5_2.activate
    L5_2(L6_2)
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  if not (A2_2 and A3_2) or not A4_2 then
    return
  end
  L6_2 = A1_2
  L5_2 = A1_2.get_buff_by_id
  L7_2 = L2_1
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = not L5_2
  if not L6_2 then
    L7_2 = A1_2.self_camp
    L8_2 = A2_2.self_camp
    L6_2 = L7_2 == L8_2
  end
  if L6_2 then
    return
  end
  L7_2 = L5_2.heal_captured
  L7_2 = L7_2[A3_2]
  if not L7_2 then
    L7_2 = L5_2.heal_captured
    L8_2 = {}
    L7_2[A3_2] = L8_2
    L7_2 = L5_2.heal_captured
    L7_2 = L7_2[A3_2]
    L7_2.heal = 0
  end
  L7_2 = L5_2.heal_captured
  L7_2 = L7_2[A3_2]
  L8_2 = L5_2.heal_captured
  L8_2 = L8_2[A3_2]
  L8_2 = L8_2.heal
  L8_2 = L8_2 + A4_2
  L7_2.heal = L8_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.tick_time
  L4_2 = L4_2 + A2_2
  A1_2.tick_time = L4_2
  L4_2 = A1_2.tick_time
  L5_2 = L1_1
  if L4_2 >= L5_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = 0
      L5_2 = 0
      L6_2 = pairs
      L7_2 = A1_2.heal_captured
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = L10_2.heal
        L5_2 = L11_2 + L5_2
        L4_2 = L4_2 + 1
      end
      if 0 < L5_2 then
        L6_2 = L3_2.hp
        L7_2 = L3_2.attribs
        L7_2 = L7_2.HP
        if L6_2 < L7_2 then
          L6_2 = A1_2.source_relic
          L7_2 = L6_2
          L6_2 = L6_2.do_heal
          L8_2 = L3_2
          L9_2 = L5_2 / L4_2
          L10_2 = "hp"
          L11_2 = L3_2
          L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
          L7_2 = L3_2
          L6_2 = L3_2.add_effect
          L8_2 = {}
          L9_2 = Defs
          L9_2 = L9_2.effects
          L9_2 = L9_2.by_name
          L9_2 = L9_2.HeroMerlin_atk_explosion
          L8_2.def = L9_2
          L8_2.external = true
          L6_2(L7_2, L8_2)
        end
      end
      L6_2 = {}
      A1_2.heal_captured = L6_2
      L6_2 = A1_2.tick_time
      L7_2 = L1_1
      L6_2 = L6_2 - L7_2
      A1_2.tick_time = L6_2
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.caster
  L3_2 = 0
  L4_2 = 0
  L5_2 = pairs
  L6_2 = A1_2.heal_captured
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.heal
    L4_2 = L10_2 + L4_2
    L3_2 = L3_2 + 1
  end
  if 0 < L4_2 then
    L5_2 = L2_2.hp
    L6_2 = L2_2.attribs
    L6_2 = L6_2.HP
    if L5_2 < L6_2 then
      L5_2 = A1_2.source_relic
      if L5_2 then
        L5_2 = A1_2.source_relic
        L6_2 = L5_2
        L5_2 = L5_2.do_heal
        L7_2 = L2_2
        L8_2 = L4_2 / L3_2
        L9_2 = "hp"
        L10_2 = L2_2
        L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
        L6_2 = L2_2
        L5_2 = L2_2.add_effect
        L7_2 = {}
        L8_2 = Defs
        L8_2 = L8_2.effects
        L8_2 = L8_2.by_name
        L8_2 = L8_2.HeroMerlin_atk_explosion
        L7_2.def = L8_2
        L7_2.external = true
        L5_2(L6_2, L7_2)
      end
    end
  end
  L5_2 = L2_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.unsubscribe_on_heal_event
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L9_1(A0_2, A1_2)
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
  L6_2 = L2_1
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
  L4_2.source_relic = A0_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invulnerable
  L7_2 = L5_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invulnerable = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invincible
  L7_2 = L5_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invincible = L5_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_removed
  L7_2 = L8_1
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
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.handle_on_heal_event = L5_2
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
  L5_2 = L5_2.HeroMerlin_atk_explosion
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
L13_1 = L13_1.apply_start_change
L14_1 = L4_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply_start_change = L12_1
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "apply"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
