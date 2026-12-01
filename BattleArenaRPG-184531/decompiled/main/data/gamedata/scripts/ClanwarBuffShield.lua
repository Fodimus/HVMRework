local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(...)
  local L0_2, L1_2
  L0_2 = false
  return L0_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.master
  if L2_2 then
    L2_2 = A1_2.master
    L2_2 = L2_2.effected_units
    if L2_2 then
      L2_2 = A1_2.master
      L2_2 = L2_2.effected_units
      L3_2 = A1_2.unit
      L2_2[L3_2] = A1_2
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.master
  if L2_2 then
    L2_2 = A1_2.master
    L2_2 = L2_2.effected_units
    if L2_2 then
      L2_2 = A1_2.master
      L2_2 = L2_2.effected_units
      L3_2 = A1_2.unit
      L2_2[L3_2] = nil
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.perk_def
  L3_2 = L3_2.buff_id
  if L3_2 then
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    if L4_2 then
      goto lbl_12
    end
  end
  L4_2 = nil
  ::lbl_12::
  if L4_2 then
    L5_2 = A1_2.attribs
    L5_2 = L5_2.HP
    if not L5_2 then
      L5_2 = 0
    end
    L6_2 = L5_2 * A2_2
    L7_2 = A0_2.effected_units
    L7_2 = L7_2[A1_2]
    if L7_2 then
      L8_2 = L7_2.shield
      L6_2 = L6_2 + L8_2
      L9_2 = A1_2
      L8_2 = A1_2.remove_buff
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L4_2
    L10_2 = {}
    L10_2.shield_value = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = A1_2
    L12_2 = nil
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L9_2.master = A0_2
    L10_2 = override_method
    L11_2 = L9_2.on_added
    L12_2 = L1_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_added = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_removed
    L12_2 = L2_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_removed = L10_2
    L10_2 = override_method
    L11_2 = L9_2.is_conflict_invulnerable
    L12_2 = L0_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.is_conflict_invulnerable = L10_2
    L10_2 = override_method
    L11_2 = L9_2.is_conflict_invincible
    L12_2 = L0_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.is_conflict_invincible = L10_2
    L11_2 = A1_2
    L10_2 = A1_2.add_buff
    L12_2 = L9_2
    L13_2 = nil
    L10_2(L11_2, L12_2, L13_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  if A2_2 then
    L3_2 = L3_1
    L4_2 = A1_2
    L5_2 = A2_2
    L7_2 = A1_2
    L6_2 = A1_2.get_arg
    L6_2, L7_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.perk_def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L2_2 = L2_2 * 0.01
  L3_2 = A1_2.multiply
  if not L3_2 then
    L3_2 = 1
  end
  L2_2 = L2_2 * L3_2
  L3_2 = A1_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L6_2 = A1_2
  L5_2 = A1_2.get_target_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L3_1
    L8_2 = A1_2
    L9_2 = L6_2
    L10_2 = L2_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L6_1 = clanwar_buff
L7_1 = override_method
L8_1 = clanwar_buff
L8_1 = L8_1.apply
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply = L7_1
L6_1 = clanwar_buff
L7_1 = override_method
L8_1 = clanwar_buff
L8_1 = L8_1.on_battle_start
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.on_battle_start = L7_1
L6_1 = clanwar_buff
L7_1 = {}
L6_1.effected_units = L7_1
