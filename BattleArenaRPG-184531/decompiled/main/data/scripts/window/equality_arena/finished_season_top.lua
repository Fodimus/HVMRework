local L0_242380, L11_242391 = require, "utils.common"
L0_242380 = L0_242380(L11_242391)
L11_242391 = require
local L11_242391, L2_242382 = L11_242391("ui.busy_indicator"), "ui.busy_indicator"
L2_242382 = require
local L2_242382, L3_242383 = L2_242382("model.defs"), "model.defs"
L3_242383 = require
local L3_242383, L4_242384 = L3_242383("window.equality_arena.season_top_tab"), "window.equality_arena.season_top_tab"
L4_242384 = require
local L4_242384, L5_242385 = L4_242384("window.equality_arena.general_modal"), "window.equality_arena.general_modal"
L5_242385 = require
local L5_242385, L6_242386 = L5_242385("ui.rewards_info_popup"), "ui.rewards_info_popup"
L6_242386 = require
local L6_242386, L7_242387 = L6_242386("ui.anim.highlighter"), "ui.anim.highlighter"
L7_242387 = require
local L7_242387, L8_242388 = L7_242387("window.season_battle.reward_popup"), "window.season_battle.reward_popup"
L8_242388 = require
local L8_242388, L9_242389 = L8_242388("window.actions.event_sale.relic_rnd_reward_popup"), "window.actions.event_sale.relic_rnd_reward_popup"
L9_242389 = require
local L9_242389, L10_242390 = L9_242389("model.constants"), "model.constants"
L10_242390 = L0_242380.class
local L12_242392 = require("ui.modal_base")
L10_242390 = L10_242390(L12_242392, require("ui.modal_base"))
L10_242390.name = "eq_arena_finished_top"
L12_242392 = L3_242383.load_data
L10_242390.load_data = L12_242392
L12_242392 = L3_242383.get_top
L10_242390.get_top = L12_242392
L12_242392 = L3_242383.parse_top_data
L10_242390.parse_top_data = L12_242392
L12_242392 = L3_242383.parse_data
L10_242390.parse_data = L12_242392
L12_242392 = L3_242383.fill_data
L10_242390.fill_data = L12_242392
L12_242392 = L3_242383.add_fake_users
L10_242390.add_fake_users = L12_242392
L12_242392 = L3_242383.setup_header
L10_242390.setup_header = L12_242392
L12_242392 = L3_242383.setup_list
L10_242390.setup_list = L12_242392
L12_242392 = L3_242383.create_bottom_views
L10_242390.create_bottom_views = L12_242392
L12_242392 = L3_242383.on_element_click
L10_242390.on_element_click = L12_242392
L12_242392 = L3_242383.update_cell
L10_242390.update_cell = L12_242392
L12_242392 = L3_242383.fill_list_rewards
L10_242390.fill_list_rewards = L12_242392
L12_242392 = L3_242383.get_rewards
L10_242390.get_rewards = L12_242392
L12_242392 = L3_242383.fill_element_layout
L10_242390.fill_element_layout = L12_242392
L12_242392 = L3_242383.animate_self_find
L10_242390.animate_self_find = L12_242392
L12_242392 = L3_242383.get_rewards
L10_242390.get_rewards = L12_242392
L12_242392 = L3_242383.get_rating_caption
L10_242390.get_rating_caption = L12_242392
L12_242392 = L3_242383.resize_rating
L10_242390.resize_rating = L12_242392
L12_242392 = L3_242383.get_fake_descr
L10_242390.get_fake_descr = L12_242392
L12_242392 = L3_242383.update_header
L10_242390.update_header = L12_242392
L12_242392 = L4_242384.show_error_msg
L10_242390.show_error_msg = L12_242392

function L12_242392(A0_242393, A1_242394)
  local L2_242395 = L10_242390.baseclass._init, A0_242393
  L2_242395(A0_242393)
  local L3_242396 = A0_242393
  L2_242395 = param
  L2_242395 = L2_242395 or {}
  A0_242393.layout = "ui/equality_arena/finished_top.layout"
  A0_242393.self_index = -1
  A0_242393.self_place = "-"
  L3_242396 = {}
  A0_242393._bottom_players = L3_242396
  A0_242393.element_layout = "ui/equality_arena/top_player_cell.layout"
  A0_242393.season_id = A1_242394
  L3_242396 = L2_242382.eq_arena_seasons
  L3_242396 = L3_242396.by_id
  L3_242396 = L3_242396[A1_242394]
  A0_242393.season_def = L3_242396
  A0_242393.league = 1
end

L10_242390._init = L12_242392

function L12_242392(A0_242397)
  L10_242390.baseclass.on_show(A0_242397)
  A0_242397.root:findWidget("_Main").caption = TRSTR["tournament.top_tab.prev_season"]
  A0_242397.sb_popup = L7_242387(A0_242397.root, "eq_arena")
  A0_242397.relic_rnd_reward_popup = L8_242388(A0_242397.root, A0_242397, "eq_arena")
  local L3_242400 = L1_242381, A0_242397.root.findWidget, A0_242397.root, "busy"
  local L4_242401 = A0_242397.root:findWidget("busy")
  L3_242400 = L3_242400(L4_242401, A0_242397.root:findWidget("busy"))
  A0_242397.busy = L3_242400
  L4_242401 = A0_242397
  L3_242400 = A0_242397.setup_league_info
  L3_242400(L4_242401)
  L4_242401 = A0_242397
  L3_242400 = A0_242397.setup_header
  L3_242400(L4_242401)
  L4_242401 = A0_242397
  L3_242400 = A0_242397.fill_data
  L3_242400(L4_242401)
