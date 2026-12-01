local L0_135425, L7_135432 = require, "utils.common"
L0_135425 = L0_135425(L7_135432)
L7_135432 = require
local L7_135432, L2_135427 = L7_135432("model.commands.set_battle_result_base"), "model.commands.set_battle_result_base"
L2_135427 = require
local L2_135427, L3_135428 = L2_135427("model.defs"), "model.defs"
L3_135428 = require
local L3_135428, L4_135429 = L3_135428("model.constants"), "model.constants"
L4_135429 = require
L4_135429 = L4_135429("model.battle.pet")
local L5_135430 = L0_135425.class, L7_135432
local L5_135430, L6_135431 = L5_135430(L7_135432), L7_135432
L6_135431 = {}
L6_135431.battle_id = {type = "number"}
L6_135431.result_code = {
  type = "number",
  is_enum = "battle_result_code"
}
L6_135431.log = {type = "table"}
L5_135430.arguments_def = L6_135431

function L6_135431(A0_135433, A1_135434)
  local L3_135435 = L5_135430.baseclass._init, A0_135433, "set_equality_arena_battle_result"
  local L4_135436 = A0_135433, "set_equality_arena_battle_result", A1_135434
  L3_135435(L4_135436, "set_equality_arena_battle_result", A1_135434)
  local L5_135437 = "set_equality_arena_battle_result"
end

L5_135430._init = L6_135431

function L6_135431(A0_135438, A1_135439)
  local L8_135446 = A0_135438.verify_log_heroes, A0_135438, A1_135439
  L8_135446(A0_135438, A1_135439)
  L8_135446 = A0_135438.verify_log_enemies
  L8_135446(A0_135438, A1_135439)
  L8_135446 = A1_135439.ds
  L8_135446 = L8_135446.equality_arena
  if not A0_135438:check_battle(A1_135439) then
    L8_135446:clear_battle()
    A0_135438:process_arena_souls(A1_135439)
    return
  end
  local L3_135441 = L8_135446:get_current_rating()
  if A0_135438.args.result_code == L3_135428.battle_result_code.win then
    A0_135438:add_rewards(A1_135439)
    L8_135446:on_win_battle(A0_135438, A1_135439)
  elseif A0_135438.args.result_code == L3_135428.battle_result_code.lose then
    L8_135446:on_loose_battle(A0_135438, A1_135439)
  end
  L8_135446:clear_battle()
  A0_135438:process_arena_souls(A1_135439)
  local L4_135442, L5_135443 = L8_135446:get_active_season()
  local L6_135444, L7_135445 = L8_135446:get_current_rating(), L8_135446
  L7_135445 = {}
  L7_135445.season_id = L4_135442
  L7_135445.league = A0_135438.args.log.league
  L7_135445.rating = L6_135444
  L7_135445.rating_diff = L6_135444 - L3_135441
  L7_135445.prev_rating = L3_135441
  A0_135438.battle_result = L7_135445
end

L5_135430.execute_impl = L6_135431

function L6_135431(A0_135447, A1_135448)
  local L2_135449
  L2_135449 = A1_135448.ds
  local L2_135449, L7_135454 = L2_135449.equality_arena, nil
  L7_135454 = L2_135449.get_battle_id
  local L7_135454, L4_135451 = L7_135454(L2_135449), L2_135449
  L4_135451 = A0_135447.args
  L4_135451 = L4_135451.battle_id
  if L7_135454 ~= L4_135451 then
    L4_135451 = false
    return L4_135451
  end
  L4_135451 = L2_135449.battle
  L4_135451 = L4_135451.start_at
  local L5_135452, L6_135453 = L2_135449:get_active_season()
  if not L6_135453 or L4_135451 < L6_135453.from or L4_135451 > L6_135453.to then
    return false
  end
  return true
end

L5_135430.check_battle = L6_135431

