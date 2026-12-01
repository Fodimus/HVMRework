local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rewards_fill"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.player_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.item_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.scene_manager"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.anim.counter"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.anim.icon"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.chest"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.hire_hero.hire_hero_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.replays_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.notification_popup"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "utils.time"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "client.units_controller"
L19_1 = L19_1(L20_1)
L20_1 = L0_1.class
L21_1 = L1_1
L20_1 = L20_1(L21_1)
L20_1.name = "pvp_battle_end"

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L20_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2._share_time = 0
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "pvp battle end data"
  L5_2 = L0_1.tostring
  L6_2 = A1_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L3_2 = L11_1
  L4_2 = L3_2
  L3_2 = L3_2.get_scene
  L5_2 = "ArenaScene"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.log
    L4_2 = L4_2.result
    L3_2.last_result = L4_2
  end
  L4_2 = A1_2.log
  L4_2 = L4_2.result
  L5_2 = L4_1.battle_result_code
  L5_2 = L5_2.win
  L4_2 = L4_2 == L5_2
  A0_2.win = L4_2
  L4_2 = A1_2.log
  A0_2.log = L4_2
  A0_2.data = A1_2
  A0_2.drop = A2_2
  L4_2 = {}
  A0_2.drop_resources = L4_2
  L4_2 = {}
  A0_2.dead_enemy_positions = L4_2
  A0_2.layout = "ui/battle_end/spaceport_window.layout"
  L4_2 = {}
  L5_2 = {}
  L5_2.container = "reward_container"
  L5_2.layout = "ui/battle_end/arena_rewards.layout"
  L4_2[1] = L5_2
  A0_2.layout_subitems = L4_2
  L4_2 = {}
  A0_2.hero_units = L4_2
  L4_2 = {}
  A0_2.opponent_units = L4_2
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A1_2.heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L19_1.set_full_fields
    L11_2 = L9_2
    L12_2 = A1_2.hero_info
    L13_2 = {}
    L13_2.need_gs = true
    L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.hero_units
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
    L12_2 = L11_2.max_gs
    L4_2 = L4_2 + L12_2
  end
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A1_2.enemies
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L19_1.set_full_fields
    L12_2 = L10_2
    L13_2 = A1_2.enemy_info
    L14_2 = {}
    L14_2.need_gs = true
    L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A0_2.opponent_units
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
    L13_2 = L12_2.max_gs
    L5_2 = L5_2 + L13_2
  end
  L6_2 = A1_2.hero_info
  if L6_2 then
    L6_2 = nil
    L7_2 = A1_2.hero_info
    L7_2 = L7_2.rating
    if L7_2 then
      L7_2 = A1_2.hero_info
      L7_2 = L7_2.rating
      L8_2 = A1_2.hero_info
      L8_2 = L8_2.start_rating
      if not L8_2 then
        L8_2 = 0
      end
      L6_2 = L7_2 - L8_2
    end
    L7_2 = {}
    L7_2.id = 5
    L7_2.is_opponent = false
    L8_2 = A1_2.log
    L8_2 = L8_2.result
    L9_2 = L4_1.battle_result_code
    L9_2 = L9_2.win
    L8_2 = L8_2 == L9_2
    L7_2.win = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.name
    L7_2.name = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.guild_name
    if not L8_2 then
      L8_2 = ""
    end
    L7_2.guild_name = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.rating
    L7_2.rating = L8_2
    L7_2.rating_diff = L6_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.league
    L7_2.league = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.vip_level
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.vip_level = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.level
    L7_2.level = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.avatar
    L7_2.avatar = L8_2
    L7_2.max_gs = L4_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.uid
    L7_2.uid = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.arena_schield
    L7_2.arena_schield = L8_2
    A0_2.hero = L7_2
  end
  L6_2 = A1_2.enemy_info
  if L6_2 then
    L6_2 = nil
    L7_2 = A1_2.enemy_info
    L7_2 = L7_2.rating
    if L7_2 then
      L7_2 = A1_2.enemy_info
      L7_2 = L7_2.rating
      L8_2 = A1_2.enemy_info
      L8_2 = L8_2.start_rating
      if not L8_2 then
        L8_2 = 0
      end
      L6_2 = L7_2 - L8_2
    end
    L7_2 = L10_1.get_name_or_banned_name
    L8_2 = A1_2.enemy_info
    L8_2 = L8_2.name
    L9_2 = false
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L10_1.get_guild_name_or_banned_name
    L9_2 = A1_2.enemy_info
    L9_2 = L9_2.guild_name
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L9_2.id = 8
    L9_2.is_opponent = true
    L10_2 = A1_2.log
    L10_2 = L10_2.result
    L11_2 = L4_1.battle_result_code
    L11_2 = L11_2.lose
    L10_2 = L10_2 == L11_2
    L9_2.win = L10_2
    L9_2.name = L7_2
    L10_2 = L8_2 or L10_2
    if not L8_2 then
      L10_2 = ""
    end
    L9_2.guild_name = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.rating
    L9_2.rating = L10_2
    L9_2.rating_diff = L6_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.league
    L9_2.league = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.vip_level
    if not L10_2 then
      L10_2 = 0
    end
    L9_2.vip_level = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.level
    L9_2.level = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.avatar
    L9_2.avatar = L10_2
    L9_2.max_gs = L5_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.uid
    L9_2.uid = L10_2
    A0_2.opponent = L9_2
  end
  L6_2 = A1_2.hero_info
  L6_2 = L6_2.stars
  if not L6_2 then
    L6_2 = 0
  end
  A0_2.hero_stars = L6_2
  L6_2 = A1_2.enemy_info
  L6_2 = L6_2.stars
  if not L6_2 then
    L6_2 = 0
  end
  A0_2.opponent_stars = L6_2
  L6_2 = require
  L7_2 = "window.battle_end_modal"
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.show_stars
  A0_2.show_stars = L7_2
