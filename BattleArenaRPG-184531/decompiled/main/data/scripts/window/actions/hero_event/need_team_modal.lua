local L0_211417 = require, "utils.common"
local L0_211417, L1_211418 = L0_211417("utils.common"), "utils.common"
L1_211418 = require
local L1_211418, L2_211419 = L1_211418("ui.modal_base"), "ui.modal_base"
L2_211419 = require
L2_211419 = L2_211419("client.context")
local L3_211420 = L0_211417.class, L1_211418
local L3_211420, L4_211421 = L3_211420(L1_211418), L1_211418
L3_211420.name = "he_need_team_modal"

function L4_211421(A0_211422)
  L3_211420.baseclass._init(A0_211422)
  local L2_211423 = L3_211420.baseclass._init
  A0_211422.layout = "ui/actions/hero_event/need_team_window.layout"
  A0_211422.time = 1
end

L3_211420._init = L4_211421

function L4_211421(A0_211424)
  L3_211420.baseclass.on_show(A0_211424)
  A0_211424:set_end_time()
  A0_211424:setup_ui()
  local L2_211425 = A0_211424.setup_ui
end

L3_211420.on_show = L4_211421

function L4_211421(A0_211426)
  L3_211420.baseclass.on_show_modal(A0_211426)
  A0_211426:set_end_time()
  A0_211426:setup_ui()
  local L2_211427 = A0_211426.setup_ui
end

L3_211420.on_show_modal = L4_211421

function L4_211421(A0_211428)
  local L1_211429, L2_211430, L3_211431
  L1_211429 = L2_211419.instance
  L2_211430 = L1_211429.hero_event
  L3_211431 = L2_211430
  L2_211430 = L2_211430.get_action_info
  local L4_211432, L5_211433 = L1_211429:server_time()
  L2_211430 = L2_211430(L3_211431, L4_211432, L5_211433)
  if L2_211430 then
    L3_211431 = L2_211430.active
    if L3_211431 then
      L3_211431 = L2_211430.end_at
      A0_211428._end_action_time = L3_211431
  end
  else
    A0_211428._end_action_time = 0
  end
end

L3_211420.set_end_time = L4_211421

function L4_211421(A0_211434)
  local L1_211435 = L2_211419.instance.hero_event:get_user_used_squad()
  if L1_211435[1] then
    A0_211434:close()
    return
  end
  local L2_211436 = A0_211434.root.findWidget, A0_211434.root, "label_descr"
  L2_211436 = L2_211436(A0_211434.root, "label_descr")
  local L3_211437 = A0_211434.root.findWidget, A0_211434.root, "continue"
  L3_211437 = L3_211437(A0_211434.root, "continue")
  L3_211437.visible = true
  local L6_211440 = MyGUI.IntPoint(90, L3_211437.top)
  L3_211437.position = L6_211440
  L6_211440 = L2_211419.instance
  L6_211440 = L6_211440.model
  L6_211440 = L6_211440.hero_event_squad
  L6_211440 = L6_211440.get_unused_ally
  local L6_211440, L5_211439 = L6_211440(L6_211440), L6_211440
  L5_211439 = L6_211440[1]
  if L5_211439 then
    L5_211439 = TRSTR
    L5_211439 = L5_211439["hero_event.need_team.continue_descr"]
    L2_211436.caption = L5_211439
    A0_211434._is_setup_mod = true
  else
    L5_211439 = TRSTR
    L5_211439 = L5_211439["hero_event.need_team.descr"]
    L2_211436.caption = L5_211439
  end
end

L3_211420.setup_ui = L4_211421

function L4_211421(A0_211441, A1_211442)
  local L2_211443 = L3_211420.baseclass.update, A0_211441
  L2_211443(A0_211441, A1_211442)
  L2_211443 = A0_211441.time
  L2_211443 = L2_211443 + A1_211442
  A0_211441.time = L2_211443
  L2_211443 = A0_211441.time
  if 1 <= L2_211443 then
    L2_211443 = A0_211441.time
    L2_211443 = L2_211443 - 1
    A0_211441.time = L2_211443
    L2_211443 = L2_211419.instance
    if A0_211441._end_action_time then
      local L5_211446 = A0_211441._end_action_time, L2_211443:server_time()
      if L5_211446 <= L2_211443:server_time() then
        A0_211441.accepted = nil
        L5_211446 = A0_211441.close
        L5_211446(A0_211441)
        local L4_211445 = A0_211441
      end
    end
  end
end

L3_211420.update = L4_211421

function L4_211421(A0_211447, A1_211448)
  if A0_211447._is_setup_mod then
    A0_211447.setup_accepted = true
  else
    A0_211447.accepted = true
  end
  A0_211447:close()
  local L3_211449 = A0_211447.close
end

L3_211420.on_continue_MouseButtonClick = L4_211421
return L3_211420
