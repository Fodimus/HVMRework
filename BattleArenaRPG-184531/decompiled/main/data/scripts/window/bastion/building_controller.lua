local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.bastion
  A0_2._bastion = L1_2
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.bastion
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = A0_2._bastion
    L5_2 = L4_2
    L4_2 = L4_2.get_current_season_id
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L3_2.current_season
    if L4_2 == L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.show_active_wnd
      L5_2(L6_2)
    else
      L5_2 = A0_2._bastion
      L6_2 = L5_2
      L5_2 = L5_2.is_active
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "[bastion_controller] show old wnd for season "
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
        L6_2 = A0_2
        L5_2 = A0_2.show_old_wnd
        L5_2(L6_2)
      else
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "[bastion_controller] unknown bastion state for season "
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
      end
    end
  else
    L4_2 = A0_2._bastion
    L5_2 = L4_2
    L4_2 = L4_2.is_active
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.show_old_wnd
      L4_2(L5_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.show_top
      L4_2(L5_2)
    end
  end
end

L4_1.on_bastion_click = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L2_1.bastion_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_1.bastion_seasons
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.to
    if A1_2 >= L8_2 then
      L2_2 = L7_2.id
      break
    end
  end
  return L2_2
end

L4_1.get_last_season_id = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.show
  L2_2 = {}
  L2_2.caption = ""
  L3_2 = TRSTR
  L3_2 = L3_2["bastion.timeout_join"]
  L2_2.text = L3_2
  L3_2 = tap_gui
  L2_2.sound = L3_2
  L1_2(L2_2)
end

L4_1.show_old_wnd = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.bastion.bastion_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L4_1.show_active_wnd = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "window.bastion.top_tab_prev"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._bastion
  L5_2 = L4_2
  L4_2 = L4_2.get_current_season_id
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_last_season_id
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  end
  L5_2 = L3_2
  L6_2 = L4_2
  L7_2 = {}
  L7_2.not_active = true
  L8_2 = A0_2._bastion
  L9_2 = L8_2
  L8_2 = L8_2.get_league
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.league = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
end

L4_1.show_top = L5_1
return L4_1