end

L20_1._init = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L20_1.get_drop_resources = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L1_2 = L17_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.share_popup = L1_2
  L1_2 = L17_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.notification_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_share_state
  L3_2 = L16_1.share_disabled
  L3_2, L4_2, L5_2, L6_2 = L3_2()
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
end

L20_1.on_show = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = A0_2.share_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.notification_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L20_1.on_close = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "player_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "player_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "versus"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L1_2.position
  L6_2 = L6_2.left
  L7_2 = L1_2.position
  L7_2 = L7_2.top
  L7_2 = L7_2 + 20
  L5_2 = L5_2(L6_2, L7_2)
  L1_2.position = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L3_2.position
  L6_2 = L6_2.left
  L7_2 = L3_2.position
  L7_2 = L7_2.top
  L7_2 = L7_2 + 20
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.position = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L4_2.position
  L6_2 = L6_2.left
  L7_2 = L4_2.position
  L7_2 = L7_2.top
  L7_2 = L7_2 + 20
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
end

L20_1.move_down = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = nil
  L3_2 = A0_2.data
  L3_2 = L3_2.chest_id
  if L3_2 then
    L3_2 = assert
    L4_2 = L3_1.pvp_arena_chest_types
    L4_2 = L4_2.by_id
    L5_2 = A0_2.data
    L5_2 = L5_2.chest_id
    L4_2 = L4_2[L5_2]
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L3_2 = assert
    L4_2 = L3_1.pvp_arena_chest_types
    L4_2 = L4_2.by_id
    L4_2 = L4_2[2]
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = L2_2.chest_type_name
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chest"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L14_1
  L5_2 = L5_2()
  L7_2 = L5_2
  L6_2 = L5_2.load
  L8_2 = {}
  L8_2.type = L3_2
  L8_2.widget = L4_2
  L9_2 = {}
  L10_2 = L4_2.width
  L10_2 = L10_2 / 2
  L11_2 = L4_2.height
  L11_2 = L11_2 * 0.75
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.pos = L9_2
  L8_2.scale = 0.45
  L9_2 = A0_2.thread
  L8_2.thread = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "league_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.bonus_cards
  L8_2 = L7_2
  L7_2 = L7_2.is_active
  L9_2 = "arena_chests"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = "#67ef54"
    if L7_2 then
      goto lbl_63
    end
  end
  L7_2 = "#ffffff"
  ::lbl_63::
  L8_2 = A0_2.data
  L8_2 = L8_2.chest_id
  if L8_2 then
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["pvp_arena.chest_descr"]
    L11_2 = L7_2
    L12_2 = TRSTR
    L13_2 = "chest."
    L14_2 = L3_2
    L15_2 = ".name"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2 = L12_2[L13_2]
    L13_2 = "#ffffff"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2.chest_type = L11_2
    L11_2 = A0_2.data
    L11_2 = L11_2.chest_level
    L9_2.chest_level = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L6_2.caption = L8_2
    L9_2 = L5_2
    L8_2 = L5_2.play
    L10_2 = "static"
    L11_2 = true
    L8_2(L9_2, L10_2, L11_2)
  else
    L8_2 = A0_2.data
    L8_2 = L8_2.type
    if L8_2 == "pvp_arena" then
      L8_2 = TRSTR
      L8_2 = L8_2["pvp_arena.no_reward"]
      L6_2.caption = L8_2
      L6_2.enabled = false
      L9_2 = L5_2
      L8_2 = L5_2.play
      L10_2 = "disable"
      L11_2 = true
      L8_2(L9_2, L10_2, L11_2)
    else
      L8_2 = A0_2.root
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "reward_container"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
      L9_2 = A0_2
      L8_2 = A0_2.move_down
      L8_2(L9_2)
    end
  end
  L8_2 = {}
  L9_2 = {}
  A0_2._stars = L9_2
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = 1
  L11_2 = A0_2.data
  L11_2 = L11_2.dead_heroes
  L11_2 = 3 - L11_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = 1
  L11_2 = 3
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "star_"
    L17_2 = L13_2
    L16_2 = L16_2 .. L17_2
    L14_2 = L14_2(L15_2, L16_2)
    L8_2[L13_2] = L14_2
    L14_2 = L8_2[L13_2]
    L14_2.visible = false
    L14_2 = L8_2[L13_2]
    L15_2 = L13_2 <= L9_2
    L14_2.enabled = L15_2
    L14_2 = L8_2[L13_2]
    L14_2 = L14_2.enabled
    if L14_2 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = A0_2._stars
      L16_2 = L8_2[L13_2]
      L14_2(L15_2, L16_2)
    end
  end
  A0_2.stars_amount = L9_2
  L10_2 = A0_2.drop
  if L10_2 then
    L10_2 = A0_2.drop
    L10_2 = L10_2.get_locker
    if L10_2 then
      L10_2 = A0_2.drop
      L11_2 = L10_2
      L10_2 = L10_2.get_locker
      L12_2 = "exp"
      L10_2 = L10_2(L11_2, L12_2)
    end
  end
  L11_2 = A0_2.drop
  if L11_2 then
    L11_2 = A0_2.drop
    L11_2 = L11_2.get_locker
    if L11_2 then
      L11_2 = A0_2.drop
      L12_2 = L11_2
      L11_2 = L11_2.get_locker
      L13_2 = "arena_coins"
      L11_2 = L11_2(L12_2, L13_2)
    end
  end
  if L10_2 then
    L13_2 = L10_2
    L12_2 = L10_2.get_diff
    L12_2 = L12_2(L13_2)
    if L12_2 then
      goto lbl_181
    end
  end
  L12_2 = 0
  ::lbl_181::
  if L11_2 then
    L14_2 = L11_2
    L13_2 = L11_2.get_diff
    L13_2 = L13_2(L14_2)
    if L13_2 then
      goto lbl_188
    end
  end
  L13_2 = 0
  ::lbl_188::
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "exp_container"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "coins_container"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L8_1.resource_cell
  L17_2 = L15_2
  L18_2 = {}
  L19_2 = L4_1.currency
  L19_2 = L19_2._tostring
  L20_2 = L4_1.currency
  L20_2 = L20_2.arena_coins
  L19_2 = L19_2[L20_2]
  L18_2.resource_name = L19_2
  L19_2 = L13_2 == 0
  L18_2.disabled = L19_2
  L16_2(L17_2, L18_2)
  if L13_2 == 0 and L12_2 == 0 then
    L16_2 = A0_2.data
    L16_2 = L16_2.is_train
    if not L16_2 then
      L14_2.enabled = false
      L16_2 = A0_2.root
      L17_2 = L16_2
      L16_2 = L16_2.findWidget
      L18_2 = "exp_coins_unavailable"
      L16_2 = L16_2(L17_2, L18_2)
      L16_2.visible = true
      L14_2.visible = true
      L15_2.visible = true
    else
      L16_2 = A0_2.root
      L17_2 = L16_2
      L16_2 = L16_2.findWidget
      L18_2 = "exp_coins_panel"
      L16_2 = L16_2(L17_2, L18_2)
      L16_2.visible = false
    end
  end
  L16_2 = A0_2.thread
  L17_2 = L16_2
  L16_2 = L16_2.AddThread
  
  function L18_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L0_1.pause
    L1_3 = 0.2
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_stars
    L2_3 = L8_2
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait
    L1_3(L2_3)
    L1_3 = L12_2
    if 0 < L1_3 then
      L14_2.visible = true
      L1_3 = L10_1.setup_exp_color
      L2_3 = A0_2.root
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "exp_label"
      L2_3, L3_3, L4_3, L5_3, L6_3, L7_3 = L2_3(L3_3, L4_3)
      L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
      L1_3 = L13_1.animate_widget
      L2_3 = L14_2
      L1_3(L2_3)
      L1_3 = L12_1
      L2_3 = {}
      L3_3 = A0_2
      L2_3.window = L3_3
      L3_3 = A0_2.root
      L4_3 = L3_3
      L3_3 = L3_3.findWidget
      L5_3 = "exp_label"
      L3_3 = L3_3(L4_3, L5_3)
      L2_3.object = L3_3
      L3_3 = L9_1.int_to_string_plus
      L2_3.format = L3_3
      L1_3 = L1_3(L2_3)
      L2_3 = L1_3
      L1_3 = L1_3.set_target
      L3_3 = L12_2
      L1_3(L2_3, L3_3)
      L1_3 = table
      L1_3 = L1_3.insert
      L2_3 = A0_2.drop_resources
      L3_3 = {}
      L4_3 = L10_2
      L3_3.locker = L4_3
      L4_3 = L10_1.absolute_center
      L5_3 = A0_2.root
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = "exp_label"
      L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3)
      L4_3 = L4_3(L5_3, L6_3, L7_3)
      L3_3.start_pos = L4_3
      L4_3 = L12_2
      L3_3.count = L4_3
      L1_3(L2_3, L3_3)
      L1_3 = L10_2
      if L1_3 then
        L1_3 = A0_2.drop
        L2_3 = L1_3
        L1_3 = L1_3.remove_locker
        L3_3 = L10_2
        L1_3(L2_3, L3_3)
      end
    end
    L1_3 = L13_2
    if 0 < L1_3 then
      L15_2.visible = true
      L1_3 = L13_1.animate_widget
      L2_3 = L15_2
      L1_3(L2_3)
      L1_3 = L12_1
      L2_3 = {}
      L3_3 = A0_2
      L2_3.window = L3_3
      L3_3 = A0_2.root
      L4_3 = L3_3
      L3_3 = L3_3.findWidget
      L5_3 = "coins_label"
      L3_3 = L3_3(L4_3, L5_3)
      L2_3.object = L3_3
      
      function L3_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = "x"
        L2_4 = L9_1.int_to_string
        L3_4 = A0_4
        L2_4 = L2_4(L3_4)
        L1_4 = L1_4 .. L2_4
        return L1_4
      end
      
      L2_3.format = L3_3
      L1_3 = L1_3(L2_3)
      L2_3 = L1_3
      L1_3 = L1_3.set_target
      L3_3 = L13_2
      L1_3(L2_3, L3_3)
      L1_3 = table
      L1_3 = L1_3.insert
      L2_3 = A0_2.drop_resources
      L3_3 = {}
      L4_3 = L11_2
      L3_3.locker = L4_3
      L4_3 = L10_1.absolute_center
      L5_3 = A0_2.root
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = "coins_label"
      L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3)
      L4_3 = L4_3(L5_3, L6_3, L7_3)
      L3_3.start_pos = L4_3
      L4_3 = L13_2
      L3_3.count = L4_3
      L1_3(L2_3, L3_3)
      L1_3 = L11_2
      if L1_3 then
        L1_3 = A0_2.drop
        L2_3 = L1_3
        L1_3 = L1_3.remove_locker
        L3_3 = L11_2
        L1_3(L2_3, L3_3)
      end
    end
  end
  
  L16_2(L17_2, L18_2)
