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
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "string"
L5_1.bonus_name = L6_1
L6_1 = {}
L6_1.type = "string"
L5_1.social = L6_1
L6_1 = {}
L6_1.type = "string"
L6_1.optional = true
L5_1.sender_name = L6_1
L6_1 = {}
L6_1.type = "string"
L6_1.optional = true
L5_1.sender_uid = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "give_social_gift"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L2_1.mail_bonuses
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.social
    if L8_2 then
      L8_2 = L7_2.social
      L9_2 = A0_2.args
      L9_2 = L9_2.social
      if L8_2 == L9_2 then
        L8_2 = L7_2.name
        L9_2 = A0_2.args
        L9_2 = L9_2.bonus_name
        if L8_2 == L9_2 then
          L2_2 = L7_2
          break
        end
      end
    end
  end
  if not L2_2 then
    L3_2 = A0_2.throw
    L4_2 = "unknown bonus"
    L3_2(L4_2)
  end
  L3_2 = ""
  L4_2 = A0_2.args
  L4_2 = L4_2.sender_name
  if L4_2 then
    L3_2 = ".with_sender"
  end
  L4_2 = {}
  L5_2 = "social_gift."
  L6_2 = L2_2.name
  L7_2 = ".title"
  L8_2 = L3_2
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2.title = L5_2
  L5_2 = L3_1.mail_type
  L5_2 = L5_2.default
  L4_2.type = L5_2
  L5_2 = "social_gift."
  L6_2 = L2_2.name
  L7_2 = ".text"
  L8_2 = L3_2
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2.text = L5_2
  L5_2 = A1_2.exec_time
  L4_2.created_at = L5_2
  L5_2 = A1_2.exec_time
  L6_2 = L2_1.settings
  L6_2 = L6_2.bonus_letter_time
  L5_2 = L5_2 + L6_2
  L4_2.remove_at = L5_2
  L4_2.accept_action = "accept_bonus"
  L5_2 = {}
  L6_2 = L2_2.id
  L5_2.bonus_id = L6_2
  L5_2.button = "take"
  L6_2 = A0_2.args
  L6_2 = L6_2.sender_name
  L5_2.sender_name = L6_2
  L4_2.text_params = L5_2
  L5_2 = L2_2.rewards
  if not L5_2 then
    L5_2 = {}
  end
  L4_2.rewards = L5_2
  L5_2 = L2_2.chest
  if L5_2 then
    L5_2 = L4_2.text_params
    L6_2 = L2_2.chest
    L6_2 = L6_2.type
    L5_2.chest_icon = L6_2
    L5_2 = L4_2.text_params
    L6_2 = L2_2.chest_amount
    L5_2.chest_amount = L6_2
  else
    L5_2 = L2_2.pair_chest
    if L5_2 then
      L5_2 = L4_2.text_params
      L5_2.chest_icon = "pairs"
    else
      L5_2 = ipairs
      L6_2 = L2_2.rewards
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L9_2.type
        L11_2 = L3_1.reward_type
        L11_2 = L11_2.item
        if L10_2 == L11_2 then
          L10_2 = L4_2.text_params
          L11_2 = L9_2.id
          L10_2.item_icon = L11_2
          break
        end
      end
    end
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.inbox
  L6_2 = L5_2
  L5_2 = L5_2.add_mail
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L4_1.execute_impl = L5_1
return L4_1
