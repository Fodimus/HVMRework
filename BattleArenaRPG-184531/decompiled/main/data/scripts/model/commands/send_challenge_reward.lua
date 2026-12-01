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
L5_1.league_id = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.place = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.challenge_id = L6_1
L6_1 = {}
L6_1.type = "number"
L6_1.optional = true
L5_1.member_place = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "send_challenge_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L5_1.user_relic = ".relic_sign.text"
L5_1.relic_guild = ".relic_sign.text"
L5_1.guild_relic = ".relic_sign.text"
L5_1.relic_user = ".relic_sign.text"
L5_1.guild_default_relic = ".relic_sign.text"
L5_1.guild_default_champion = ".relic_sign.text"
L5_1.user_default_relic = ".relic_sign.text"
L5_1.guild_full_relic = ".full_relic_sign.text"
L5_1.user_full_relic = ".full_relic_sign.text"

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = L3_1.challenges
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.challenge_id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "not found challenge"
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
    L4_2 = A0_2.args
    L4_2 = L4_2.member_place
    if not L4_2 then
      L4_2 = 0
    end
    L5_2 = L3_2.places
    L6_2 = A0_2.args
    L6_2 = L6_2.place
    L5_2 = L5_2[L6_2]
    if not L5_2 then
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "not found place"
      L6_2(L7_2)
      return
    end
    L6_2 = nil
    L7_2 = nil
    L8_2 = L2_2.play_hero_id
    if L8_2 then
      L8_2 = L2_2.play_hero_id
      L8_2 = #L8_2
      if 0 < L8_2 then
        L8_2 = L2_2.play_hero_id
        L9_2 = A0_2.args
        L9_2 = L9_2.league_id
        L9_2 = L8_2[L9_2]
        if not L9_2 then
          L9_2 = L8_2[1]
        end
        L6_2 = "challenge.reward_mail.play"
        L10_2 = L3_1
        L11_2 = L10_2
        L10_2 = L10_2.get_pet_with_stone
        L12_2 = L9_2
        L10_2 = L10_2(L11_2, L12_2)
        if L10_2 then
          L10_2 = L6_2
          L11_2 = ".pet"
          L6_2 = L10_2 .. L11_2
        end
        L10_2 = "#{item."
        L11_2 = tostring
        L12_2 = L9_2
        L11_2 = L11_2(L12_2)
        L12_2 = ".name}"
        L7_2 = L10_2 .. L11_2 .. L12_2
    end
    else
      L8_2 = A0_2.args
      L8_2 = L8_2.place
      if L8_2 == 1 then
        L6_2 = "challenge.reward_mail.first"
      else
        L8_2 = A0_2.args
        L8_2 = L8_2.place
        if L8_2 <= 3 then
          L6_2 = "challenge.reward_mail.top"
        else
          L6_2 = "challenge.reward_mail"
        end
      end
    end
    L8_2 = L6_2
    L9_2 = L2_2.rewards_name
    L9_2 = L5_1[L9_2]
    if not L9_2 then
      L9_2 = ".text"
    end
    L6_2 = L8_2 .. L9_2
    L8_2 = {}
    L9_2 = L2_1.mail_type
    L9_2 = L9_2.default
    L8_2.type = L9_2
    L8_2.title = "challenge.reward_mail.title"
    L8_2.text = L6_2
    L8_2.accept_action = "get_challenge_reward"
    L9_2 = {}
    L10_2 = A0_2.args
    L10_2 = L10_2.place
    L9_2.place = L10_2
    L10_2 = A0_2.args
    L10_2 = L10_2.league_id
    L9_2.league_id = L10_2
    L10_2 = A0_2.args
    L10_2 = L10_2.challenge_id
    L9_2.challenge_id = L10_2
    L9_2.button = "take"
    L9_2.hero_name = L7_2
    L8_2.text_params = L9_2
    L9_2 = L5_2.chest_id
    if L9_2 then
      L9_2 = L5_2.chest_id
      L9_2 = L9_2 ~= 0
    end
    L10_2 = nil
    if 0 < L4_2 then
      L11_2 = L5_2.chests_ids
      if L11_2 then
        L11_2 = L8_2.text_params
        L11_2.member_place = L4_2
        L11_2 = L5_2.chests_ids
        L10_2 = L11_2[L4_2]
        if not L9_2 then
          L11_2 = L5_2.chests_ids
          L11_2 = L11_2[L4_2]
          L9_2 = L11_2 or L9_2
          if L11_2 then
            L11_2 = L5_2.chests_ids
            L11_2 = L11_2[L4_2]
            L9_2 = L11_2 ~= 0
          end
        end
      end
    end
    if not L9_2 then
      L8_2.text = "challenge.no_chest.text"
    else
      if L10_2 and L10_2 ~= 0 then
        L11_2 = L8_2.text_params
        L11_2.chest_id = L10_2
      end
      L11_2 = L8_2.text_params
      L11_2.chest_icon = "pairs"
    end
    L11_2 = {}
    L8_2.rewards = L11_2
    L11_2 = ipairs
    L12_2 = L5_2.rewards
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L8_2.rewards
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
      L16_2 = L15_2.type
      L17_2 = L2_1.reward_type
      L17_2 = L17_2.gems
      if L16_2 == L17_2 then
        L16_2 = L8_2.text_params
        L17_2 = L15_2.amount
        L16_2.amount = L17_2
      else
        L16_2 = L15_2.type
        L17_2 = L2_1.reward_type
        L17_2 = L17_2.relic_coins
        if L16_2 == L17_2 then
          L16_2 = L8_2.text_params
          L17_2 = L15_2.amount
          L16_2.relic_coins_amount = L17_2
        else
          L16_2 = L15_2.type
          L17_2 = L2_1.reward_type
          L17_2 = L17_2.skin_coins
          if L16_2 == L17_2 then
            L16_2 = L8_2.text_params
            L17_2 = L15_2.amount
            L16_2.skin_coins_amount = L17_2
          else
            L16_2 = L15_2.type
            L17_2 = L2_1.reward_type
            L17_2 = L17_2.pet_fragments
            if L16_2 == L17_2 then
              L16_2 = L8_2.text_params
              L17_2 = L15_2.amount
              L16_2.pet_fragments_amount = L17_2
            end
          end
        end
      end
    end
    L11_2 = L2_2.relic_skill
    if L11_2 then
      L11_2 = L2_2.relic_skill
      if L11_2 ~= 0 then
        L11_2 = L5_2.relic_quality
        if L11_2 then
          L11_2 = L5_2.relic_quality
          if L11_2 ~= 0 then
            L11_2 = L3_1
            L12_2 = L11_2
            L11_2 = L11_2.get_relic_def
            L13_2 = L2_2.relic_skill
            L14_2 = L5_2.relic_quality
            L15_2 = L5_2.relic_stars
            L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
            if L11_2 then
              L12_2 = require
              L13_2 = "model.relic_cube"
              L12_2 = L12_2(L13_2)
              L13_2 = table
              L13_2 = L13_2.insert
              L14_2 = L8_2.rewards
              L15_2 = {}
              L16_2 = L2_1.reward_type
              L16_2 = L16_2.relic
              L15_2.type = L16_2
              L16_2 = L11_2.id
              L15_2.id = L16_2
              L16_2 = L12_2.generate_tag
              L17_2 = A1_2.rand
              L18_2 = L11_2
              L16_2 = L16_2(L17_2, L18_2)
              L15_2.tag = L16_2
              L15_2.amount = 1
              L13_2(L14_2, L15_2)
            else
              L12_2 = log
              L12_2 = L12_2.error
              L13_2 = "not found relic"
              L12_2(L13_2)
            end
          end
        end
      end
    end
    L11_2 = A1_2.ds
    L11_2 = L11_2.inbox
    L12_2 = L11_2
    L11_2 = L11_2.add_mail
    L13_2 = L8_2
    L11_2(L12_2, L13_2)
  else
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[send_challenge_reward]"
    L6_2 = "old challenge, have no rewards"
    L7_2 = A0_2.args
    L7_2 = L7_2.challenge_id
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.challenge
  L5_2 = L4_2
  L4_2 = L4_2.send_reward
  L6_2 = A0_2.args
  L6_2 = L6_2.challenge_id
  L4_2(L5_2, L6_2)
end

L4_1.execute_impl = L6_1
return L4_1
