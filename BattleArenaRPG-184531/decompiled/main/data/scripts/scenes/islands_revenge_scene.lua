local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.player_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.resource_drop_label"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.actions"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.chest"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.notification_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "map.islands_revenge_map"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = require
L16_1 = "scenes.islands_scene"
L15_1, L16_1 = L15_1(L16_1)
L14_1 = L14_1(L15_1, L16_1)
L14_1.name = "IslandsRevengeScene"
L14_1.is_static_scene = false

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._closeSource = nil
  L1_2 = {}
  L1_2.name = "ui/islands/islands_revenge_scene.layout"
  L1_2.fullscreen = true
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/player_cell/player_cell.layout"
  L3_2.container = "opponent"
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_hidden_collection_icon.layout"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.subitems = L2_2
  A0_2.layout = L1_2
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "scenes.scene_popup"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.extend
  L2_2 = A0_2
  L3_2 = L14_1
  L1_2(L2_2, L3_2)
end

L14_1.setup_scene_popup = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L2_2 = A1_2.name
    L2_2 = L2_2 == "IslandsScene"
  end
  return L2_2
end

L14_1.transition_effect = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  A0_2._present_time = L1_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.islands
  L2_2 = L1_2
  L1_2 = L1_2.get_current_user
  L1_2 = L1_2(L2_2)
  L2_2 = L8_1.fill_info
  L3_2 = L1_2
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_revenge_status
  L2_2(L3_2)
end

L14_1.present = L15_1

function L15_1(A0_2)
  local L1_2
end

L14_1.restore_state = L15_1

function L15_1(A0_2)
  local L1_2
end

L14_1.configure_find_btn = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_attackpoints_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.attackpoints_label = L1_2
  L1_2 = L10_1.configure_attackpoints_label
  L2_2 = A0_2.attackpoints_label
  L1_2(L2_2)
end

L14_1.setup_resources = L15_1

function L15_1(A0_2)
  local L1_2
end

L14_1.configure_history_notification = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_chests_block
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_timer
  L1_2(L2_2)
  L1_2 = A0_2.attackpoints_label
  if L1_2 then
    L1_2 = A0_2.attackpoints_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
  L1_2 = A0_2.top_modal
  if not L1_2 then
    L1_2 = A0_2._need_close
    if L1_2 then
      L1_2 = log
      L1_2 = L1_2.info
      L2_2 = string
      L2_2 = L2_2.format
      L3_2 = "[IslandsRevengeScene] update_ui: calling pop_delayed(), closeSource = %s"
      L4_2 = tostring
      L5_2 = A0_2._closeSource
      if not L5_2 then
        L5_2 = "unknown"
      end
      L4_2, L5_2 = L4_2(L5_2)
      L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2, L5_2)
      L1_2(L2_2, L3_2, L4_2, L5_2)
      A0_2._need_close = false
      L2_2 = A0_2
      L1_2 = A0_2.pop_delayed
      L1_2(L2_2)
    end
  end
end

L14_1.update_ui = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = L13_1
  return L1_2()
end

L14_1.create_map = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.islands
  L3_2 = L2_2
  L2_2 = L2_2.is_revenge_started
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "return"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "finish"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  else
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "return"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "finish"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_timer
  L2_2(L3_2)
end

