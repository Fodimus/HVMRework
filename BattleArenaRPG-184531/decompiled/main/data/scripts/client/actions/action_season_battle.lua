local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = L1_1.class
L3_1 = require
L4_1 = "client.actions.action_base"
L3_1, L4_1, L5_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1, L5_1)
L2_1.place_area = "right_actions"
L2_1.main_btn_layout = "ui/main/season_battle_icon.layout"
L3_1 = L1_1.class
L4_1 = require
L5_1 = "client.actions.action_btn_season_battle"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L2_1.btn = L3_1
L2_1.priority = -2
L2_1.line = 1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "season_battle"
  L1_2(L2_2, L3_2)
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L0_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.need_start_season
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = require
    L4_2 = "window.season_battle.start_modal"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L4_2 = L4_2()
    L6_2 = L4_2
    L5_2 = L4_2.show
    L5_2(L6_2)
  else
    L3_2 = L1_2.model
    L3_2 = L3_2.season_battle
    L4_2 = L3_2
    L3_2 = L3_2.need_finish_season
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = require
      L4_2 = "window.season_battle.end_modal"
      L3_2 = L3_2(L4_2)
      L4_2 = L3_2
      L4_2 = L4_2()
      L6_2 = L4_2
      L5_2 = L4_2.show
      L5_2(L6_2)
    else
      L3_2 = L1_2.model
      L3_2 = L3_2.season_battle
      L4_2 = L3_2
      L3_2 = L3_2.is_active
      L5_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L3_2 = require
        L4_2 = "window.season_battle.season_battle_modal"
        L3_2 = L3_2(L4_2)
        L4_2 = L3_2
        L4_2 = L4_2()
        L6_2 = L4_2
        L5_2 = L4_2.show
        L5_2(L6_2)
      end
    end
  end
end

L2_1.on_click = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.instance
  L3_2 = L2_2.model
  L4_2 = L3_2.season_battle
  L5_2 = L4_2
  L4_2 = L4_2.is_active
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if L4_2 then
    L4_2 = L3_2.season_static_quests
    L5_2 = L4_2
    L4_2 = L4_2.has_complete
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_49
    end
    L4_2 = L3_2.season_daily_quests
    L5_2 = L4_2
    L4_2 = L4_2.has_complete
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_49
    end
    L4_2 = L3_2.season_rewards
    L5_2 = L4_2
    L4_2 = L4_2.has_available
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_49
    end
    L4_2 = L3_2.season_battle
    L5_2 = L4_2
    L4_2 = L4_2.has_new_perks
    L7_2 = L2_2
    L6_2 = L2_2.get_user_profile_data
    L8_2 = "last_perks_view_at"
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    if L4_2 then
      goto lbl_49
    end
  end
  L4_2 = L3_2.season_battle
  L5_2 = L4_2
  L4_2 = L4_2.need_start_season
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L4_2 = L3_2.season_battle
    L5_2 = L4_2
    L4_2 = L4_2.need_finish_season
    L7_2 = L2_2
    L6_2 = L2_2.server_time
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  ::lbl_49::
  L1_2.need_notification = L4_2
  L4_2 = L1_1.format
  L5_2 = TRSTR
  L6_2 = "action."
  L7_2 = L1_2.name
  L8_2 = ".text"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L1_2.override_text = L4_2
  return L1_2
end

L2_1.get = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.is_unlocked
  return L1_2(L2_2)
end

L2_1.need_show_btn = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "ui.item_cell"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.fill_season_offer_item
  L5_2 = A1_2
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.additional_gui_update
  L6_2 = A1_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

L2_1.additional_gui_setup = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "add_item"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.season_battle
  L5_2 = L5_2.offer
  L7_2 = L5_2
  L6_2 = L5_2.is_active
  L6_2 = L6_2(L7_2)
  L3_2.visible = L6_2
end

L2_1.additional_gui_update = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.main_btn_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "action_icon_root"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.eventMouseButtonClick
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_click
    L0_3(L1_3)
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L2_1.btn
  L6_2 = A0_2
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.update
  L8_2 = L4_2
  L9_2 = L0_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.server_time
  L9_2, L10_2 = L9_2(L10_2)
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = A0_2.additional_gui_setup
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.additional_gui_setup
    L8_2 = L2_2
    L6_2(L7_2, L8_2)
  end
  return L5_2
end

L2_1.create_gui_btn = L3_1
return L2_1
