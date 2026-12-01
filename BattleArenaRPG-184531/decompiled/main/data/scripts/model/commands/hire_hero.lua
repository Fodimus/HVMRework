local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.unit_utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.mercenary"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.hero"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L8_1 = {}
L9_1 = {}
L9_1.type = "table"
L8_1.hired_hero = L9_1
L9_1 = {}
L9_1.type = "string"
L8_1.uid = L9_1
L9_1 = {}
L9_1.type = "string"
L8_1.battle_type = L9_1
L9_1 = {}
L9_1.type = "table"
L8_1.text_params = L9_1
L7_1.arguments_def = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "hire_hero"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = L0_1.copy
  L3_2 = A0_2.args
  L3_2 = L3_2.hired_hero
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.normalize
  L4_2 = L2_2.id
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.get_team_power
  L5_2 = {}
  L6_2 = L3_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L2_2.power = L4_2
  L4_2 = A0_2.args
  L4_2 = L4_2.battle_type
  L5_2 = A1_2.ds
  L5_2 = L5_2.mercenaries
  L5_2 = L5_2[L4_2]
  if not L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "mercenary not supported for "
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = L5_1.price
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.check_area_unlock
  L9_2 = "guild"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "fail level requirements"
    L7_2(L8_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L7_2 = L7_2.team
  L7_2 = L7_2.level
  L8_2 = L4_1.settings
  L8_2 = L8_2.hire_level_diff
  L7_2 = L7_2 + L8_2
  L8_2 = L2_2.level
  if L7_2 < L8_2 then
    L7_2 = A0_2.throw
    L8_2 = "hero level is too high"
    L7_2(L8_2)
  end
  L8_2 = A1_2
  L7_2 = A1_2.get_begin_of_local_day
  L9_2 = L4_1.settings
  L9_2 = L9_2.day_reset
  if not L9_2 then
    L9_2 = 0
  end
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A1_2.ds
  L8_2 = L8_2.mercenaries
  L8_2 = L8_2.last_used_at
  L9_2 = A0_2.args
  L9_2 = L9_2.uid
  L9_2 = L8_2[L9_2]
  if L7_2 < L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "today already hire hero user "
    L11_2 = A0_2.args
    L11_2 = L11_2.uid
    L10_2 = L10_2 .. L11_2
    L9_2(L10_2)
  end
  L9_2 = {}
  L10_2 = pairs
  L11_2 = L8_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    if L14_2 < L7_2 then
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L9_2
      L17_2 = L13_2
      L15_2(L16_2, L17_2)
    end
  end
  L10_2 = ipairs
  L11_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L8_2[L14_2] = nil
  end
  L10_2 = A1_2.ds
  L10_2 = L10_2.mercenaries
  L10_2 = L10_2.last_used_at
  L11_2 = A0_2.args
  L11_2 = L11_2.uid
  L12_2 = A1_2.exec_time
  L10_2[L11_2] = L12_2
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L11_2 = L10_2
  L10_2 = L10_2.spend_gold
  L12_2 = L6_2
  L13_2 = A0_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = math
  L10_2 = L10_2.floor
  L11_2 = L4_1.settings
  L11_2 = L11_2.hire_price_owner_part_multiplier
  L11_2 = L6_2 * L11_2
  L10_2 = L10_2(L11_2)
  L12_2 = A0_2
  L11_2 = A0_2.add_delayed_action
  L13_2 = "create_message"
  L14_2 = A0_2.args
  L14_2 = L14_2.uid
  L15_2 = {}
  L16_2 = L3_1.mail_type
  L16_2 = L16_2.hero_donation_reward
  L15_2.type = L16_2
  L15_2.title = "mail.ally_used_hero.header"
  L15_2.text = "mail.ally_used_hero.descr"
  L16_2 = A0_2.args
  L16_2 = L16_2.text_params
  L15_2.text_params = L16_2
  L16_2 = A1_2.exec_time
  L15_2.created_at = L16_2
  L15_2.sender = "squad_sender"
  L15_2.accept_action = "get_mail_reward"
  L16_2 = A1_2.user_id
  L15_2.sender_id = L16_2
  L16_2 = A1_2.exec_time
  L16_2 = L16_2 + 259200
  L15_2.remove_at = L16_2
  L16_2 = {}
  L17_2 = {}
  L18_2 = L3_1.reward_type
  L18_2 = L18_2.money
  L17_2.type = L18_2
  L17_2.id = 0
  L17_2.amount = L10_2
  L16_2[1] = L17_2
  L15_2.rewards = L16_2
  L11_2(L12_2, L13_2, L14_2, L15_2)
  if L4_2 == "spaceport" then
    L11_2 = A1_2.ds
    L11_2 = L11_2.mercenaries
    L11_2 = L11_2.spaceport
    L11_2 = L11_2.id
    if L11_2 ~= 0 then
      L11_2 = A0_2.throw
      L12_2 = "hire second spaceport hero"
      L11_2(L12_2)
    end
  end
  L12_2 = L5_2
  L11_2 = L5_2.setup
  L13_2 = L2_2
  L11_2(L12_2, L13_2)
end

L7_1.execute_impl = L8_1
return L7_1