L14_1.update_revenge_status = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_revenge_time
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "time_progress"
  L3_2 = L3_2(L4_2, L5_2)
  if L1_2 then
    A0_2._present_time = nil
    L3_2.progressPosition = L1_2
    L3_2.progressRange = L2_2
    L5_2 = L3_2
    L4_2 = L3_2.findWidget
    L6_2 = "lost_time"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["islands.attack.timer"]
    L8_2 = L1_1.timediff_tostring
    L9_2 = L1_2
    L8_2 = L8_2(L9_2)
    L6_2.time = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  else
    L4_2 = A0_2._present_time
    if L4_2 then
      L4_2 = A0_2._need_close
      if not L4_2 then
        L4_2 = L4_1.islands_settings
        L4_2 = L4_2.revenge_view_time
        L5_2 = A0_2._present_time
        L5_2 = L5_2 + L4_2
        L6_2 = L2_1.instance
        L7_2 = L6_2
        L6_2 = L6_2.server_time
        L6_2 = L6_2(L7_2)
        L1_2 = L5_2 - L6_2
        if L1_2 < 0 then
          L7_2 = log
          L7_2 = L7_2.info
          L8_2 = "[IslandsRevengeScene] View-time expired \226\134\146 scheduling close by timer"
          L7_2(L8_2)
          A0_2._closeSource = "timer"
          A0_2._need_close = true
          L1_2 = 0
        end
        L3_2.progressPosition = L1_2
        L3_2.progressRange = L4_2
        L8_2 = L3_2
        L7_2 = L3_2.findWidget
        L9_2 = "lost_time"
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = L0_1.format
        L9_2 = {}
        L10_2 = TRSTR
        L10_2 = L10_2["islands.revenge_view.timer"]
        L11_2 = L1_1.timediff_tostring
        L12_2 = L1_2
        L11_2 = L11_2(L12_2)
        L9_2.time = L11_2
        L9_2[1] = L10_2
        L8_2 = L8_2(L9_2)
        L7_2.caption = L8_2
      end
    end
  end
end

L14_1.update_timer = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.islands
  L3_2 = L2_2
  L2_2 = L2_2.is_revenge_started
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L1_2.islands
    L4_2 = L3_2
    L3_2 = L3_2.get_attacked_at
    L3_2 = L3_2(L4_2)
    L4_2 = L4_1.islands_settings
    L4_2 = L4_2.revenge_time
    L4_2 = L3_2 + L4_2
    L5_2 = L4_2 - L2_2
    if L5_2 < 0 then
      L5_2 = 0
    end
    L6_2 = L5_2
    L7_2 = L4_1.islands_settings
    L7_2 = L7_2.revenge_time
    return L6_2, L7_2
  end
  L2_2 = nil
  L3_2 = nil
  return L2_2, L3_2
end

L14_1.get_revenge_time = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "renvenge clicked"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_revenge_time
  L2_2 = L2_2(L3_2)
  if L2_2 and L2_2 <= 0 then
    L3_2 = L7_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["islands.revenge.timeout"]
    L4_2.text = L5_2
    L3_2(L4_2)
    return
  end
  L3_2 = L2_1.instance
  L4_2 = L3_2.islands
  L5_2 = L4_2
  L4_2 = L4_2.get_revenge_mine
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2.islands
  L7_2 = L6_2
  L6_2 = L6_2.is_revenge_started
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = L4_2.locked_for_revenge
    if L6_2 == 1 then
      L6_2 = L3_2.islands
      L7_2 = L6_2
      L6_2 = L6_2.get_attacked_at
      L6_2 = L6_2(L7_2)
      L5_2 = L6_2
    end
  end
  L7_2 = L4_2
  L6_2 = L4_2.get_state
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_1.islands_mining_state
  L7_2 = L7_2.none
  if L6_2 == L7_2 then
    return
  else
    L7_2 = L5_1.islands_mining_state
    L7_2 = L7_2.empty
    if L6_2 ~= L7_2 then
      L7_2 = L5_1.islands_mining_state
      L7_2 = L7_2.finished
      if L6_2 ~= L7_2 then
        goto lbl_62
      end
    end
    L7_2 = L7_1.show
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["islands.mine_production.info_stop"]
    L8_2.text = L9_2
    L7_2(L8_2)
    return
  end
  ::lbl_62::
  L8_2 = L4_2
  L7_2 = L4_2.is_revenge_looted
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = L7_1.show
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["islands.mine.looted"]
    L8_2.text = L9_2
    L7_2(L8_2)
    return
  end
  L8_2 = L4_2
  L7_2 = L4_2.get_revenge_alow
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = L7_1.show
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["islands.revenge.mine_locked"]
    L8_2.text = L9_2
    L7_2(L8_2)
    return
  end
  L7_2 = L3_2.islands
  L8_2 = L7_2
  L7_2 = L7_2.is_revenge_started
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = L4_2.locked_for_revenge
    if L7_2 == 0 then
      L7_2 = L7_1.show
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["islands.revenge.mine_locked"]
      L8_2.text = L9_2
      L7_2(L8_2)
      return
    end
  end
  L7_2 = require
  L8_2 = "window.islands.mine_revenge_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = A1_2
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L14_1.on_mine_clicked = L15_1

