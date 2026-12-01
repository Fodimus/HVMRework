local L0_242314 = require, "utils.common"
local L0_242314, L1_242315 = L0_242314("utils.common"), "utils.common"
L1_242315 = require
local L1_242315, L2_242316 = L1_242315("client.context"), "client.context"
L2_242316 = require
local L2_242316, L3_242317 = L2_242316("window.equality_arena.top_tab_base"), "window.equality_arena.top_tab_base"
L3_242317 = require
L3_242317 = L3_242317("model.defs")
local L4_242318 = L0_242314.class, L2_242316
local L4_242318, L5_242319 = L4_242318(L2_242316), L2_242316
L4_242318.name = "daily_top_tab"

function L5_242319(A0_242320, A1_242321)
  local L3_242322 = L4_242318.baseclass._init, A0_242320, A1_242321
  local L4_242323 = A0_242320, A1_242321, "ui/equality_arena/top_tab.layout"
  L3_242322(L4_242323, A1_242321, "ui/equality_arena/top_tab.layout")
  local L5_242324 = A1_242321
  A0_242320.element_layout = "ui/equality_arena/top_player_cell.layout"
end

L4_242318._init = L5_242319

function L5_242319(A0_242325, ...)
  L4_242318.baseclass.on_show(A0_242325)
  local L1_242326, L2_242327 = A0_242325.root.findWidget, A0_242325.root, "top_descr"
  local L1_242326, L3_242328 = L1_242326(L2_242327, "top_descr"), "top_descr"
  L2_242327 = TRSTR
  L2_242327 = L2_242327["eq_arena.daily_top.desc"]
  L1_242326.caption = L2_242327
end

L4_242318.on_show = L5_242319

function L5_242319(A0_242329)
  local L1_242330, L2_242331 = L1_242315.instance.equality_arena.get_daily_top, L1_242315.instance.equality_arena, A0_242329.season_id
  L1_242330, L2_242331 = L1_242330(L2_242331, A0_242329.season_id)
  if not L1_242330 then
    local L3_242332 = log.info, "not res in equality arena daily top"
    local L4_242333 = "not res in equality arena daily top", L2_242331.error
    L3_242332(L4_242333, L2_242331.error)
    local L5_242334 = L2_242331.error
    L3_242332 = nil
    return L3_242332
  end
  return L2_242331
end

L4_242318.get_top = L5_242319

function L5_242319(A0_242335, A1_242336)
  local L3_242337 = L1_242315.instance.model.equality_arena.get_daily_rewards, L1_242315.instance.model.equality_arena, A0_242335.season_id
  local L4_242338 = L1_242315.instance.model.equality_arena, A0_242335.season_id, A1_242336
  do return L3_242337(L4_242338, A0_242335.season_id, A1_242336) end
  local L5_242339 = A0_242335.season_id
end

L4_242318.get_rewards = L5_242319

function L5_242319(A0_242340, A1_242341)
  local L2_242342, L3_242343, L4_242344
  L2_242342 = A1_242341.equality_arena_daily_top
  L2_242342 = L2_242342 or {}
  L3_242343 = L2_242342.top100
  L4_242344 = L2_242342.top_excerpt
  return L3_242343, L4_242344
end

L4_242318.parse_top_data = L5_242319

function L5_242319(A0_242345)
  local L1_242346 = L1_242315.instance:server_time()
  local L2_242347, L3_242348 = L1_242315.instance.equality_arena.get_day_reset_lost_timer, L1_242315.instance.equality_arena, L1_242346
  local L2_242347, L4_242349 = L2_242347(L3_242348, L1_242346), L1_242346
  return L2_242347
end

L4_242318.get_lost_time = L5_242319

function L5_242319(A0_242350, A1_242351)
  local L2_242352, L3_242353 = A0_242350.window.show_popup, A0_242350.window, A1_242351
  local L4_242354 = A1_242351, TRSTR
  L2_242352(L3_242353, L4_242354, TRSTR["eq_arena.daily_top_timer_popup"])
  local L5_242355 = TRSTR["eq_arena.daily_top_timer_popup"]