end

L10_242390.on_show = L12_242392

function L12_242392(A0_242402)
  if A0_242402._loading_thread then
    A0_242402.thread:RemoveThread(A0_242402._loading_thread)
    A0_242402._loading_thread = nil
  end
  A0_242402.elements = A0_242402.elements or {}
  A0_242402._loading_thread = Sandbox.LuaThread(function()
    A0_242402.busy:show()
    local L0_242406 = A0_242402:load_data()
    A0_242402.busy:hide()
    A0_242402._loading_thread = nil
    if not L0_242406 then
      A0_242402:show_error_msg(TRSTR["top.load_error.tournament_top_tab"])
    else
      A0_242402:setup_list()
      local L1_242407 = A0_242402.root.findWidget, A0_242402.root, "scroll_w"
      L1_242407 = L1_242407(A0_242402.root, "scroll_w")
      if L1_242407 then
        L1_242407:updateData()
      end
      A0_242402:on_data_loaded()
      local L2_242408, L3_242409 = A0_242402.on_data_loaded, A0_242402
    end
  end)
  local L1_242403, L2_242404 = A0_242402.thread.AddThread, A0_242402.thread, A0_242402._loading_thread
  L1_242403(L2_242404, A0_242402._loading_thread)
  local L3_242405 = A0_242402._loading_thread
end

L10_242390.fill_data = L12_242392

function L12_242392(A0_242410)
  if A0_242410.error_msg_popup then
    A0_242410.error_msg_popup:close()
  end
  A0_242410.sb_popup:close()
  A0_242410.relic_rnd_reward_popup:close()
  local L1_242411 = L10_242390.baseclass.on_close, A0_242410
  L1_242411(A0_242410)
  local L2_242412 = A0_242410
end

L10_242390.on_close = L12_242392

function L12_242392(A0_242413)
  A0_242413:update_header()
end

L10_242390.on_data_loaded = L12_242392

function L12_242392(A0_242414)
  local L1_242415 = "league_", A0_242414.league
  L1_242415 = L1_242415 .. A0_242414.league
  local L7_242421 = A0_242414.root:findWidget("league_icon"), application.resources.GetDelayedImage, application.resources, "gamedata/art/eq_arena/leagues/" .. L1_242415 .. ".nxi"
  L7_242421.image = application.resources:GetDelayedImage("gamedata/art/eq_arena/leagues/" .. L1_242415 .. ".nxi")
  L7_242421 = A0_242414.root
  L7_242421 = L7_242421.findWidget
  local L3_242417 = L7_242421, "league_name"
  L7_242421 = L7_242421(L3_242417, "league_name")
  L3_242417 = TRSTR
  local L4_242418 = "eq_arena.league.", A0_242414.league
  local L5_242419 = A0_242414.league, ".name"
  local L4_242418, L6_242420 = L4_242418 .. L5_242419 .. ".name", ".name"
  L3_242417 = L3_242417[L4_242418]
  L7_242421.caption = L3_242417
end

L10_242390.setup_league_info = L12_242392

function L12_242392(A0_242422, A1_242423, A2_242424)
  local L3_242425 = L5_242385.get_reward_info, A2_242424
  L3_242425 = L3_242425(A2_242424)
  if L3_242425 and L3_242425.title then
    if A2_242424.type == L9_242389.extra_reward_type.relic_rnd then
      A0_242422.relic_rnd_reward_popup:update_info(L3_242425)
      A0_242422.relic_rnd_reward_popup.root:show_on_widget(A1_242423)
    else
      A0_242422.sb_popup:update_info(L3_242425)
      local L4_242426 = A0_242422.sb_popup.root.show_on_widget, A0_242422.sb_popup.root, A1_242423
      L4_242426(A0_242422.sb_popup.root, A1_242423)
      local L6_242427 = A0_242422.sb_popup.root
    end
  end
end

L10_242390.on_reward_click = L12_242392

function L12_242392(A0_242428, ...)
  if A0_242428.self_index and A0_242428.self_index > 0 then
    A0_242428:animate_self_find()
  else
    local L1_242429, L2_242430 = A0_242428.show_error_msg, A0_242428, TRSTR
    L1_242429(L2_242430, TRSTR["top.you_isnt_in_top"])
    local L3_242431 = TRSTR["top.you_isnt_in_top"]
  end
end

L10_242390.on_find_MouseButtonClick = L12_242392

function L12_242392(A0_242432)
  local L2_242433 = L6_242386.animate_scroll_item, A0_242432, A0_242432.root
  local L3_242434 = A0_242432, A0_242432.root:findWidget("scroll_w"), A0_242432.self_index
  local L4_242435 = A0_242432.root:findWidget("scroll_w"), A0_242432.self_index, nil
  L2_242433(L3_242434, L4_242435, A0_242432.self_index, nil)
  local L5_242436 = A0_242432.self_index
end

L10_242390.animate_self_find = L12_242392

function L12_242392(A0_242437)
  return 0
end

L10_242390.get_rewards_places = L12_242392
return L10_242390