end

L20_1.setup_win_window = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.move_down
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2.data
  L2_2 = L2_2.log
  L2_2 = L2_2.result
  L3_2 = L4_1.battle_result_code
  L3_2 = L3_2.timeout
  if L2_2 ~= L3_2 then
    L2_2 = A0_2.data
    L2_2 = L2_2.log
    L2_2 = L2_2.result
    L3_2 = L4_1.battle_result_code
    L3_2 = L3_2.draw
    if L2_2 ~= L3_2 then
      goto lbl_40
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_font"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.changeWidgetSkin
  L4_2 = "ng_battle_end_header_green"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_label"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.changeWidgetSkin
  L5_2 = "ng_header_green_label"
  L3_2(L4_2, L5_2)
  L3_2 = TRSTR
  L3_2 = L3_2.DRAW
  L2_2.caption = L3_2
  goto lbl_57
  ::lbl_40::
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_font"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.changeWidgetSkin
  L4_2 = "ng_battle_end_header_blue"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_label"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.changeWidgetSkin
  L5_2 = "ng_header_blue_label"
  L3_2(L4_2, L5_2)
  L3_2 = TRSTR
  L3_2 = L3_2.FAILED
  L2_2.caption = L3_2
  ::lbl_57::
  L2_2 = 1
  L3_2 = 3
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "star_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
  end
