local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = A0_2.taken_count
  L3_2 = L1_2.available_purchase_count
  L3_2 = L2_2 < L3_2
  return L3_2
end

L2_1.is_available = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = A0_2.taken_count
  L3_2 = L1_2.available_purchase_count
  L3_2 = L3_2 - L2_2
  return L3_2
end

L2_1.get_available_count = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A0_2
  L4_2 = A0_2.is_available
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "not available"
    L4_2(L5_2)
    return
  end
  L4_2 = A0_2.taken_count
  L4_2 = L4_2 + 1
  A0_2.taken_count = L4_2
  L4_2 = ipairs
  L5_2 = A0_2.def
  L5_2 = L5_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L0_1.extra_reward_type
    L10_2 = L10_2.red_envelope
    if L9_2 == L10_2 then
      L10_2 = A0_2
      L9_2 = A0_2.collect_red_envelope
      L11_2 = A1_2
      L12_2 = L8_2
      L13_2 = A2_2
      L9_2(L10_2, L11_2, L12_2, L13_2)
    else
      L9_2 = L8_2.type
      L10_2 = L0_1.extra_reward_type
      L10_2 = L10_2.rnd_clanwar_perk
      if L9_2 == L10_2 then
        L10_2 = A2_2
        L9_2 = A2_2.collect_random_clanwar_perk
        L11_2 = A1_2
        L12_2 = L8_2
        L13_2 = A2_2.rewards
        L9_2(L10_2, L11_2, L12_2, L13_2)
      else
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A2_2.rewards
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
end

L2_1.do_purchase = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "clanwar"
  L7_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = A1_2.exec_time
    L6_2 = L1_1.clanwar_settings
    L6_2 = L6_2.red_envelope_mail_lifetime
    L5_2 = L5_2 + L6_2
    L6_2 = L4_2.end_at
    if L5_2 > L6_2 then
      L5_2 = L4_2.end_at
    end
    L6_2 = {}
    L7_2 = L0_1.mail_type
    L7_2 = L7_2.default
    L6_2.type = L7_2
    L6_2.accept_action = "red_envelope_share"
    L7_2 = A1_2.exec_time
    L6_2.created_at = L7_2
    L6_2.remove_at = L5_2
    L7_2 = {}
    L7_2.chest_icon = "pairs"
    L8_2 = L0_1.red_envelope_type
    L8_2 = L8_2.rnd_clanwar_perk
    L7_2.red_envelope_type = L8_2
    L8_2 = A2_2.id
    L7_2.red_envelope_id = L8_2
    L7_2.button = "red_envelope.button_send"
    L8_2 = L4_2.end_at
    L7_2.red_envelope_expire = L8_2
    L6_2.text_params = L7_2
    L7_2 = A1_2.ds
    L7_2 = L7_2.inbox
    L8_2 = L7_2
    L7_2 = L7_2.add_mail
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L2_1.collect_red_envelope = L3_1
return L2_1
