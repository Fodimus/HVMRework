local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.actions"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "scenes.islands_revenge_scene"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "platform.social"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "window.islands.mine_attack_modal"
L10_1, L11_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1)
L9_1.name = "mine_revenge_modal"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._place_id = A1_2
end

L9_1._init = L10_1
L10_1 = L7_1.get_revenge_time
L9_1.get_revenge_time = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.islands
  L3_2 = L1_2
  L2_2 = L1_2.get_revenge_mine
  L4_2 = A0_2._place_id
  return L2_2(L3_2, L4_2)
end

L9_1.get_mine_model = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L9_1.get_revenge_time
  return L1_2()
end

L9_1.get_timeout = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "time_progress"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.position
  L3_2 = L3_2.left
  L4_2 = L1_2.position
  L4_2 = L4_2.top
  L4_2 = L4_2 - 33
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_progress_lb
  L2_2(L3_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "find_enemy"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L9_1.configure_find_btn = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.islands
  L4_2 = L3_2
  L3_2 = L3_2.is_revenge_started
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "time_progress"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
    L4_2 = A0_2
    L3_2 = A0_2.update_timeout
    L3_2(L4_2)
  else
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "time_progress"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
  end
end

L9_1.setup_progress_lb = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.on_show_modal
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_progress_lb
  L2_2(L3_2)
end

L9_1.on_show_modal = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L2_2 = nil
  L3_2 = L1_2.islands
  L4_2 = L3_2
  L3_2 = L3_2.is_revenge_started
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = L1_2
    L3_2 = L1_2.server_time
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L3_2 = L1_2.islands
    L4_2 = L3_2
    L3_2 = L3_2.get_attacked_at
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_mine_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_robbery_loot
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end

L9_1.get_loot_value = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2._battle_start_thread
  if L2_2 then
    return
  end
  L2_2 = L1_1.instance
  L3_2 = L2_2.islands
  L5_2 = A0_2
  L4_2 = A0_2.get_mine_model
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "mine not found"
    L5_2(L6_2)
    return
  end
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "on_fight_click:"
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_attackpoints
  L8_2 = L2_2
  L7_2 = L2_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  if L5_2 < 1 then
    L6_2 = L2_1.add_attackpoints
    L6_2()
    return
  end
  L6_2 = require
  L7_2 = "window.islands.select_attack_heroes_modal"
  L6_2 = L6_2(L7_2)
  L8_2 = L3_2
  L7_2 = L3_2.is_revenge_started
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L9_2 = L3_2
    L8_2 = L3_2.get_attacked_at
    L8_2 = L8_2(L9_2)
    if L8_2 then
      goto lbl_45
    end
  end
  L9_2 = L2_2
  L8_2 = L2_2.server_time
  L8_2 = L8_2(L9_2)
  ::lbl_45::
  L9_2 = L5_1.islands_settings
  L9_2 = L9_2.attack_time
  L10_2 = Sandbox
  L10_2 = L10_2.LuaThread
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = L6_2
    L1_3 = {}
    L2_3 = L8_2
    L3_3 = L9_2
    L2_3 = L2_3 + L3_3
    L1_3.locked_to = L2_3
    L2_3 = L7_2
    L2_3 = not L2_3
    L1_3.force_reset_heroes = L2_3
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if not L1_3 then
      L1_3 = L0_3.timeout
      if L1_3 then
        L1_3 = L4_1.show
        L2_3 = {}
        L3_3 = TRSTR
        L3_3 = L3_3["guild.select_heroes_timout"]
        L2_3.text = L3_3
        L2_3.with_close = false
        
        function L3_3()
          local L0_4, L1_4
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.check_timeout
          L0_4(L1_4)
        end
        
        L2_3.on_close = L3_3
        L1_3(L2_3)
      end
      A0_2._battle_start_thread = nil
      return
    end
    A0_2._lock_timeout = true
    L2_3 = L0_3
    L1_3 = L0_3.get_selected_list
    L1_3 = L1_3(L2_3)
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.server_time
    L2_3 = L2_3(L3_3)
    L3_3 = L3_1
    L4_3 = {}
    L5_3 = TRSTR
    L5_3 = L5_3["guild_expedition.locking"]
    L4_3[1] = L5_3
    L3_3 = L3_3(L4_3)
    L4_3 = L3_2
    L5_3 = L4_3
    L4_3 = L4_3.get_revenge_params
    L6_3 = L1_3
    L7_3 = A0_2._place_id
    L8_3 = L2_3
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
    L6_3 = L3_3
    L5_3 = L3_3.close
    L5_3(L6_3)
    if not L4_3 then
      L5_3 = L4_1.show
      L6_3 = {}
      L7_3 = TRSTR
      L7_3 = L7_3["guild_expedition.failed_lock"]
      L6_3.text = L7_3
      L5_3(L6_3)
      A0_2._battle_start_thread = nil
      return
    end
    L5_3 = L6_1.start_islands_revenge_battle
    L6_3 = L4_3
    L5_3 = L5_3(L6_3)
    L6_3 = L2_2
    L7_3 = L6_3
    L6_3 = L6_3.execute
    L8_3 = L5_3
    L6_3 = L6_3(L7_3, L8_3)
    if L6_3 then
      L6_3 = L0_3.auto_battle
      if L6_3 then
        L6_3 = A0_2.scene
        L7_3 = L6_3
        L6_3 = L6_3.play_auto_battle
        L8_3 = {}
        L8_3.heroes = L1_3
        L9_3 = L4_2
        L10_3 = L9_3
        L9_3 = L9_3.get_units
        L11_3 = A1_2
        L9_3 = L9_3(L10_3, L11_3)
        L8_3.enemies = L9_3
        L8_3.battle_at = L2_3
        L9_3 = A0_2._place_id
        L8_3.place_id = L9_3
        L6_3(L7_3, L8_3)
      else
        L6_3 = require
        L7_3 = "scenes.islands_revenge_battle_scene"
        L6_3 = L6_3(L7_3)
        L7_3 = assert
        L8_3 = L3_2
        L9_3 = L8_3
        L8_3 = L8_3.create_revenge_battle
        L10_3 = L1_3
        L11_3 = A0_2._place_id
        L12_3 = A1_2
        L13_3 = L5_3.start_id
        L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L8_3(L9_3, L10_3, L11_3, L12_3, L13_3)
        L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
        L8_3 = require
        L9_3 = "ui.scene_manager"
        L8_3 = L8_3(L9_3)
        L10_3 = L6_3
        L9_3 = L6_3.send_start_stat
        L11_3 = L5_3
        L12_3 = A1_2
        L13_3 = A0_2._place_id
        L9_3(L10_3, L11_3, L12_3, L13_3)
        L9_3 = L8_1.send_gameplay_event
        if L9_3 then
          L9_3 = L8_1.send_gameplay_event
          L10_3 = "start"
          L9_3(L10_3)
        end
        L10_3 = L8_3
        L9_3 = L8_3.present
        L11_3 = L6_3.name
        L12_3 = {}
        L12_3.battle = L7_3
        L12_3.battle_at = L2_3
        L9_3(L10_3, L11_3, L12_3)
      end
    end
    A0_2._battle_start_thread = nil
  end
  
  L10_2 = L10_2(L11_2)
  A0_2._battle_start_thread = L10_2
  L11_2 = A0_2
  L10_2 = A0_2.start_thread
  L12_2 = A0_2._battle_start_thread
  L10_2(L11_2, L12_2)
end

L9_1.on_fight_click = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "filter_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L9_1.fill_search_filters = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_block"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L9_1.setup_chests_block = L10_1
return L9_1
