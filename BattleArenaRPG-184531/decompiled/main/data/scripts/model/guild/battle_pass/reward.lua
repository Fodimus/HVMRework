local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.guild.battle_pass.safe"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.drop_with_arena"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.rune_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.relic_utils"
L8_1 = L8_1(L9_1)
L9_1 = L2_1.class
L9_1 = L9_1()

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L6_2 = A0_2
  L5_2 = A0_2.is_complete
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = false
    L6_2 = "competed"
    return L5_2, L6_2
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.guild_battle_pass
  L6_2 = L5_2
  L5_2 = L5_2.has_battle_pass
  L7_2 = A2_2.pass_level
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = false
    L6_2 = "need pass"
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.check_personal_progress
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.check_guild_progress
    L7_2 = A2_2
    L8_2 = A4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      goto lbl_33
    end
  end
  L5_2 = false
  L6_2 = "need progress"
  do return L5_2, L6_2 end
  ::lbl_33::
  L5_2 = true
  return L5_2
end

L9_1.can_take = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A1_2.personal_progress_target
  L3_2 = A2_2 >= L3_2
  return L3_2
end

L9_1.check_personal_progress = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A1_2.guild_progress_target
  L3_2 = A2_2 >= L3_2
  return L3_2
end

L9_1.check_guild_progress = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.exec_time
  A0_2.taken_at = L4_2
  L4_2 = A2_2.reward_type
  L5_2 = L1_1.extra_reward_type
  L5_2 = L5_2.red_envelope
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.collect_red_envelope
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  else
    L4_2 = A2_2.reward_type
    L5_2 = L1_1.extra_reward_type
    L5_2 = L5_2.pair_chest
    if L4_2 == L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.collect_pair_chest
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A3_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
    else
      L4_2 = A2_2.reward_type
      L5_2 = L1_1.reward_type
      L5_2 = L5_2.relic
      if L4_2 == L5_2 then
        L5_2 = A0_2
        L4_2 = A0_2.collect_relic
        L6_2 = A1_2
        L7_2 = A2_2
        L8_2 = A3_2
        L4_2(L5_2, L6_2, L7_2, L8_2)
      else
        L4_2 = A2_2.reward_type
        L5_2 = L1_1.reward_type
        L5_2 = L5_2.skin_rnd
        if L4_2 == L5_2 then
          L5_2 = A0_2
          L4_2 = A0_2.collect_random_skin
          L6_2 = A1_2
          L7_2 = A2_2
          L8_2 = A3_2
          L4_2(L5_2, L6_2, L7_2, L8_2)
        else
          L4_2 = A2_2.reward_chest
          if L4_2 then
            L4_2 = A2_2.reward_chest
            if L4_2 ~= "" then
              L5_2 = A0_2
              L4_2 = A0_2.collect_chest
              L6_2 = A1_2
              L7_2 = A2_2
              L8_2 = A3_2
              L4_2(L5_2, L6_2, L7_2, L8_2)
          end
          else
            L4_2 = A2_2.reward_tag
            if L4_2 == "safe" then
              L5_2 = A0_2
              L4_2 = A0_2.collect_safe
              L6_2 = A1_2
              L7_2 = A2_2
              L8_2 = A3_2
              L4_2(L5_2, L6_2, L7_2, L8_2)
            else
              L4_2 = A2_2.reward_type
              L5_2 = L1_1.extra_reward_type
              L5_2 = L5_2.perk
              if L4_2 == L5_2 then
                L5_2 = A0_2
                L4_2 = A0_2.collect_perk
                L6_2 = A1_2
                L7_2 = A2_2
                L8_2 = A3_2
                L4_2(L5_2, L6_2, L7_2, L8_2)
              else
                L4_2 = A2_2.reward_type
                L5_2 = L1_1.extra_reward_type
                L5_2 = L5_2.legend_soul_stone_rnd
                if L4_2 == L5_2 then
                  L5_2 = A0_2
                  L4_2 = A0_2.collect_legend_stone
                  L6_2 = A1_2
                  L7_2 = A2_2
                  L8_2 = A3_2
                  L4_2(L5_2, L6_2, L7_2, L8_2)
                else
                  L4_2 = A2_2.reward_type
                  L5_2 = L1_1.extra_reward_type
                  L5_2 = L5_2.rune_rnd
                  if L4_2 == L5_2 then
                    L5_2 = A0_2
                    L4_2 = A0_2.collect_rune_rnd
                    L6_2 = A1_2
                    L7_2 = A2_2
                    L8_2 = A3_2
                    L4_2(L5_2, L6_2, L7_2, L8_2)
                  else
                    L4_2 = A2_2.reward_type
                    L5_2 = L1_1.extra_reward_type
                    L5_2 = L5_2.battle_pass_unlock
                    if L4_2 == L5_2 then
                    else
                      L4_2 = A2_2.reward_type
                      L5_2 = L1_1.reward_type
                      L5_2 = L5_2.relic_rnd
                      if L4_2 == L5_2 then
                        L4_2 = L8_1.get_rnd_relic
                        L5_2 = A1_2
                        L6_2 = A2_2.reward_id
                        L4_2 = L4_2(L5_2, L6_2)
                        L5_2 = table
                        L5_2 = L5_2.insert
                        L6_2 = A3_2.rewards
                        L7_2 = {}
                        L8_2 = L1_1.reward_type
                        L8_2 = L8_2.relic
                        L7_2.type = L8_2
                        L8_2 = L4_2.id
                        L7_2.id = L8_2
                        L8_2 = A2_2.reward_amount
                        L7_2.amount = L8_2
                        L8_2 = L4_2.tag
                        L7_2.tag = L8_2
                        L5_2(L6_2, L7_2)
                      else
                        L4_2 = table
                        L4_2 = L4_2.insert
                        L5_2 = A3_2.rewards
                        L6_2 = {}
                        L7_2 = A2_2.reward_type
                        L6_2.type = L7_2
                        L7_2 = A2_2.reward_id
                        L6_2.id = L7_2
                        L7_2 = A2_2.reward_amount
                        L6_2.amount = L7_2
                        L7_2 = A2_2.reward_tag
                        L6_2.tag = L7_2
                        L4_2(L5_2, L6_2)
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end

