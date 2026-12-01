local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  if A2_2 then
    L3_2 = A2_2.attribs
    L3_2 = L3_2.HP
    if not L3_2 then
      L3_2 = 0
    end
    L5_2 = A1_2
    L4_2 = A1_2.get_arg
    L4_2 = L4_2(L5_2)
    L5_2 = L3_2 * L4_2
    L7_2 = A2_2
    L6_2 = A2_2.take_heal
    L8_2 = L5_2
    L9_2 = "hp"
    L10_2 = nil
    L11_2 = true
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_effect
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.heal_plus
    L8_2.def = L9_2
    L6_2(L7_2, L8_2)
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L6_2.config
    L8_2 = L6_2.config
    L8_2 = L8_2.hp_mod
    L8_2 = L8_2 + L2_2
    L7_2.hp_mod = L8_2
    L8_2 = L6_2
    L7_2 = L6_2.rebuild
    L7_2(L8_2)
    L6_2.hp_inited = nil
    L8_2 = L6_2
    L7_2 = L6_2.init_hp_mp_info
    L9_2 = true
    L7_2(L8_2, L9_2)
    L7_2 = L6_2.delegate
    if L7_2 then
      L7_2 = L6_2.delegate
      L8_2 = L7_2
      L7_2 = L7_2.reinit_bars
      L7_2(L8_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
end

L3_1 = clanwar_buff
L4_1 = override_method
L5_1 = clanwar_buff
L5_1 = L5_1.apply
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.apply = L4_1
L3_1 = clanwar_buff
L4_1 = override_method
L5_1 = clanwar_buff
L5_1 = L5_1.on_battle_start
L6_1 = L1_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.on_battle_start = L4_1
L3_1 = clanwar_buff
L4_1 = override_method
L5_1 = clanwar_buff
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
