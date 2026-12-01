local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 0.5
L1_1 = 200

function L2_1(A0_2, A1_2, A2_2)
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
      L5_2 = L5_2(L6_2)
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

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if not A2_2 then
    return
  end
  L3_2 = Engine
  L3_2 = L3_2.calc_distance_sq
  L4_2 = A2_2
  L5_2 = A1_2.position
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 ^ 0.5
  L4_2 = L1_1
  if L3_2 < L4_2 then
    L4_2 = A1_2.need_reflect_damage
    if L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = false
  return L4_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  if 0 < L3_2 then
    L5_2 = A1_2.need_reflect_damage
    if L5_2 then
      L5_2 = A2_2.field
      if L5_2 == "hp" then
        L5_2 = A2_2.source
        L6_2 = {}
        L7_2 = L3_2 / 2
        L6_2.amount = L7_2
        L7_2 = A2_2.damage_type
        L6_2.damage_type = L7_2
        L7_2 = A1_2.relic_72_reflected_damage
        L7_2 = L7_2[L5_2]
        if not L7_2 then
          L7_2 = A1_2.relic_72_reflected_damage
          L7_2[L5_2] = L6_2
        else
          L7_2 = A1_2.relic_72_reflected_damage
          L7_2 = L7_2[L5_2]
          L8_2 = L7_2.amount
          L9_2 = L3_2 / 2
          L8_2 = L8_2 + L9_2
          L7_2.amount = L8_2
          L8_2 = A1_2.relic_72_reflected_damage
          L8_2[L5_2] = L7_2
        end
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = A1_2.need_reflect_damage
    if not L4_2 then
      L4_2 = true
      return L4_2
    end
    L4_2 = A2_2.def
    if not L4_2 then
      L4_2 = A2_2
    end
    L5_2 = L4_2.HEALTH_SUPPLY
    if L5_2 and L5_2 < 0 then
      L6_2 = 4027
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = Defs
      L8_2 = L8_2.buffs
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L6_2]
      L9_2 = {}
      L10_2 = L4_2.effect
      L9_2.effect = L10_2
      L10_2 = L4_2.time
      L9_2.time = L10_2
      L10_2 = L5_2 / 2
      L9_2.HEALTH_SUPPLY = L10_2
      L7_2 = L7_2(L8_2, L9_2)
      if not A3_2 then
        A3_2 = A2_2.caster
      end
      if A3_2 then
        L9_2 = A3_2
        L8_2 = A3_2.is_alive
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L8_2 = Buff
          L8_2 = L8_2.create
          L9_2 = L7_2
          L10_2 = A3_2
          L11_2 = A3_2
          L8_2 = L8_2(L9_2, L10_2, L11_2)
          L10_2 = A3_2
          L9_2 = A3_2.add_buff
          L11_2 = L8_2
          L12_2 = A3_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
    L6_2 = true
    return L6_2
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.opp_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L9_2 = L7_2
    L8_2 = L7_2.remove_buff_by_id
    L10_2 = 4027
    L8_2(L9_2, L10_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.need_reflect_damage = true
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.need_reflect_damage = nil
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.relic_72_reflected_damage = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.need_reflect_damage
  if L3_2 then
    L3_2 = pairs
    L4_2 = A1_2.relic_72_reflected_damage
    if not L4_2 then
      L4_2 = {}
    end
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L6_2
      L8_2 = L6_2.is_alive
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = L6_2
        L8_2 = L6_2.take_damage
        L10_2 = {}
        L11_2 = L7_2.amount
        L10_2.amount = L11_2
        L11_2 = L7_2.damage_type
        L10_2.damage_type = L11_2
        L10_2.field = "hp"
        L10_2.source = A1_2
        L8_2(L9_2, L10_2)
      end
    end
    L3_2 = {}
    A1_2.relic_72_reflected_damage = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.buff
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.HEALTH_SUPPLY = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L4_2
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = override_method
  L6_2 = L4_2.on_removed
  L7_2 = L8_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_added
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_added = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L2_2.relic_72_reflected_damage = L5_2
  L5_2 = override_method
  L6_2 = L2_2.update
  L7_2 = L9_1
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.update = L5_2
  L5_2 = override_method
  L6_2 = L2_2.is_force_target
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.is_force_target = L5_2
  L5_2 = override_method
  L6_2 = L2_2.take_damage
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.take_damage = L5_2
  L5_2 = override_method
  L6_2 = L2_2.add_buff
  L7_2 = L5_1
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.add_buff = L5_2
  L5_2 = override_method
  L6_2 = L2_2.do_die
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.do_die = L5_2
end

function L11_1(A0_2, A1_2)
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

function L12_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.purple_effect
  L3_2(L4_2, L5_2)
end

L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.preload_resources
L16_1 = L12_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.preload_resources = L14_1
L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.apply_start_change
L16_1 = L11_1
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
L16_1.on_start = L10_1
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.stages = L14_1
