local L0_81466, L9_81475 = require, "utils.common"
L0_81466 = L0_81466(L9_81475)
L9_81475 = require
local L9_81475, L2_81468 = L9_81475("checkers.base"), "checkers.base"
L2_81468 = require
local L2_81468, L3_81469 = L2_81468("client.context"), "client.context"
L3_81469 = require
local L3_81469, L4_81470 = L3_81469("model.defs"), "model.defs"
L4_81470 = require
local L4_81470, L5_81471 = L4_81470("model.constants"), "model.constants"
L5_81471 = require
local L5_81471, L6_81472 = L5_81471("client.iap"), "client.iap"
L6_81472 = require
L6_81472 = L6_81472("ui.utils")
local L7_81473 = L0_81466.class, L9_81475
local L7_81473, L8_81474 = L7_81473(L9_81475), L9_81475
L7_81473.name = "legend_hero_offer"

function L8_81474(A0_81476, A1_81477)
  local L2_81478 = A0_81476.get_hero_id_reward, A0_81476, A1_81477
  L2_81478 = L2_81478(A0_81476, A1_81477)
  local L3_81479 = L3_81469.get_unit_icon, L3_81469, L2_81478
  local L3_81479, L6_81482 = L2_81478 and L3_81479(L3_81469, L2_81478, A1_81477), L3_81469
  L6_81482 = L6_81472.get_hero_offer_back
  local L6_81482, L5_81481 = L6_81482(L3_81479), L3_81479
  L6_81482 = L3_81479 and (L6_81482 or L3_81479)
  L5_81481 = {}
  L5_81481.backgrounds = {}
  L5_81481.ui_images = {
    "gamedata/art/common/offer_no_text.nxi"
  }
  L5_81481.hero_animations = {}
  L5_81481.hero_skelets = {}
  if L2_81478 and L3_81469.units.by_id[L2_81478] then
  end
  if L3_81479 then
    local L7_81483 = L2_81478 and L3_81469.units.by_id[L2_81478], table.insert, L5_81481.hero_animations
    local L8_81484 = table.insert, L5_81481.hero_animations, "/images/animations/legend_hero_"
    local L10_81486 = L5_81481.hero_animations, "/images/animations/legend_hero_", L3_81479, ".nxa"
    local L11_81487 = "/images/animations/legend_hero_" .. L3_81479 .. ".nxa"
    L8_81484(L10_81486, L11_81487)
  end
  return L5_81481
end

function L7_81473._init(A0_81488)
  local L1_81489
  A0_81488.triggered = false
end

function L7_81473.process(A0_81490, A1_81491, A2_81492)
  L7_81473.baseclass.process(A0_81490, A1_81491, A2_81492)
  local L3_81493 = A1_81491.instance:is_payments_available()
  if not L3_81493 then
    return
  end
  L3_81493 = A1_81491.model
  L3_81493 = L3_81493.actions
  L3_81493 = L3_81493.legend_hero_offer
  local L4_81494 = A1_81491:server_time()
  if not A0_81490.triggered and L3_81493:is_active(L4_81494) then
    local L5_81495 = A0_81490.has_event, A0_81490, A2_81492
    L5_81495 = L5_81495(A0_81490, A2_81492, "campaign_stage_complete")
    local L6_81496 = A1_81491.get_user_profile_data, A1_81491, "legend_hero_offer_checked_stages"
    L6_81496 = L6_81496(A1_81491, "legend_hero_offer_checked_stages")
    L6_81496 = L6_81496 or {}
    if not L6_81496.started_at or L6_81496.started_at ~= L3_81493.started_at then
      L6_81496.started_at = L3_81493.started_at
      L6_81496.stages = {}
      L6_81496.pvp_event = nil
      L6_81496.last_show_at = nil
    end
    if A1_81491.model.user.team.level >= 30 then
      if L6_81496.last_show_at == nil then
        L6_81496.last_show_at = L4_81494
        A0_81490.triggered = true
      end
    else
      L6_81496.stages = L6_81496.stages or {}
      if L5_81495 and L5_81495.stage_id and L0_81466.is_element_in_table(L3_81493:get_stages(), L5_81495.stage_id) and not L6_81496.stages[L5_81495.stage_id] and A1_81491.model.stages[L5_81495.stage_id].stars > 0 then
        L6_81496.stages[L5_81495.stage_id] = true
        A0_81490.triggered = true
      end
      if A0_81490:has_event(A2_81492, "event_pvp_arena_battle_end") and not L6_81496.pvp_event and A0_81490:has_event(A2_81492, "event_pvp_arena_battle_end").result == L4_81470.battle_result_code.lose then
        L6_81496.pvp_event = true
        A0_81490.triggered = true
      end
      if L4_81494 > (L6_81496.last_show_at or 0) + L3_81469.action_settings.legend_hero_offer_show_timer then
        L6_81496.last_show_at = L4_81494
        A0_81490.triggered = true
      end
    end
    if A0_81490.triggered then
      local L11_81501 = A1_81491.instance.start_preloading, A1_81491.instance, L7_81473.name, L8_81474, L3_81493, L4_81494
      local L12_81502 = A1_81491.instance
      L11_81501(L12_81502, L7_81473.name, L8_81474(L3_81493, L4_81494))
    end
    L12_81502 = A1_81491
    L11_81501 = A1_81491.set_user_profile_data
    local L9_81499 = "legend_hero_offer_checked_stages", L6_81496
    L11_81501(L12_81502, L9_81499, L6_81496)
    local L10_81500 = L6_81496
  end
end

function L7_81473.present(A0_81503)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  local L1_81504 = L5_81471.is_localized_price_loaded, L5_81471, L3_81469.donate
  L1_81504 = L1_81504(L5_81471, L3_81469.donate.by_type[L4_81470.donate_type.legend_hero_offer])
  if not L1_81504 then
    return
  end
  L1_81504 = L2_81468.instance
  if not L1_81504:check_loaded(L7_81473.name) then
    return
  end
  local L2_81505 = L7_81473.baseclass.present, A0_81503
  L2_81505(A0_81503)
  L2_81505 = L1_81504.model
  L2_81505 = L2_81505.actions
  L2_81505 = L2_81505.legend_hero_offer
  local L3_81506 = L2_81505:is_active(L1_81504:server_time())
  if L2_81505:is_active(L1_81504:server_time()) then
    L3_81506 = require
    L3_81506 = L3_81506("window.legend_hero_offer.legend_hero_modal")
    local L4_81507 = L3_81506()
    L4_81507:show()
    local L5_81508, L6_81509 = L4_81507.show, L4_81507
  end
end

return L7_81473
