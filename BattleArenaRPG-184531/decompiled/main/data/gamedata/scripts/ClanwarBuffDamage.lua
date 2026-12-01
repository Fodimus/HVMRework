local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = nil
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = Constants
  L4_2 = L4_2.camp
  L4_2 = L4_2.left
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L1_2 = L5_2
    break
  end
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_arg
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.foreach_alive_unit
    L6_2 = A0_2
    L5_2 = A0_2.get_target_camp
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L6_2.attribs
      L7_2 = L7_2.HP
      if not L7_2 then
        L7_2 = 0
      end
      L8_2 = {}
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L8_2.field = "hp"
      L8_2.source = L1_2
      L9_2 = L7_2 * L2_2
      L8_2.amount = L9_2
      L10_2 = L6_2
      L9_2 = L6_2.take_damage
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
      L10_2 = L6_2
      L9_2 = L6_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.HeroMoonWitch_Sp3
      L11_2.def = L12_2
      L9_2(L10_2, L11_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.perk_def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[2]
  A1_2.buff_timer = L2_2
  L2_2 = A1_2.battle
  L2_2 = L2_2.time
  L3_2 = A1_2.buff_timer
  L2_2 = L2_2 - L3_2
  A1_2.next_apply = L2_2
  L2_2 = L0_1
  L3_2 = A1_2
  L2_2(L3_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.battle
  L2_2 = L2_2.time
  L3_2 = A1_2.next_apply
  if L2_2 <= L3_2 then
    L2_2 = A1_2.next_apply
    L3_2 = A1_2.buff_timer
    L2_2 = L2_2 - L3_2
    A1_2.next_apply = L2_2
    L2_2 = L0_1
    L3_2 = A1_2
    L2_2(L3_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroMoonWitch_Sp3
  L3_2(L4_2, L5_2)
end

L4_1 = clanwar_buff
L5_1 = override_method
L6_1 = clanwar_buff
L6_1 = L6_1.on_battle_start
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.on_battle_start = L5_1
L4_1 = clanwar_buff
L5_1 = override_method
L6_1 = clanwar_buff
L6_1 = L6_1.do_update_in_battle
L7_1 = L2_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.do_update_in_battle = L5_1
L4_1 = clanwar_buff
L5_1 = override_method
L6_1 = clanwar_buff
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
