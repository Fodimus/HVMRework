local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "scenes.clanwar_scene"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.clanwar.battle.select_heroes_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.guild.clanwar.battle.select_titans_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "scenes.clanwar_battle_scene"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "scenes.clanwar_boss_battle_scene"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.guild.clanwar.battle.zone_attack_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "map.clanwar_map"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.guild.clanwar.group_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "model.defs"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.item_cell"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.string"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "ui.rewards_info_popup"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "ui.drop_target"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.anim.counter"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "ui.utils"
L22_1 = L22_1(L23_1)
L23_1 = L0_1.class
L24_1 = L20_1
L23_1 = L23_1(L24_1)

function L24_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L23_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  A0_2._perk_id = A2_2
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_clanwar_buff_count
  L6_2 = A0_2._perk_id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L21_1
  L6_2 = {}
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "lb"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.object = L7_2
  L6_2.value = L4_2
  L6_2.window = A3_2
  L7_2 = L18_1.int_to_string
  L6_2.format = L7_2
  L5_2 = L5_2(L6_2)
  A0_2._counter = L5_2
end

L23_1._init = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1.baseclass
  L1_2 = L1_2.end_drop
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_counter
  L1_2(L2_2)
end

L23_1.end_drop = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_clanwar_buff_count
  L3_2 = A0_2._perk_id
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._counter
  L3_2 = L2_2
  L2_2 = L2_2.set_target
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L23_1.update_counter = L24_1
L24_1 = L0_1.class
L25_1 = L1_1
L24_1 = L24_1(L25_1)
L24_1.name = "ClanwarSceneAttack"

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.name = "ui/clanwar/attack_scene_gui.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "buttons"
  L5_2.layout = "ui/common/scene_chat_heroes.layout"
  L6_2 = {}
  L6_2.container = "_Main"
  L6_2.name = "select_popup_layout"
  L6_2.layout = "ui/guild/clanwar/attack_modal.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
end

L24_1._init = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "scenes.scene_popup"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.extend
  L2_2 = A0_2
  L3_2 = L24_1
  L1_2(L2_2, L3_2)
end

L24_1.setup_scene_popup = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._in_present = true
  L2_2 = L2_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.action_update
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.phase
  A0_2.phase = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_resources
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = L0_1.pause
    L1_3 = 1
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.check_finished
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
  A0_2._in_present = nil
end

L24_1.present = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.is_valid
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = true
        return L2_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L24_1.guild_is_available = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L24_1.baseclass
  L1_2 = L1_2.setup_scene_gui
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "group"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/clanwars/icon_group.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
end

L24_1.setup_scene_gui = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "perks_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = L16_1.clanwar_buffs
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L1_2
    L7_2 = L1_2.findWidget
    L9_2 = "drop_target_perk_"
    L10_2 = L6_2.id
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = L17_1.fill_clanwar_perk
      L10_2 = L7_2
      L9_2 = L7_2.findWidget
      L11_2 = "img"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = {}
      L11_2 = L6_2.id
      L10_2.id = L11_2
      L11_2 = {}
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = L22_1.setup_button_click
      L9_2 = L7_2
      
      function L10_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L1_3 = L19_1.get_reward_info
        L2_3 = {}
        L3_3 = L6_2.id
        L2_3.id = L3_3
        L2_3.string_type = "clanwar_perk"
        L1_3 = L1_3(L2_3)
        if L1_3 then
          L2_3 = L1_3.title
          if L2_3 then
            L2_3 = A0_2
            L3_3 = L2_3
            L2_3 = L2_3.show_popup
            L4_3 = A0_3
            L5_3 = L1_3.title
            L6_3 = "\n"
            L7_3 = L1_3.description
            L5_3 = L5_3 .. L6_3 .. L7_3
            L2_3(L3_3, L4_3, L5_3)
          end
        end
      end
      
      L8_2(L9_2, L10_2)
      L8_2 = "drop_target_perk_"
      L9_2 = L6_2.id
      L8_2 = L8_2 .. L9_2
      L9_2 = L23_1
      L10_2 = L7_2
      L11_2 = L6_2.id
      L12_2 = A0_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      A0_2[L8_2] = L9_2
    end
  end
end

L24_1.setup_perks = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1
  L2_2 = "_dark"
  return L1_2(L2_2)
end

