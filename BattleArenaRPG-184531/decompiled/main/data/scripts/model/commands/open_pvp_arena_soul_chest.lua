local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_pvp_arena_soul_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1
L6_1 = {}
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_souls
  L2_2 = L2_2(L3_2)
  if L2_2 < 10 then
    L3_2 = A0_2.throw
    L4_2 = "not enough souls"
    L3_2(L4_2)
  end
  L3_2 = A1_2.exec_time
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.is_chest_available_now
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "chest not available now"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L5_2 = L5_2.additional_soul_chests_opened
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L6_2 = L6_2.first_soul_chest_in_row_genereted_at
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = nil
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.pvp_arena
  L9_2 = L8_2
  L8_2 = L8_2.soul_chests_count
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.pvp_arena
  L10_2 = L9_2
  L9_2 = L9_2.additional_soul_chests_count
  L9_2 = L9_2(L10_2)
  if L8_2 ~= 0 then
    L5_2 = 0
    L10_2 = L3_1.soul_chests_in_row
    if L8_2 < L10_2 then
      L10_2 = L3_1.soul_chest_cd
      L7_2 = L6_2 + L10_2
    else
      L10_2 = L8_2 - 1
      L10_2 = L10_2 - 1
      L11_2 = L3_1.soul_chest_cd
      L10_2 = L10_2 * L11_2
      L7_2 = L3_2 - L10_2
    end
  elseif L9_2 > L5_2 then
    L5_2 = L5_2 + 1
    L7_2 = L6_2
  end
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L10_2 = L10_2.pvp_arena
  L11_2 = L10_2
  L10_2 = L10_2.set_first_soul_chest_in_row_genereted_at
  L12_2 = L7_2
  L10_2(L11_2, L12_2)
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L10_2 = L10_2.pvp_arena
  L11_2 = L10_2
  L10_2 = L10_2.set_additional_soul_chests_opened
  L12_2 = L5_2
  L10_2(L11_2, L12_2)
  L10_2 = A1_2.data_storage
  L11_2 = L10_2
  L10_2 = L10_2.subtract
  L12_2 = "user"
  L13_2 = "pvp_arena"
  L14_2 = "souls"
  L15_2 = L3_1.pvp_arena_chest_souls
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L10_2 = L10_2.pvp_arena
  L11_2 = L10_2
  L10_2 = L10_2.get_current_league
  L12_2 = A1_2.exec_time
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_1.pvp_arena_leagues
  L11_2 = L11_2.by_id
  L11_2 = L11_2[L10_2]
  L12_2 = 1
  if L11_2 then
    L13_2 = L11_2.chest_level
    if L13_2 then
      L12_2 = L11_2.chest_level
    end
  end
  L13_2 = {}
  L14_2 = L3_1.pvp_arena_souls_chest_type
  L13_2.type = L14_2
  L13_2.level = L12_2
  L13_2.mechanics = "arena"
  L13_2.submechanics = "soul"
  L14_2 = {}
  L15_2 = L3_1.pvp_arena_souls_chest_type
  L14_2.type = L15_2
  L14_2.level = L12_2
  A0_2.chest = L14_2
  L14_2 = L4_1.generate
  L15_2 = A1_2
  L16_2 = L13_2
  L17_2 = A0_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  L16_2 = A0_2
  L15_2 = A0_2.add_chest_rewards
  L17_2 = A1_2
  L18_2 = L14_2
  L19_2 = L3_1.pvp_arena_souls_chest_type
  L15_2(L16_2, L17_2, L18_2, L19_2)
  L16_2 = A0_2
  L15_2 = A0_2.emmit_quest_event
  L17_2 = "event_pvp_arena_chest_open"
  L18_2 = {}
  L18_2.id = 100000
  L15_2(L16_2, L17_2, L18_2)
  L15_2 = A1_2.ds
  L15_2 = L15_2.user
  L15_2 = L15_2.stats
  L16_2 = A1_2.ds
  L16_2 = L16_2.user
  L16_2 = L16_2.stats
  L16_2 = L16_2.open_arena_chest
  L16_2 = L16_2 + 1
  L15_2.open_arena_chest = L16_2
  L15_2 = A1_2.ds
  L15_2 = L15_2.actions
  L15_2 = L15_2.fortune_action
  L17_2 = L15_2
  L16_2 = L15_2.is_active_for_type
  L18_2 = "pvp_arena"
  L19_2 = A1_2.exec_time
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  if L16_2 then
    L16_2 = A1_2.ds
    L16_2 = L16_2.fortune
    L17_2 = L16_2
    L16_2 = L16_2.get_reward_coins
    L18_2 = "pvp_arena"
    L19_2 = L3_1.pvp_arena_souls_chest_type
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    if L16_2 and 0 < L16_2 then
      L17_2 = A1_2.ds
      L17_2 = L17_2.fortune
      L18_2 = L17_2
      L17_2 = L17_2.have_pass
      L19_2 = A1_2.exec_time
      L17_2 = L17_2(L18_2, L19_2)
      if L17_2 then
        L18_2 = 2
        if L18_2 then
          goto lbl_170
        end
      end
      L18_2 = 1
      ::lbl_170::
      L19_2 = {}
      L20_2 = L3_1.reward_type
      L20_2 = L20_2.fortune_coins
      L19_2.type = L20_2
      L20_2 = L16_2 * L18_2
      L19_2.amount = L20_2
      L21_2 = A0_2
      L20_2 = A0_2.add_item
      L22_2 = A1_2
      L23_2 = L19_2
      L24_2 = {}
      L20_2(L21_2, L22_2, L23_2, L24_2)
      L20_2 = table
      L20_2 = L20_2.insert
      L21_2 = A0_2.rewards
      L22_2 = L19_2
      L20_2(L21_2, L22_2)
    end
  end
end

L5_1.execute_impl = L6_1
return L5_1
