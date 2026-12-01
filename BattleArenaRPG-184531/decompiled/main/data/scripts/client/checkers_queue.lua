local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  A0_2._checkers = L1_2
  L1_2 = {}
  A0_2._checkers_by_name = L1_2
  A0_2._locked = 0
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.team_levelup"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.new_hero"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.special_shop_open"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.pvp_arena_league_change"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.guild_join_request_accepted"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.new_mail"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.kicked_from_squad"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.update_user_score"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.app_review"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.chest_select"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.starter_pack"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.artifact"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.return_reward"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.vk_promo"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.trophy_road"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.quantum_converter_start"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.ag_gift"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.vk_gift"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.vk_stat"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.upgrade_new_hero"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.first_donate_bonus"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.offers_shop"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.unlock_skin"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.short_offers"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.skin_artifact"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.season_battle_offer"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.beginner_booster"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.waterfall"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.new_pet"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.rune_pack"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.start_offer"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.vip_cache"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.event_cache"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.money_box_newbie"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.return_bonus"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.eq_arena_league_change"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.new_titan"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.action_is_complete"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.military_missions_complete"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.hero_event_choose_buffs"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.legend_hero_offer"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.newbie_packs"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.twiste_choose"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.starter_bonus_card"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.titans_rune_pack"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.titans_spark_pack"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.register
  L3_2 = require
  L4_2 = "checkers.offer_return_chest"
  L3_2 = L3_2(L4_2)
  L3_2, L4_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2._checkers
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._checkers_by_name
  L3_2 = A1_2.name
  L2_2[L3_2] = A1_2
end

L2_1.register = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "checkers_queue:process"
  L5_2 = L0_1.tostring
  L6_2 = A2_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2 = ipairs
  L4_2 = A0_2._checkers
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.process
    L10_2 = A1_2
    L11_2 = A2_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = L7_2.triggered
    if L8_2 then
      L8_2 = log
      L8_2 = L8_2.info
      L9_2 = "checker"
      L10_2 = L7_2.name
      L11_2 = "triggered"
      L8_2(L9_2, L10_2, L11_2)
    else
    end
  end
end

L2_1.process = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2._checkers
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.load_state
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L2_1.load_state = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._locked
  L1_2 = L1_2 + 1
  A0_2._locked = L1_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "checkers_queue:lock"
  L3_2 = A0_2._locked
  L1_2(L2_2, L3_2)
end

L2_1.lock = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._locked
  if 0 < L1_2 then
    L1_2 = A0_2._locked
    L1_2 = L1_2 - 1
    A0_2._locked = L1_2
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = "checkers_queue:unlock"
    L3_2 = A0_2._locked
    L1_2(L2_2, L3_2)
  else
    A0_2._locked = 0
    L1_2 = log
    L1_2 = L1_2.error
    L2_2 = "checkers_queue:unlock unpaired"
    L1_2(L2_2)
  end
end

L2_1.unlock = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._locked
  if 0 < L1_2 then
    return
  end
  L1_2 = L1_1.is_active
  L1_2 = L1_2()
  if L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2._checkers
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.triggered
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "checkers_queue: present"
      L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.present
      L6_2(L7_2)
    end
  end
end

L2_1.present = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._checkers_by_name
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2.triggered
    if L3_2 then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "checkers_queue: force present"
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.lock
      L3_2(L4_2)
      L4_2 = L2_2
      L3_2 = L2_2.present
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.unlock
      L3_2(L4_2)
      L3_2 = true
      return L3_2
    end
  end
end

L2_1.force = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._checkers_by_name
  L2_2 = L2_2[A1_2]
  return L2_2
end

L2_1.get_checker = L3_1
return L2_1