L24_1.create_map = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "outside"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = assert
  L3_2 = A0_2.gui_subitems
  L3_2 = L3_2.select_popup_layout
  L2_2 = L2_2(L3_2)
  L3_2 = L13_1
  L4_2 = L2_2
  L5_2 = L1_2
  L6_2 = A0_2.division_id
  L7_2 = A0_2.guild
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.select_popup_gui = L3_2
  L3_2 = A0_2.select_popup_gui
  L3_2.scene = A0_2
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2.select_popup_gui
  L5_2 = L5_2.thread
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.scene_state
  L3_2 = L3_2.zone_id
  if L3_2 then
    L3_2 = A0_2.map
    L4_2 = L3_2
    L3_2 = L3_2.set_zone_pos
    L5_2 = A0_2.scene_state
    L5_2 = L5_2.zone_id
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.show_zone_popup_modal
    L5_2 = A0_2.scene_state
    L5_2 = L5_2.zone_id
    L3_2(L4_2, L5_2)
  end
end

L24_1.create_select_popup = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_finished
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
end

L24_1.process_events = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_zone_popup_modal
  L4_2 = A1_2._def
  L4_2 = L4_2.id
  L2_2(L3_2, L4_2)
end

L24_1.on_building_clicked = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[clanwar] show zone attack popup modal"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if not A1_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_finished
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.guild_is_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L2_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3
    L0_3 = A0_2.select_popup_gui
    L1_3 = L0_3
    L0_3 = L0_3.show_zone
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.select_popup_gui
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2.select_popup_gui
    L1_3 = L0_3
    L0_3 = L0_3.get_attack_data
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L1_3 = A0_2.scene_state
      L2_3 = L0_3.zone_id
      L1_3.zone_id = L2_3
      L1_3 = L3_1.clanwar_lock_zone
      L2_3 = {}
      L3_3 = L0_3.division_id
      L2_3.division_id = L3_3
      L3_3 = L0_3.zone_id
      L2_3.zone_id = L3_3
      L3_3 = L0_3.defender
      L2_3.defender = L3_3
      L3_3 = L0_3.team_id
      L2_3.team_id = L3_3
      L2_3.lock = true
      L3_3 = L0_3.boss
      L3_3 = not L3_3
      L3_3 = not L3_3
      L2_3.boss = L3_3
      L1_3 = L1_3(L2_3)
      L2_3 = L5_1.show
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["guild_expedition.locking"]
      L3_3.text = L4_3
      L2_3 = L2_3(L3_3)
      L3_3 = L2_2
      L4_3 = L3_3
      L3_3 = L3_3.exec_sync_command
      L5_3 = L1_3
      L3_3, L4_3 = L3_3(L4_3, L5_3)
      L6_3 = L2_3
      L5_3 = L2_3.close
      L5_3(L6_3)
      if not L3_3 then
        L5_3 = L6_1.show
        L6_3 = {}
        L7_3 = TRSTR
        L7_3 = L7_3.ERROR
        L6_3.title = L7_3
        L7_3 = L2_2.guild
        L7_3 = L7_3.format_error_message
        L8_3 = L4_3
        L9_3 = "guild_expedition.failed_lock"
        L7_3 = L7_3(L8_3, L9_3)
        L6_3.text = L7_3
        L5_3(L6_3)
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.show_zone_popup_modal
        L7_3 = A0_2.scene_state
        L7_3 = L7_3.zone_id
        L5_3(L6_3, L7_3)
        return
      end
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.guild_is_available
      L5_3 = L5_3(L6_3)
      if not L5_3 then
        L5_3 = nil
        return L5_3
      end
      L5_3 = nil
      L6_3 = L0_3.is_titan
      if L6_3 then
        L6_3 = L10_1
        L7_3 = {}
        L8_3 = L0_3.zone
        L8_3 = L8_3.locked_to
        L7_3.locked_to = L8_3
        L8_3 = L2_2.guild
        L8_3 = L8_3.model
        L8_3 = L8_3.clanwar
        L8_3 = L8_3.info
        L8_3 = L8_3.phase
        L7_3.phase = L8_3
        L6_3 = L6_3(L7_3)
        L5_3 = L6_3
      else
        L6_3 = L9_1
        L7_3 = {}
        L8_3 = L0_3.zone
        L8_3 = L8_3.locked_to
        L7_3.locked_to = L8_3
        L8_3 = L2_2.guild
        L8_3 = L8_3.model
        L8_3 = L8_3.clanwar
        L8_3 = L8_3.info
        L8_3 = L8_3.phase
        L7_3.phase = L8_3
        L6_3 = L6_3(L7_3)
        L5_3 = L6_3
      end
      L7_3 = L5_3
      L6_3 = L5_3.show
      L6_3(L7_3)
      L7_3 = L5_3
      L6_3 = L5_3.wait_close
      L6_3(L7_3)
      L6_3 = L5_3.accepted
      if not L6_3 then
        L6_3 = L3_1.clanwar_lock_zone
        L7_3 = {}
        L8_3 = L0_3.division_id
        L7_3.division_id = L8_3
        L8_3 = L0_3.zone_id
        L7_3.zone_id = L8_3
        L7_3.lock = false
        L8_3 = L0_3.defender
        L7_3.defender = L8_3
        L8_3 = L0_3.team_id
        L7_3.team_id = L8_3
        L8_3 = L0_3.boss
        L8_3 = not L8_3
        L8_3 = not L8_3
        L7_3.boss = L8_3
        L6_3 = L6_3(L7_3)
        L7_3 = L2_2
        L8_3 = L7_3
        L7_3 = L7_3.exec_sync_command
        L9_3 = L6_3
        L7_3(L8_3, L9_3)
        L7_3 = L5_3.timeout
        if L7_3 then
          L7_3 = L6_1.show
          L8_3 = {}
          L9_3 = TRSTR
          L9_3 = L9_3["guild.select_heroes_timout"]
          L8_3.text = L9_3
          L8_3.with_close = false
          
          function L9_3()
            local L0_4, L1_4
            L0_4 = A0_2
            L1_4 = L0_4
            L0_4 = L0_4.check_finished
            L0_4(L1_4)
          end
          
          L8_3.on_close = L9_3
          L7_3(L8_3)
        end
        L7_3 = A0_2
        L8_3 = L7_3
        L7_3 = L7_3.show_zone_popup_modal
        L9_3 = A0_2.scene_state
        L9_3 = L9_3.zone_id
        L7_3(L8_3, L9_3)
        return
      end
      L7_3 = L5_3
      L6_3 = L5_3.get_selected_list
      L6_3 = L6_3(L7_3)
      L8_3 = L5_3
      L7_3 = L5_3.get_selected_perks
      L7_3 = L7_3(L8_3)
      L8_3 = L3_1.start_clanwar_battle
      L9_3 = {}
      L10_3 = L0_3.division_id
      L9_3.division_id = L10_3
      L10_3 = L0_3.zone_id
      L9_3.zone_id = L10_3
      L9_3.heroes = L6_3
      L9_3.perks = L7_3
      L10_3 = L0_3.defender
      L9_3.defender = L10_3
      L10_3 = L0_3.team_id
      L9_3.team_id = L10_3
      L10_3 = L0_3.boss
      L10_3 = not L10_3
      L10_3 = not L10_3
      L9_3.boss = L10_3
      L8_3 = L8_3(L9_3)
      L9_3 = L5_1.show
      L10_3 = {}
      L11_3 = TRSTR
      L11_3 = L11_3["guild_expedition.locking"]
      L10_3.text = L11_3
      L9_3 = L9_3(L10_3)
      L2_3 = L9_3
      L9_3 = L2_2
      L10_3 = L9_3
      L9_3 = L9_3.exec_sync_command
      L11_3 = L8_3
      L12_3 = true
      L9_3, L10_3 = L9_3(L10_3, L11_3, L12_3)
      L4_3 = L10_3
      L3_3 = L9_3
      L10_3 = L2_3
      L9_3 = L2_3.close
      L9_3(L10_3)
      if not L3_3 then
        L9_3 = L6_1.show
        L10_3 = {}
        L11_3 = TRSTR
        L11_3 = L11_3.ERROR
        L10_3.title = L11_3
        L11_3 = L2_2
        L12_3 = L11_3
        L11_3 = L11_3.format_error_message
        L13_3 = L4_3
        L14_3 = "guild_expedition.failed_start"
        L11_3 = L11_3(L12_3, L13_3, L14_3)
        L10_3.text = L11_3
        L9_3(L10_3)
        return
      end
      L9_3 = L2_2.clanwar
      L10_3 = L9_3
      L9_3 = L9_3.load_heroes_data
      L11_3 = L6_3
      L9_3 = L9_3(L10_3, L11_3)
      L10_3 = L8_3.battle_with_boss
      if L10_3 then
        L10_3 = L12_1.send_start_stat
        L11_3 = L0_3
        L12_3 = L6_3
        L13_3 = L7_3
        L10_3(L11_3, L12_3, L13_3)
        L10_3 = L4_1
        L11_3 = L10_3
        L10_3 = L10_3.present
        L12_3 = L12_1.name
        L13_3 = {}
        L14_3 = L0_3.division_id
        L13_3.division_id = L14_3
        L14_3 = L0_3.zone_id
        L13_3.zone_id = L14_3
        L13_3.heroes = L9_3
        L14_3 = L2_2.clanwar
        L15_3 = L14_3
        L14_3 = L14_3.create_boss_battle
        L16_3 = L9_3
        L17_3 = L0_3
        L18_3 = L8_3.battle_start_at
        L19_3 = L8_3.battle_phase
        L20_3 = L7_3
        L14_3 = L14_3(L15_3, L16_3, L17_3, L18_3, L19_3, L20_3)
        L13_3.battle = L14_3
        L14_3 = L8_3.battle_start_at
        L13_3.battle_at = L14_3
        L10_3(L11_3, L12_3, L13_3)
      else
        L10_3 = L11_1.send_start_stat
        L11_3 = L0_3
        L12_3 = L6_3
        L13_3 = L7_3
        L10_3(L11_3, L12_3, L13_3)
        L10_3 = L4_1
        L11_3 = L10_3
        L10_3 = L10_3.present
        L12_3 = L11_1.name
        L13_3 = {}
        L14_3 = L0_3.division_id
        L13_3.division_id = L14_3
        L14_3 = L0_3.zone_id
        L13_3.zone_id = L14_3
        L13_3.heroes = L9_3
        L14_3 = L0_3.team
        L13_3.opponents = L14_3
        L14_3 = L0_3.user
        L13_3.opponent = L14_3
        L14_3 = L2_2.clanwar
        L15_3 = L14_3
        L14_3 = L14_3.create_battle
        L16_3 = L9_3
        L17_3 = L0_3
        L18_3 = L8_3.battle_start_at
        L19_3 = L8_3.battle_phase
        L20_3 = L7_3
        L14_3 = L14_3(L15_3, L16_3, L17_3, L18_3, L19_3, L20_3)
        L13_3.battle = L14_3
        L14_3 = L8_3.battle_start_at
        L13_3.battle_at = L14_3
        L14_3 = L0_3.team_id
        L13_3.opponent_team_id = L14_3
        L10_3(L11_3, L12_3, L13_3)
      end
    else
      L1_3 = A0_2.scene_state
      L1_3.zone_id = nil
    end
  end
  
  L3_2(L4_2, L5_2)
