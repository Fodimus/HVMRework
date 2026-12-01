local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = hero
L0_1.sentinel_island_boss = true

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = ipairs
  L5_2 = L3_2.buff_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L8_2 then
      L9_2 = L8_2.def
      L9_2 = L9_2.id
      if L9_2 ~= 248 then
        L10_2 = L3_2
        L9_2 = L3_2.remove_buff
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L4_2 = 153
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.set_hp
  L5_2 = L2_2.attribs
  L5_2 = L5_2.HP
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.field
  if L3_2 then
    L3_2 = A2_2.field
    if L3_2 == "hp" then
      L3_2 = A1_2.hp
      if L3_2 < 1 then
        L4_2 = A1_2
        L3_2 = A1_2.set_hp
        L5_2 = 1
        L3_2(L4_2, L5_2)
        L4_2 = A1_2
        L3_2 = A1_2.do_die
        L5_2 = A2_2.source
        L3_2(L4_2, L5_2)
        L3_2 = 1
        return L3_2
      end
      L3_2 = A2_2.damage_type
      if L3_2 then
        L3_2 = A2_2.damage_type
        L4_2 = Constants
        L4_2 = L4_2.damage_type
        L4_2 = L4_2.phisical
        if L3_2 == L4_2 then
          L4_2 = A1_2
          L3_2 = A1_2.add_info_popup
          L5_2 = {}
          L5_2.field = "damage"
          L5_2.key = "battle.popup.physical_immune"
          L3_2(L4_2, L5_2)
          L3_2 = 0.01
          return L3_2
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ipairs
  L4_2 = A1_2.buff_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.id
    if L8_2 == 248 then
      A1_2.uncontroll = true
    else
      A1_2.uncontroll = nil
    end
  end
  L3_2 = A1_2.uncontroll
  if not L3_2 then
    L3_2 = 248
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L6_2 = A1_2
    L5_2 = A1_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L3_2 = A1_2.shield_effect
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.Shield_physic
    L5_2.def = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.shield_effect = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.position
  L2_2[1] = 580
  L2_2 = A1_2.position
  L2_2[2] = -40
  L3_2 = A1_2
  L2_2 = A1_2.set_action
  L4_2 = "Disappear"
  L5_2 = false
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  A1_2.not_back = true
end

function L5_1(A0_2, A1_2, A2_2)
  A1_2.collide = false
end

L6_1 = hero
L7_1 = L6_1
L6_1 = L6_1.register_additional_effect
L8_1 = Defs
L8_1 = L8_1.effects
L8_1 = L8_1.by_name
L8_1 = L8_1.Shield_physic
L6_1(L7_1, L8_1)
L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.take_damage
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.take_damage = L7_1
L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.update
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.reset
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.reset = L7_1
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.BossSnakeGuard_ult
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.start
  L9_1 = L0_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.start = L7_1
  L7_1 = override_method
  L8_1 = L6_1.on_attack_frame
  L9_1 = L1_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.on_attack_frame = L7_1
end
L7_1 = hero
L8_1 = override_method
L9_1 = hero
L9_1 = L9_1.process_collide
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.process_collide = L8_1