end

L4_242318.on_timer_panel_MouseButtonClick = L5_242319

function L5_242319(A0_242356)
  local L1_242357, L2_242358, L3_242359
  L1_242357 = 100
  L2_242358 = L3_242317.eq_arena_seasons
  L2_242358 = L2_242358.by_id
  L3_242359 = A0_242356.season_id
  L2_242358 = L2_242358[L3_242359]
  if L2_242358 then
    L3_242359 = L2_242358.daily_top_rewards
    if L3_242359 then
      goto lbl_12
    end
  end
  L3_242359 = nil
  ::lbl_12::
  if L3_242359 then
    if L3_242359.list[#L3_242359.list].place_to then
      L1_242357 = L3_242359.list[#L3_242359.list].place_to
    elseif L3_242359.list[#L3_242359.list].place_from then
      L1_242357 = L3_242359.list[#L3_242359.list].place_from
    end
  end
  local L4_242360 = math.min, L1_242357
  local L5_242361 = L1_242357, 100
  do return L4_242360(L5_242361, 100) end
  local L6_242362 = 100
end

L4_242318.get_rewards_places = L5_242319

function L5_242319(A0_242363, A1_242364)
  return ""
end

L4_242318.get_fake_descr = L5_242319

function L5_242319(A0_242365)
  local L1_242366
  L1_242366 = TRSTR
  L1_242366 = L1_242366["eq_arena.rating_title"]
  return L1_242366
end

L4_242318.get_rating_caption = L5_242319

function L5_242319(A0_242367, A1_242368, A2_242369)
  local L3_242370 = A1_242368.findWidget, A1_242368, "rating_panel"
  L3_242370 = L3_242370(A1_242368, "rating_panel")
  local L4_242371 = L3_242370.findWidget, L3_242370, "user_rating_caption"
  L4_242371 = L4_242371(L3_242370, "user_rating_caption")
  local L5_242372 = L3_242370.findWidget, L3_242370, "user_rating"
  L5_242372 = L5_242372(L3_242370, "user_rating")
  local L6_242373 = A1_242368.findWidget, A1_242368, "season_rating_panel"
  L6_242373 = L6_242373(A1_242368, "season_rating_panel")
  local L7_242374, L8_242375 = A1_242368.findWidget, A1_242368, "reward_container"
  local L7_242374, L9_242376 = L7_242374(L8_242375, "reward_container"), "reward_container"
  L8_242375 = A2_242369.p
  L8_242375 = L8_242375 or 0
  L9_242376 = L3_242317.eq_arena_top_points
  L9_242376 = L9_242376.by_place
  L9_242376 = L9_242376[L8_242375]
  if L9_242376 then
    L6_242373.visible = true
    L6_242373:findWidget("user_rating_to_season").caption = "+" .. L9_242376.points
    L3_242370.position = MyGUI.IntPoint(L3_242370.left, 2)
    L3_242370.size = MyGUI.IntSize(L3_242370.width, 16)
    L4_242371.position = MyGUI.IntPoint(L4_242371.left, 2)
    L5_242372.position = MyGUI.IntPoint(L5_242372.left, 2)
    if A2_242369.is_fake then
      L7_242374.position = MyGUI.IntPoint(225, L7_242374.top)
      L6_242373.position = MyGUI.IntPoint(329, 10)
    else
      L6_242373.position = MyGUI.IntPoint(329, 18)
      L6_242373.size = MyGUI.IntSize(L6_242373.width, 16)
    end
  else
    L6_242373.visible = false
    L3_242370.position = MyGUI.IntPoint(L3_242370.left, 5)
    L3_242370.size = MyGUI.IntSize(L3_242370.width, 26)
    L4_242371.position = MyGUI.IntPoint(L4_242371.left, 7)
    local L10_242377 = MyGUI.IntPoint, L5_242372.left
    local L11_242378 = L5_242372.left, 7
    local L10_242377, L12_242379 = L10_242377(L11_242378, 7), 7
    L5_242372.position = L10_242377
  end
end

L4_242318.resize_rating = L5_242319
return L4_242318
