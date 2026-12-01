local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.attack
  L1_2.max = 0
  L1_2 = A0_2.attack
  L1_2.attacks = 0
  L1_2 = A0_2.attack
  L1_2.phase = 0
  L1_2 = A0_2.attack
  L1_2.add_max = 0
  L1_2 = A0_2.attack
  L1_2.add = 0
end

L4_1.on_event_start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.clanwar_road
  L3_2 = L2_2
  L2_2 = L2_2.get_my_rewards
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.clanwar_road
  L4_2 = L3_2
  L3_2 = L3_2.get_my_pass_rewards
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2[1]
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.send_clanwar_road_message
    L6_2 = A1_2
    L7_2 = L2_2
    L8_2 = false
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L4_2 = L3_2[1]
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.send_clanwar_road_message
    L6_2 = A1_2
    L7_2 = L3_2
    L8_2 = true
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.clanwar_road
  L5_2 = L4_2
  L4_2 = L4_2.reset_scores
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset
  L4_2(L5_2)
end

L4_1.on_guild_leave = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_season_id
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.clanwar_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  if L5_2 then
    L6_2 = {}
    L7_2 = L1_1.mail_type
    L7_2 = L7_2.default
    L6_2.type = L7_2
    L7_2 = {}
    L7_2.button = "take"
    L7_2.is_action = "clanwar"
    L7_2.season_id = L4_2
    if A3_2 then
      L8_2 = "clanwar_road_pass"
      if L8_2 then
        goto lbl_22
      end
    end
    L8_2 = "clanwar_road"
    ::lbl_22::
    L7_2.mechanics = L8_2
    L6_2.text_params = L7_2
    L6_2.title = "clanwar.leave.reward_mail_title"
    if A3_2 then
      L7_2 = "clanwar.leave.pass_reward_mail_text"
      if L7_2 then
        goto lbl_31
      end
    end
    L7_2 = "clanwar.leave.reward_mail_text"
    ::lbl_31::
    L6_2.text = L7_2
    L6_2.accept_action = "get_mail_reward"
    L7_2 = L5_2.to
    L6_2.remove_at = L7_2
    L7_2 = {}
    L6_2.rewards = L7_2
    L7_2 = ipairs
    L8_2 = A2_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L6_2.rewards
      L14_2 = {}
      L15_2 = L11_2.reward_type
      L14_2.type = L15_2
      L15_2 = L11_2.reward_id
      L14_2.id = L15_2
      L15_2 = L11_2.reward_amount
      L14_2.amount = L15_2
      L15_2 = L11_2.reward_tag
      L14_2.tag = L15_2
      L15_2 = L11_2.reward_variants
      L14_2.variants = L15_2
      L12_2(L13_2, L14_2)
      L12_2 = A0_2.root
      L12_2 = L12_2.clanwar_road
      L13_2 = L12_2
      L12_2 = L12_2.set_trophy_reward
      L14_2 = L11_2.id
      L12_2(L13_2, L14_2)
    end
    L7_2 = A1_2.ds
    L7_2 = L7_2.inbox
    L8_2 = L7_2
    L7_2 = L7_2.add_mail
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L4_1.send_clanwar_road_message = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.attack
  L1_2.max = 0
  L1_2 = A0_2.attack
  L1_2.attacks = 0
  L1_2 = A0_2.attack
  L1_2.phase = 0
end

L4_1.reset = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_clanwar_buffs
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.inventory
  L6_2 = L5_2
  L5_2 = L5_2.clean_clanwar_buff
  L5_2(L6_2)
  L5_2 = L4_2[1]
  if L5_2 then
    L5_2 = 0
    L6_2 = ipairs
    L7_2 = L4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.amount
      L5_2 = L5_2 + L11_2
    end
    L6_2 = L2_1.clanwar_settings
    L6_2 = L6_2.perk_compensation
    L6_2 = L5_2 * L6_2
    L7_2 = {}
    L8_2 = L1_1.mail_type
    L8_2 = L8_2.default
    L7_2.type = L8_2
    L8_2 = {}
    L8_2.button = "take"
    L8_2.is_action = "clanwar"
    L8_2.season_id = A2_2
    L7_2.text_params = L8_2
    L7_2.title = "clanwar.compensation_mail.title"
    L7_2.text = "clanwar.compensation_mail.text"
    L7_2.accept_action = "get_mail_reward"
    L8_2 = L2_1.clanwar_settings
    L8_2 = L8_2.rewards_letter_time
    L8_2 = A3_2 + L8_2
    L7_2.remove_at = L8_2
    L8_2 = {}
    L7_2.rewards = L8_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L7_2.rewards
    L10_2 = {}
    L11_2 = L1_1.reward_type
    L11_2 = L11_2.money
    L10_2.type = L11_2
    L10_2.amount = L6_2
    L8_2(L9_2, L10_2)
    L8_2 = A1_2.ds
    L8_2 = L8_2.inbox
    L9_2 = L8_2
    L8_2 = L8_2.add_mail
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L4_1.on_event_complete = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.get_unit_model
  L3_2 = A0_2.root
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L4_1.get_unit_model = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.root
  L2_2 = L2_2.clanwar_squad
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.dump
  return L2_2(L3_2)
