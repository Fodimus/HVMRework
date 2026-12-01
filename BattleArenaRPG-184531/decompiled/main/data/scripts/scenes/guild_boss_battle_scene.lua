local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.guild_boss_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.guild_boss_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "scenes.base_battle_scene"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.edge_show"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.player_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.resource_label"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.money_get"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "battle.boss_hero_button"
L12_1 = L12_1(L13_1)
L13_1 = 1
L14_1 = L0_1.class
L15_1 = L5_1
L14_1 = L14_1(L15_1)
L14_1.name = "GuildBossBattleScene"

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "guild_boss_battle"
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "GuildBossScene create_battle"
  L1_2(L2_2)
  L1_2 = L1_1.create
  L2_2 = A0_2.battle_start_data
  L3_2 = L7_1.instance
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_left_camp
  L4_2 = A0_2.heroes_data
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_right_camp
  L4_2 = A0_2.enemies_data
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.battle_start_data
  L2_2 = L2_2.boss_config
  L2_2 = L2_2.background
  L3_2 = L2_1
  L4_2 = L1_2
  L5_2 = nil
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.battle = L3_2
  A0_2.background = nil
end

L14_1.create_battle = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = A1_2.seed
  L2_2.seed = L3_2
  L3_2 = L7_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.at = L3_2
  A0_2.battle_start_data = L2_2
  L2_2 = {}
  L3_2 = "guild_boss"
  L2_2[1] = L3_2
  A0_2.stat_mechanics = L2_2
  L2_2 = L14_1.load_heroes_data
  L3_2 = A1_2.heroes
  L4_2 = "guild_boss"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.heroes_data = L2_2
  L2_2 = L14_1.load_boss_data
  L3_2 = A0_2.battle_start_data
  L2_2 = L2_2(L3_2)
  A0_2.enemies_data = L2_2
  L2_2 = L14_1.baseclass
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
  L5_2 = "ui/battle/guild_boss_screen.layout"
  L6_2 = ""
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.battle_gui = L3_2
  L3_2 = A0_2.battle_gui
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = A0_2.battle_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "time"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.time_label = L3_2
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "player_auras"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L3_2.position
  L5_2 = L5_2.left
  L5_2 = L5_2 + 45
  L6_2 = L3_2.position
  L6_2 = L6_2.top
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent_auras"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2.left
  L6_2 = L6_2 - 45
  L7_2 = L4_2.position
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L5_2 = L7_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.get_me
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.battle_start_data
  L7_2 = L7_2.boss_config
  L7_2 = L7_2.boss_id
  L8_2 = {}
  L8_2.level = 1
  L9_2 = TRSTR
  L10_2 = "hero."
  L11_2 = L7_2
  L12_2 = ".name"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L8_2.name = L9_2
  L8_2.vip_level = 1
  L9_2 = L3_1.units
  L9_2 = L9_2.by_id
  L9_2 = L9_2[L7_2]
  L9_2 = L9_2.name
  L8_2.avatar = L9_2
  L9_2 = MyGUI
  L9_2 = L9_2.LayoutManager
  L9_2 = L9_2.getInstancePtr
  L9_2 = L9_2()
  L10_2 = L9_2
  L9_2 = L9_2.loadLayout
  L11_2 = "ui/player_cell/player_cell.layout"
  L12_2 = ""
  L13_2 = A0_2.battle_gui
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "hero"
  L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L9_2[1]
  L10_2 = L9_1.fill_info
  L11_2 = L6_2
  L12_2 = L9_2
  L13_2 = false
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = MyGUI
  L10_2 = L10_2.LayoutManager
  L10_2 = L10_2.getInstancePtr
  L10_2 = L10_2()
  L11_2 = L10_2
  L10_2 = L10_2.loadLayout
  L12_2 = "ui/player_cell/opponent_boss_cell.layout"
  L13_2 = ""
  L14_2 = A0_2.battle_gui
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "opponent"
  L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L10_2[1]
  L10_2 = L9_1.fill_info
  L11_2 = L8_2
  L12_2 = L9_2
  L13_2 = false
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L9_2
  L10_2 = L9_2.findWidget
  L12_2 = "_frame"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.multistate = 2
  L10_2 = L10_1
  L11_2 = A0_2.battle_gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "player_souls"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2
  L10_2 = L10_2(L11_2, L12_2)
  A0_2.player_souls_label = L10_2
  L10_2 = L0_1.copy
  L11_2 = L6_2
  L10_2 = L10_2(L11_2)
  A0_2.player_info = L10_2
  L10_2 = L0_1.copy
  L11_2 = L8_2
  L10_2 = L10_2(L11_2)
  A0_2.opponent_info = L10_2
  L10_2 = L8_1.show_drop_down
  L11_2 = A0_2.battle_gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "timer_container"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L13_1
  L10_2(L11_2, L12_2)
  L10_2 = L8_1.show_drop_up
  L11_2 = A0_2.gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "heroes"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L13_1
  L10_2(L11_2, L12_2)
  L10_2 = L8_1.show_drop_up
  L11_2 = A0_2.gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "heroes_bg"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L13_1
  L10_2(L11_2, L12_2)
  L10_2 = A0_2.gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "opponent_hp_progress"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L10_2
  L11_2 = L10_2.findWidget
  L13_2 = "progress_label"
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.progressRange = 100
  L10_2.progressPosition = 100
  L11_2.caption = "100%"
  L12_2 = {}
  L12_2.progress_w = L10_2
  L12_2.label = L11_2
  L12_2.target = 100
  L12_2.hp_visible_time = 0.5
  A0_2._boss_hp = L12_2
