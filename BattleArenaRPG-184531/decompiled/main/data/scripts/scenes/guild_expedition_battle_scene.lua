local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.pvp_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.guild_expedition_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.guild_expedition_boss_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.guild_expedition_battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.spaceport_class"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.message_box"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "scenes.base_battle_scene"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.scene_manager"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.constants"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.context"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.commands"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.anim.edge_show"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.popup"
L16_1 = L16_1(L17_1)
L17_1 = 1
L18_1 = L0_1.class
L19_1 = L10_1
L18_1 = L18_1(L19_1)
L18_1.name = "GuildExpeditionBattleScene"

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "guild_expedition_battle"
end

L18_1._init = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "GuildExpeditionScene create_battle"
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = A0_2.battle_start_data
  L2_2 = L2_2.opponent_type
  L3_2 = L12_1.expedition_opponent_type
  L3_2 = L3_2.pve_boss
  if L2_2 == L3_2 then
    L2_2 = L3_1.create
    L3_2 = A0_2.battle_start_data
    L4_2 = L13_1.instance
    L2_2 = L2_2(L3_2, L4_2)
    L1_2 = L2_2
  else
    L2_2 = L2_1.create
    L3_2 = A0_2.battle_start_data
    L4_2 = L13_1.instance
    L2_2 = L2_2(L3_2, L4_2)
    L1_2 = L2_2
  end
  L3_2 = L1_2
  L2_2 = L1_2.init_left_camp
  L4_2 = A0_2.heroes_data
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_right_camp
  L4_2 = A0_2.enemies_data
  L2_2(L3_2, L4_2)
  L2_2 = L4_1
  L3_2 = L1_2
  L4_2 = nil
  L5_2 = A0_2.background
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.battle = L2_2
  A0_2.background = nil
end

L18_1.create_battle = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  L3_2 = assert
  L4_2 = A1_2.opponent_id
  L3_2 = L3_2(L4_2)
  L2_2.opponent_id = L3_2
  L3_2 = A1_2.seed
  L2_2.seed = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.type
  L2_2.opponent_type = L3_2
  L3_2 = L13_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.at = L3_2
  A0_2.battle_start_data = L2_2
  L2_2 = A1_2.expedition_id
  A0_2.expedition_id = L2_2
  L2_2 = A1_2.opponent_id
  A0_2.opponent_id = L2_2
  L2_2 = {}
  L3_2 = "guild_expedition"
  L2_2[1] = L3_2
  A0_2.stat_mechanics = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_heroes_data
  L4_2 = A1_2.heroes
  L5_2 = "guild_expedition"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2.enemies_data = L2_2
  L2_2 = ipairs
  L3_2 = A1_2.opponent
  L3_2 = L3_2.units
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.is_dead
    if not L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.enemies_data
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = A1_2.background
  A0_2.background = L2_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_Main"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/battle/guild_expedition_screen.layout"
  L6_2 = ""
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.expedition_gui = L3_2
  L3_2 = A0_2.expedition_gui
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = A0_2.expedition_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "time"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.time_label = L3_2
  L3_2 = A0_2.expedition_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pause"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
  end
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "player_auras"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2.left
  L7_2 = L4_2.position
  L7_2 = L7_2.top
  L7_2 = L7_2 - 25
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "opponent_auras"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L5_2.position
  L7_2 = L7_2.left
  L8_2 = L5_2.position
  L8_2 = L8_2.top
  L8_2 = L8_2 - 25
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L6_2 = L15_1.show_drop_down
  L7_2 = A0_2.expedition_gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "timer_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L17_1
  L6_2(L7_2, L8_2)
  L6_2 = L15_1.show_drop_up
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "heroes"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L17_1
  L6_2(L7_2, L8_2)
  L6_2 = L15_1.show_drop_up
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "heroes_bg"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L17_1
  L6_2(L7_2, L8_2)
end

