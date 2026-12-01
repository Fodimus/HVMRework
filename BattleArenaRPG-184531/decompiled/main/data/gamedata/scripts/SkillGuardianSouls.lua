local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 0.5
L1_1 = 4050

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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.add_info_popup
  L4_2 = {}
  L4_2.field = "damage"
  L5_2 = {}
  L6_2 = {}
  L6_2.key = "battle.popup.shield_damage"
  L7_2 = " "
  L8_2 = A1_2
  L7_2 = L7_2 .. L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.str = L5_2
  L2_2(L3_2, L4_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.holy
  if A3_2 == L5_2 then
    return A2_2
  end
  L5_2 = A1_2.unit
  L6_2 = {}
  L7_2 = ipairs
  L9_2 = L5_2
  L8_2 = L5_2.get_affected_camp
  L10_2 = L5_2.self_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L8_2(L9_2, L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = L11_2
    L12_2 = L11_2.has_buff
    L14_2 = L1_1
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L6_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = 1
  L8_2 = #L6_2
  if 0 < L8_2 then
    L7_2 = #L6_2
  end
  A2_2 = A2_2 / L7_2
  L8_2 = ipairs
  L9_2 = L6_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = L12_2
    L13_2 = L12_2.get_buff_by_id
    L15_2 = L1_1
    L13_2 = L13_2(L14_2, L15_2)
    if L13_2 then
      L14_2 = L13_2.shield
      if L14_2 and L12_2 ~= L5_2 then
        L14_2 = L13_2.shield
        L14_2 = L14_2 - A2_2
        L13_2.shield = L14_2
        L14_2 = L13_2.shield
        if L14_2 <= 0 then
          L15_2 = L12_2
          L14_2 = L12_2.remove_buff
          L16_2 = L13_2
          L14_2(L15_2, L16_2)
          L14_2 = L4_1
          L15_2 = L12_2
          L16_2 = math
          L16_2 = L16_2.modf
          L17_2 = L13_2.shield
          L16_2, L17_2 = L16_2(L17_2)
          L14_2(L15_2, L16_2, L17_2)
          L14_2 = L13_2.shield
          L14_2 = -L14_2
          A4_2.amount = L14_2
          L15_2 = L12_2
          L14_2 = L12_2.take_damage
          L16_2 = A4_2
          L14_2(L15_2, L16_2)
        else
          L14_2 = L4_1
          L15_2 = L12_2
          L16_2 = math
          L16_2 = L16_2.modf
          L17_2 = -A2_2
          L16_2, L17_2 = L16_2(L17_2)
          L14_2(L15_2, L16_2, L17_2)
        end
      end
    end
  end
  L8_2 = A1_2.shield
  if L8_2 then
    L8_2 = Buff
    L8_2 = L8_2.is_shield_affected
    L9_2 = A1_2.def
    L9_2 = L9_2.shield_type
    L10_2 = A3_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = A1_2.shield
      L8_2 = L8_2 - A2_2
      A1_2.shield = L8_2
      L8_2 = A1_2.shield
      if L8_2 <= 0 then
        L9_2 = L5_2
        L8_2 = L5_2.remove_buff
        L10_2 = A1_2
        L8_2(L9_2, L10_2)
        L8_2 = L4_1
        L9_2 = L5_2
        L10_2 = math
        L10_2 = L10_2.modf
        L11_2 = A1_2.shield
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        L8_2 = A1_2.shield
        L8_2 = -L8_2
        return L8_2
      end
      L8_2 = L4_1
      L9_2 = L5_2
      L10_2 = math
      L10_2 = L10_2.modf
      L11_2 = -A2_2
      L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L8_2 = 0
      return L8_2
    end
  end
  return A2_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.self_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.shield_value = L7_2
  L7_2 = Constants
  L7_2 = L7_2.shield_type
  L7_2 = L7_2.all
  L6_2.shield_type = L7_2
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.spin_shields_blue
  L6_2.effect = L7_2
  L6_2.effect_name = "spin_shields_blue"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2[L8_2]
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = Buff
        L10_2 = L10_2.create
        L11_2 = L4_2
        L12_2 = L9_2
        L13_2 = L9_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L11_2 = override_method
        L12_2 = L10_2.on_damaged
        L13_2 = L5_1
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.on_damaged = L11_2
        L12_2 = L9_2
        L11_2 = L9_2.add_buff
        L13_2 = L10_2
        L14_2 = L9_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.spin_shields_blue
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L8_1.cast_after_death = true
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "apply"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