function L15_1(A0_2)
  local L1_2
end

L14_1.on_build_mine_clicked = L15_1

function L15_1(A0_2)
  local L1_2
end

L14_1.on_tower_clicked = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[IslandsRevengeScene] Player clicked RETURN : closing scene by player"
  L1_2(L2_2)
  A0_2._closeSource = "player"
  L2_2 = A0_2
  L1_2 = A0_2.close_scene
  L1_2(L2_2)
end

L14_1.on_return_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[IslandsRevengeScene] Player clicked FINISH : will call on_finish()"
  L1_2(L2_2)
  A0_2._closeSource = "player"
  L2_2 = A0_2
  L1_2 = A0_2.get_revenge_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.islands
  L4_2 = L3_2
  L3_2 = L3_2.revenge_completed
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L1_2 and 0 < L1_2 and not L3_2 then
    L4_2 = L7_1.show
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["islands.revenge.cancel_confirm"]
    L5_2.text = L6_2
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2.YES
    L6_2.text = L7_2
    L6_2.red = true
    
    function L7_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_finish
      L0_3(L1_3)
    end
    
    L6_2.on = L7_2
    L5_2.ok = L6_2
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2.NO
    L6_2.text = L7_2
    L5_2.cancel = L6_2
    L4_2(L5_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.on_finish
    L4_2(L5_2)
  end
end

L14_1.on_finish_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = string
  L2_2 = L2_2.format
  L3_2 = "[IslandsRevengeScene] on_finish() invoked, closeSource = %s"
  L4_2 = tostring
  L5_2 = A0_2._closeSource
  if not L5_2 then
    L5_2 = "unknown"
  end
  L4_2, L5_2 = L4_2(L5_2)
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2, L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L2_1.instance
    L0_3 = L0_3.islands
    L1_3 = L0_3
    L0_3 = L0_3.check_not_opened_revenge_chests
    L0_3 = L0_3(L1_3)
    if L0_3 and L0_3 ~= 0 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.open_revenge_chests
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
    end
    L1_3 = L2_1.instance
    L1_3 = L1_3.islands
    L2_3 = L1_3
    L1_3 = L1_3.finish_revenge
    L1_3(L2_3)
    L1_3 = A0_2._closeSource
    if not L1_3 then
      L1_3 = "finish_method"
    end
    A0_2._closeSource = L1_3
    A0_2._need_close = true
  end
  
  L1_2(L2_2, L3_2)
end

L14_1.on_finish = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.play_auto_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_revenge_status
  L2_2(L3_2)
end

L14_1.play_auto_battle = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.islands
  L3_2 = L1_2
  L2_2 = L1_2.is_revenge_started
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.can_start_revenge
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "[islands] dont show revenge chest panel"
      L2_2(L3_2)
      L2_2 = A0_2.gui
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "chest_block"
      L2_2 = L2_2(L3_2, L4_2)
      L2_2.visible = false
      return
    end
  end
  L2_2 = {}
  A0_2.chests = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.get_revenge_progress
  L2_2, L3_2 = L2_2(L3_2)
  L5_2 = L1_2
  L4_2 = L1_2.get_revenge_chest_taken
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "chest_block"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "red_dot"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
  if L2_2 == 0 then
    L5_2.visible = false
  else
    L7_2 = L4_1.revenge_chests
    L7_2 = L7_2.by_teams
    L7_2 = L7_2[L2_2]
    L7_2 = L7_2.chests
    L8_2 = {}
    L5_2.visible = true
    L10_2 = L5_2
    L9_2 = L5_2.findWidget
    L11_2 = "progress_lbl"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = A0_2.gui
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "progress"
    L10_2 = L10_2(L11_2, L12_2)
    if 2 < L2_2 then
      L11_2 = 20
      if L11_2 then
        goto lbl_58
      end
    end
    L11_2 = 50
    ::lbl_58::
    if L2_2 == 1 then
      L12_2 = TRSTR
      L12_2 = L12_2["islands.revenge.one_battle"]
      L9_2.caption = L12_2
      L12_2 = MyGUI
      L12_2 = L12_2.IntPoint
      L13_2 = 10
      L14_2 = 10
      L12_2 = L12_2(L13_2, L14_2)
      L9_2.position = L12_2
      L13_2 = L9_2
      L12_2 = L9_2.setProperty
      L14_2 = "FontName"
      L15_2 = "ng_main_12"
      L12_2(L13_2, L14_2, L15_2)
      L11_2 = 100
    else
      L12_2 = TRSTR
      L12_2 = L12_2["islands.revenge.wins_count"]
      L13_2 = " "
      L14_2 = L3_2
      L15_2 = "/"
      L16_2 = L2_2
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
      L9_2.caption = L12_2
    end
    L12_2 = L11_2 * L2_2
    L13_2 = MyGUI
    L13_2 = L13_2.IntSize
    L14_2 = L12_2 + 30
    L15_2 = L5_2.size
    L15_2 = L15_2.height
    L13_2 = L13_2(L14_2, L15_2)
    L5_2.size = L13_2
    L13_2 = MyGUI
    L13_2 = L13_2.IntSize
    L14_2 = L12_2
    L15_2 = 14
    L13_2 = L13_2(L14_2, L15_2)
    L10_2.size = L13_2
    L13_2 = MyGUI
    L13_2 = L13_2.IntPoint
    L14_2 = L12_2 + 36
    L14_2 = L14_2 - 16
    L15_2 = 0
    L13_2 = L13_2(L14_2, L15_2)
    L6_2.position = L13_2
    L14_2 = L10_2
    L13_2 = L10_2.destroyAllChilds
    L13_2(L14_2)
    L13_2 = 1
    L14_2 = L2_2
    L15_2 = 1
    for L16_2 = L13_2, L14_2, L15_2 do
      L18_2 = L10_2
      L17_2 = L10_2.createWidget
      L19_2 = "Widget"
      L20_2 = "nx_common_progress_tile"
      L21_2 = MyGUI
      L21_2 = L21_2.IntCoord
      L22_2 = L16_2 - 1
      L22_2 = L11_2 * L22_2
      L23_2 = 0
      L24_2 = L11_2 + 1
      L25_2 = 14
      L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
      L22_2 = MyGUI
      L22_2 = L22_2.Align
      L22_2 = L22_2()
      L23_2 = "taken_"
      L24_2 = L16_2
      L23_2 = L23_2 .. L24_2
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L17_2.enabled = false
    end
    L13_2 = L2_2 ~= 1
    L10_2.visible = L13_2
    L14_2 = L5_2
    L13_2 = L5_2.findWidget
    L15_2 = "chests_container"
    L13_2 = L13_2(L14_2, L15_2)
    L15_2 = L13_2
    L14_2 = L13_2.destroyAllChilds
    L14_2(L15_2)
    L14_2 = ipairs
    L15_2 = L7_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = MyGUI
      L19_2 = L19_2.LayoutManager
      L19_2 = L19_2.getInstancePtr
      L19_2 = L19_2()
      L20_2 = L19_2
      L19_2 = L19_2.loadLayout
      L21_2 = "ui/islands/chest.layout"
      L22_2 = ""
      L23_2 = L13_2
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L19_2 = L19_2[1]
      L20_2 = L18_2.target_wins
      L20_2 = L11_2 * L20_2
      L20_2 = L20_2 - 5
      L21_2 = MyGUI
      L21_2 = L21_2.IntPoint
      L22_2 = L20_2
      L23_2 = 0
      L21_2 = L21_2(L22_2, L23_2)
      L19_2.position = L21_2
      L22_2 = L19_2
      L21_2 = L19_2.findWidget
      L23_2 = "chest"
      L21_2 = L21_2(L22_2, L23_2)
      L8_2[L17_2] = L21_2
      L22_2 = L11_1
      L22_2 = L22_2()
      L24_2 = A0_2
      L23_2 = A0_2.get_chests_scale
      L23_2 = L23_2(L24_2)
      L25_2 = L22_2
      L24_2 = L22_2.load
      L26_2 = {}
      L27_2 = L18_2.chest_type_name
      L26_2.type = L27_2
      L26_2.widget = L21_2
      L26_2.shadow = true
      L27_2 = {}
      L28_2 = 11
      L29_2 = L21_2.height
      L29_2 = L29_2 / 2
      L29_2 = L29_2 + 1
      L27_2[1] = L28_2
      L27_2[2] = L29_2
      L26_2.pos = L27_2
      L26_2.scale = L23_2
      L24_2(L25_2, L26_2)
      L24_2 = A0_2.chests
      L25_2 = {}
      L25_2.layout = L19_2
      L25_2.anim = L22_2
      L25_2.idx = L17_2
      L26_2 = L18_2.target_wins
      L25_2.target_wins = L26_2
      L24_2[L17_2] = L25_2
      L25_2 = L19_2
      L24_2 = L19_2.findWidget
      L26_2 = "chest_progress_lbl"
      L24_2 = L24_2(L25_2, L26_2)
      L26_2 = L19_2
      L25_2 = L19_2.findWidget
      L27_2 = "tick"
      L25_2 = L25_2(L26_2, L27_2)
      L24_2.visible = true
      if L4_2 >= L17_2 then
        L26_2 = TRSTR
        L26_2 = L26_2["quest.taken"]
        L24_2.caption = L26_2
        L27_2 = L22_2
        L26_2 = L22_2.play
        L28_2 = "disable"
        L26_2(L27_2, L28_2)
        L25_2.visible = true
      else
        L26_2 = L18_2.target_wins
        if L3_2 >= L26_2 then
          L26_2 = L4_2 + 1
          if L17_2 == L26_2 then
            L27_2 = L22_2
            L26_2 = L22_2.play
            L28_2 = "chest_ready"
            L29_2 = true
            L26_2(L27_2, L28_2, L29_2)
            L26_2 = TRSTR
            L26_2 = L26_2["islands.chest.take"]
            L24_2.caption = L26_2
          else
            L27_2 = L22_2
            L26_2 = L22_2.play
            L28_2 = "static"
            L26_2(L27_2, L28_2)
            L26_2 = TRSTR
            L26_2 = L26_2["islands.chest.take"]
            L24_2.caption = L26_2
          end
          L25_2.visible = false
          L6_2.visible = true
        else
          L26_2 = TRSTR
          L26_2 = L26_2["islands.revenge.wins_count"]
          L27_2 = ": "
          L28_2 = L18_2.target_wins
          L26_2 = L26_2 .. L27_2 .. L28_2
          L24_2.caption = L26_2
          L27_2 = L22_2
          L26_2 = L22_2.play
          L28_2 = "static"
          L26_2(L27_2, L28_2)
          L25_2.visible = false
          L26_2 = L2_2 ~= 1
          L24_2.visible = L26_2
        end
      end
      L26_2 = MyGUI
      L26_2 = L26_2.IntSize
      L27_2 = 40
      L28_2 = 14
      L26_2 = L26_2(L27_2, L28_2)
      L24_2.size = L26_2
      L26_2 = MyGUI
      L26_2 = L26_2.IntPoint
      L27_2 = -10
      L28_2 = 25
      L26_2 = L26_2(L27_2, L28_2)
      L24_2.position = L26_2
      L26_2 = MyGUI
      L26_2 = L26_2.IntSize
      L27_2 = 20
      L28_2 = 14
      L26_2 = L26_2(L27_2, L28_2)
      L25_2.size = L26_2
      L26_2 = MyGUI
      L26_2 = L26_2.IntPoint
      L27_2 = 10
      L28_2 = 3
      L26_2 = L26_2(L27_2, L28_2)
      L25_2.position = L26_2
      L27_2 = L21_2
      L26_2 = L21_2.eventMouseButtonClick
      
      function L28_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = {}
        L2_3 = L7_2
        L1_3.rewards = L2_3
        L2_3 = L8_2
        L1_3.widgets = L2_3
        L2_3 = L22_2
        L1_3.anim = L2_3
        L2_3 = L18_2
        L1_3.chest = L2_3
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.on_chest_click
        L4_3 = A0_3
        L5_3 = L1_3
        L2_3(L3_3, L4_3, L5_3)
      end
      
      L26_2(L27_2, L28_2)
    end
    L14_2 = 1
    L15_2 = L3_2
    L16_2 = 1
    for L17_2 = L14_2, L15_2, L16_2 do
      L19_2 = L10_2
      L18_2 = L10_2.findWidget
      L20_2 = "taken_"
      L21_2 = L17_2
      L20_2 = L20_2 .. L21_2
      L18_2 = L18_2(L19_2, L20_2)
      if L18_2 then
        L18_2.enabled = true
      end
    end
  end
end

L14_1.setup_chests_block = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.islands
  L5_2 = L4_2
  L4_2 = L4_2.get_revenge_chest_taken
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.islands
  L6_2 = L5_2
  L5_2 = L5_2.get_revenge_progress
  L5_2, L6_2 = L5_2(L6_2)
  L7_2 = A2_2.rewards
  L8_2 = L4_2 + 1
  L7_2 = L7_2[L8_2]
  if L7_2 then
    L8_2 = L7_2.target_wins
    if L6_2 >= L8_2 then
      L8_2 = A2_2.widgets
      L9_2 = L4_2 + 1
      L8_2 = L8_2[L9_2]
      L9_2 = L6_1.open_revenge_island_chest
      L10_2 = {}
      L9_2 = L9_2(L10_2)
      L10_2 = {}
      L11_2 = "mine_revenge"
      L12_2 = L7_2.chest_type_name
      L10_2.k1 = L12_2
      L12_2 = L2_1.instance
      L12_2 = L12_2.model
      L12_2 = L12_2.user
      L12_2 = L12_2.pvp_arena
      L12_2 = L12_2.league
      L10_2.k2 = L12_2
      L10_2.k3 = 1
      L10_2[1] = L11_2
      L11_2 = application
      L11_2 = L11_2.stat
      L12_2 = L11_2
      L11_2 = L11_2.send_event
      L13_2 = "chest_open"
      L14_2 = L10_2
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = L2_1.instance
      L12_2 = L11_2
      L11_2 = L11_2.execute_drop
      L13_2 = L9_2
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L12_2 = nil
        if L8_2 then
          L13_2 = {}
          L14_2 = L8_2.absolutePosition
          L14_2 = L14_2.left
          L15_2 = L8_2.object
          L15_2 = L15_2.Translate
          L15_2 = L15_2.x
          L14_2 = L14_2 + L15_2
          L15_2 = L8_2.absolutePosition
          L15_2 = L15_2.top
          L16_2 = L8_2.object
          L16_2 = L16_2.Translate
          L16_2 = L16_2.y
          L15_2 = L15_2 + L16_2
          L13_2[1] = L14_2
          L13_2[2] = L15_2
          L12_2 = L13_2
        else
          L13_2 = A2_2.anim
          L14_2 = L13_2
          L13_2 = L13_2.get_absolute_position
          L13_2 = L13_2(L14_2)
          L12_2 = L13_2
        end
        L13_2 = {}
        L14_2 = A2_2.anim
        L15_2 = L14_2
        L14_2 = L14_2.get_scale
        L14_2 = L14_2(L15_2)
        L13_2.scale = L14_2
        L13_2.chest_pos = L12_2
        L14_2 = L7_2.chest_type_name
        L13_2.type = L14_2
        L14_2 = L2_1.instance
        L14_2 = L14_2.model
        L14_2 = L14_2.user
        L14_2 = L14_2.pvp_arena
        L14_2 = L14_2.league
        L13_2.league = L14_2
        L15_2 = A0_2
        L14_2 = A0_2.start_thread
        
        function L16_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.animate_open
          L2_3 = L9_2.rewards
          L3_3 = L11_2
          L4_3 = L13_2
          L0_3(L1_3, L2_3, L3_3, L4_3)
        end
        
        L14_2(L15_2, L16_2)
        L14_2 = {}
        L15_2 = "mine_revenge"
        L16_2 = L7_2.chest_type_name
        L14_2.k1 = L16_2
        L16_2 = L2_1.instance
        L16_2 = L16_2.islands
        L17_2 = L16_2
        L16_2 = L16_2.get_current_user_id
        L16_2 = L16_2(L17_2)
        L14_2.k2 = L16_2
        L16_2 = L2_1.instance
        L16_2 = L16_2.model
        L16_2 = L16_2.islands
        L17_2 = L16_2
        L16_2 = L16_2.get_level
        L16_2 = L16_2(L17_2)
        L14_2.k3 = L16_2
        L14_2[1] = L15_2
        L10_2 = L14_2
        L14_2 = L3_1.stat_rewards
        L15_2 = L9_2.rewards
        L16_2 = L10_2
        L14_2(L15_2, L16_2)
      end
  end
  else
    L8_2 = A0_2.chests_popup
    L9_2 = L8_2
    L8_2 = L8_2.show_on_widget
    L10_2 = A1_2
    L11_2 = TRSTR
    L12_2 = "chest."
    L13_2 = A2_2.chest
    L13_2 = L13_2.chest_type_name
    L14_2 = ".name"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2 = L11_2[L12_2]
    L8_2(L9_2, L10_2, L11_2)
  end
end

L14_1.on_chest_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.islands
  L3_2 = L2_2
  L2_2 = L2_2.get_revenge_progress
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.islands
  L4_2 = L3_2
  L3_2 = L3_2.get_revenge_chest_taken
  L3_2 = L3_2(L4_2)
  L4_2 = L4_1.revenge_chests
  L4_2 = L4_2.by_teams
  L4_2 = L4_2[L2_2]
  L4_2 = L4_2.chests
  L5_2 = L6_1.open_revenge_island_chest
  L6_2 = {}
  L6_2.count = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L2_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.execute_drop
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = {}
  if L6_2 then
    L9_2 = 1
    L10_2 = A1_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = L12_2 + L3_2
      L14_2 = A0_2.chests
      L14_2 = L14_2[L13_2]
      if not L14_2 then
        L14_2 = A0_2.chests
        L14_2 = L14_2[1]
      end
      L15_2 = L14_2.anim
      L16_2 = L15_2
      L15_2 = L15_2.get_absolute_position
      L15_2 = L15_2(L16_2)
      L16_2 = {}
      L18_2 = A0_2
      L17_2 = A0_2.get_chests_scale
      L17_2 = L17_2(L18_2)
      L16_2.scale = L17_2
      L16_2.chest_pos = L15_2
      L17_2 = L4_2[L13_2]
      L17_2 = L17_2.chest_type_name
      L16_2.type = L17_2
      L17_2 = L2_1.instance
      L17_2 = L17_2.model
      L17_2 = L17_2.user
      L17_2 = L17_2.pvp_arena
      L17_2 = L17_2.league
      L16_2.league = L17_2
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L7_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
      L17_2 = {}
      L18_2 = "mine_revenge"
      L19_2 = L4_2[L13_2]
      L19_2 = L19_2.chest_type_name
      L17_2.k1 = L19_2
      L19_2 = L2_1.instance
      L19_2 = L19_2.model
      L19_2 = L19_2.user
      L19_2 = L19_2.pvp_arena
      L19_2 = L19_2.league
      L17_2.k2 = L19_2
      L17_2.k3 = 1
      L17_2[1] = L18_2
      L8_2 = L17_2
      L17_2 = application
      L17_2 = L17_2.stat
      L18_2 = L17_2
      L17_2 = L17_2.send_event
      L19_2 = "chest_open"
      L20_2 = L8_2
      L17_2(L18_2, L19_2, L20_2)
    end
    L9_2 = {}
    L10_2 = "mine_revenge"
    L9_2.k1 = "multiple_chests"
    L11_2 = L2_1.instance
    L11_2 = L11_2.islands
    L12_2 = L11_2
    L11_2 = L11_2.get_current_user_id
    L11_2 = L11_2(L12_2)
    L9_2.k2 = L11_2
    L11_2 = L2_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.islands
    L12_2 = L11_2
    L11_2 = L11_2.get_level
    L11_2 = L11_2(L12_2)
    L9_2.k3 = L11_2
    L9_2[1] = L10_2
    L8_2 = L9_2
    L9_2 = L3_1.stat_rewards
    L10_2 = L5_2.rewards
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L10_2 = A0_2
  L9_2 = A0_2.multi_animate_open
  L11_2 = L5_2.chests
  L12_2 = L6_2
  L13_2 = L7_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
end

L14_1.open_revenge_chests = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = require
  L5_2 = "window.islands.islands_revenge_chest_opening_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = A3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
end

L14_1.multi_animate_open = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = 0.18
  return L1_2
end

L14_1.get_chests_scale = L15_1

function L15_1(A0_2)
  local L1_2
end

L14_1.update_notification = L15_1

function L15_1(A0_2)
  local L1_2
end

L14_1.update_shop_button = L15_1
return L14_1