L18_1.present = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  A0_2.heroes_data = L3_2
  L3_2 = L13_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = nil
    L10_2 = L8_2.type
    L11_2 = L12_1.unit_type
    L11_2 = L11_2.hero
    if L10_2 ~= L11_2 then
      L10_2 = L8_2.type
      L11_2 = L12_1.unit_type
      L11_2 = L11_2.pet
      if L10_2 ~= L11_2 then
        goto lbl_34
      end
    end
    L10_2 = L13_1.instance
    L10_2 = L10_2.model
    L10_2 = L10_2.guild_expedition_heroes
    L11_2 = L8_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2
    L10_2 = L10_2.dump
    L12_2 = A0_2.expedition_id
    L13_2 = L13_1.instance
    L14_2 = L13_2
    L13_2 = L13_2.server_time
    L13_2, L14_2 = L13_2(L14_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L9_2 = L10_2
    goto lbl_46
    ::lbl_34::
    L10_2 = L8_2.type
    L11_2 = L12_1.unit_type
    L11_2 = L11_2.mercenary
    if L10_2 == L11_2 then
      L10_2 = L13_1.instance
      L10_2 = L10_2.model
      L10_2 = L10_2.mercenaries
      L10_2 = L10_2[A2_2]
      L11_2 = L10_2
      L10_2 = L10_2.dump
      L10_2 = L10_2(L11_2)
      L9_2 = L10_2
    end
    ::lbl_46::
    if L9_2 then
      L10_2 = L8_2.type
      L9_2.type = L10_2
      L9_2.selected_at = L3_2
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.heroes_data
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

L18_1.load_heroes_data = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L18_1.is_autoplay_visible = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L18_1.is_speedup_visible = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.update = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.autoplay
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.emmit_cast_manual_skill
    L4_2 = A0_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.get_target_position
    L4_2, L5_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2)
  end
end

L18_1.on_hero_click = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.expedition_gui
  L1_2.enabled = false
  L1_2 = L13_1.instance
  L2_2 = A0_2.opponent_id
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = A0_2.battle
    L0_3 = L0_3.model
    L1_3 = L0_3
    L0_3 = L0_3.get_log
    L0_3 = L0_3(L1_3)
    L1_3 = L14_1.set_guild_expedition_battle_result
    L2_3 = {}
    L2_3.log = L0_3
    L3_3 = L2_2
    L2_3.opponent_id = L3_3
    L3_3 = A0_2.expedition_id
    L2_3.expedition_id = L3_3
    L3_3 = L0_3.result
    L2_3.result_code = L3_3
    L1_3 = L1_3(L2_3)
    L2_3 = L16_1.show
    L3_3 = {}
    L4_3 = TRSTR
    L4_3 = L4_3["guild_expedition.finishing"]
    L3_3.text = L4_3
    L2_3 = L2_3(L3_3)
    L3_3 = L13_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.exec_drop_sync_command
    L5_3 = L1_3
    L3_3, L4_3 = L3_3(L4_3, L5_3)
    L6_3 = L2_3
    L5_3 = L2_3.close
    L5_3(L6_3)
    L5_3 = 0
    L6_3 = ipairs
    L7_3 = L0_3.heroes
    L6_3, L7_3, L8_3 = L6_3(L7_3)
    for L9_3, L10_3 in L6_3, L7_3, L8_3 do
      L11_3 = L10_3.damage_done
      L5_3 = L5_3 + L11_3
    end
    L6_3 = application
    L6_3 = L6_3.stat
    L7_3 = L6_3
    L6_3 = L6_3.send_event
    L8_3 = A0_2.battle
    L8_3 = L8_3.model
    L9_3 = L8_3
    L8_3 = L8_3.get_result_status_for_stats
    L10_3 = true
    L8_3 = L8_3(L9_3, L10_3)
    L9_3 = L0_1.merge
    L10_3 = L18_1.get_stat_data
    L11_3 = L1_3.args
    L11_3 = L11_3.opponent_id
    L10_3 = L10_3(L11_3)
    L11_3 = {}
    L11_3.value = L5_3
    L12_3 = L0_3.heroes
    L12_3 = #L12_3
    L11_3.count = L12_3
    L9_3, L10_3, L11_3, L12_3, L13_3 = L9_3(L10_3, L11_3)
    L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
    if not L3_3 then
      L6_3 = L9_1.show
      L7_3 = {}
      L8_3 = TRSTR
      L8_3 = L8_3.ERROR
      L7_3.title = L8_3
      L8_3 = L13_1.instance
      L8_3 = L8_3.guild
      L8_3 = L8_3.format_error_message
      L9_3 = L4_3
      L10_3 = "guild_expedition.failed_finish"
      L8_3 = L8_3(L9_3, L10_3)
      L7_3.text = L8_3
      L6_3(L7_3)
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.pop_delayed
      L6_3(L7_3)
      return
    end
    L6_3 = A0_2.battle
    L6_3 = L6_3.model
    L7_3 = L6_3
    L6_3 = L6_3.is_canceled
    L6_3 = L6_3(L7_3)
    if L6_3 then
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.pop_delayed
      L6_3(L7_3)
      return
    end
    L6_3 = {}
    L6_3.log = L0_3
    L7_3 = {}
    L6_3.result = L7_3
    L7_3 = L6_3.result
    L8_3 = L0_3.result
    L7_3.code = L8_3
    L7_3 = L6_3.result
    L8_3 = A0_2.battle
    L8_3 = L8_3.model
    L9_3 = L8_3
    L8_3 = L8_3.get_stars
    L8_3 = L8_3(L9_3)
    L7_3.stars = L8_3
    L7_3 = L2_2
    L6_3.opponent_id = L7_3
    L7_3 = L1_3.coins_reward
    L6_3.coins_reward = L7_3
    L7_3 = L1_3.exp_reward
    L6_3.exp_reward = L7_3
    L7_3 = L1_3.new_hp
    L6_3.curr_health = L7_3
    L7_3 = L1_3.full_hp
    L6_3.max_health = L7_3
    L7_3 = L1_3.old_hp
    L8_3 = L1_3.new_hp
    L7_3 = L7_3 - L8_3
    L6_3.dmg_dealt = L7_3
    L7_3 = require
    L8_3 = "window.guild.expedition_battle_end_modal"
    L7_3 = L7_3(L8_3)
    L8_3 = L7_3
    L9_3 = L6_3
    L10_3 = L3_3
    L8_3 = L8_3(L9_3, L10_3)
    L10_3 = L8_3
    L9_3 = L8_3.show
    L9_3(L10_3)
    L10_3 = L8_3
    L9_3 = L8_3.wait_close
    L9_3(L10_3)
    L10_3 = L8_3
    L9_3 = L8_3.get_drop_resources
    L9_3 = L9_3(L10_3)
    L10_3 = next
    L11_3 = L9_3
    L10_3 = L10_3(L11_3)
    if not L10_3 then
      L9_3 = nil
    end
    L10_3 = {}
    L10_3.drop_resources = L9_3
    L11_3 = L0_3.result
    L12_3 = L12_1.battle_result_code
    L12_3 = L12_3.win
    if L11_3 == L12_3 then
      L11_3 = L2_2
      L10_3.opponent_id = L11_3
      L12_3 = L8_3
      L11_3 = L8_3.get_chest
      L11_3 = L11_3(L12_3)
      L10_3.chest = L11_3
    end
    L11_3 = A0_2
    L12_3 = L11_3
    L11_3 = L11_3.pop_delayed
    L13_3 = L10_3
    L11_3(L12_3, L13_3)
  end
  
  L3_2(L4_2, L5_2)
