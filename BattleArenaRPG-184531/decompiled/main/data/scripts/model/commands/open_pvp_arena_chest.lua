local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
  L4_2 = "open_pvp_arena_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.chest_id = L7_1
L7_1 = {}
L7_1.type = "boolean"
L7_1.optional = true
L6_1.force = L7_1
L7_1 = {}
L7_1.type = "boolean"
L7_1.optional = true
L6_1.video_ad = L7_1
L7_1 = {}
L7_1.type = "boolean"
L7_1.optional = true
L6_1.privileges = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A0_2.args
  L2_2 = L2_2.chest_id
  if not (L2_2 < 1) then
    L2_2 = A0_2.args
    L2_2 = L2_2.chest_id
    L3_2 = L3_1.pvp_arena_chest_slots
    if not (L2_2 > L3_2) then
      goto lbl_15
    end
  end
  L2_2 = A0_2.throw
  L3_2 = "wrong slot"
  L2_2(L3_2)
  ::lbl_15::
  L2_2 = A1_2.ds
  L2_2 = L2_2.pvp_arena_chests
  L3_2 = A0_2.args
  L3_2 = L3_2.chest_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_state
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 0
  L5_2 = L3_1.pvp_arena_chest_state
  L5_2 = L5_2.opened
  if L3_2 == L5_2 then
    L4_2 = 0
  else
    L5_2 = L3_1.pvp_arena_chest_state
    L5_2 = L5_2.opening
    if L3_2 == L5_2 then
      L5_2 = A0_2.args
      L5_2 = L5_2.force
      if L5_2 then
        L5_2 = math
        L5_2 = L5_2.max
        L6_2 = 1
        L8_2 = L2_2
        L7_2 = L2_2.get_open_cost_at
        L9_2 = A1_2.exec_time
        L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2, L9_2)
        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
        L4_2 = L5_2
      else
        L5_2 = A0_2.args
        L5_2 = L5_2.video_ad
        if L5_2 then
        else
          L5_2 = A0_2.args
          L5_2 = L5_2.privileges
          if L5_2 then
          else
            L5_2 = A0_2.throw
            L6_2 = "wrong state"
            L7_2 = {}
            L8_2 = L3_1.pvp_arena_chest_state
            L8_2 = L8_2.opened
            L7_2.expected = L8_2
            L7_2.actual = L3_2
            L5_2(L6_2, L7_2)
          end
        end
      end
    else
      L5_2 = L3_1.pvp_arena_chest_state
      L5_2 = L5_2.closed
      if L3_2 == L5_2 then
        L5_2 = A0_2.args
        L5_2 = L5_2.force
        if L5_2 then
          L5_2 = math
          L5_2 = L5_2.max
          L6_2 = 1
          L8_2 = L2_2
          L7_2 = L2_2.get_open_cost
          L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
          L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
          L4_2 = L5_2
        else
          L5_2 = A0_2.args
          L5_2 = L5_2.video_ad
          if L5_2 then
          else
            L5_2 = A0_2.args
            L5_2 = L5_2.privileges
            if L5_2 then
            else
              L5_2 = A0_2.throw
              L6_2 = "wrong state"
              L7_2 = {}
              L8_2 = L3_1.pvp_arena_chest_state
              L8_2 = L8_2.opened
              L7_2.expected = L8_2
              L7_2.actual = L3_2
              L5_2(L6_2, L7_2)
            end
          end
        end
      else
        L5_2 = A0_2.throw
        L6_2 = "wrong state"
        L7_2 = {}
        L8_2 = L3_1.pvp_arena_chest_state
        L8_2 = L8_2.opened
        L7_2.expected = L8_2
        L7_2.actual = L3_2
        L5_2(L6_2, L7_2)
      end
    end
  end
  L5_2 = assert
  L6_2 = L2_1.pvp_arena_chest_types
  L6_2 = L6_2.by_id
  L7_2 = L2_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = "unknown chest id "
  L8_2 = tostring
  L9_2 = L2_2.id
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.level
  L7_2 = {}
  L8_2 = L5_2.chest_type_name
  L7_2.type = L8_2
  L7_2.level = L6_2
  L7_2.mechanics = "arena"
  L8_2 = L4_1.generate
  L9_2 = A1_2
  L10_2 = L7_2
  L11_2 = A0_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.pvp_arena_chests
  L10_2 = L9_2
  L9_2 = L9_2.update_states
  L11_2 = A1_2.exec_time
  L9_2(L10_2, L11_2)
  L10_2 = L2_2
  L9_2 = L2_2.clear
  L9_2(L10_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.pvp_arena_chests
  L10_2 = L9_2
  L9_2 = L9_2.start_if_needed
  L11_2 = A1_2.exec_time
  L12_2 = A0_2
  L9_2(L10_2, L11_2, L12_2)
  if L4_2 ~= 0 then
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.spend_gems
    L11_2 = L4_2
    L12_2 = A0_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L9_2 = L3_1.currency
  L9_2 = L9_2.gems
  A0_2.currency = L9_2
  A0_2.spent_currency = L4_2
  L9_2 = {}
  L10_2 = L5_2.chest_type_name
  L9_2.type = L10_2
  L9_2.level = L6_2
  A0_2.chest = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.add_chest_rewards
  L11_2 = A1_2
  L12_2 = L8_2
  L13_2 = L5_2.chest_type_name
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = A0_2
  L9_2 = A0_2.emmit_quest_event
  L11_2 = "event_pvp_arena_chest_open"
  L12_2 = {}
  L13_2 = L5_2.id
  L12_2.id = L13_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.stats
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L10_2 = L10_2.stats
  L10_2 = L10_2.open_arena_chest
  L10_2 = L10_2 + 1
  L9_2.open_arena_chest = L10_2
  L9_2 = A0_2.args
  L9_2 = L9_2.video_ad
  if L9_2 then
    L9_2 = A1_2.ds
    L9_2 = L9_2.video_ad
    L9_2 = L9_2.arena_chest
    L10_2 = L9_2
    L9_2 = L9_2.used
    L11_2 = A1_2.exec_time
    L12_2 = A0_2
    L9_2(L10_2, L11_2, L12_2)
  else
    L9_2 = A0_2.args
    L9_2 = L9_2.privileges
    if L9_2 then
      L9_2 = A1_2.ds
      L9_2 = L9_2.champion_privileges
      L10_2 = L9_2
      L9_2 = L9_2.use_privileges
      L11_2 = A1_2
      L12_2 = A0_2
      L13_2 = "arena_keys"
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  end
  L9_2 = A1_2.ds
  L9_2 = L9_2.actions
  L9_2 = L9_2.fortune_action
  L11_2 = L9_2
  L10_2 = L9_2.is_active_for_type
  L12_2 = "pvp_arena"
  L13_2 = A1_2.exec_time
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if L10_2 then
    L10_2 = A1_2.ds
    L10_2 = L10_2.fortune
    L11_2 = L10_2
    L10_2 = L10_2.get_reward_coins
    L12_2 = "pvp_arena"
    L13_2 = L5_2.chest_type_name
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 and 0 < L10_2 then
      L11_2 = A1_2.ds
      L11_2 = L11_2.fortune
      L12_2 = L11_2
      L11_2 = L11_2.have_pass
      L13_2 = A1_2.exec_time
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L12_2 = 2
        if L12_2 then
          goto lbl_234
        end
      end
      L12_2 = 1
      ::lbl_234::
      L13_2 = {}
      L14_2 = L3_1.reward_type
      L14_2 = L14_2.fortune_coins
      L13_2.type = L14_2
      L14_2 = L10_2 * L12_2
      L13_2.amount = L14_2
      L15_2 = A0_2
      L14_2 = A0_2.add_item
      L16_2 = A1_2
      L17_2 = L13_2
      L18_2 = {}
      L14_2(L15_2, L16_2, L17_2, L18_2)
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = A0_2.rewards
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
end

L5_1.execute_impl = L6_1
return L5_1
