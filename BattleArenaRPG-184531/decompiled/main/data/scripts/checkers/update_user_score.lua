local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.social"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = L0_1
L4_1 = L4_1(L5_1)
L4_1.name = "update_user_score"

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  A0_2._scores = L1_2
  L1_2 = {}
  A0_2._new_scores = L1_2
  L1_2 = {}
  A0_2._acievements = L1_2
  L1_2 = {}
  A0_2._new_achivements = L1_2
  L1_2 = {}
  A0_2._increment_achivements = L1_2
  L1_2 = {}
  A0_2._new_increment_achivements = L1_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = pairs
  L4_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    A1_2[L6_2] = L7_2
  end
end

L4_1.update_value = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2._scores
  L3_2 = L3_2[A1_2]
  if L3_2 then
    L3_2 = A0_2._scores
    L3_2 = L3_2[A1_2]
    if L3_2 == A2_2 then
      goto lbl_12
    end
  end
  L3_2 = A0_2._new_scores
  L3_2[A1_2] = A2_2
  goto lbl_14
  ::lbl_12::
  L3_2 = A0_2._new_scores
  L3_2[A1_2] = nil
  ::lbl_14::
end

L4_1.score = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.load_scores
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_value
  L4_2 = A0_2._scores
  L5_2 = A0_2._new_scores
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_achivements
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_value
  L4_2 = A0_2._acievements
  L5_2 = A0_2._new_achivements
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_value
  L4_2 = A0_2._increment_achivements
  L5_2 = A0_2._new_increment_achivements
  L2_2(L3_2, L4_2, L5_2)
end

L4_1.load_state = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.score
  L4_2 = "power"
  L5_2 = A1_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.power
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.score
  L4_2 = "guild_donate"
  L5_2 = A1_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.guild_donate
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.score
  L4_2 = "arena_wins"
  L5_2 = A1_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.arena_wins
  L2_2(L3_2, L4_2, L5_2)
end

L4_1.load_scores = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.load_scores
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = next
  L4_2 = A0_2._new_scores
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_1.SendScores
    L4_2 = A0_2._new_scores
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.update_value
      L5_2 = A0_2._scores
      L6_2 = A0_2._new_scores
      L3_2(L4_2, L5_2, L6_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.process_achievements
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L4_1.process = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.arena_souls
  return L2_2
end

L4_1.arena_souls = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.stages_complete
  return L2_2
end

L4_1.campaign_stages = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  return L2_2
end

L4_1.team_level = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.stages_complete_normal
  return L2_2
end

L4_1.campaign_normal = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.stages_complete_hard
  return L2_2
end

L4_1.campaign_hard = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.stages_complete_expert
  return L2_2
end

L4_1.campaign_expert = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.login_count
  return L2_2
end

L4_1.login_count = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.enchant_five_star
  return L2_2
end

L4_1.enchant_five_star = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.has_orange_relic
  return L2_2
end

L4_1.get_orange_relic = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.unlocked_heroes
  return L2_2
end

L4_1.unlock_hero = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.unlocked_pets
  return L2_2
end

L4_1.unlock_pet = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.unlocked_titans
  return L2_2
end

L4_1.unlock_titan = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.unlocked_legend_heroes
  return L2_2
end

L4_1.unlock_legend_hero = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.heroes_evolved
  return L2_2
end

L4_1.evolve_heroes = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.entered_guild
  return L2_2
end

L4_1.enter_guild = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.soul_stone_sent
  return L2_2
end

L4_1.send_soul_stone = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.arena_combat_complete
  return L2_2
end

L4_1.arena_combat = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.open_arena_chest
  return L2_2
end

L4_1.open_arena_chest = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.spend_gems
  return L2_2
end

L4_1.spend_gems = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.boss_souls
  return L2_2
end

L4_1.boss_souls = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.titans_chest_open
  return L2_2
end

L4_1.open_titans_chest = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.login_reward_collected
  return L2_2
end

L4_1.login_reward = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L2_1.platform
  L3_2 = "_id"
  L2_2 = L2_2 .. L3_2
  L3_2 = ipairs
  L4_2 = L3_1.achievements
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2[L2_2]
    L9_2 = A1_2.server_env
    if L9_2 then
      L9_2 = L2_2
      L10_2 = "_"
      L11_2 = A1_2.server_env
      L9_2 = L9_2 .. L10_2 .. L11_2
      L10_2 = L7_2[L9_2]
      if L10_2 then
        L10_2 = L7_2[L9_2]
        if L10_2 ~= "" then
          L8_2 = L7_2[L9_2]
        end
      end
    end
    if L8_2 and L8_2 ~= "" then
      L9_2 = L7_2.progress_type
      L9_2 = A0_2[L9_2]
      if L9_2 then
        L9_2 = L7_2.progress_type
        L9_2 = A0_2[L9_2]
        L10_2 = A0_2
        L11_2 = A1_2
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = L7_2.increment
        if L10_2 then
          L10_2 = math
          L10_2 = L10_2.min
          L11_2 = L9_2
          L12_2 = L7_2.progress_target
          L12_2 = L12_2 + 3
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = A0_2._increment_achivements
          L11_2 = L11_2[L8_2]
          if L11_2 then
            L11_2 = A0_2._increment_achivements
            L11_2 = L11_2[L8_2]
            if L11_2 == L10_2 then
              goto lbl_57
            end
          end
          L11_2 = A0_2._new_increment_achivements
          L11_2[L8_2] = L10_2
          goto lbl_84
          ::lbl_57::
          L11_2 = A0_2._new_increment_achivements
          L11_2[L8_2] = nil
        else
          L10_2 = math
          L10_2 = L10_2.min
          L11_2 = math
          L11_2 = L11_2.floor
          L12_2 = L9_2 + 0.01
          L12_2 = 100 * L12_2
          L13_2 = L7_2.progress_target
          L12_2 = L12_2 / L13_2
          L11_2 = L11_2(L12_2)
          L12_2 = 105
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = A0_2._acievements
          L11_2 = L11_2[L8_2]
          if L11_2 then
            L11_2 = A0_2._acievements
            L11_2 = L11_2[L8_2]
            if L11_2 == L10_2 then
              goto lbl_82
            end
          end
          L11_2 = A0_2._new_achivements
          L11_2[L8_2] = L10_2
          goto lbl_84
          ::lbl_82::
          L11_2 = A0_2._new_achivements
          L11_2[L8_2] = nil
        end
      end
    end
    ::lbl_84::
  end
end

L4_1.load_achivements = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.load_achivements
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = false
  L3_2 = next
  L4_2 = A0_2._new_achivements
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L2_2 = true
    L3_2 = L2_1.SendAchievements
    L4_2 = A0_2._new_achivements
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.update_value
      L5_2 = A0_2._acievements
      L6_2 = A0_2._new_achivements
      L3_2(L4_2, L5_2, L6_2)
    end
  end
  L3_2 = next
  L4_2 = A0_2._new_increment_achivements
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L2_2 = true
    L3_2 = L2_1.SendStepsAchievements
    L4_2 = A0_2._new_increment_achivements
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.update_value
      L5_2 = A0_2._increment_achivements
      L6_2 = A0_2._new_increment_achivements
      L3_2(L4_2, L5_2, L6_2)
    end
  end
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "not any achievement updated"
    L3_2(L4_2)
  end
end

L4_1.process_achievements = L5_1
return L4_1