end

L4_1.get_squad = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.reset
  L2_2(L3_2)
  L2_2 = A0_2.attack
  L2_2.max = A1_2
end

L4_1.save_attacks = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_unit_model
    L10_2 = L7_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L11_2 = L8_2
    L10_2 = L8_2.is_unlocked
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L8_2
      L10_2 = L8_2.dump
      L10_2 = L10_2(L11_2)
      L10_2.id = L7_2
      L10_2.type = L9_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L2_2
end

L4_1.dump_units = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.level
  L2_2 = L2_1.clanwar_settings
  L2_2 = L2_2.unit_min_level
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L4_1.is_hero_available = L5_1

function L5_1()
  local L0_2, L1_2
  L0_2 = L2_1.clanwar_settings
  L0_2 = L0_2.min_heroes_count
  return L0_2
end

L4_1.min_heroes_count = L5_1

function L5_1()
  local L0_2, L1_2
  L0_2 = L2_1.clanwar_settings
  L0_2 = L0_2.min_titans_count
  return L0_2
end

L4_1.min_titans_count = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = 0
  L5_2 = 1
  L6_2 = L1_1.clanwar_heroes_squads_count
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2[L8_2]
    if L9_2 then
      L10_2 = L9_2[1]
      if L10_2 then
        L10_2 = true
        L11_2 = 0
        L12_2 = ipairs
        L13_2 = L9_2
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L17_2 = L16_2.type
          L18_2 = L1_1.unit_type
          L18_2 = L18_2.hero
          if L17_2 == L18_2 then
            L11_2 = L11_2 + 1
            L17_2 = L3_1.is_premium
            L18_2 = L16_2.id
            L17_2 = L17_2(L18_2)
            if not L17_2 then
              L10_2 = nil
            end
          end
        end
        L12_2 = L4_1.min_heroes_count
        L12_2 = L12_2()
        if L11_2 < L12_2 then
          L12_2 = false
          return L12_2
        end
        if L10_2 then
          L3_2 = L3_2 + 1
        else
          L2_2 = L2_2 + 1
        end
      end
    end
  end
  L5_2 = L3_2 + L2_2
  if L5_2 < 1 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L3_2 + L2_2
  L6_2 = L1_1.clanwar_heroes_squads_count
  if L5_2 == L6_2 then
    L5_2 = L1_1.clanwar_legend_squads_count
    if L3_2 < L5_2 then
      L5_2 = false
      return L5_2
    end
  end
  L5_2 = L1_1.clanwar_heroes_squads_count
  L5_2 = L5_2 + 1
  L6_2 = L1_1.clanwar_squads_count
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2[L8_2]
    if L9_2 then
      L10_2 = L9_2[1]
      if L10_2 then
        L10_2 = 0
        L11_2 = ipairs
        L12_2 = L9_2
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = L15_2.type
          L17_2 = L1_1.unit_type
          L17_2 = L17_2.titan
          if L16_2 == L17_2 then
            L10_2 = L10_2 + 1
          end
        end
        L11_2 = L4_1.min_titans_count
        L11_2 = L11_2()
        if L10_2 < L11_2 then
          L11_2 = false
          return L11_2
        end
        L4_2 = L4_2 + 1
      end
    end
  end
  L5_2 = L1_1.clanwar_titans_squads_count
  if L4_2 > L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = true
  return L5_2
end

