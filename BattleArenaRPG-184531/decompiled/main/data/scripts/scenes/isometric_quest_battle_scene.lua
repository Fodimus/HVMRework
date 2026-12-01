local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "scenes.isometric_tutorial_battle_scene"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.actions"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.settings.settings_controller"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.heroes_info.heroes_info_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.inventory.modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.vip.vip_shop_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.isometric_tutorial.battle.quest_battle"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "isometric_battle.tutorial.quest_battle"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.context"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.isometric_tutor.quests.battle_pause_modal"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "IsometricQuestlScene"

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L1_2.fullscreen = true
  L1_2.name = "ui/battle/isometric_tutorial_battle_scene.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.container = "bottom_gui"
  L3_2.layout = "ui/tutorial/exit_btn.layout"
  L2_2[1] = L3_2
  L1_2.subitems = L2_2
  A0_2.layout = L1_2
  A0_2.full_objects_map = true
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == false then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "exit"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.visible = true
    L4_2 = L2_2
    L3_2 = L2_2.findWidget
    L5_2 = "event_icon"
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "event_title"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = application
    L5_2 = L5_2.resources
    L6_2 = L5_2
    L5_2 = L5_2.GetDelayedImage
    L7_2 = "gamedata/art/isometric_tutorial/gui/icon_exit_2.nxi"
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.image = L5_2
    L5_2 = TRSTR
    L5_2 = L5_2["building.citadel.name"]
    L4_2.caption = L5_2
  end
end

L11_1.present = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.fill_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.battle
  L2_2 = L2_2.model
  L2_2 = L2_2.main_hero
  if L2_2 then
    L3_2 = L2_2.delegate
    if L3_2 then
      L3_2 = L2_2.delegate
      L3_2._run_animation = "MoveSnd"
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.init_quest_line
  L3_2(L4_2)
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L4_2 = L3_2
  L3_2 = L3_2.setup_quest_unit_positions
  L3_2(L4_2)
end

L11_1.fill_battle = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L7_1.create
  L4_2 = L9_1.instance
  L5_2 = A0_2.point_id
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A2_2.heroes
  L4_2 = L4_2[1]
  L6_2 = L3_2
  L5_2 = L3_2.init_left_camp
  L7_2 = {}
  L8_2 = {}
  L9_2 = L4_2.id
  L8_2.id = L9_2
  L9_2 = L4_2.level
  L8_2.level = L9_2
  L9_2 = L4_2.rank
  L8_2.rank = L9_2
  L9_2 = A2_2 or L9_2
  if not A2_2 then
    L9_2 = {}
  end
  L9_2 = L9_2.hp
  L8_2.sp = L9_2
  L7_2[1] = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = L8_1
  L6_2 = L3_2
  L7_2 = A0_2.reskin
  L8_2 = A0_2.player_controller
  L9_2 = A0_2.point_id
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.battle = L5_2
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.set_main_unit
  L7_2 = L3_2.main_hero
  L5_2(L6_2, L7_2)
end

L11_1.create_battle = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.task_label
  if L2_2 then
    L2_2 = A0_2.battle
    L2_2 = L2_2.model
    L2_2 = L2_2.nearest_poi
    L3_2 = nil
    if L2_2 then
      L4_2 = L2_2._descr_key
      if L4_2 then
        L4_2 = A0_2.task_label
        L5_2 = L4_2
        L4_2 = L4_2.findWidget
        L6_2 = "label"
        L4_2 = L4_2(L5_2, L6_2)
        L3_2 = L4_2.caption
        L5_2 = L2_2._descr_key
        L4_2.caption = L5_2
      end
    end
    L4_2 = A0_2.task_label
    L5_2 = not L2_2
    L5_2 = not L5_2
    L4_2.visible = L5_2
    if L2_2 and not A1_2 then
      if L3_2 then
        L4_2 = A0_2.task_label_position
        if not L4_2 then
          L5_2 = A0_2
          L4_2 = A0_2.change_task_panel
          L6_2 = L3_2
          L7_2 = L2_2._descr_key
          L4_2(L5_2, L6_2, L7_2)
      end
      else
        L5_2 = A0_2
        L4_2 = A0_2.show_task_panel
        L4_2(L5_2)
      end
    end
  end