L9_1.take = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.taken_at
  L1_2 = 0 < L1_2
  return L1_2
end

L9_1.is_complete = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L1_1.red_envelope_type
  L5_2 = A2_2.reward_tag
  L4_2 = L4_2[L5_2]
  L5_2 = {}
  L6_2 = L1_1.mail_type
  L6_2 = L6_2.default
  L5_2.type = L6_2
  L5_2.accept_action = "red_envelope_share"
  L6_2 = A1_2.exec_time
  L5_2.created_at = L6_2
  L6_2 = A1_2.exec_time
  L7_2 = L0_1.guild_bp_settings
  L7_2 = L7_2.red_envelope_mail_lifetime
  L6_2 = L6_2 + L7_2
  L5_2.remove_at = L6_2
  L6_2 = {}
  L6_2.chest_icon = "pairs"
  L6_2.red_envelope_type = L4_2
  L7_2 = A2_2.reward_id
  L6_2.red_envelope_id = L7_2
  L6_2.button = "red_envelope.button_send"
  L5_2.text_params = L6_2
  L6_2 = A1_2.ds
  L6_2 = L6_2.inbox
  L7_2 = L6_2
  L6_2 = L6_2.add_mail
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L9_1.collect_red_envelope = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.pair_chests
  L5_2 = A2_2.reward_id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.is_available_to_get_now
  L7_2 = A1_2.exec_time
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L7_2 = A3_2.throw
    L8_2 = "chest is not available: "
    L9_2 = L6_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
  end
  L8_2 = L4_2
  L7_2 = L4_2.on_chest_got
  L9_2 = A1_2.exec_time
  L11_2 = L4_2
  L10_2 = L4_2.is_play_along
  L10_2, L11_2 = L10_2(L11_2)
  L7_2(L8_2, L9_2, L10_2, L11_2)
  A3_2.force_checker = "chest_select"
end