end

L18_1.on_complete = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L0_1.copy
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L9_2 = L0_1.wraptable
    L10_2 = L5_1.units
    L10_2 = L10_2.by_id
    L11_2 = L7_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = {}
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.def = L9_2
    L9_2 = A0_2.battle
    L9_2 = L9_2.model
    L10_2 = L9_2
    L9_2 = L9_2.get_unit
    L11_2 = L8_2.unit_id
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      L8_2.is_dead = true
      L8_2.hp_percent = 0
      L8_2.mp_percent = 0
    else
      L11_2 = L9_2
      L10_2 = L9_2.is_alive
      L10_2 = L10_2(L11_2)
      L10_2 = not L10_2
      L8_2.is_dead = L10_2
      L11_2 = L9_2
      L10_2 = L9_2.get_hp_percent
      L10_2 = L10_2(L11_2)
      L8_2.hp_percent = L10_2
      L11_2 = L9_2
      L10_2 = L9_2.get_mp_percent
      L10_2 = L10_2(L11_2)
      L8_2.mp_percent = L10_2
    end
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
  return L2_2
end

L18_1.get_units_list = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "battle_start"
  L4_2 = L0_1.merge
  L5_2 = L18_1.get_stat_data
  L6_2 = A0_2.args
  L6_2 = L6_2.opponent_id
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = A0_2.args
  L7_2 = L7_2.heroes
  L7_2 = #L7_2
  L6_2.count = L7_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
end