function L6_135431(A0_135455, A1_135456)
  local L2_135457
  L2_135457 = {}
  A0_135455.rewards = L2_135457
  L2_135457 = A1_135456.ds
  L2_135457 = L2_135457.user
  L2_135457 = L2_135457.pvp_arena
  local L3_135458, L4_135459 = L2_135457.get_current_league, L2_135457, A1_135456.exec_time
  local L3_135458, L5_135460 = L3_135458(L4_135459, A1_135456.exec_time), A1_135456.exec_time
  L4_135459 = 0
  L5_135460 = L2_135427.pvp_arena_leagues
  L5_135460 = L5_135460.by_id
  L5_135460 = L5_135460[L3_135458]
  local L6_135461 = A1_135456.ds.pvp_arena_chests.has_empty_slot, A1_135456.ds.pvp_arena_chests, A1_135456.exec_time
  L6_135461 = L6_135461(A1_135456.ds.pvp_arena_chests, A1_135456.exec_time)
  if L6_135461 then
    L6_135461 = A1_135456.ds
    L6_135461 = L6_135461.user
    L6_135461 = L6_135461.stats
    L6_135461 = L6_135461.arena_chests
    L6_135461 = L6_135461 + 1
    A1_135456.ds.user.stats.arena_chests = L6_135461
    if not L2_135427.pvp_arena_settings.pvp_arena_first_chests[L6_135461] then
      if A1_135456.ds.bonus_cards:is_active("arena_chests") then
      else
      end
    end
    A0_135455.chest_reward_id = A1_135456.ds.pvp_arena_chests:generate_chest_type().id, assert(L2_135427.pvp_arena_chest_types.by_id[A1_135456.ds.pvp_arena_chests:generate_chest_type().id], "unknown chest def for pvp arena")
    if L5_135460 then
      L4_135459 = L5_135460.chest_level
    end
    A1_135456.ds.pvp_arena_chests:add_chest(A1_135456.ds.pvp_arena_chests:generate_chest_type().id, A1_135456.exec_time).level = L4_135459
    A0_135455.chest_index = tonumber(A1_135456.ds.pvp_arena_chests:add_chest(A1_135456.ds.pvp_arena_chests:generate_chest_type().id, A1_135456.exec_time).key)
    A0_135455.chest_level = L4_135459
    A0_135455.chest_league = L3_135458
    local L9_135464 = A1_135456.ds.pvp_arena_chests:generate_chest_type().id, A1_135456.ds.pvp_arena_chests:add_chest(A1_135456.ds.pvp_arena_chests:generate_chest_type().id, A1_135456.exec_time), A1_135456.ds.pvp_arena_chests.start_if_needed, A1_135456.ds.pvp_arena_chests, A1_135456.exec_time
  end
  L6_135461 = A1_135456.ds
  L6_135461 = L6_135461.equality_arena
  L9_135464 = L6_135461.get_current_league
  local L9_135464, L8_135463 = L9_135464(L6_135461), L6_135461
  L8_135463 = L2_135427.eq_arena_leagues
  L8_135463 = L8_135463.by_id
  L8_135463 = L8_135463[L9_135464]
  if L8_135463 and 0 < L8_135463.team_exp then
    local L10_135465, L11_135466 = {
      type = L3_135428.reward_type.exp,
      amount = L8_135463.team_exp
    }, A0_135455.add_reward, A0_135455, A1_135456
    local L12_135467 = A0_135455, A1_135456, L10_135465
    L11_135466(L12_135467, A1_135456, L10_135465)
    local L13_135468 = A1_135456
  end
end

L5_135430.add_rewards = L6_135431