end

L24_1.show_zone_popup_modal = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L24_1.baseclass
  L1_2 = L1_2.on_modals_changed
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_finished
  L1_2(L2_2)
end

L24_1.on_modals_changed = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.guild
  if L1_2 then
    L1_2 = A0_2.top_modal
    if not L1_2 then
      L1_2 = A0_2._in_present
      if not L1_2 then
        L1_2 = L6_1.is_active
        L1_2 = L1_2()
        if not L1_2 then
          L1_2 = A0_2.guild
          L1_2 = L1_2.model
          if L1_2 then
            L1_2 = L2_1.instance
            L1_2 = L1_2.clanwar
            L2_2 = L1_2
            L1_2 = L1_2.action_update
            L1_2 = L1_2(L2_2)
            L2_2 = A0_2.phase
            if L2_2 then
              L2_2 = A0_2.phase
              L3_2 = L1_2.phase
              if L2_2 == L3_2 then
                goto lbl_47
              end
            end
            L2_2 = log
            L2_2 = L2_2.info
            L3_2 = "[clanwar]"
            L4_2 = "phase change"
            L2_2(L3_2, L4_2)
            L2_2 = A0_2._in_update
            if L2_2 then
              L2_2 = log
              L2_2 = L2_2.info
              L3_2 = "[clanwar]"
              L4_2 = "phase change, skin pop - in update"
              L2_2(L3_2, L4_2)
            else
              L3_2 = A0_2
              L2_2 = A0_2.pop
              L2_2(L3_2)
            end
            L2_2 = true
            return L2_2
          end
        end
      end
    end
  end
  ::lbl_47::