end

L14_1.present = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = L7_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = nil
    L11_2 = L9_2.type
    L12_2 = L6_1.unit_type
    L12_2 = L12_2.hero
    if L11_2 ~= L12_2 then
      L11_2 = L9_2.type
      L12_2 = L6_1.unit_type
      L12_2 = L12_2.pet
      if L11_2 ~= L12_2 then
        goto lbl_30
      end
    end
    L11_2 = L3_2.model
    L11_2 = L11_2.guild_boss_heroes
    L12_2 = L9_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2
    L11_2 = L11_2.dump
    L14_2 = L3_2
    L13_2 = L3_2.server_time
    L13_2, L14_2 = L13_2(L14_2)
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L10_2 = L11_2
    goto lbl_41
    ::lbl_30::
    L11_2 = L9_2.type
    L12_2 = L6_1.unit_type
    L12_2 = L12_2.mercenary
    if L11_2 == L12_2 then
      L11_2 = L3_2.model
      L11_2 = L11_2.mercenaries
      L11_2 = L11_2[A1_2]
      L12_2 = L11_2
      L11_2 = L11_2.dump
      L11_2 = L11_2(L12_2)
      L10_2 = L11_2
    end
    ::lbl_41::
    if L10_2 then
      L11_2 = L9_2.type
      L10_2.type = L11_2
      L10_2.selected_at = L4_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L2_2
end

L14_1.load_heroes_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = L7_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.guild_boss
  L6_2 = L4_2
  L5_2 = L4_2.get_boss_config
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L0_1.copy_list
  L8_2 = L5_2.abilities
  L7_2 = L7_2(L8_2)
  L6_2.abilities = L7_2
  L7_2 = L5_2.background
  L6_2.background = L7_2
  L7_2 = L5_2.boss_id
  L6_2.boss_id = L7_2
  L7_2 = L5_2.id
  L6_2.id = L7_2
  L7_2 = L5_2.negative_tag
  L6_2.negative_tag = L7_2
  L7_2 = L5_2.positive_tag
  L6_2.positive_tag = L7_2
  A0_2.boss_config = L6_2
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L1_2
  L8_2 = {}
  L9_2 = L5_2.boss_id
  L8_2.id = L9_2
  L9_2 = L5_2.unit_def
  L9_2 = L9_2.unit_type
  L8_2.type = L9_2
  L8_2.level = 1
  L8_2.rank = 1
  L9_2 = A0_2.seed
  L8_2.seed = L9_2
  L6_2(L7_2, L8_2)
  return L1_2
end

L14_1.load_boss_data = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L14_1.is_autoplay_visible = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L14_1.is_speedup_visible = L15_1

function L15_1(A0_2, A1_2)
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

