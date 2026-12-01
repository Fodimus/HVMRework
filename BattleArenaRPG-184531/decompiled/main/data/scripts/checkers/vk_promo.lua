local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.scene_manager"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = L0_1
L4_1 = L4_1(L5_1)
L4_1.name = "vk_promo"

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2._offers = L1_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.has_event
  L5_2 = A2_2
  L6_2 = "social_vk_promo_gift"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = A0_2._offers
    L5_2 = tonumber
    L6_2 = L3_2.promo_id
    L5_2 = L5_2(L6_2)
    L4_2[L5_2] = true
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "triggered vk bonus:"
    L6_2 = L3_2.promo_id
    L4_2(L5_2, L6_2)
    A0_2.triggered = true
    return
  end
  L4_2 = A0_2._checked
  if L4_2 then
    return
  end
  L4_2 = require
  L5_2 = "client.social"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.platform
  if L5_2 ~= "vk" then
    L5_2 = L4_2.platform
    if L5_2 ~= "vk_fx" then
      A0_2._checked = true
      return
    end
  end
  L6_2 = A1_2
  L5_2 = A1_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.model
  L6_2 = L6_2.vk_promo_offers
  L7_2 = ipairs
  L8_2 = L2_1.mail_bonuses
  L8_2 = L8_2.by_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.social
    if L12_2 then
      L12_2 = L11_2.social
      if L12_2 == "vk" then
        L12_2 = L11_2.social_id
        if L12_2 then
          L13_2 = L6_2
          L12_2 = L6_2.check
          L14_2 = L5_2
          L15_2 = L11_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          if L12_2 then
            L12_2 = L4_2.check_promo
            L13_2 = L11_2.social_id
            L12_2(L13_2)
          end
        end
      end
    end
  end
  A0_2._checked = true
end

L4_1.process = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = MyGUI
  L1_2 = L1_2.InputManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.getTopModalWidget
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = require
  L2_2 = "client.context"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.instance
  L3_2 = require
  L4_2 = "client.social"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "model.commands"
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2.model
  L6_2 = L6_2.vk_promo_offers
  L7_2 = ipairs
  L8_2 = L2_1.mail_bonuses
  L8_2 = L8_2.by_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.social
    if L12_2 then
      L12_2 = L11_2.social
      if L12_2 == "vk" then
        L12_2 = L11_2.social_id
        if L12_2 then
          L12_2 = pairs
          L13_2 = A0_2._offers
          L12_2, L13_2, L14_2 = L12_2(L13_2)
          for L15_2, L16_2 in L12_2, L13_2, L14_2 do
            L17_2 = log
            L17_2 = L17_2.info
            L18_2 = "found triggered bonus:"
            L19_2 = L11_2.social_id
            L17_2(L18_2, L19_2)
            L17_2 = L11_2.social_id
            if L15_2 == L17_2 then
              L18_2 = L6_2
              L17_2 = L6_2.check
              L19_2 = L5_2
              L20_2 = L11_2
              L17_2 = L17_2(L18_2, L19_2, L20_2)
              if L17_2 then
                L17_2 = log
                L17_2 = L17_2.info
                L18_2 = "apply triggered bonus:"
                L19_2 = L11_2.social_id
                L17_2(L18_2, L19_2)
                L18_2 = L2_2
                L17_2 = L2_2.execute
                L19_2 = L4_2.give_bonus
                L20_2 = {}
                L21_2 = L11_2.id
                L20_2.bonus_id = L21_2
                L19_2, L20_2, L21_2 = L19_2(L20_2)
                L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
                if L17_2 then
                  L17_2 = L3_2.accept_promo
                  L18_2 = L11_2.social_id
                  L17_2(L18_2)
                end
              end
            end
          end
        end
      end
    end
  end
  L7_2 = {}
  A0_2._offers = L7_2
  L7_2 = L4_1.baseclass
  L7_2 = L7_2.present
  L8_2 = A0_2
  L7_2(L8_2)
end

L4_1.present = L5_1
return L4_1