end

L24_1.check_finished = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.action_update
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.state
  if L4_2 then
    L4_2 = L3_2.state
    L5_2 = L7_1.clanwar_state
    L5_2 = L5_2.battle
    if L4_2 == L5_2 then
      goto lbl_24
    end
  end
  L4_2 = TRSTR
  L4_2 = L4_2["clanwar.wnd.timer_complete"]
  L2_2.caption = L4_2
  do return end
  ::lbl_24::
  L4_2 = A0_2.phase
  L5_2 = L3_2.phase
  if L4_2 ~= L5_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["clanwar.wnd.timer_complete"]
    L2_2.caption = L4_2
    return
  end
  if L3_2 then
    L4_2 = L3_2.next_state
    if L4_2 then
      goto lbl_38
    end
  end
  L4_2 = 0
  ::lbl_38::
  L5_2 = L4_2 or L5_2
  if not L4_2 then
    L5_2 = 0
  end
  L6_2 = L2_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 - L6_2
  if L5_2 < 0 then
    L5_2 = 0
  end
  L6_2 = L8_1.timediff_tostring
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L2_2.caption = L6_2
end

L24_1.update_timer = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L24_1.baseclass
  L1_2 = L1_2.setup_resources
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_perks
  L1_2(L2_2)
end

L24_1.setup_resources = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.guild
  L3_2 = L15_1
  L4_2 = "donate_shop"
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L24_1.on_add_perks_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.guild
  L3_2 = L15_1
  L4_2 = nil
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L24_1.on_group_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["clanwar.attaks.info_hint_battle"]
  L2_2(L3_2, L4_2, L5_2)
