local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 4034
L1_1 = 0.75

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  if 0 < L4_2 then
    L5_2 = L1_1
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
  L5_2 = L5_2.shader_green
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.need_reflect_dot = true
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.need_reflect_dot = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.buff_list
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.def
    L6_2 = L6_2.id
    L7_2 = L0_1
    if L6_2 == L7_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  if 1 <= L3_2 then
    L3_2 = A1_2.attack_timer
    L3_2 = L3_2 - 1
    A1_2.attack_timer = L3_2
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.take_damage
    L5_2 = {}
    L6_2 = A1_2.power
    L5_2.amount = L6_2
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.magic
    L5_2.damage_type = L6_2
    L5_2.field = "hp"
    L6_2 = A1_2.caster
    L5_2.source = L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = Defs
  L2_2 = L2_2.buffs
  L2_2 = L2_2.by_id
  L3_2 = L0_1
  L2_2 = L2_2[L3_2]
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = L2_2
  L5_2 = A0_2
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2.attack_timer = 0
  L4_2 = A1_2.buff_dot_damage
  L3_2.power = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L8_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  return L3_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  if 0 < L3_2 then
    L4_2 = A1_2.need_reflect_dot
    if L4_2 then
      L4_2 = A2_2.field
      if L4_2 == "hp" then
        L4_2 = A2_2.source
        L5_2 = A1_2.buff_dot_targets
        L5_2 = L5_2[L4_2]
        if not L5_2 then
          L5_2 = A1_2.buff_dot_targets
          L5_2[L4_2] = true
        end
      end
    end
  end
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.need_reflect_dot
  if L3_2 then
    L3_2 = pairs
    L4_2 = A1_2.buff_dot_targets
    if not L4_2 then
      L4_2 = {}
    end
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L6_2
      L8_2 = L6_2.is_alive
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = L7_1
        L9_2 = L6_2
        L8_2 = L8_2(L9_2)
        if not L8_2 then
          L8_2 = L9_1
          L9_2 = L6_2
          L10_2 = A1_2
          L8_2 = L8_2(L9_2, L10_2)
          L10_2 = L6_2
          L9_2 = L6_2.add_buff
          L11_2 = L8_2
          L12_2 = A1_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
    L3_2 = {}
    A1_2.buff_dot_targets = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L2_2.buff_dot_targets = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_arg0
  L3_2 = L3_2(L4_2)
  L2_2.buff_dot_damage = L3_2
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L5_2 = L2_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L6_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.add_buff
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = override_method
  L5_2 = L2_2.take_damage
  L6_2 = L10_1
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.take_damage = L4_2
  L4_2 = override_method
  L5_2 = L2_2.update
  L6_2 = L11_1
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.update = L4_2
end

L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.preload_resources
L16_1 = L4_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.preload_resources = L14_1
L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.apply_start_change
L16_1 = L3_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.apply_start_change = L14_1
L13_1 = relic
L14_1 = {}
L15_1 = {}
L15_1.time = 0.5
L15_1.name = "wait"
L16_1 = {}
L16_1.time = 0
L16_1.name = "activate"
L16_1.on_start = L12_1
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.stages = L14_1
