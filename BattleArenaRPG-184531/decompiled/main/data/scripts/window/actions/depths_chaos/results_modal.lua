local L0_203316 = require, "utils.common"
local L0_203316, L1_203317 = L0_203316("utils.common"), "utils.common"
L1_203317 = require
local L1_203317, L2_203318 = L1_203317("model.defs"), "model.defs"
L2_203318 = require
L2_203318 = L2_203318("window.actions.depths_chaos.event_top_modal")
local L3_203319 = L0_203316.class, L2_203318
local L3_203319, L4_203320 = L3_203319(L2_203318), L2_203318
L3_203319.name = "depths_chaos_event_results_modal"

function L4_203320(A0_203321, A1_203322)
  L3_203319.baseclass._init(A0_203321)
  local L3_203323 = L3_203319.baseclass._init
  A0_203321.season_id = A1_203322
end

L3_203319._init = L4_203320

function L4_203320(A0_203324)
  A0_203324.season_def = L1_203317.depths_chaos_seasons.by_id[A0_203324.season_id]
  if not A0_203324.season_def then
    return
  end
  local L2_203325 = A0_203324:get_model().get_def, A0_203324:get_model(), A0_203324.season_def
  local L2_203325, L3_203326 = L2_203325(A0_203324:get_model(), A0_203324.season_def), A0_203324:get_model()
  A0_203324._event_def = L2_203325
  L2_203325 = A0_203324._event_def
  if not L2_203325 then
    A0_203324.season_def = nil
    return
  end
  L2_203325 = A0_203324.season_def
  L2_203325 = L2_203325.event_cup
  A0_203324._event_cup = L2_203325
end

L3_203319.fill_season_data = L4_203320

function L4_203320(A0_203327)
  local L2_203328 = A0_203327._controller.get_finished_season_top, A0_203327._controller, A0_203327._guild_id
  local L3_203329 = A0_203327._controller, A0_203327._guild_id, A0_203327.season_id
  do return L2_203328(L3_203329, A0_203327._guild_id, A0_203327.season_id) end
  local L4_203330 = A0_203327._guild_id
end

L3_203319.get_top = L4_203320

function L4_203320(A0_203331)
  L3_203319.baseclass.on_show(A0_203331)
  A0_203331.root:findWidget("timer_panel").visible = false
  local L1_203332, L2_203333 = A0_203331.root.findWidget, A0_203331.root, "title"
  local L1_203332, L3_203334 = L1_203332(L2_203333, "title"), "title"
  L2_203333 = TRSTR
  L2_203333 = L2_203333["tournament.top_tab.prev_season"]
  L1_203332.caption = L2_203333
end

L3_203319.on_show = L4_203320

function L4_203320(A0_203335, A1_203336)
  local L3_203337 = L3_203319.baseclass.baseclass.update, A0_203335, A1_203336
  L3_203337(A0_203335, A1_203336)
  local L4_203338 = A0_203335
end

L3_203319.update = L4_203320
return L3_203319
