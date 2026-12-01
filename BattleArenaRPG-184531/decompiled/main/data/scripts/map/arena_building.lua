local L0_101244 = require, "utils.common"
local L0_101244, L1_101245 = L0_101244("utils.common"), "utils.common"
L1_101245 = require
local L1_101245, L2_101246 = L1_101245("map.game_building"), "map.game_building"
L2_101246 = require
local L2_101246, L3_101247 = L2_101246("client.context"), "client.context"
L3_101247 = require
L3_101247 = L3_101247("ui.string")
local L4_101248 = L0_101244.class, L1_101245
local L4_101248, L5_101249 = L4_101248(L1_101245), L1_101245

function L5_101249(A0_101250, A1_101251)
  A0_101250.have_new = A1_101251
  local L2_101252, L3_101253 = A0_101250.set_notification, A0_101250, A1_101251
  L2_101252(L3_101253, A1_101251)
  local L4_101254 = A1_101251
end

L4_101248.change_state = L5_101249

function L5_101249(A0_101255, ...)
  L4_101248.baseclass.update_visual(A0_101255)
  local L1_101256 = A0_101255:is_unlocked()
  if L1_101256 then
    local L4_101259 = L2_101246.instance, L2_101246.instance.model.user, L2_101246.instance:server_time(), L2_101246.instance.model.user.pvp_arena
    local L5_101260 = L2_101246.instance.model.user
    if L2_101246.instance.model.user.pvp_arena:get_current_league((L2_101246.instance:server_time())) > 0 then
      local L11_101266 = L2_101246.instance:server_time(), L2_101246.instance.model.user.pvp_arena:get_current_league((L2_101246.instance:server_time())), {
        L0_101244.format({
          TRSTR["building.arena.suffix_format1"],
          points = L3_101247.int_to_string(L5_101260.pvp_arena.rating)
        }),
        L0_101244.format({
          TRSTR["building.arena.suffix_format2"],
          level = L2_101246.instance.model.user.pvp_arena:get_current_league((L2_101246.instance:server_time()))
        })
      }, L0_101244.format, {
        TRSTR["building.arena.suffix_format1"],
        points = L3_101247.int_to_string(L5_101260.pvp_arena.rating)
      }, TRSTR["building.arena.suffix_format1"], L3_101247.int_to_string(L5_101260.pvp_arena.rating)
      repeat
        break -- pseudo-goto
      until true
    end
    local L7_101262 = L2_101246.instance.model.user.pvp_arena:get_current_league((L2_101246.instance:server_time()))
    local L8_101263, L9_101264 = L2_101246.instance.model.shop_arena, L4_101259.model.pvp_arena_chests:is_any_opened(L11_101266) or L2_101246.instance.model.user.pvp_arena:get_current_league((L2_101246.instance:server_time())) > 0 and L2_101246.instance.model.shop_arena:need_refresh(L11_101266), A0_101255.change_state, A0_101255, L4_101259.model.pvp_arena_chests:is_any_opened(L11_101266) or L2_101246.instance.model.user.pvp_arena:get_current_league((L2_101246.instance:server_time())) > 0 and L2_101246.instance.model.shop_arena:need_refresh(L11_101266)
    A0_101255:change_state(L4_101259.model.pvp_arena_chests:is_any_opened(L11_101266) or L2_101246.instance.model.user.pvp_arena:get_current_league((L2_101246.instance:server_time())) > 0 and L2_101246.instance.model.shop_arena:need_refresh(L11_101266))
    local L10_101265 = A0_101255.change_state
    repeat
      do break end -- pseudo-goto
      L5_101260 = A0_101255
      L4_101259 = A0_101255.hide_sublabels
      L4_101259(L5_101260)
    until true
  end
  L5_101260 = A0_101255
  L4_101259 = A0_101255.check_updated
  L4_101259(L5_101260)
end

L4_101248.update_visual = L5_101249