L9_1.collect_pair_chest = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = nil
  L2_2 = A0_2.reward_tag
  if L2_2 then
    L2_2 = A0_2.reward_tag
    if L2_2 ~= "" then
      L1_2 = A0_2.reward_tag
    end
  end
  L2_2 = L1_2 or L2_2
  if not L1_2 then
    L2_2 = "any"
  end
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L0_1.relics
  L4_2 = L4_2.by_id
  L5_2 = A2_2.reward_id
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A3_2.rewards
    L7_2 = {}
    L8_2 = L1_1.reward_type
    L8_2 = L8_2.relic
    L7_2.type = L8_2
    L8_2 = L4_2.id
    L7_2.id = L8_2
    L8_2 = L10_1
    L9_2 = A2_2
    L8_2 = L8_2(L9_2)
    L7_2.tag = L8_2
    L7_2.amount = 1
    L5_2(L6_2, L7_2)
  end
end

L9_1.collect_relic = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L0_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = A3_2.chests
  if not L7_2 then
    L7_2 = {}
    A3_2.chests = L7_2
  end
  L7_2 = A3_2.chest_drop
  if not L7_2 then
    L7_2 = {}
    L8_2 = {}
    L7_2.rewards = L8_2
    A3_2.chest_drop = L7_2
  end
  L7_2 = 1
  L8_2 = A2_2.reward_amount
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = {}
    L12_2 = A2_2.reward_chest
    L11_2.type = L12_2
    L11_2.level = L5_2
    L11_2.mechanics = "guild_bp"
    L12_2 = L3_1.generate
    L13_2 = A1_2
    L14_2 = L11_2
    L15_2 = A3_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = ipairs
    L14_2 = L12_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A3_2.chest_drop
      L19_2 = L19_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A3_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
    L13_2 = {}
    L14_2 = A2_2.reward_chest
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.rewards = L12_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A3_2.chests
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
end

L9_1.collect_chest = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L4_1
  L5_2 = L4_2
  L4_2 = L4_2.collect_rewards
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = {}
    A3_2.safe_rewards = L5_2
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A3_2.safe_rewards
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A3_2.rewards
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

L9_1.collect_safe = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.get_rnd_skin
  L5_2 = A1_2
  L6_2 = A2_2.reward_id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  A3_2.random_skin = L5_2
  L5_2 = A3_2.random_skin
  L6_2 = A2_2.id
  L5_2[L6_2] = L4_2
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A3_2.rewards
  L7_2 = {}
  L8_2 = L1_1.reward_type
  L8_2 = L8_2.skin
  L7_2.type = L8_2
  L7_2.id = L4_2
  L8_2 = A2_2.reward_amount
  L7_2.amount = L8_2
  L5_2(L6_2, L7_2)
end

L9_1.collect_random_skin = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.guild_bp_perks
  L5_2 = L4_2
  L4_2 = L4_2.add
  L6_2 = L0_1.guild_bp_perks
  L6_2 = L6_2.by_id
  L7_2 = A2_2.reward_id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.name
  L4_2(L5_2, L6_2)
end

L9_1.collect_perk = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_chest_level
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1
  L6_2 = {}
  L7_2 = A1_2.rand
  L6_2.rand = L7_2
  L6_2.level = L4_2
  L7_2 = A1_2.exec_time
  L6_2.at = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A2_2.reward_variants
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L5_2
    L11_2 = L5_2.generate
    L13_2 = A3_2.rewards
    L14_2 = {}
    L15_2 = L1_1.drop_type
    L15_2 = L15_2.legend_soul_stone
    L14_2.drop_type = L15_2
    L15_2 = A2_2.reward_amount
    L14_2.count = L15_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

L9_1.collect_legend_stone = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A2_2.reward_tag
  L4_2 = L4_2(L5_2)
  L5_2 = L7_1.get_rnd_runes
  L6_2 = A1_2
  L7_2 = L4_2
  L8_2 = A2_2.reward_amount
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A3_2.rewards
    L13_2 = {}
    L14_2 = L1_1.reward_type
    L14_2 = L14_2.rune
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.level = 1
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L7_1.register_rnd_runes
  L7_2 = A3_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L9_1.collect_rune_rnd = L11_1
return L9_1