L18_1.send_start_stat = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L13_1.instance
  L1_2 = L1_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.expedition
  L2_2 = L1_2
  L1_2 = L1_2.get_active
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L13_1.instance
  L3_2 = L3_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.expedition
  L4_2 = L3_2
  L3_2 = L3_2.get_level_def
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.opponents
  L4_2 = L4_2[A0_2]
  L4_2 = L4_2.type
  L5_2 = {}
  L5_2.mechanics = "guild_expedition"
  L6_2 = tostring
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L5_2.k1 = L6_2
  L6_2 = tostring
  L7_2 = L1_2
  L6_2 = L6_2(L7_2)
  L5_2.k2 = L6_2
  L6_2 = tostring
  L7_2 = A0_2
  L6_2 = L6_2(L7_2)
  L5_2.k3 = L6_2
  L6_2 = L13_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.get_guild_name
  L6_2 = L6_2(L7_2)
  L5_2.type = L6_2
  L6_2 = L12_1.expedition_opponent_type
  L6_2 = L6_2._tostring
  L6_2 = L6_2[L4_2]
  L5_2.item = L6_2
  return L5_2
end

L18_1.get_stat_mechanics = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.get_stat_mechanics
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  return L1_2
end

L18_1.get_stat_data = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = "opponent_hp_icon"
  L5_2 = "opponent_pd_icon"
  L6_2 = 30
  L7_2 = A0_2.hp_mod
  if 100 < L7_2 then
    L8_2 = A1_2
    L7_2 = A1_2.createWidget
    L9_2 = "MaskImageWidget"
    L10_2 = "ng_common_skill_icon_small"
    L11_2 = MyGUI
    L11_2 = L11_2.IntCoord
    L12_2 = A2_2
    L13_2 = 5
    L14_2 = 25
    L15_2 = 22
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L12_2 = MyGUI
    L12_2 = L12_2.Align
    L12_2 = L12_2()
    L13_2 = "skill"
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L8_2 = L8_1.get_skill_icon
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L7_2.image = L8_2
    L9_2 = L7_2
    L8_2 = L7_2.findSkinWidget
    L10_2 = "frame"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.colour = "#00ff00"
    L9_2 = L7_2
    L8_2 = L7_2.eventMouseButtonPressed
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A3_2
      L1_3 = L0_3
      L0_3 = L0_3.show_on_widget
      L2_3 = L7_2
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["hp_mod.header"]
      L3_3.name = L4_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["hp_mod.text"]
      L7_3 = A0_2.hp_mod
      L7_3 = L7_3 - 100
      L5_3.percent = L7_3
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L8_2(L9_2, L10_2)
    A2_2 = A2_2 - L6_2
  end
  L7_2 = A0_2.pd_mod
  if 100 < L7_2 then
    L8_2 = A1_2
    L7_2 = A1_2.createWidget
    L9_2 = "MaskImageWidget"
    L10_2 = "ng_common_skill_icon_small"
    L11_2 = MyGUI
    L11_2 = L11_2.IntCoord
    L12_2 = A2_2
    L13_2 = 5
    L14_2 = 25
    L15_2 = 22
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L12_2 = MyGUI
    L12_2 = L12_2.Align
    L12_2 = L12_2()
    L13_2 = "skill"
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L8_2 = L8_1.get_skill_icon
    L9_2 = L5_2
    L8_2 = L8_2(L9_2)
    L7_2.image = L8_2
    L9_2 = L7_2
    L8_2 = L7_2.findSkinWidget
    L10_2 = "frame"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.colour = "#00ff00"
    L9_2 = L7_2
    L8_2 = L7_2.eventMouseButtonPressed
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A3_2
      L1_3 = L0_3
      L0_3 = L0_3.show_on_widget
      L2_3 = L7_2
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["pd_mod.header"]
      L3_3.name = L4_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["pd_mod.text"]
      L7_3 = A0_2.pd_mod
      L7_3 = L7_3 - 100
      L5_3.percent = L7_3
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L8_2(L9_2, L10_2)
  end
end

L18_1.load_mod_auras = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.update_auras
  L2_2 = A0_2
  L3_2 = {}
  L3_2[2] = true
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L13_1.instance
  L2_2 = L2_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.expedition
  L3_2 = L2_2
  L2_2 = L2_2.get_level_def
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.battle_start_data
  L3_2 = L3_2.opponent_id
  L4_2 = L2_2.opponents
  L4_2 = L4_2.by_opponent_id
  L4_2 = L4_2[L3_2]
  L5_2 = 30
  L6_2 = L1_2[2]
  L6_2 = L5_2 * L6_2
  L6_2 = 200 - L6_2
  L7_2 = L18_1.load_mod_auras
  L8_2 = L4_2
  L9_2 = A0_2.gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "opponent_auras"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L6_2
  L11_2 = A0_2.skill_popup
  L7_2(L8_2, L9_2, L10_2, L11_2)
end

L18_1.update_auras = L19_1
return L18_1