end

L11_1.update_task_label = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.task_label
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "label"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = A1_2
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.hide_task_panel
    L0_3(L1_3)
    L0_3 = L0_1.pause
    L1_3 = 1
    L0_3(L1_3)
    L0_3 = A2_2
    L3_2.caption = L0_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_task_panel
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
end

L11_1.change_task_panel = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.lock_by_tutor_dialog
  L1_2 = A0_2.battle
  L1_2 = L1_2.complete
  L1_2 = not L1_2 and L1_2
  return L1_2
end

L11_1.allow_cancel_battle = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.allow_cancel_battle
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L11_1.baseclass
    L1_2 = L1_2.on_cancel
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L11_1.on_cancel = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_cancel
  L1_2(L2_2)
end

L11_1.on_pause = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L5_2 = A0_2
  L4_2 = A0_2.allow_cancel_battle
  L4_2, L5_2 = L4_2(L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

L11_1.create_pause_window = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L9_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._next_energy_battle_window_time
  if L3_2 then
    L3_2 = A0_2._next_energy_battle_window_time
    if L2_2 < L3_2 then
      return
    end
  end
  L3_2 = L2_2 + 5
  A0_2._next_energy_battle_window_time = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.pause_battle
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.show_energy_wnd
  L5_2 = {}
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.end_pause_battle
    L0_3(L1_3)
    L0_3 = A0_2.battle
    L0_3 = L0_3.model
    L1_3 = L0_3
    L0_3 = L0_3.push_away_hero
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L5_2.wait_callback = L6_2
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.end_pause_battle
    L0_3(L1_3)
    L0_3 = A0_2.battle
    L0_3 = L0_3.model
    L1_3 = L0_3
    L0_3 = L0_3.push_away_hero
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L5_2.fail_callback = L6_2
  L3_2(L4_2, L5_2)
end

L11_1.need_more_energy_for_battle = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L11_1.on_back_pressed = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = L9_1.instance
  L2_2 = A0_2.battle
  L2_2 = L2_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_data_to_store
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.isometric_tutorial
  L4_2 = L3_2
  L3_2 = L3_2.create_quest_battle_end_command
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.execute
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.show_final_window
  L4_2(L5_2)
end

L11_1.on_complete = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = L0_1.pause
    L1_3 = 0.1
    L0_3(L1_3)
    while true do
      L0_3 = A0_2.lock_by_tutor_dialog
      if not L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_cancel
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
end

L11_1.main_hero_in_castle = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_cancel
  L1_2(L2_2)
end

L11_1.on_exit_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.instance
  L2_2 = L1_2.isometric_tutorial
  L3_2 = L2_2
  L2_2 = L2_2.check_quest_line
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
end

L11_1.init_quest_line = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.on_task_label_MouseButtonClick
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L9_1.instance
  L2_2 = L2_2.isometric_tutorial
  L3_2 = L2_2
  L2_2 = L2_2.on_task_label_click
  L2_2(L3_2)
end

L11_1.on_task_label_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L11_1.on_heroes_info_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L11_1.on_items_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.show_gems_wnd
  L2_2(L3_2)
end

L11_1.on_gems_label_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.show_gems_wnd
  L2_2(L3_2)
end

L11_1.on_add_gems_button_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L11_1.show_gems_wnd = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.show_money_wnd
  L2_2(L3_2)
end

L11_1.on_gold_label_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.show_money_wnd
  L2_2(L3_2)
end

L11_1.on_add_gold_button_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.add_gold
  L2_2 = A0_2.gold_label
  L1_2(L2_2)
end

L11_1.show_money_wnd = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1.add_energy
  L3_2 = A1_2
  L2_2(L3_2)
end

L11_1.show_energy_wnd = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.show_energy_wnd
  L2_2(L3_2)
end

L11_1.on_energy_label_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.show_energy_wnd
  L2_2(L3_2)
end

L11_1.on_add_energy_button_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.show_setting_modal
  L1_2()
end

L11_1.on_user_icon_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.show_setting_modal
  L1_2()
end

L11_1.on_settings_MouseButtonClick = L12_1
return L11_1