L4_1.check_clanwar_squads = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_attacks
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.attack
  L3_2 = L3_2.max
  L3_2 = L2_2 > L3_2
  return L3_2
end

L4_1.have_bonuse_attack = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.attack
  L1_2 = L1_2.max
  if L1_2 == 0 then
    L1_2 = 0
    return L1_2
  else
    L1_2 = A0_2.attack
    L1_2 = L1_2.max
    L2_2 = A0_2.attack
    L2_2 = L2_2.add_max
    L1_2 = L1_2 + L2_2
    return L1_2
  end
end

L4_1.get_max_attacks = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_max_attacks
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.attack
  L3_2 = L3_2.phase
  if A1_2 ~= L3_2 then
    return L2_2
  end
  L3_2 = A0_2.attack
  L3_2 = L3_2.attacks
  L3_2 = L2_2 - L3_2
  return L3_2
end

L4_1.get_attacks = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_attacks
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2 - 1
  if L4_2 < 0 then
    L4_2 = A2_2.throw
    L5_2 = "zero attacks"
    L4_2(L5_2)
  end
  L4_2 = A0_2.attack
  L4_2 = L4_2.phase
  if A1_2 ~= L4_2 then
    L4_2 = A0_2.attack
    L4_2.attacks = 0
  end
  L4_2 = A0_2.attack
  L4_2.phase = A1_2
  L4_2 = A0_2.attack
  L5_2 = A0_2.attack
  L5_2 = L5_2.attacks
  L5_2 = L5_2 + 1
  L4_2.attacks = L5_2
  L5_2 = A2_2
  L4_2 = A2_2.emmit_quest_event
  L6_2 = "spend_clanwar_attack"
  L7_2 = {}
  L7_2.count = 1
  L4_2(L5_2, L6_2, L7_2)
end

L4_1.use_attack = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  if not A2_2 then
    L4_2 = false
    L5_2 = "wrong_phase"
    return L4_2, L5_2
  end
  L5_2 = A1_2
  L4_2 = A1_2.get_state
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.clanwar_zone_state
  L5_2 = L5_2.defended
  if L4_2 ~= L5_2 then
    L5_2 = L1_1.clanwar_zone_state
    L5_2 = L5_2.boss
    if L4_2 ~= L5_2 then
      L5_2 = false
      L6_2 = "state_"
      L7_2 = L1_1.clanwar_zone_state
      L7_2 = L7_2._tostring
      L7_2 = L7_2[L4_2]
      L6_2 = L6_2 .. L7_2
      return L5_2, L6_2
    end
  end
  L6_2 = A1_2
  L5_2 = A1_2.is_locked
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = false
    L6_2 = "locked"
    return L5_2, L6_2
  end
  L6_2 = A1_2
  L5_2 = A1_2.is_unlock_defend
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = false
    L6_2 = "lock_defend"
    return L5_2, L6_2
  end
  L5_2 = A0_2.attack
  L5_2 = L5_2.max
  if L5_2 == 0 then
    L5_2 = false
    L6_2 = "no_join"
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_attacks
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 < 1 then
    L6_2 = false
    L7_2 = "zero_attacks"
    return L6_2, L7_2
  end
  L6_2 = true
  return L6_2
end

L4_1.can_attack_zone = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = 0
  L4_2 = A0_2.root
  L4_2 = L4_2.inventory
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L4_2
    L10_2 = L4_2.subtract_clanwar_buff
    L12_2 = L9_2.id
    L13_2 = L9_2.l
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L9_2.l
    L3_2 = L3_2 + L10_2
  end
  L5_2 = L1_1.clanwar_max_perks
  if L3_2 > L5_2 then
    L5_2 = A2_2.throw
    L6_2 = "cant apply perk for attack, max"
    L5_2(L6_2)
  elseif 0 < L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.emmit_quest_event
    L7_2 = "spend_clanwar_perks"
    L8_2 = {}
    L8_2.count = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L4_1.spend_perks = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  L1_2 = L1_2.actions
  L1_2 = L1_2.clanwar
  L1_2 = L1_2.season_id
  return L1_2
end

L4_1.get_active_season_id = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = L2_1.clanwar_seasons
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L2_1.clanwar_seasons
    L6_2 = L6_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.from
    if A0_2 >= L7_2 then
      L1_2 = L6_2.id
      break
    end
  end
  return L1_2
end

