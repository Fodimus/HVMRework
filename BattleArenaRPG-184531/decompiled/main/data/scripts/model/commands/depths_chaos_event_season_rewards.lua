local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.season_id = L6_1
L6_1 = {}
L6_1.type = "number"
L6_1.optional = true
L5_1.league = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.place = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_event_season_rewards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.args
  L2_2 = L2_2.league
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = L3_1.depths_chaos_seasons
  L3_2 = L3_2.by_id
  L4_2 = A0_2.args
  L4_2 = L4_2.season_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = A1_2.ds
    L4_2 = L4_2.depths_chaos_event
    L5_2 = L4_2
    L4_2 = L4_2.get_def
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "not found depths chaos event season"
    L5_2(L6_2)
    return
  end
  L5_2 = L4_2.top_rewards
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.leagues
    L6_2 = L6_2.by_league
    L6_2 = L6_2[L2_2]
  end
  if L6_2 then
    L7_2 = L6_2.places
    L7_2 = #L7_2
    if L7_2 ~= 0 then
      goto lbl_42
    end
  end
  L7_2 = log
  L7_2 = L7_2.error
  L8_2 = "not found depths chaos event league rewards"
  L7_2(L8_2)
  do return end
  ::lbl_42::
  L7_2 = nil
  L8_2 = ipairs
  L9_2 = L6_2.places
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.place_from
    L14_2 = A0_2.args
    L14_2 = L14_2.place
    if L13_2 <= L14_2 then
      L13_2 = L12_2.place_to
      if L13_2 then
        L13_2 = A0_2.args
        L13_2 = L13_2.place
        L14_2 = L12_2.place_to
        if not (L13_2 <= L14_2) then
          goto lbl_62
        end
      end
      L7_2 = L12_2.rewards
      break
    end
    ::lbl_62::
  end
  L8_2 = {}
  L9_2 = L2_1.mail_type
  L9_2 = L9_2.default
  L8_2.type = L9_2
  L9_2 = A1_2.exec_time
  L8_2.created_at = L9_2
  L9_2 = {}
  L10_2 = A0_2.args
  L10_2 = L10_2.place
  L9_2.place = L10_2
  L9_2.league = L2_2
  L10_2 = A0_2.args
  L10_2 = L10_2.season_id
  L9_2.season_id = L10_2
  L9_2.is_action = "depths_chaos_event"
  L8_2.text_params = L9_2
  if L7_2 then
    L8_2.title = "depths_chaos_event.season_mail.title"
    L8_2.text = "depths_chaos_event.season.mail.reward_text"
    L8_2.accept_action = "get_mail_reward"
    L9_2 = L8_2.text_params
    L9_2.button = "take"
    L9_2 = L8_2.text_params
    L9_2.mechanics = "depths_chaos_event"
    L9_2 = {}
    L8_2.rewards = L9_2
    L9_2 = ipairs
    L10_2 = L7_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L8_2.rewards
      L16_2 = {}
      L17_2 = L13_2.type
      L16_2.type = L17_2
      L17_2 = L13_2.id
      L16_2.id = L17_2
      L17_2 = L13_2.amount
      L16_2.amount = L17_2
      L17_2 = L13_2.tag
      L16_2.tag = L17_2
      L17_2 = L13_2.variants
      L16_2.variants = L17_2
      L14_2(L15_2, L16_2)
    end
  else
    L8_2.title = "depths_chaos_event.season_mail_loose.title"
    L8_2.text = "depths_chaos_event.season.mail.text"
  end
  L9_2 = A1_2.ds
  L9_2 = L9_2.inbox
  L10_2 = L9_2
  L9_2 = L9_2.add_mail
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

L4_1.execute_impl = L5_1
return L4_1
