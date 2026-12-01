local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.donated_hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.shop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.need_guild_world = false
L6_1 = {}
L7_1 = {}
L7_1.type = "string"
L7_1.optional = true
L6_1.kicked_by = L7_1
L7_1 = {}
L7_1.type = "string"
L7_1.optional = true
L6_1.squad_name = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "leave_guild"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.ds
  L2_2 = L2_2.expedition
  L3_2 = L2_2
  L2_2 = L2_2.mark_not_member
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.mark_not_member = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.args
  L2_2 = L2_2.kicked_by
  L2_2 = L2_2 ~= nil
  L3_2 = A1_2.exec_time
  L4_2 = 0
  L5_2 = pairs
  L6_2 = A1_2.ds
  L6_2 = L6_2.donated_heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_valid
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.get_received_gold
      L10_2 = L10_2(L11_2)
      L10_2 = L4_2 + L10_2
      L12_2 = L9_2
      L11_2 = L9_2.get_protect_gold
      L13_2 = L3_2
      L11_2 = L11_2(L12_2, L13_2)
      L4_2 = L10_2 + L11_2
    end
  end
  L5_2 = A1_2.data_storage
  L6_2 = L5_2
  L5_2 = L5_2.remove_key
  L7_2 = "donated_heroes"
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.guild_expedition_heroes
  L6_2 = L5_2
  L5_2 = L5_2.clear_units
  L5_2(L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.guild_expedition_heroes
  L6_2 = L5_2
  L5_2 = L5_2.clear_mercenary
  L5_2(L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2.guild_donate = 0
  L5_2 = A1_2.ds
  L5_2 = L5_2.item_requests
  L6_2 = L5_2
  L5_2 = L5_2.clear_all_requests
  L5_2(L6_2)
  if L2_2 or 0 < L4_2 then
    L5_2 = {}
    L5_2.accept_action = "remove_mail"
    L5_2.created_at = L3_2
    if L2_2 then
      L5_2.text = "guild.mail.squad_kicked.text"
      L5_2.title = "guild.mail.squad_kicked.title"
      L5_2.sender = "guild.mail.squad_kicked.sender"
      L6_2 = L0_1.copy
      L7_2 = A0_2.args
      L6_2 = L6_2(L7_2)
      L5_2.text_params = L6_2
    else
      L5_2.title = "guild.mail.leave_hero_rewards.title"
      L5_2.text = "guild.mail.leave_hero_rewards.text"
    end
    if 0 < L4_2 then
      L6_2 = {}
      L7_2 = {}
      L7_2.amount = L4_2
      L8_2 = L2_1.reward_type
      L8_2 = L8_2.money
      L7_2.type = L8_2
      L6_2[1] = L7_2
      L5_2.rewards = L6_2
      L6_2 = L2_1.mail_type
      L6_2 = L6_2.hero_donation_reward
      L5_2.type = L6_2
      L5_2.accept_action = "get_mail_reward"
    else
      L6_2 = L2_1.mail_type
      L6_2 = L6_2.default
      L5_2.type = L6_2
    end
    L6_2 = A1_2.ds
    L6_2 = L6_2.inbox
    L7_2 = L6_2
    L6_2 = L6_2.add_mail
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_chest
  L5_2.souls = 0
  L5_2 = A1_2.ds
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_chest
  L6_2 = L5_2
  L5_2 = L5_2.is_active
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.actions
    L5_2 = L5_2.guild_chest
    L6_2 = L2_1.guild_chest_action_state
    L6_2 = L6_2.leave
    L5_2.action_state = L6_2
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_boss
  L5_2.souls = 0
  L5_2 = A1_2.ds
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_boss
  L6_2 = L5_2
  L5_2 = L5_2.is_active
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.actions
    L5_2 = L5_2.guild_boss
    L6_2 = L2_1.guild_chest_action_state
    L6_2 = L6_2.leave
    L5_2.action_state = L6_2
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2.guild_activity = 0
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L6_2 = A1_2.exec_time
  L5_2.guild_left_at = L6_2
  L5_2 = L4_1.foreach_shop
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L4_1.get_shop
    L10_2 = A1_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2.category
    if L10_2 ~= "expedition" then
      L10_2 = L9_2.category
      if L10_2 ~= "guild_expedition" then
        goto lbl_152
      end
    end
    L10_2 = A1_2.data_storage
    L11_2 = L10_2
    L10_2 = L10_2.remove_key
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
    ::lbl_152::
  end
  L5_2 = A1_2.guild
  L6_2 = L5_2
  L5_2 = L5_2.is_valid
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2.mark_not_member
    L6_2 = A1_2.guild
    L7_2 = A1_2.user_id
    L5_2(L6_2, L7_2)
    A0_2.need_guild_world = true
    L5_2 = A1_2.guild
    L5_2 = L5_2.ds
    L5_2 = L5_2.clanwar
    L6_2 = L5_2
    L5_2 = L5_2.on_guild_leave
    L7_2 = A1_2.user_id
    L8_2 = A1_2.exec_time
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.on_guild_leave
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.actions
  L5_2 = L5_2.festive_event
  L6_2 = L5_2
  L5_2 = L5_2.on_guild_leave
  L5_2(L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.depths_chaos_event
  L6_2 = L5_2
  L5_2 = L5_2.on_guild_leave
  L5_2(L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.inbox
  L6_2 = L5_2
  L5_2 = L5_2.clear_guild_mails
  L5_2(L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.guild_battle_pass
  L6_2 = L5_2
  L5_2 = L5_2.on_guild_left
  L5_2(L6_2)
end

L5_1.execute_impl = L6_1
return L5_1
