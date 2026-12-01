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
L6_1.type = "id"
L6_1.table = "mail_bonuses"
L6_1.key = "id"
L5_1.bonus_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "give_bonus"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.mail_bonuses
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.bonus_id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.social
    if L3_2 == "vk" then
      L3_2 = A1_2.ds
      L3_2 = L3_2.vk_promo_offers
      L4_2 = L3_2
      L3_2 = L3_2.check
      L5_2 = A1_2.exec_time
      L6_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      if L3_2 then
        L3_2 = A1_2.ds
        L3_2 = L3_2.vk_promo_offers
        L4_2 = L3_2
        L3_2 = L3_2.accept
        L5_2 = A0_2.args
        L5_2 = L5_2.bonus_id
        L3_2(L4_2, L5_2)
      else
        return
      end
    end
  end
  L3_2 = {}
  L4_2 = "mail_bonus."
  L5_2 = L2_2.name
  L6_2 = ".title"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.title = L4_2
  L4_2 = L3_1.mail_type
  L4_2 = L4_2.default
  L3_2.type = L4_2
  L4_2 = "mail_bonus."
  L5_2 = L2_2.name
  L6_2 = ".text"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.text = L4_2
  L4_2 = A1_2.exec_time
  L3_2.created_at = L4_2
  L4_2 = A1_2.exec_time
  L5_2 = L2_1.settings
  L5_2 = L5_2.bonus_letter_time
  L4_2 = L4_2 + L5_2
  L3_2.remove_at = L4_2
  L3_2.accept_action = "accept_bonus"
  L4_2 = {}
  L5_2 = L2_2.id
  L4_2.bonus_id = L5_2
  L4_2.button = "take"
  L3_2.text_params = L4_2
  L4_2 = L2_2.rewards
  if not L4_2 then
    L4_2 = {}
  end
  L3_2.rewards = L4_2
  L4_2 = L2_2.chest
  if L4_2 then
    L4_2 = L3_2.text_params
    L5_2 = L2_2.chest
    L5_2 = L5_2.type
    L4_2.chest_icon = L5_2
    L4_2 = L3_2.text_params
    L5_2 = L2_2.chest_amount
    L4_2.chest_amount = L5_2
  else
    L4_2 = L2_2.pair_chest
    if L4_2 then
      L4_2 = L3_2.text_params
      L4_2.chest_icon = "pairs"
    else
      L4_2 = ipairs
      L5_2 = L2_2.rewards
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.type
        L10_2 = L3_1.reward_type
        L10_2 = L10_2.item
        if L9_2 == L10_2 then
          L9_2 = L3_2.text_params
          L10_2 = L8_2.id
          L9_2.item_icon = L10_2
          break
        end
      end
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.inbox
  L5_2 = L4_2
  L4_2 = L4_2.add_mail
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L4_1.execute_impl = L5_1
return L4_1
