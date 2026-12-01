local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.pvp_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.spaceport_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.spaceport_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.spaceport_class"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.modifiers"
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
L16_1 = "platform.social"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.anim.edge_show"
L16_1 = L16_1(L17_1)
L17_1 = 1
L18_1 = L0_1.class
L19_1 = L10_1
L18_1 = L18_1(L19_1)
L18_1.name = "SpaceportBattleScene"
L18_1.allow_pause_battle = true

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "spaceport_battle"
end

L18_1._init = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "SpaceportBattleScene create_battle"
  L1_2(L2_2)
  L1_2 = L13_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.create
  L3_2 = A0_2.opponent_id
  L4_2 = L13_1.instance
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.init_left_camp
  L5_2 = A0_2.heroes_data
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.init_right_camp
  L5_2 = A0_2.enemies_data
  L3_2(L4_2, L5_2)
  L3_2 = L3_1
  L4_2 = L2_2
  L5_2 = nil
  L6_2 = A0_2.background
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.battle = L3_2
  A0_2.background = nil
end

L18_1.create_battle = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = assert
  L3_2 = A1_2.opponent_id
  L2_2 = L2_2(L3_2)
  A0_2.opponent_id = L2_2
  L2_2 = {}
  L3_2 = "spaceport"
  L2_2[1] = L3_2
  A0_2.stat_mechanics = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_heroes_data
  L4_2 = A1_2.heroes
  L5_2 = "spaceport"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2.enemies_data = L2_2
  L2_2 = ipairs
  L3_2 = A1_2.enemies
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
  L2_2 = A0_2.background
  A0_2._battle_bg = L2_2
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
  L5_2 = "ui/battle/spaceport_screen.layout"
  L6_2 = ""
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.spaceport_gui = L3_2
  L3_2 = A0_2.spaceport_gui
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = A0_2.spaceport_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "time"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.time_label = L3_2
  L3_2 = A0_2.spaceport_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pause"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_pause
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L13_1.instance
  L4_2 = {}
  L4_2.is_opponent = false
  L6_2 = L3_2
  L5_2 = L3_2.get_user_name
  L5_2 = L5_2(L6_2)
  L4_2.name = L5_2
  L5_2 = L3_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L4_2.team_level = L5_2
  L5_2 = L3_2.avatar
  L4_2.avatar = L5_2
  L5_2 = L3_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.vip_level
  L4_2.vip_level = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.get_guild_name
  L5_2 = L5_2(L6_2)
  L4_2.squad_name = L5_2
  L5_2 = L3_2.user_id
  L4_2.uid = L5_2
  A0_2.player_data = L4_2
  L4_2 = A0_2.opponent_id
  L5_2 = L6_1.fill_opponent_info
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.opponent_data = L5_2
  L5_2 = require
  L6_2 = "ui.player_cell"
  L5_2 = L5_2(L6_2)
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/player_cell/player_cell.layout"
  L9_2 = ""
  L10_2 = A0_2.spaceport_gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "hero"
  L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L6_2 = L6_2[1]
  L7_2 = L5_2.fill_info
  L8_2 = A0_2.player_data
  L9_2 = L6_2
  L10_2 = false
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = "ui/player_cell/opponent_player_cell.layout"
  L10_2 = ""
  L11_2 = A0_2.spaceport_gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "opponent"
  L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L6_2 = L7_2[1]
  L7_2 = L5_2.fill_info
  L8_2 = A0_2.opponent_data
  L9_2 = L6_2
  L10_2 = false
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "player_auras"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.position
  L9_2 = L9_2.left
  L9_2 = L9_2 + 45
  L10_2 = L7_2.position
  L10_2 = L10_2.top
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "opponent_auras"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L10_2 = L8_2.position
  L10_2 = L10_2.left
  L10_2 = L10_2 - 45
  L11_2 = L8_2.position
  L11_2 = L11_2.top
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.position = L9_2
  L9_2 = L16_1.show_drop_down
  L10_2 = A0_2.spaceport_gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "hero"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L17_1
  L9_2(L10_2, L11_2)
  L9_2 = L16_1.show_drop_down
  L10_2 = A0_2.spaceport_gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "opponent"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L17_1
  L9_2(L10_2, L11_2)
  L9_2 = L16_1.show_drop_down
  L10_2 = A0_2.spaceport_gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "timer_container"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L17_1
  L9_2(L10_2, L11_2)
  L9_2 = L16_1.show_drop_up
  L10_2 = A0_2.gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "heroes"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L17_1
  L9_2(L10_2, L11_2)
  L9_2 = L16_1.show_drop_up
  L10_2 = A0_2.gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "heroes_bg"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L17_1
  L9_2(L10_2, L11_2)
end

L18_1.present = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
        goto lbl_30
      end
    end
    L10_2 = L13_1.instance
    L10_2 = L10_2.model
    L10_2 = L10_2.spaceport_heroes
    L11_2 = L8_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2
    L10_2 = L10_2.dump
    L10_2 = L10_2(L11_2)
    L9_2 = L10_2
    goto lbl_42
    ::lbl_30::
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
    ::lbl_42::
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
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.spaceport
  L1_2 = L1_2.level
  L2_2 = L4_1.spaceport_levels
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L2_2 = L2_2.spaceport_complexity
  L3_2 = L2_2 == 1
  return L3_2