end

L20_1.setup_lose_window = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._stars
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2._stars
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L10_1.absolute_center
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
  end
  return L1_2
end

L20_1.get_stars = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "["
    L4_2 = A0_2.name
    L5_2 = "] not found chest_widget for get_chest_pos"
    L3_2 = L3_2 .. L4_2 .. L5_2
    L2_2(L3_2)
    L2_2 = nil
    return L2_2
  end
  L2_2 = L1_2.object
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.Translate
  L4_2 = {}
  L5_2 = L1_2.absolutePosition
  L5_2 = L5_2.left
  L6_2 = L3_2.x
  L5_2 = L5_2 + L6_2
  L6_2 = L1_2.absolutePosition
  L6_2 = L6_2.top
  L7_2 = L3_2.y
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

L20_1.get_chest_pos = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "coins_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L1_2.absolutePosition
  L3_2 = L3_2.left
  L4_2 = L1_2.absolutePosition
  L4_2 = L4_2.top
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L20_1.get_coins_pos = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.data
  L1_2 = L1_2.log
  if L1_2 then
    L1_2 = A0_2.data
    L1_2 = L1_2.log
    L1_2 = L1_2.result
    if L1_2 then
      L1_2 = A0_2.data
      L1_2 = L1_2.log
      L1_2 = L1_2.result
      L2_2 = L4_1.battle_result_code
      L2_2 = L2_2.timeout
      L1_2 = L1_2 ~= L2_2
    end
  end
  L2_2 = A0_2.hero
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "player_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/player_cell/player_cell.layout"
    L6_2 = ""
    L7_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L4_2 = {}
    L5_2 = 6
    L6_2 = 4
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.position = L4_2
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "flag"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = L7_1.fill_info
    L5_2 = A0_2.hero
    L6_2 = L2_2
    L7_2 = L1_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2.hero
    L4_2 = L4_2.arena_schield
    if L4_2 then
      L5_2 = L2_2
      L4_2 = L2_2.findWidget
      L6_2 = "rating"
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L5_2 = L4_2.textSize
        L6_2 = L4_2.left
        L7_2 = L5_2.width
        L6_2 = L6_2 + L7_2
        L7_2 = L4_2.top
        L8_2 = L4_2.height
        L8_2 = 24 - L8_2
        L8_2 = L8_2 / 2
        L7_2 = L7_2 - L8_2
        L8_2 = L2_1.create_image_widget
        L9_2 = L2_2
        L10_2 = {}
        L10_2.w = 24
        L10_2.h = 24
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = application
        L9_2 = L9_2.resources
        L10_2 = L9_2
        L9_2 = L9_2.GetDelayedImage
        L11_2 = "gamedata/art/actions/arena_schield.nxi"
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.image = L9_2
        L9_2 = {}
        L10_2 = L6_2
        L11_2 = L7_2
        L9_2[1] = L10_2
        L9_2[2] = L11_2
        L8_2.position = L9_2
        L8_2.inheritsPick = false
        L2_2.inheritsPick = true
        L10_2 = L8_2
        L9_2 = L8_2.eventMouseButtonClick
        
        function L11_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2.notification_popup
          L1_3 = L0_3
          L0_3 = L0_3.show_on_widget
          L2_3 = L8_2
          L3_3 = TRSTR
          L3_3 = L3_3["champion_privilege.arena_schield.apply"]
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L9_2(L10_2, L11_2)
      end
    end
    L4_2 = A0_2.data
    L4_2 = L4_2.log
    L4_2 = L4_2.player_power
    if L4_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "player_power"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = math
      L5_2 = L5_2.floor
      L6_2 = A0_2.data
      L6_2 = L6_2.log
      L6_2 = L6_2.player_power
      L6_2 = L6_2 + 0.5
      L5_2 = L5_2(L6_2)
      L6_2 = TRSTR
      L6_2 = L6_2.icon_power
      L5_2 = L5_2 .. L6_2
      L4_2.caption = L5_2
      L4_2 = L10_1.setup_power_percent
      L5_2 = {}
      L6_2 = A0_2.data
      L6_2 = L6_2.log
      L6_2 = L6_2.player_power
      L5_2.gs = L6_2
      L6_2 = A0_2.hero
      L6_2 = L6_2.max_gs
      L5_2.max_gs = L6_2
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "player_panel"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "power_percent"
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.label = L6_2
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "player_panel"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "power_progress"
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.progress_w = L6_2
      L4_2(L5_2)
    end
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "souls_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "souls_label"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.data
    L5_2 = L5_2.log
    L5_2 = L5_2.player_souls
    L4_2.caption = L5_2
    L4_2 = L20_1.setup_bonus_atk_info
    L5_2 = L2_2
    L6_2 = A0_2.log
    L7_2 = nil
    L4_2(L5_2, L6_2, L7_2)
  end
  L2_2 = A0_2.opponent
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "opponent_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/player_cell/opponent_player_cell.layout"
    L6_2 = ""
    L7_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "flag"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = {}
    L5_2 = L2_2.width
    L6_2 = L3_2.width
    L5_2 = L5_2 - L6_2
    L5_2 = L5_2 - 6
    L6_2 = 4
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.position = L4_2
    L4_2 = L7_1.fill_info
    L5_2 = A0_2.opponent
    L6_2 = L2_2
    L7_2 = L1_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2.data
    L4_2 = L4_2.log
    L4_2 = L4_2.clone_bot
    if L4_2 then
      L4_2 = A0_2.data
      L4_2 = L4_2.log
      L4_2 = L4_2.clone_bot
      L4_2 = L4_2 ~= 0
    end
    L5_2 = A0_2.data
    L5_2 = L5_2.log
    L5_2 = L5_2.with_bot
    L5_2 = not L5_2
    L6_2 = A0_2.data
    L6_2 = L6_2.type
    L6_2 = L6_2 == "pvp_arena"
    L8_2 = L2_2
    L7_2 = L2_2.findWidget
    L9_2 = "offline_icon"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2 or L8_2
    L8_2 = L4_2 or L8_2
    if L6_2 and not L4_2 then
      L8_2 = L5_2
    end
    L7_2.visible = L8_2
    if L5_2 then
      L8_2 = L2_2
      L7_2 = L2_2.findWidget
      L9_2 = "offline_icon"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = images
      L8_2 = L8_2.icons
      L8_2 = L8_2.online
      L7_2.image = L8_2
    elseif L4_2 then
      L8_2 = L2_2
      L7_2 = L2_2.findWidget
      L9_2 = "offline_icon"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = images
      L8_2 = L8_2.icons
      L8_2 = L8_2.offline
      L7_2.image = L8_2
    end
    L7_2 = A0_2.data
    L7_2 = L7_2.log
    L7_2 = L7_2.enemy_power
    if L7_2 then
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "opponent_power"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = TRSTR
      L8_2 = L8_2.icon_power
      L9_2 = math
      L9_2 = L9_2.floor
      L10_2 = A0_2.data
      L10_2 = L10_2.log
      L10_2 = L10_2.enemy_power
      L10_2 = L10_2 + 0.5
      L9_2 = L9_2(L10_2)
      L8_2 = L8_2 .. L9_2
      L7_2.caption = L8_2
      L7_2 = L10_1.setup_power_percent
      L8_2 = {}
      L9_2 = A0_2.data
      L9_2 = L9_2.log
      L9_2 = L9_2.enemy_power
      L8_2.gs = L9_2
      L9_2 = A0_2.opponent
      L9_2 = L9_2.max_gs
      L8_2.max_gs = L9_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "opponent_panel"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "power_percent"
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.label = L9_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "opponent_panel"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "power_progress"
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.progress_w = L9_2
      L7_2(L8_2)
    end
    L8_2 = L2_2
    L7_2 = L2_2.findWidget
    L9_2 = "souls_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L8_2 = L2_2
    L7_2 = L2_2.findWidget
    L9_2 = "souls_label"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.data
    L8_2 = L8_2.log
    L8_2 = L8_2.enemy_souls
    L7_2.caption = L8_2
    L7_2 = L20_1.setup_bonus_atk_info
    L8_2 = L2_2
    L9_2 = A0_2.log
    L10_2 = true
    L7_2(L8_2, L9_2, L10_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "player_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "units_block"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L2_2.position
  L4_2 = L4_2.left
  L5_2 = L2_2.position
  L5_2 = L5_2.top
  L5_2 = L5_2 - 4
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "units_block"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L3_2
  L3_2 = {}
  L4_2 = L2_2.position
  L4_2 = L4_2.left
  L5_2 = L2_2.position
  L5_2 = L5_2.top
  L5_2 = L5_2 - 4
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L3_2 = L19_1.filter_heroes
  L4_2 = A0_2.hero_units
  L3_2 = L3_2(L4_2)
  L4_2 = L6_1.setup_units_panel
  L5_2 = {}
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "player_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_container"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.container = L6_2
  L5_2.units = L3_2
  L5_2.layout = "ui/battle_end/unit_cell.layout"
  L6_2 = L20_1.setup_unit
  L5_2.setup_item = L6_2
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L15_1
    L2_3 = L3_2
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L1_3
    L1_3 = L1_3.show
    L3_3 = {}
    L3_3.mute = true
    L1_3(L2_3, L3_3)
  end
  
  L5_2.on_unit_click = L6_2
  L4_2(L5_2)
  L4_2 = L19_1.filter_heroes
  L5_2 = A0_2.opponent_units
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.setup_units_panel
  L6_2 = {}
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "opponent_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "hero_container"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.container = L7_2
  L6_2.units = L4_2
  L7_2 = {}
  L7_2.mirror = true
  L6_2.flags = L7_2
  L6_2.layout = "ui/battle_end/unit_cell.layout"
  L7_2 = L20_1.setup_unit
  L6_2.setup_item = L7_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L15_1
    L2_3 = L4_2
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L1_3
    L1_3 = L1_3.show
    L3_3 = {}
    L3_3.mute = true
    L1_3(L2_3, L3_3)
  end
  
  L6_2.on_unit_click = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.data
  L6_2 = L6_2.battle_type
  if L6_2 == "arena" then
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.unit
      L11_2 = L11_2.is_dead
      if L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A0_2.dead_enemy_positions
        L13_2 = L10_1.absolute_center
        L14_2 = L10_2.layout
        L13_2, L14_2 = L13_2(L14_2)
        L11_2(L12_2, L13_2, L14_2)
        L11_2 = L10_2.layout
        L12_2 = L11_2
        L11_2 = L11_2.findWidget
        L13_2 = "soul"
        L11_2 = L11_2(L12_2, L13_2)
        L11_2.visible = true
      end
    end
  end
  L6_2 = A0_2.win
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.setup_win_window
    L6_2(L7_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.setup_lose_window
    L6_2(L7_2)
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "statistic"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = A0_2.data
    L7_2 = L7_2.no_replay
    L7_2 = not L7_2
    L6_2.visible = L7_2
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "share"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A0_2.data
    L8_2 = L8_2.no_replay
    L8_2 = not L8_2
    L7_2.visible = L8_2
  end
end

L20_1.setup_window = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L6_1.fill_layout
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.is_dead
  if L3_2 then
    L3_2 = L6_1.set_dead
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "hero_cell"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L20_1.setup_unit = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "details clicked"
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "window.fight_stat.fight_stat_controller"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.show_stat_wnd
  L3_2 = A0_2.data
  L2_2(L3_2)
end

L20_1.on_statistic_MouseButtonClick = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L20_1.on_next_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L16_1.share_disabled
  L2_2, L3_2 = L2_2()
  if L2_2 then
    L4_2 = A0_2.share_popup
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "descr"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L8_2 = "replays.share."
    L9_2 = L2_2
    L8_2 = L8_2 .. L9_2
    L7_2 = L7_2[L8_2]
    L8_2 = L3_2 or L8_2
    if L3_2 then
      L8_2 = L18_1.timediff_tostring
      L9_2 = L3_2
      L10_2 = true
      L8_2 = L8_2(L9_2, L10_2)
    end
    L6_2.time = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
    L4_2 = A0_2.share_popup
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = require
    L5_2 = "window.pvp_arena.share_replay_modal"
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L6_2 = A0_2.data
    L6_2 = L6_2.battle_id
    L5_2.battle_id = L6_2
    L4_2 = L4_2(L5_2)
    L6_2 = L4_2
    L5_2 = L4_2.show
    L5_2(L6_2)
    L5_2 = A0_2.thread
    L6_2 = L5_2
    L5_2 = L5_2.AddThread
    
    function L7_2()
      local L0_3, L1_3, L2_3
      L0_3 = L4_2
      L1_3 = L0_3
      L0_3 = L0_3.wait_close
      L0_3(L1_3)
      L0_3 = L4_2.accepted
      if L0_3 then
        L0_3 = A0_2.share_popup
        L1_3 = L0_3
        L0_3 = L0_3.findWidget
        L2_3 = "descr"
        L0_3 = L0_3(L1_3, L2_3)
        L1_3 = TRSTR
        L1_3 = L1_3["replays.share.sended"]
        L0_3.caption = L1_3
        L0_3 = A0_2.share_popup
        L1_3 = L0_3
        L0_3 = L0_3.show_on_widget
        L2_3 = A1_2
        L0_3(L1_3, L2_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_share_state
        L2_3 = "cooldown"
        L0_3(L1_3, L2_3)
        A0_2._share_time = -5
      end
    end
    
    L5_2(L6_2, L7_2)
  end
end

L20_1.on_share_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "share"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = not A1_2
  L2_2.stateSelected = L3_2
end

L20_1.update_share_state = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._share_time
  L2_2 = L2_2 + A1_2
  A0_2._share_time = L2_2
  L2_2 = A0_2._share_time
  if L2_2 < 1 then
    return
  end
  L2_2 = A0_2._share_time
  L2_2 = L2_2 - 1
  A0_2._share_time = L2_2
  L2_2 = L16_1.share_disabled
  L2_2, L3_2 = L2_2()
  if L2_2 == "cooldown" then
    L4_2 = A0_2.share_popup
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "descr"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["replays.share.cooldown"]
    L8_2 = L18_1.timediff_tostring
    L9_2 = L3_2
    L10_2 = true
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.time = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  elseif not L2_2 then
    L4_2 = A0_2.share_popup
    L5_2 = L4_2
    L4_2 = L4_2.hide
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_share_state
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
end

L20_1.update = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = require
  L4_2 = "model.battle.unit"
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "bonus_atk_block"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  if not L4_2 or not A1_2 then
    return
  end
  if A2_2 then
    L5_2 = "enemies_battle_options"
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = "heroes_battle_options"
  ::lbl_19::
  L6_2 = A1_2[L5_2]
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L6_2.team
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = L7_2.potential
  if not L8_2 then
    L8_2 = 0
  end
  if 0 < L8_2 then
    L4_2.visible = true
    L9_2 = L3_2.calc_potential_proc
    L10_2 = L8_2
    L9_2, L10_2 = L9_2(L10_2)
    L9_2 = L9_2 * 100
    L12_2 = L4_2
    L11_2 = L4_2.findWidget
    L13_2 = "bonus_atk_label"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = TRSTR
    L12_2 = L12_2.icon_bonus_atk
    L13_2 = "#ffe21d "
    L14_2 = L9_1.float_to_string2
    L15_2 = L9_2
    L14_2 = L14_2(L15_2)
    L15_2 = "%"
    L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
    L11_2.caption = L12_2
  end
end

L20_1.setup_bonus_atk_info = L21_1
return L20_1
