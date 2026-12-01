local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.specail_timer
  L3_2 = L3_2 - A2_2
  A1_2.specail_timer = L3_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.specail_timer
  if L4_2 <= 0 then
    L4_2 = A1_2.specail_timer
    L4_2 = L4_2 + 1
    A1_2.specail_timer = L4_2
    L5_2 = L3_2
    L4_2 = L3_2.take_heal
    L6_2 = L3_2.attribs
    L6_2 = L6_2.HP
    L6_2 = L6_2 * 0.1
    L7_2 = "hp"
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = L3_2.hp
  L5_2 = L3_2.attribs
  L5_2 = L5_2.HP
  if L4_2 == L5_2 then
    L3_2.global_cd = 3
    L5_2 = L3_2
    L4_2 = L3_2.remove_buff
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = ipairs
  L5_2 = L3_2.buff_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.id
    if L9_2 ~= 93 then
      L9_2 = ipairs
      L10_2 = L8_2.def
      L10_2 = L10_2.control_effects
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        if L13_2 == "stun" then
          L3_2.global_cd = 3
          L15_2 = L3_2
          L14_2 = L3_2.remove_buff
          L16_2 = A1_2
          L14_2(L15_2, L16_2)
          return
        end
      end
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.heal_effect
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.heal_effect
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    L2_2 = A1_2.unit
    L2_2.heal_effect = nil
  end
  L2_2 = A1_2.unit
  L2_2.skip_do_action = false
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L2_2 = L2_2.skeleton
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.AddAnimation
    L4_2 = "Idle"
    L5_2 = 0
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L3_2.skip_do_action = true
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.specail_timer = 1
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L1_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L4_2 = A1_2.unit
    L5_2 = A1_2.unit
    L5_2 = L5_2.battle
    L5_2 = L5_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.Goat_heal
    L7_2.def = L8_2
    L8_2 = A1_2.unit
    L8_2 = L8_2.position
    L7_2.origin = L8_2
    L8_2 = A1_2.unit
    L8_2 = L8_2.direction
    L7_2.dir = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.heal_effect = L5_2
  end
  return L3_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.hp
  L5_2 = L3_2.attribs
  L5_2 = L5_2.HP
  if L4_2 < L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    return L4_2(L5_2, L6_2)
  end
  L4_2 = false
  L5_2 = "hp too much"
  return L4_2, L5_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2.skip_do_action
  if not L5_2 then
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L9_2 = A4_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.unit
  L6_2 = L6_2.self_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.id
    if L8_2 == 5015 then
      A2_2 = L7_2
      break
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = 1052
  L5_2 = false
  L6_2 = ipairs
  L7_2 = A2_2.buff_list
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.def
    L11_2 = L11_2.id
    if L11_2 == L4_2 then
      L5_2 = true
      L11_2 = L10_2.def
      L11_2 = L11_2.time
      L10_2.timer = L11_2
      break
    end
  end
  if not L5_2 then
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L4_2]
    L7_2 = A1_2.buff_def
    A1_2.buff_def = L6_2
    L9_2 = A2_2
    L8_2 = A2_2.add_buff
    L11_2 = A1_2
    L10_2 = A1_2.create_buff
    L12_2 = A2_2
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2)
    A1_2.buff_def = L7_2
  end
end

L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.MonsBossHornGoat_atk2
if L6_1 then
  L7_1 = hero
  L8_1 = override_method
  L9_1 = hero
  L9_1 = L9_1.set_action
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.set_action = L8_1
  L8_1 = L6_1
  L7_1 = L6_1.register_additional_effect
  L9_1 = Defs
  L9_1 = L9_1.effects
  L9_1 = L9_1.by_name
  L9_1 = L9_1.Goat_heal
  L7_1(L8_1, L9_1)
  L7_1 = override_method
  L8_1 = L6_1.create_buff
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_buff = L7_1
  L7_1 = override_method
  L8_1 = L6_1.can_cast_with_target
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.can_cast_with_target = L7_1
end
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.MonsBossHornGoat_atk3
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_buff
  L10_1 = 1052
  L8_1(L9_1, L10_1)
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L5_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
end
