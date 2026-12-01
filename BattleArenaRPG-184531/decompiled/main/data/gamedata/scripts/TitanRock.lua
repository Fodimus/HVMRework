local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pasv1_need_trigger
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.is_alive
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.TitanRock_pasv1
        L4_2 = 1
        L5_2 = A1_2.pasv1_need_trigger
        L6_2 = 1
        for L7_2 = L4_2, L5_2, L6_2 do
          L9_2 = L3_2
          L8_2 = L3_2.take_effect_at
          L10_2 = A1_2.position
          L8_2(L9_2, L10_2)
        end
        A1_2.pasv1_need_trigger = nil
      end
    end
  end
  L3_2 = A1_2.need_ult_cast
  if L3_2 then
    L3_2 = A1_2.need_ult_cast
    L3_2 = L3_2[1]
    if L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.TitanRock_ult
        L4_2 = A1_2.skills
        L4_2 = L4_2.TitanRock_ult_support
        if L4_2 then
          L5_2 = ipairs
          L6_2 = A1_2.need_ult_cast
          if not L6_2 then
            L6_2 = {}
          end
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L11_2 = L9_2
            L10_2 = L9_2.is_alive
            L10_2 = L10_2(L11_2)
            if L10_2 then
              L11_2 = L3_2
              L10_2 = L3_2.take_effect_on
              L12_2 = L9_2
              L10_2(L11_2, L12_2)
            end
            L11_2 = L4_2
            L10_2 = L4_2.take_effect_on
            L12_2 = A1_2
            L10_2(L11_2, L12_2)
          end
        else
          L5_2 = ipairs
          L6_2 = A1_2.need_ult_cast
          if not L6_2 then
            L6_2 = {}
          end
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L11_2 = L9_2
            L10_2 = L9_2.is_alive
            L10_2 = L10_2(L11_2)
            if L10_2 then
              L11_2 = L3_2
              L10_2 = L3_2.take_effect_on
              L12_2 = L9_2
              L10_2(L11_2, L12_2)
            end
          end
        end
        L5_2 = {}
        A1_2.need_ult_cast = L5_2
      end
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.need_ult_cast
  L4_2 = A1_2.unit
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = A1_2.skill
  L5_2 = L5_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L4_2 = L4_2[L5_2]
  L5_2 = A2_2
  L6_2 = A1_2.skill
  L6_2 = L6_2.unit
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L1_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L5_2 = A2_2
  L4_2 = A2_2.add_buff
  L6_2 = L3_2
  L7_2 = A1_2.unit
  L4_2(L5_2, L6_2, L7_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.target
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.enable_track
    L5_2 = A1_2.target
    L3_2(L4_2, L5_2)
    L3_2 = override_method
    L4_2 = L2_2.hit
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.hit = L3_2
  end
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanRock_atk_support
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.TitanRock_atk_support
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.create_buff
      L9_2 = A2_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 < 0 then
    L4_2 = A1_2.hp
    L5_2 = A1_2.attribs
    L5_2 = L5_2.HP
    L4_2 = L4_2 / L5_2
    L5_2 = A1_2.pasv1_trigger
    if L4_2 <= L5_2 then
      L5_2 = A1_2.pasv1_trigger
      L5_2 = L5_2 - L4_2
      L6_2 = A1_2.pasv1_step
      L6_2 = L5_2 / L6_2
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      L8_2 = 1 + L7_2
      A1_2.pasv1_need_trigger = L8_2
      L8_2 = A1_2.pasv1_trigger
      L9_2 = A1_2.pasv1_step
      L10_2 = A1_2.pasv1_need_trigger
      L9_2 = L9_2 * L10_2
      L8_2 = L8_2 - L9_2
      A1_2.pasv1_trigger = L8_2
    end
  end
  return L3_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanRock_ult_support
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L9_2 = L6_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L8_1 = titan
L8_1 = L8_1.skills
L8_1 = L8_1.TitanRock_ult
if L8_1 then
  L9_1 = titan
  L10_1 = {}
  L9_1.need_ult_cast = L10_1
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_buff
  L11_1 = L8_1.def
  L11_1 = L11_1.script_args
  L11_1 = L11_1[1]
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.create_projectile
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_projectile = L9_1
end
L9_1 = titan
L9_1 = L9_1.skills
L9_1 = L9_1.TitanRock_pasv1
if L9_1 then
  L10_1 = L9_1.def
  L10_1 = L10_1.script_args
  L10_1 = L10_1[1]
  L10_1 = L10_1 * 0.01
  L11_1 = titan
  L12_1 = 1 - L10_1
  L11_1.pasv1_trigger = L12_1
  L11_1 = titan
  L11_1.pasv1_step = L10_1
  L11_1 = titan
  L12_1 = override_method
  L13_1 = titan
  L13_1 = L13_1.set_hp
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.set_hp = L12_1
end
if L9_1 or L8_1 then
  L10_1 = titan
  L11_1 = override_method
  L12_1 = titan
  L12_1 = L12_1.do_delay_damage
  L13_1 = L0_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.do_delay_damage = L11_1
end
L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanRock_atk
L11_1 = titan
L11_1 = L11_1.skills
L11_1 = L11_1.TitanRock_atk_support
if L11_1 then
  L12_1 = override_method
  L13_1 = L10_1.power
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L10_1.power = L12_1
  L12_1 = override_method
  L13_1 = L10_1.take_effect_on
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L10_1.take_effect_on = L12_1
end
L12_1 = titan
L12_1 = L12_1.skills
L12_1 = L12_1.TitanRock_ult_support
if L8_1 and L12_1 then
  L13_1 = override_method
  L14_1 = L8_1.power
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L8_1.power = L13_1
end
