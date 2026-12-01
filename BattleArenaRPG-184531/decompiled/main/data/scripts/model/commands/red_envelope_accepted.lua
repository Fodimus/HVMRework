local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "id"
L6_1.table = "red_envelope"
L5_1.item_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "red_envelope_accepted"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.is_valid
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.throw
    L3_2 = "red_envelope_accepted failed: not in guild"
    L2_2(L3_2)
  end
  L2_2 = L3_1.red_envelope
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.item_id
  L2_2 = L2_2[L3_2]
  L3_2 = {}
  A0_2.rewards = L3_2
  L3_2 = L2_2.chest_id
  if L3_2 then
    L3_2 = A1_2.ds
    L3_2 = L3_2.pair_chests
    L4_2 = L2_2.chest_id
    L3_2 = L3_2[L4_2]
    L5_2 = L3_2
    L4_2 = L3_2.is_available_to_get_now
    L6_2 = A1_2.exec_time
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L6_2 = A0_2.throw
      L7_2 = "chest is not available: "
      L8_2 = L5_2
      L7_2 = L7_2 .. L8_2
      L6_2(L7_2)
    end
    L7_2 = L3_2
    L6_2 = L3_2.on_chest_got
    L8_2 = A1_2.exec_time
    L10_2 = L3_2
    L9_2 = L3_2.is_play_along
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    A0_2.force_checker = "chest_select"
  else
    L3_2 = ipairs
    L4_2 = L2_2.rewards
    if not L4_2 then
      L4_2 = {}
    end
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.type
      L9_2 = L2_1.extra_reward_type
      L9_2 = L9_2.rnd_clanwar_perk
      if L8_2 == L9_2 then
        L9_2 = A0_2
        L8_2 = A0_2.collect_random_clanwar_perk
        L10_2 = A1_2
        L11_2 = L7_2
        L12_2 = A0_2.rewards
        L8_2(L9_2, L10_2, L11_2, L12_2)
      else
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = A0_2.rewards
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L3_2 = ipairs
  L4_2 = A0_2.rewards
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.add_item
    L10_2 = A1_2
    L11_2 = L7_2
    L12_2 = {}
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
  L3_2 = ipairs
  L4_2 = A0_2.drop_clanwar_perk
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.emmit_stat_event
    L10_2 = "gain"
    L11_2 = {}
    L12_2 = "red_envelope"
    L11_2.k1 = "clanwar"
    L11_2.type = "clanwar_perk"
    L13_2 = L7_2.id
    L11_2.item = L13_2
    L13_2 = L7_2.amount
    L11_2.count = L13_2
    L13_2 = A1_2.ds
    L13_2 = L13_2.inventory
    L14_2 = L13_2
    L13_2 = L13_2.get_clanwar_buff_count
    L15_2 = L7_2.id
    L13_2 = L13_2(L14_2, L15_2)
    L11_2.value = L13_2
    L11_2[1] = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