end

L18_1.allow_cancel_battle = L19_1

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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L13_1.instance
  L2_2 = A0_2.opponent_id
  L3_2 = "set_spaceport_battle_result"
  L4_2 = A0_2.battle
  L4_2 = L4_2.model
  L5_2 = L4_2
  L4_2 = L4_2.get_log
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L5_2.log = L4_2
  L5_2.opponent_idx = L2_2
  L6_2 = L4_2.result
  L5_2.result_code = L6_2
  L6_2 = L14_1[L3_2]
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L8_2 = L1_2
  L7_2 = L1_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L8_2 = L4_2.info
    L9_2 = "failed "
    L10_2 = L3_2
    L9_2 = L9_2 .. L10_2
    L8_2(L9_2)
  end
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L9_2 = L8_2
  L8_2 = L8_2.is_win
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L8_2 = application
    L8_2 = L8_2.stat
    L9_2 = L8_2
    L8_2 = L8_2.send_event
    L10_2 = "battle_win"
    L11_2 = {}
    L12_2 = "spaceport"
    L13_2 = tostring
    L14_2 = L13_1.instance
    L14_2 = L14_2.model
    L14_2 = L14_2.user
    L14_2 = L14_2.spaceport
    L14_2 = L14_2.level
    L13_2 = L13_2(L14_2)
    L11_2.k1 = L13_2
    L13_2 = tostring
    L14_2 = L5_2.opponent_idx
    L13_2 = L13_2(L14_2)
    L11_2.k2 = L13_2
    L13_2 = A0_2.battle
    L13_2 = L13_2.model
    L14_2 = L13_2
    L13_2 = L13_2.get_stars
    L13_2 = L13_2(L14_2)
    L11_2.sub_type = L13_2
    L13_2 = A0_2.battle
    L13_2 = L13_2.model
    L14_2 = L13_2
    L13_2 = L13_2.get_player_alive_count
    L13_2 = L13_2(L14_2)
    L11_2.count = L13_2
    L11_2[1] = L12_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L8_2 = application
    L8_2 = L8_2.stat
    L9_2 = L8_2
    L8_2 = L8_2.send_event
    L10_2 = A0_2.battle
    L10_2 = L10_2.model
    L11_2 = L10_2
    L10_2 = L10_2.get_result_status_for_stats
    L12_2 = true
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = {}
    L12_2 = "spaceport"
    L13_2 = tostring
    L14_2 = L13_1.instance
    L14_2 = L14_2.model
    L14_2 = L14_2.user
    L14_2 = L14_2.spaceport
    L14_2 = L14_2.level
    L13_2 = L13_2(L14_2)
    L11_2.k1 = L13_2
    L13_2 = tostring
    L14_2 = L5_2.opponent_idx
    L13_2 = L13_2(L14_2)
    L11_2.k2 = L13_2
    L13_2 = A0_2.battle
    L13_2 = L13_2.model
    L14_2 = L13_2
    L13_2 = L13_2.get_player_alive_count
    L13_2 = L13_2(L14_2)
    L11_2.count = L13_2
    L11_2[1] = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = L15_1.send_gameplay_event
  if L8_2 then
    L8_2 = L15_1.send_gameplay_event
    L9_2 = "stop"
    L8_2(L9_2)
  end
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L9_2 = L8_2
  L8_2 = L8_2.is_canceled
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.pop
    L8_2(L9_2)
    return
  end
  L8_2 = {}
  L8_2.log = L4_2
  L9_2 = {}
  L8_2.result = L9_2
  L9_2 = L8_2.result
  L10_2 = L4_2.result
  L9_2.code = L10_2
  L9_2 = L8_2.result
  L10_2 = A0_2.battle
  L10_2 = L10_2.model
  L11_2 = L10_2
  L10_2 = L10_2.get_stars
  L10_2 = L10_2(L11_2)
  L9_2.stars = L10_2
  L9_2 = A0_2._battle_bg
  L8_2.battle_bg = L9_2
  L9_2 = L8_2.log
  L10_2 = assert
  L11_2 = A0_2.battle
  L11_2 = L11_2.model
  L11_2 = L11_2.start_heroes
  L10_2 = L10_2(L11_2)
  L9_2.start_heroes = L10_2
  L9_2 = L8_2.log
  L10_2 = assert
  L11_2 = A0_2.battle
  L11_2 = L11_2.model
  L11_2 = L11_2.start_enemies
  L10_2 = L10_2(L11_2)
  L9_2.start_enemies = L10_2
  L9_2 = A0_2.player_data
  L11_2 = A0_2
  L10_2 = A0_2.get_units_list
  L12_2 = A0_2.battle
  L12_2 = L12_2.model
  L13_2 = L12_2
  L12_2 = L12_2.get_player_info_list
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L9_2.units = L10_2
  L9_2 = A0_2.player_data
  L8_2.player_data = L9_2
  L9_2 = A0_2.opponent_data
  L11_2 = A0_2
  L10_2 = A0_2.get_units_list
  L12_2 = A0_2.battle
  L12_2 = L12_2.model
  L13_2 = L12_2
  L12_2 = L12_2.get_enemy_info_list
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L9_2.units = L10_2
  L9_2 = A0_2.opponent_data
  L8_2.opponent_data = L9_2
  L8_2.opponent_id = L2_2
  L9_2 = L13_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.spaceport
  L10_2 = L9_2
  L9_2 = L9_2.get_chest
  L11_2 = L2_2
  L12_2 = L13_1.instance
  L13_2 = L12_2
  L12_2 = L12_2.server_time
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2.chest = L9_2
  L9_2 = L8_1.has_modifier
  L10_2 = L13_1.instance
  L11_2 = "spaceport_exp"
  L12_2 = L13_1.instance
  L13_2 = L12_2
  L12_2 = L12_2.server_time
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2.exp_modifiers = L9_2
  L9_2 = require
  L10_2 = "window.spaceport.spaceport_battle_end_modal"
  L9_2 = L9_2(L10_2)
  L10_2 = L9_2
  L11_2 = L8_2
  L12_2 = L7_2
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L10_2
  L11_2 = L10_2.show
  L11_2(L12_2)
  L11_2 = application
  L11_2 = L11_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L10_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L10_2
    L1_3 = L0_3
    L0_3 = L0_3.get_drop_resources
    L0_3 = L0_3(L1_3)
    L1_3 = next
    L2_3 = L0_3
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L0_3 = nil
    end
    L1_3 = {}
    L1_3.drop_resources = L0_3
    L2_3 = L4_2.result
    L3_3 = L12_1.battle_result_code
    L3_3 = L3_3.win
    if L2_3 == L3_3 then
      L2_3 = L2_2
      L1_3.opponent_id = L2_3
      L2_3 = L6_2.team_exp_reward
      if 0 < L2_3 then
        L2_3 = application
        L2_3 = L2_3.stat
        L3_3 = L2_3
        L2_3 = L2_3.receive
        L4_3 = {}
        L4_3.currency = "exp"
        L5_3 = L6_2.team_exp_reward
        if not L5_3 then
          L5_3 = 0
        end
        L4_3.amount = L5_3
        L5_3 = L13_1.instance
        L5_3 = L5_3.model
        L5_3 = L5_3.user
        L6_3 = L5_3
        L5_3 = L5_3.get_exp
        L5_3 = L5_3(L6_3)
        L4_3.value = L5_3
        L5_3 = {}
        L6_3 = A0_2.stat_mechanics
        L6_3 = L6_3[1]
        L5_3.mechanics = L6_3
        L6_3 = tostring
        L7_3 = L13_1.instance
        L7_3 = L7_3.model
        L7_3 = L7_3.user
        L7_3 = L7_3.spaceport
        L7_3 = L7_3.level
        L6_3 = L6_3(L7_3)
        L5_3.k1 = L6_3
        L4_3.mechanics = L5_3
        L2_3(L3_3, L4_3)
      end
      L2_3 = L10_2
      L3_3 = L2_3
      L2_3 = L2_3.get_chest
      L2_3 = L2_3(L3_3)
      L1_3.chest = L2_3
    end
    L2_3 = L11_1.current_scene
    L3_3 = L2_3.name
    L4_3 = L18_1.name
    if L3_3 ~= L4_3 then
      L3_3 = L2_3.name
      if L3_3 ~= "ReplayBattle" then
        goto lbl_70
      end
    end
    L4_3 = L2_3
    L3_3 = L2_3.pop
    L5_3 = L1_3
    L3_3(L4_3, L5_3)
    ::lbl_70::
  end
  
  L11_2(L12_2, L13_2)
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
    L10_2 = L4_1.units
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
  L4_2 = {}
  L5_2 = "spaceport"
  L6_2 = tostring
  L7_2 = L13_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.spaceport
  L7_2 = L7_2.level
  L6_2 = L6_2(L7_2)
  L4_2.k1 = L6_2
  L6_2 = tostring
  L7_2 = A0_2.args
  L7_2 = L7_2.opponent_idx
  L6_2 = L6_2(L7_2)
  L4_2.k2 = L6_2
  L6_2 = A0_2.args
  L6_2 = L6_2.heroes
  L6_2 = #L6_2
  L4_2.count = L6_2
  L4_2[1] = L5_2
  L1_2(L2_2, L3_2, L4_2)
end

L18_1.send_start_stat = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L1_2.mechanics = "spaceport"
  L2_2 = tostring
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L1_2.k2 = L2_2
  L2_2 = tostring
  L3_2 = L13_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.spaceport
  L3_2 = L3_2.level
  L2_2 = L2_2(L3_2)
  L1_2.k3 = L2_2
  return L1_2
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
return L18_1