end

L24_1.on_attacks_panel_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.guild_is_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.guild
  L3_2 = require
  L4_2 = "window.guild.clanwar.prepear.divisions_separation"
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.self_guild_info
  L5_2 = L3_2
  L6_2 = L4_2
  L7_2 = L2_2.model
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
end

L24_1.on_divisions_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.action_update
  L2_2 = L2_2(L3_2)
  L3_2 = nil
  L4_2 = L2_2.state
  L5_2 = L7_1.clanwar_state
  L5_2 = L5_2.battle
  if L4_2 == L5_2 then
    L4_2 = L2_2.phase
    if L4_2 then
      L4_2 = L0_1.format
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2["clanwar.timer_hint.state_battle"]
      L7_2 = L2_2.phase
      L5_2.phase = L7_2
      L7_2 = L16_1.clanwar_settings
      L7_2 = L7_2.battles_count
      L5_2.all_phase = L7_2
      L5_2[1] = L6_2
      L4_2 = L4_2(L5_2)
      L3_2 = L4_2
    end
  end
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L24_1.on_timer_panel_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.guild_is_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar_enemy_map_divisions
  L3_2 = A0_2.division_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_zone
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L24_1.get_zone_model = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_line_complete
  L3_2 = "intro"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.setup
    L1_2(L2_2)
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "drop_target_group"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "notification"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L15_1.need_notification
    L2_2 = L2_2()
    L1_2.visible = L2_2
  else
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.hide_all
    L1_2(L2_2)
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "drop_target_group"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "notification"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
end

L24_1.update_new = L25_1

function L25_1(A0_2)
  local L1_2
end

L24_1.update_approve_btn = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2
  L2_2 = A0_2.guild_is_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L2_1.instance
  L3_2 = L2_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.clanwar_enemy_map_divisions
  L4_2 = A0_2.division_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_zone
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.is_unlock_defend
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = nil
    return L6_2
  end
  L7_2 = L4_2
  L6_2 = L4_2.get_state
  L6_2 = L6_2(L7_2)
  L7_2 = L7_1.clanwar_zone_state
  L7_2 = L7_2.boss
  if L6_2 == L7_2 then
    L7_2 = TRSTR
    L7_2 = L7_2["clanwar.boss_name"]
    return L7_2
  end
  L8_2 = L4_2
  L7_2 = L4_2.get_defenders
  L10_2 = L2_2
  L9_2 = L2_2.server_time
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L10_2 = L4_2
  L9_2 = L4_2.get_killed
  L9_2 = L9_2(L10_2)
  L10_2 = 0
  L11_2 = ipairs
  L12_2 = L7_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.teams
    L16_2 = #L16_2
    L10_2 = L10_2 + L16_2
  end
  L11_2 = 0
  L12_2 = ipairs
  L13_2 = L9_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.teams
    L17_2 = #L17_2
    L11_2 = L11_2 + L17_2
  end
  L12_2 = L10_2 - L11_2
  L13_2 = L12_2
  L14_2 = "/"
  L15_2 = L10_2
  L13_2 = L13_2 .. L14_2 .. L15_2
  return L13_2
end

L24_1.get_zone_info_text = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.select_popup_gui
  if L2_2 then
    L2_2 = A0_2.select_popup_gui
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L24_1.update = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L24_1.show_final_boss = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_zone_popup_modal
  L4_2 = A1_2._def
  L4_2 = L4_2.id
  L2_2(L3_2, L4_2)
end

L24_1.on_final_boss_clicked = L25_1
return L24_1
