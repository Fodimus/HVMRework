local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.drop_with_arena"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.league_id = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.place = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.action_id = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "send_guild_boss_group_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = L3_1.guild_boss
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.action_id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "not found action"
    L3_2(L4_2)
    return
  end
  L3_2 = L2_2.rewards
  L3_2 = L3_2.leagues
  L3_2 = L3_2.by_league
  L4_2 = A0_2.args
  L4_2 = L4_2.league_id
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "not found league"
    L4_2(L5_2)
    return
  end
  L4_2 = next
  L5_2 = L3_2.places
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L3_2.places
    L5_2 = A0_2.args
    L5_2 = L5_2.place
    L4_2 = L4_2[L5_2]
    if not L4_2 then
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "not found place"
      L5_2(L6_2)
      return
    end
    L5_2 = ""
    L6_2 = A0_2.args
    L6_2 = L6_2.place
    if L6_2 == 1 then
      L5_2 = "guild_boss.reward_mail.first.text"
    else
      L6_2 = A0_2.args
      L6_2 = L6_2.place
      if L6_2 <= 3 then
        L5_2 = "guild_boss.reward_mail.top.text"
      else
        L5_2 = "guild_boss.reward_mail.text"
      end
    end
    L6_2 = "get_legend_stone_mail_reward"
    L7_2 = {}
    L8_2 = A0_2.args
    L8_2 = L8_2.place
    L7_2.place = L8_2
    L8_2 = A0_2.args
    L8_2 = L8_2.league_id
    L7_2.league_id = L8_2
    L8_2 = A0_2.args
    L8_2 = L8_2.action_id
    L7_2.action_id = L8_2
    L7_2.mechanics = "guild_boss"
    L7_2.button = "take"
    L7_2.is_action = "guild_boss"
    L7_2.always_hide_reward = true
    L8_2 = {}
    L9_2 = L4_2.drop_type
    if L9_2 then
      L9_2 = L4_2.drop_amount
      if L9_2 then
        L9_2 = L4_2.drop_amount
        if 0 < L9_2 then
          L9_2 = L4_2.drop_type
          L10_2 = L2_1.drop_type
          L10_2 = L10_2.legend_soul_stone
          if L9_2 == L10_2 then
            L9_2 = A1_2.ds
            L9_2 = L9_2.user
            L9_2 = L9_2.pvp_arena
            L10_2 = L9_2
            L9_2 = L9_2.get_current_league
            L11_2 = A1_2.exec_time
            L9_2 = L9_2(L10_2, L11_2)
            L10_2 = 1
            L11_2 = L3_1.pvp_arena_leagues
            L11_2 = L11_2.by_id
            L11_2 = L11_2[L9_2]
            if L11_2 then
              L12_2 = L11_2.chest_level
              L10_2 = L12_2 or L10_2
              if not L12_2 then
              end
            end
            L12_2 = {}
            L12_2.probe = 100
            L13_2 = L4_2.drop_type
            L12_2.drop_type = L13_2
            L12_2.count = 1
            L13_2 = {}
            L14_2 = A1_2.rand
            L13_2.rand = L14_2
            L14_2 = A1_2.exec_time
            L13_2.at = L14_2
            L14_2 = L10_2 or L14_2
            if not (0 < L10_2) or not L10_2 then
              L14_2 = 1
            end
            L13_2.level = L14_2
            L14_2 = L4_1
            L15_2 = L13_2
            L14_2 = L14_2(L15_2)
            L16_2 = L14_2
            L15_2 = L14_2.generate
            L17_2 = L8_2
            L18_2 = L12_2
            L15_2(L16_2, L17_2, L18_2)
            L15_2 = L8_2[1]
            if L15_2 then
              L16_2 = L4_2.drop_amount
              L15_2.amount = L16_2
              L16_2 = L15_2.id
              L17_2 = "#{item."
              L18_2 = tostring
              L19_2 = L16_2
              L18_2 = L18_2(L19_2)
              L19_2 = ".name}"
              L17_2 = L17_2 .. L18_2 .. L19_2
              L7_2.hero_name = L17_2
            end
          end
        end
      end
    end
    L9_2 = {}
    L10_2 = L2_1.mail_type
    L10_2 = L10_2.default
    L9_2.type = L10_2
    L9_2.title = "guild_boss.reward_mail.title"
    L9_2.text = L5_2
    L9_2.accept_action = L6_2
    L9_2.text_params = L7_2
    L9_2.rewards = L8_2
    L10_2 = A1_2.ds
    L10_2 = L10_2.inbox
    L11_2 = L10_2
    L10_2 = L10_2.add_mail
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  else
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[send_guild_boss_group_reward]"
    L6_2 = "old action, have no rewards"
    L7_2 = A0_2.args
    L7_2 = L7_2.action_id
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.guild_boss
  L5_2 = L4_2
  L4_2 = L4_2.send_reward
  L6_2 = A0_2.args
  L6_2 = L6_2.action_id
  L4_2(L5_2, L6_2)
end

L5_1.execute_impl = L6_1
return L5_1