L14_1.on_hero_click = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.battle_gui
  L1_2.enabled = false
  L1_2 = L7_1.instance
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = L1_2.guild_boss
    L1_3 = L0_3
    L0_3 = L0_3.exec_battle_result
    L2_3 = A0_2.battle
    L2_3 = L2_3.model
    L0_3, L1_3, L2_3 = L0_3(L1_3, L2_3)
    if not L0_3 then
      L3_3 = L4_1.show
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3.ERROR
      L4_3.title = L5_3
      L5_3 = L1_2.guild
      L5_3 = L5_3.format_error_message
      L6_3 = L1_3
      L7_3 = "guild_expedition.failed_finish"
      L5_3 = L5_3(L6_3, L7_3)
      L4_3.text = L5_3
      L3_3(L4_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.pop_delayed
      L3_3(L4_3)
      return
    end
    L3_3 = A0_2.battle
    L3_3 = L3_3.model
    L4_3 = L3_3
    L3_3 = L3_3.is_canceled
    L3_3 = L3_3(L4_3)
    if L3_3 then
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.pop_delayed
      L3_3(L4_3)
      return
    end
    L3_3 = A0_2.player_info
    L2_3.player_data = L3_3
    L3_3 = A0_2.opponent_info
    L2_3.opponent_data = L3_3
    L3_3 = require
    L4_3 = "window.guild.boss_battle_end_modal"
    L3_3 = L3_3(L4_3)
    L4_3 = L3_3
    L5_3 = L2_3
    L6_3 = L0_3
    L4_3 = L4_3(L5_3, L6_3)
    L6_3 = L4_3
    L5_3 = L4_3.show
    L5_3(L6_3)
    L6_3 = L4_3
    L5_3 = L4_3.wait_close
    L5_3(L6_3)
    L6_3 = L0_3
    L5_3 = L0_3.free
    L5_3(L6_3)
    L6_3 = L4_3
    L5_3 = L4_3.get_drop_resources
    L5_3 = L5_3(L6_3)
    L6_3 = next
    L7_3 = L5_3
    L6_3 = L6_3(L7_3)
    if not L6_3 then
      L5_3 = nil
    end
    L6_3 = require
    L7_3 = "ui.scene_manager"
    L6_3 = L6_3(L7_3)
    L8_3 = L6_3
    L7_3 = L6_3.pop_current
    L9_3 = {}
    L9_3.drop_resources = L5_3
    L7_3(L8_3, L9_3)
  end
  
  L2_2(L3_2, L4_2)
end

L14_1.on_complete = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "battle_start"
  L4_2 = L0_1.merge
  L5_2 = L14_1.get_stat_data
  L5_2 = L5_2()
  L6_2 = {}
  L7_2 = A0_2.args
  L7_2 = L7_2.heroes
  L7_2 = #L7_2
  L6_2.count = L7_2
  L7_2 = L7_1.instance
  L7_2 = L7_2.guild_boss
  L7_2 = L7_2._league
  L6_2.k1 = L7_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
end

L14_1.send_start_stat = L15_1

function L15_1()
  local L0_2, L1_2, L2_2
  L0_2 = L7_1.instance
  L0_2 = L0_2.guild
  L1_2 = L0_2
  L0_2 = L0_2.is_joined
  L0_2 = L0_2(L1_2)
  L1_2 = nil
  if L0_2 then
    L2_2 = L7_1.instance
    L2_2 = L2_2.guild
    L1_2 = L2_2.id
  end
  L2_2 = {}
  L2_2.mechanics = "guild_boss"
  L2_2.type = L1_2
  return L2_2
end

L14_1.get_stat_mechanics = L15_1

function L15_1()
  local L0_2, L1_2
  L0_2 = L14_1.get_stat_mechanics
  L0_2 = L0_2()
  return L0_2
end

L14_1.get_stat_data = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.update_oponent_winget
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L14_1.on_update_hp_info = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.battle_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "opponent"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "_level"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.level
    L3_2.caption = L4_2
  end
end

L14_1.update_oponent_winget = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.object_to_ui
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = nil
  L6_2 = nil
  L7_2 = A2_2.model
  L7_2 = L7_2.self_camp
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L8_2 = L8_2.player_camp
  if L7_2 == L8_2 then
    return
  else
    L5_2 = A0_2.player_souls_label
    L7_2 = A0_2.battle
    L7_2 = L7_2.model
    L6_2 = L7_2.boss_soul
  end
  L8_2 = L5_2
  L7_2 = L5_2.get_icon_pos
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2[1]
  L8_2 = L8_2 - 6
  L7_2[1] = L8_2
  L8_2 = L7_2[2]
  L8_2 = L8_2 - 6
  L7_2[2] = L8_2
  L8_2 = L11_1.play
  L9_2 = {}
  L9_2.modal = A0_2
  L9_2.count = 1
  L9_2.object = L3_2
  L9_2.start_pos = L4_2
  L9_2.end_pos = L7_2
  L9_2.time = 1
  L9_2.hide_time = 0.1
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.set_value
    L2_3 = L6_2
    L0_3(L1_3, L2_3)
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.animate
    L0_3(L1_3)
  end
  
  L9_2.on_end = L10_2
  L8_2(L9_2)
end

L14_1.on_unit_dead = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_autoplay_visible
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L1_2.size
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.rect
    L3_2 = L3_2.w
    L2_2.width = L3_2
    L1_2.size = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_heroes_buttons_impl
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_sorted_heroes
  L7_2 = A0_2.battle
  L7_2 = L7_2.model
  L7_2 = L7_2.player_camp
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.heroes = L5_2
  L4_2.container = L1_2
  L5_2 = tonumber
  L7_2 = L1_2
  L6_2 = L1_2.getUserString
  L8_2 = "HeroSpace"
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.hero_space = L5_2
  L4_2.button_layout = "ui/guild/guild_boss_battle_hero.layout"
  L5_2 = A0_2._start_heroes_align
  L4_2.start_align = L5_2
  L5_2 = A0_2._next_heroes_align
  L4_2.next_align = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.heroes_buttons = L2_2
end

L14_1.setup_heroes_buttons = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L14_1.baseclass
  L3_2 = L3_2.update_hero_widget
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "arrow"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
    L4_2 = A0_2.battle_start_data
    L4_2 = L4_2.boss_config
    L5_2 = ipairs
    L6_2 = A2_2.model
    L6_2 = L6_2.def
    L6_2 = L6_2.tags
    if not L6_2 then
      L6_2 = {}
    end
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L4_2.negative_tag
      if L9_2 == L10_2 then
        L3_2.visible = true
        L10_2 = images
        L10_2 = L10_2.icons
        L10_2 = L10_2.arrow_up_new
        L3_2.image = L10_2
        break
      else
        L10_2 = L4_2.positive_tag
        if L9_2 == L10_2 then
          L3_2.visible = true
          L10_2 = images
          L10_2 = L10_2.icons
          L10_2 = L10_2.arrow_down
          L3_2.image = L10_2
          break
        end
      end
    end
  end
end

L14_1.update_hero_widget = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = L12_1
  return L1_2
end

L14_1.find_hero_bnt_class = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._boss_hp
  if L2_2 then
    L2_2 = A0_2._boss_hp
    L2_2 = L2_2.label
    L3_2 = A1_2
    L4_2 = "%"
    L3_2 = L3_2 .. L4_2
    L2_2.caption = L3_2
    L2_2 = A0_2._boss_hp
    L2_2 = L2_2.target
    if L2_2 ~= A1_2 then
      L2_2 = A0_2._boss_hp
      L2_2.speed = nil
    end
    L2_2 = A0_2._boss_hp
    L2_2.target = A1_2
  end
end

L14_1.update_hp_progress = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_boss_progress
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L14_1.update = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._boss_hp
  if L2_2 then
    L2_2 = A0_2._boss_hp
    L2_2 = L2_2.progress_w
    L2_2 = L2_2.progressPosition
    L3_2 = A0_2._boss_hp
    L3_2 = L3_2.target
    if L2_2 ~= L3_2 then
      L3_2 = A0_2._boss_hp
      L3_2 = L3_2.speed
      if not L3_2 then
        L4_2 = A0_2._boss_hp
        L4_2 = L4_2.hp_visible_time
        L5_2 = A0_2._boss_hp
        L5_2 = L5_2.target
        L5_2 = L5_2 - L2_2
        L3_2 = L5_2 / L4_2
        L5_2 = A0_2._boss_hp
        L5_2.speed = L3_2
      end
      if 0 < L3_2 then
        L4_2 = A0_2._boss_hp
        L4_2 = L4_2.progress_w
        L5_2 = math
        L5_2 = L5_2.min
        L6_2 = L3_2 * A1_2
        L6_2 = L2_2 + L6_2
        L7_2 = A0_2._boss_hp
        L7_2 = L7_2.target
        L5_2 = L5_2(L6_2, L7_2)
        L4_2.progressPosition = L5_2
      else
        L4_2 = A0_2._boss_hp
        L4_2 = L4_2.progress_w
        L5_2 = math
        L5_2 = L5_2.max
        L6_2 = L3_2 * A1_2
        L6_2 = L2_2 + L6_2
        L7_2 = A0_2._boss_hp
        L7_2 = L7_2.target
        L5_2 = L5_2(L6_2, L7_2)
        L4_2.progressPosition = L5_2
      end
      L4_2 = A0_2._boss_hp
      L4_2 = L4_2.progress_w
      L4_2 = L4_2.progressPosition
      L5_2 = A0_2._boss_hp
      L5_2 = L5_2.target
      if L4_2 == L5_2 then
        L4_2 = A0_2._boss_hp
        L4_2.speed = nil
      end
    end
  end
end

L14_1.update_boss_progress = L15_1
return L14_1
