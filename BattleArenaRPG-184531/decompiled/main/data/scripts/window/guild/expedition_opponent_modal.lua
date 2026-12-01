local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.hero_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.battle"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.units_controller"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.expedition_zone_stat_modal"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L2_1
L10_1 = L10_1(L11_1)
L10_1.name = "guild_expedition_opponent_modal"
L10_1.parent_visible = true

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.guild = A1_2
  L3_2 = assert
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  A0_2.opponent_id = L3_2
  A0_2.layout = "ui/guild/expedition_opponent_window.layout"
  L3_2 = A1_2.model
  L3_2 = L3_2.expedition_opponent
  L3_2 = L3_2[A2_2]
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  A0_2.opponent = L3_2
  A0_2.opponent_position = A2_2
  L4_2 = A1_2.model
  L4_2 = L4_2.expedition
  L5_2 = L4_2
  L4_2 = L4_2.get_level_def
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.opponents
  L4_2 = #L4_2
  A0_2.opponent_count = L4_2
  L4_2 = L3_2.units
  A0_2.enemies = L4_2
  L4_2 = L6_1.sort_hero_list
  L5_2 = A0_2.enemies
  L4_2(L5_2)
  L4_2 = L5_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.guild_join_time
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = A1_2.model
  L5_2 = L5_2.expedition
  L6_2 = L5_2
  L5_2 = L5_2.can_play_from_join
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = not L5_2
  A0_2.not_a_member = L5_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
  L1_2 = L4_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup2.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skill_popup = L1_2
  L1_2 = A0_2.root
  L2_2 = TRSTR
  L2_2 = L2_2.OPPONENT
  L3_2 = " "
  L4_2 = A0_2.opponent_position
  L5_2 = "/"
  L6_2 = A0_2.opponent_count
  L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2 .. L6_2
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fight"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.not_a_member
  L2_2 = not L2_2
  L1_2.stateSelected = L2_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.expedition
  L2_2 = L1_2
  L1_2 = L1_2.get_level_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.opponents
  L2_2 = L2_2.by_opponent_id
  L3_2 = A0_2.opponent_id
  L2_2 = L2_2[L3_2]
  L3_2 = require
  L4_2 = "scenes.guild_expedition_battle_scene"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.load_mod_auras
  L5_2 = L2_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "auras"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 200
  L8_2 = A0_2.skill_popup
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_coins
  L4_2(L5_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.skill_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2._notification
  if L1_2 then
    L1_2 = A0_2._notification
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.update = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.show_baloon_popup = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L8_1.fill_layout_w_track
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_baloon_popup
    L4_3 = A0_3
    L5_3 = L1_1.get_unit_name
    L6_3 = A1_3.id
    L5_3, L6_3 = L5_3(L6_3)
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L10_1.setup_hero = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "enemies_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L8_1.setup_units_panel
  L4_2 = {}
  L4_2.container = L1_2
  L5_2 = A0_2.enemies
  L4_2.units = L5_2
  L4_2.space = 1
  L4_2.hero_layout = "ui/spaceport/hero_cell_battle_start.layout"
  L4_2.pet_layout = "ui/spaceport/pet_cell_battle_start.layout"
  L5_2 = {}
  L5_2.mirror = true
  L4_2.flags = L5_2
  
  function L5_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.setup_hero
    L5_3 = A0_3
    L6_3 = A1_3
    L7_3 = A2_3
    L3_3(L4_3, L5_3, L6_3, L7_3)
    L3_3 = table
    L3_3 = L3_3.insert
    L4_3 = L2_2
    L5_3 = A0_3
    L3_3(L4_3, L5_3)
  end
  
  L4_2.setup_item = L5_2
  L3_2(L4_2)
  return L2_2
end

L10_1.fill_heroes = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = false
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_window_close_pressed = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.not_a_member
  if L2_2 then
    L2_2 = A0_2._notification
    if not L2_2 then
      L2_2 = L4_1
      L3_2 = MyGUI
      L3_2 = L3_2.LayoutManager
      L3_2 = L3_2.getInstancePtr
      L3_2 = L3_2()
      L4_2 = L3_2
      L3_2 = L3_2.loadLayout
      L5_2 = "ui/common/notification_popup.layout"
      L6_2 = ""
      L7_2 = A0_2.root
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = L3_2[1]
      L2_2 = L2_2(L3_2)
      A0_2._notification = L2_2
    end
    L2_2 = A0_2._notification
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["guild_expedition.not_a_member.popup"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  A0_2.accepted = true
  L3_2 = A0_2
  L2_2 = A0_2.close
  L4_2 = {}
  L4_2.mute = true
  L2_2(L3_2, L4_2)
end

L10_1.on_fight_MouseButtonClick = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  A0_2.accepted = false
  L1_2 = L9_1
  L2_2 = A0_2.guild
  L3_2 = A0_2.opponent_id
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L10_1.on_members_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.guild_world_changed
  if L2_2 then
    L2_2 = A0_2.guild
    L2_2 = L2_2.model
    L2_2 = L2_2.expedition_map
    L3_2 = L2_2
    L2_2 = L2_2.opponent_locked
    L4_2 = A0_2.opponent_id
    L5_2 = L5_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2, L6_2 = L5_2(L6_2)
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    if L2_2 then
      L6_2 = A0_2
      L5_2 = A0_2.close
      L5_2(L6_2)
      A0_2.accepted = false
    end
  end
end

L10_1.process_events = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.expedition
  L2_2 = L1_2
  L1_2 = L1_2.need_coins_limit
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "collected_coins_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    return
  else
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "collected_coins_lb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.expedition_opponent
  L3_2 = A0_2.opponent_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_collected_coins
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.opponent
  L4_2 = L4_2.def
  L4_2 = L4_2.expedition_coins
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = 0
  L7_2 = L4_2 - L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["alert.new_available"]
  L7_2 = " "
  L8_2 = L7_1.int_to_string
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L9_2 = TRSTR
  L9_2 = L9_2.icon_expedition_coins
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
  L1_2.caption = L6_2
end

L10_1.fill_coins = L11_1
return L10_1