L4_1.get_last_season_id = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_season_id
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.get_last_season_id
  L6_2 = A3_2
  L5_2 = L5_2(L6_2)
  if L4_2 ~= L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[clanwar] not active at: "
    L8_2 = A3_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = L2_1.clanwar_pass
  L7_2 = L7_2.by_donate_id
  L7_2 = L7_2[L6_2]
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = ipairs
  L9_2 = L7_2.rewards
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L1_1.extra_reward_type
    L14_2 = L14_2.gems
    if L13_2 == L14_2 then
      L13_2 = L12_2.amount
      if 0 < L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = {}
        L16_2 = L1_1.extra_reward_type
        L16_2 = L16_2.gems
        L15_2.type = L16_2
        L16_2 = A1_2.ds
        L16_2 = L16_2.user
        L17_2 = L16_2
        L16_2 = L16_2.get_vip_bonus_gems
        L18_2 = L12_2.amount
        L16_2 = L16_2(L17_2, L18_2)
        L15_2.amount = L16_2
        L13_2(L14_2, L15_2)
    end
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.rewards
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
end

L4_1.do_purchase = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season_id
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.get_last_season_id
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not (L2_2 and L3_2) or L2_2 ~= L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L2_1.clanwar_seasons
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L6_2 = L2_1.clanwar_settings
  L6_2 = L6_2.pass_donate_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  L6_2 = A0_2.root
  L6_2 = L6_2.donate
  L7_2 = L2_1.clanwar_settings
  L7_2 = L7_2.advanced_pass_donate_id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.last_purchased_at
  if 0 < L5_2 then
    L7_2 = L4_2.from
  end
  L7_2 = L5_2 >= L7_2
  return L7_2
end

L4_1.has_pass = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L2_1.clanwar_settings
  L2_2 = L2_2.advanced_pass_donate_id
  L3_2 = L2_1.clanwar_settings
  L3_2 = L3_2.pass_donate_id
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L4_1.get_donate_list = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season_id
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.get_last_season_id
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not (L2_2 and L3_2) or L2_2 ~= L3_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = L4_2.current_season
    if L5_2 then
      L5_2 = L4_2.current_season
      L5_2 = L5_2.id
      if L5_2 == L3_2 then
        L6_2 = A0_2
        L5_2 = A0_2.get_donate_list
        L5_2 = L5_2(L6_2)
        L6_2 = ipairs
        L7_2 = L5_2
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = A0_2.root
          L11_2 = L11_2.donate
          L11_2 = L11_2[L10_2]
          L11_2 = L11_2.last_purchased_at
          L12_2 = 0 < L11_2
          if L12_2 then
            return L10_2
          end
        end
      end
    end
  end
  L5_2 = nil
  return L5_2
end

L4_1.get_pass = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season_id
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.get_last_season_id
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.clanwar_seasons
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  if L4_2 and L2_2 == L3_2 then
    L5_2 = L2_1.clanwar_settings
    L5_2 = L5_2.pass_donate_id
    L6_2 = A0_2.root
    L6_2 = L6_2.donate
    L6_2 = L6_2[L5_2]
    L6_2 = L6_2.last_purchased_at
    L7_2 = 0 < L6_2
    return L7_2
  end
  L5_2 = false
  return L5_2
end

L4_1.have_common_pass = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "clanwar"
  L7_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = A2_2.amount
    if not L5_2 then
      L5_2 = 1
    end
    L6_2 = A3_2.assert
    L7_2 = A2_2.id
    L8_2 = "invalid clanwar_perk"
    L6_2(L7_2, L8_2)
    L6_2 = A3_2.assert
    L7_2 = 0 < L5_2
    L8_2 = "add negative clanwar_perk"
    L6_2(L7_2, L8_2)
    L6_2 = A1_2.ds
    L6_2 = L6_2.inventory
    L7_2 = L6_2
    L6_2 = L6_2.add_clanwar_buff
    L8_2 = A2_2.id
    L9_2 = A2_2.amount
    if not L9_2 then
      L9_2 = 1
    end
    L6_2(L7_2, L8_2, L9_2)
  end
end

L4_1.add_clanwar_buff = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.attack
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 0
  end
  L2_2.add_max = L3_2
end

L4_1.add_max_attack = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.attack
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 0
  end
  L2_2.add = L3_2
end

L4_1.add_attack_attemps = L5_1
return L4_1