function L6_135431(A0_135469, A1_135470)
  local L2_135471
  L2_135471 = A0_135469.args
  L2_135471 = L2_135471.log
  L2_135471 = L2_135471.player_souls
  if not L2_135471 then
    local L3_135472 = A0_135469.throw, "invalid log"
    L3_135472("invalid log")
  end
  if L2_135471 <= 0 then
    return
  end
  L3_135472 = A1_135470.ds
  L3_135472 = L3_135472.user
  L3_135472 = L3_135472.pvp_arena
  if L3_135472:is_chest_available_now(A1_135470.exec_time) then
    A0_135469.added_souls = L3_135472:get_souls() - L3_135472:get_souls()
  end
  local L4_135473, L5_135474 = A1_135470.ds.actions.guild_chest.is_active_for_me, A1_135470.ds.actions.guild_chest, A1_135470.exec_time
  L4_135473, L5_135474 = L4_135473(L5_135474, A1_135470.exec_time)
  if L4_135473 and L2_135471 ~= 0 then
    A0_135469.guild_chest_add_souls = {action_id = L5_135474, souls = L2_135471}
    A1_135470.ds.actions.guild_chest.souls = A1_135470.ds.actions.guild_chest.souls + L2_135471
  end
  A0_135469:emmit_quest_event("event_add_arena_souls", {count = L2_135471})
  A0_135469.add_stat_resources.souls = (A0_135469.add_stat_resources.souls or 0) + L2_135471
  local L6_135475, L7_135476 = A1_135470.ds.actions.get, A1_135470.ds.actions, "vk_tickets"
  L6_135475 = L6_135475(L7_135476, "vk_tickets", A1_135470.exec_time)
  L7_135476 = L6_135475.active
  if L7_135476 then
    L7_135476 = A0_135469.add_stat_resources
    L7_135476.vk_tickets = L2_135471
    L7_135476 = A1_135470.ds
    L7_135476 = L7_135476.actions
    L7_135476 = L7_135476.vk_tickets
    local L8_135477, L9_135478 = L7_135476.add_tikets, L7_135476, L2_135471
    local L10_135479 = L2_135471, A1_135470.exec_time
    L8_135477(L9_135478, L10_135479, A1_135470.exec_time)
    local L11_135480 = A1_135470.exec_time
  end
end

L5_135430.process_arena_souls = L6_135431

function L6_135431(A0_135481, A1_135482)
  local L2_135483
  L2_135483 = L2_135427.units
  local L2_135483, L5_135486 = L2_135483.by_id, nil
  L5_135486 = A1_135482.id
  L2_135483 = L2_135483[L5_135486]
  L5_135486 = L2_135483.unit_type
  if L5_135486 == L3_135428.unit_type.pet then
    L5_135486 = L4_135429
    return L5_135486(A1_135482)
  end
  L5_135486 = require
  local L5_135486, L4_135485 = L5_135486("model.battle.pvp_hero"), "model.battle.pvp_hero"
  L4_135485 = A0_135481.args
  L4_135485 = L4_135485.log
  L4_135485 = L4_135485.league
  local L6_135487 = L2_135427.eq_arena_leagues.by_id[L4_135485].hp_bonus, L5_135486, A1_135482
  local L7_135488 = L5_135486, A1_135482, {hp_mod = L6_135487}
  do return L7_135488(A1_135482, {hp_mod = L6_135487}) end
  local L8_135489 = A1_135482
end

L5_135430.get_battle_hero = L6_135431

function L6_135431(A0_135490, A1_135491)
  local L2_135492
  L2_135492 = L2_135427.units
  local L2_135492, L5_135495 = L2_135492.by_id, nil
  L5_135495 = A1_135491.id
  L2_135492 = L2_135492[L5_135495]
  L5_135495 = L2_135492.unit_type
  if L5_135495 == L3_135428.unit_type.pet then
    L5_135495 = L4_135429
    return L5_135495(A1_135491)
  end
  L5_135495 = require
  local L5_135495, L4_135494 = L5_135495("model.battle.pvp_hero"), "model.battle.pvp_hero"
  L4_135494 = A0_135490.args
  L4_135494 = L4_135494.log
  L4_135494 = L4_135494.league
  local L6_135496 = L2_135427.eq_arena_leagues.by_id[L4_135494].hp_bonus, L5_135495, A1_135491
  local L7_135497 = L5_135495, A1_135491, {hp_mod = L6_135496}
  do return L7_135497(A1_135491, {hp_mod = L6_135496}) end
  local L8_135498 = A1_135491
end

L5_135430.get_battle_enemy = L6_135431

function L6_135431(A0_135499, A1_135500, A2_135501)
  local L3_135502 = A2_135501:dump()
  local L5_135503 = A1_135500.ds.equality_arena.path_unit_proto, A1_135500.ds.equality_arena, L3_135502
  L5_135503(A1_135500.ds.equality_arena, L3_135502)
  local L6_135504 = A1_135500.ds.equality_arena
  return L3_135502
end

L5_135430.hero_dump = L6_135431
return L5_135430