function L5_101249(A0_101267)
  local L1_101268, L2_101269 = A0_101267:is_unlocked(), A0_101267
  if not L1_101268 then
    return
  end
  L2_101269 = L2_101246.instance
  local L3_101270 = L2_101269:server_time()
  local L4_101271, L5_101272 = L2_101269.model.user.pvp_arena.get_current_league, L2_101269.model.user.pvp_arena, L3_101270
  L4_101271 = L4_101271(L5_101272, L3_101270)
  L5_101272 = L2_101246.instance
  L5_101272 = L5_101272.model
  L5_101272 = L5_101272.shop_arena
  local L6_101273 = L5_101272.need_refresh, L5_101272, L3_101270
  L6_101273 = L2_101269.model.pvp_arena_chests:is_any_opened(L3_101270) or 0 < L4_101271 and L6_101273(L5_101272, L3_101270)
  if A0_101267.have_new ~= L6_101273 then
    A0_101267:change_state(L6_101273)
  end
  if A0_101267._next_update and L3_101270 > A0_101267._next_update then
    A0_101267._next_update = nil
    if A0_101267._skeleton then
      local L7_101274 = L2_101269.model.actions.get, L2_101269.model.actions, "equality_arena"
      L7_101274 = L7_101274(L2_101269.model.actions, "equality_arena", L3_101270)
      if L7_101274.active then
        A0_101267._skeleton.controller:StartAnimation("Loop_2", 0)
      else
        local L8_101275, L9_101276 = A0_101267._skeleton.controller.StartAnimation, A0_101267._skeleton.controller, "Loop"
        local L10_101277 = "Loop", 0
        L8_101275(L9_101276, L10_101277, 0)
        local L11_101278 = 0
      end
    end
  end
end

L4_101248.check_update_state = L5_101249

function L5_101249(A0_101279)
  if A0_101279.map then
    local L3_101282 = A0_101279.map:block_building_click(A0_101279)
    if L3_101282 then
      return
    end
  end
  L3_101282 = A0_101279.is_unlocked
  local L3_101282, L2_101281 = L3_101282(A0_101279)
  if not L3_101282 then
  end
  if L2_101246.instance.equality_arena:try_show_arena_scene() then
    return
  end
  if A0_101279._def.on_click and L3_101282 then
    local L5_101284 = L3_101282(A0_101279)
    load(A0_101279._def.on_click)()
  end
end

L4_101248.on_click = L5_101249

function L5_101249(A0_101285)
  local L1_101286
  L1_101286 = L2_101246.instance
  local L2_101287 = L1_101286:server_time()
  local L3_101288, L4_101289 = L1_101286.model.actions.get, L1_101286.model.actions, "equality_arena"
  local L5_101290 = "equality_arena", L2_101287
  local L3_101288, L6_101291 = L3_101288(L4_101289, L5_101290, L2_101287), L2_101287
  L4_101289 = L3_101288.active
  if L4_101289 then
    L4_101289 = L3_101288.end_at
    A0_101285._next_update = L4_101289
  else
    L4_101289 = L3_101288.start_at
    A0_101285._next_update = L4_101289
  end
end

L4_101248.check_updated = L5_101249

function L5_101249(A0_101292)
  if A0_101292:is_unlocked() then
    local L1_101293 = L2_101246.instance:server_time()
    local L2_101294, L3_101295 = L2_101246.instance.model.actions.get, L2_101246.instance.model.actions, "equality_arena"
    local L4_101296 = "equality_arena", L1_101293
    local L2_101294, L5_101297 = L2_101294(L3_101295, L4_101296, L1_101293), L1_101293
    L3_101295 = L2_101294.active
    if L3_101295 then
      L3_101295 = {L4_101296}
      L4_101296 = "Loop_2"
      return L3_101295
    else
      repeat
        L3_101295 = {L4_101296}
        L4_101296 = "Loop"
        do return L3_101295 end
        do break end -- pseudo-goto
        L1_101293 = {L2_101294}
        L2_101294 = "Idle"
        return L1_101293
      until true
    end
  end
end

L4_101248.get_start_animations = L5_101249
return L4_101248
