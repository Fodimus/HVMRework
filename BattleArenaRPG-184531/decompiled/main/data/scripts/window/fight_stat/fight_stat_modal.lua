local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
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
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.scene_manager"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "fight_stat"
L12_1 = {}
L12_1.pvp_arena = true
L12_1.pvp_duel = true
L12_1.spaceport = true
L12_1.tournament = true
L12_1.guild_boss = true
L12_1.bastion = true
L12_1.depths_chaos_battle = true

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/fight_stat/window.layout"
  L2_2 = {}
  A0_2.hero_units = L2_2
  L2_2 = {}
  A0_2.opponent_units = L2_2
  L2_2 = A1_2.log
  A0_2.log = L2_2
  L2_2 = assert
  L3_2 = A1_2.type
  L2_2 = L2_2(L3_2)
  A0_2.type = L2_2
  L2_2 = A1_2.my_log
  A0_2.my_log = L2_2
  A0_2.full_data = A1_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = pairs
  L5_2 = A1_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L10_2 = L8_2.id
    L9_2.id = L10_2
    L10_2 = L8_2.stars
    if not L10_2 then
      L10_2 = 1
    end
    L9_2.stars = L10_2
    L10_2 = L8_2.rank
    if not L10_2 then
      L10_2 = 1
    end
    L9_2.rank = L10_2
    L10_2 = L8_2.level
    if not L10_2 then
      L10_2 = 1
    end
    L9_2.level = L10_2
    L10_2 = L8_2.damage_done
    if not L10_2 then
      L10_2 = 0
    end
    L9_2.damage_done = L10_2
    L10_2 = L8_2.damage_taken
    if not L10_2 then
      L10_2 = 0
    end
    L9_2.damage_taken = L10_2
    L10_2 = L8_2.wave_id
    if not L10_2 then
      L10_2 = 1
    end
    L9_2.wave_id = L10_2
    L10_2 = L8_2.is_dead
    L9_2.is_dead = L10_2
    L10_2 = L8_2.active_skin
    L9_2.active_skin = L10_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.hero_units
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = math
    L10_2 = L10_2.max
    L11_2 = L2_2
    L12_2 = L9_2.damage_done
    L10_2 = L10_2(L11_2, L12_2)
    L2_2 = L10_2
    L10_2 = math
    L10_2 = L10_2.max
    L11_2 = L3_2
    L12_2 = L9_2.damage_taken
    L10_2 = L10_2(L11_2, L12_2)
    L3_2 = L10_2
  end
  L4_2 = pairs
  L5_2 = A1_2.enemies
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L10_2 = L8_2.id
    L9_2.id = L10_2
    L10_2 = L8_2.stars
    if not L10_2 then
      L10_2 = 1
    end
    L9_2.stars = L10_2
    L10_2 = L8_2.rank
    if not L10_2 then
      L10_2 = 1
    end
    L9_2.rank = L10_2
    L10_2 = L8_2.level
    if not L10_2 then
      L10_2 = 1
    end
    L9_2.level = L10_2
    L10_2 = L8_2.damage_done
    if not L10_2 then
      L10_2 = 0
    end
    L9_2.damage_done = L10_2
    L10_2 = L8_2.damage_taken
    if not L10_2 then
      L10_2 = 0
    end
    L9_2.damage_taken = L10_2
    L10_2 = L8_2.wave_id
    if not L10_2 then
      L10_2 = 1
    end
    L9_2.wave_id = L10_2
    L10_2 = L8_2.is_dead
    L9_2.is_dead = L10_2
    L10_2 = L8_2.active_skin
    L9_2.active_skin = L10_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.opponent_units
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = math
    L10_2 = L10_2.max
    L11_2 = L2_2
    L12_2 = L9_2.damage_done
    L10_2 = L10_2(L11_2, L12_2)
    L2_2 = L10_2
    L10_2 = math
    L10_2 = L10_2.max
    L11_2 = L3_2
    L12_2 = L9_2.damage_taken
    L10_2 = L10_2(L11_2, L12_2)
    L3_2 = L10_2
  end
  L4_2 = pairs
  L5_2 = A0_2.hero_units
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L8_2.damage_done_max = L2_2
    L8_2.damage_taken_max = L3_2
  end
  L4_2 = pairs
  L5_2 = A0_2.opponent_units
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L8_2.damage_done_max = L2_2
    L8_2.damage_taken_max = L3_2
  end
  L4_2 = A1_2.hero_info
  if L4_2 then
    L4_2 = nil
    L5_2 = A1_2.hero_info
    L5_2 = L5_2.rating
    if L5_2 then
      L5_2 = A1_2.hero_info
      L5_2 = L5_2.rating
      L6_2 = A1_2.hero_info
      L6_2 = L6_2.start_rating
      L4_2 = L5_2 - L6_2
    end
    L5_2 = {}
    L5_2.is_opponent = false
    L6_2 = A1_2.hero_info
    L6_2 = L6_2.stars
    if not L6_2 then
      L6_2 = 0
    end
    L5_2.stars = L6_2
    L6_2 = A1_2.hero_info
    L6_2 = L6_2.name
    L5_2.name = L6_2
    L6_2 = A1_2.hero_info
    L6_2 = L6_2.guild_name
    if not L6_2 then
      L6_2 = A1_2.hero_info
      L6_2 = L6_2.squad_name
      if not L6_2 then
        L6_2 = ""
      end
    end
    L5_2.guild_name = L6_2
    L6_2 = A1_2.hero_info
    L6_2 = L6_2.rating
    L5_2.rating = L6_2
    L5_2.rating_diff = L4_2
    L6_2 = A1_2.hero_info
    L6_2 = L6_2.league
    L5_2.league = L6_2
    L6_2 = A1_2.hero_info
    L6_2 = L6_2.vip_level
    L5_2.vip_level = L6_2
    L6_2 = A1_2.hero_info
    L6_2 = L6_2.level
    if not L6_2 then
      L6_2 = A1_2.hero_info
      L6_2 = L6_2.team_level
    end
    L5_2.level = L6_2
    L6_2 = A1_2.hero_info
    L6_2 = L6_2.avatar
    L5_2.avatar = L6_2
    L6_2 = A1_2.hero_info
    L6_2 = L6_2.uid
    L5_2.uid = L6_2
    A0_2.hero = L5_2
    L5_2 = A0_2.my_log
    if L5_2 then
      L5_2 = A0_2.hero
      L6_2 = A1_2.log
      L6_2 = L6_2.result
      L7_2 = L4_1.battle_result_code
      L7_2 = L7_2.win
      L6_2 = L6_2 == L7_2
      L5_2.win = L6_2
    else
      L5_2 = A0_2.hero
      L6_2 = A1_2.log
      L6_2 = L6_2.result
      L7_2 = L4_1.battle_result_code
      L7_2 = L7_2.lose
      L6_2 = L6_2 == L7_2
      L5_2.win = L6_2
    end
  end
  L4_2 = A1_2.enemy_info
  if L4_2 then
    L4_2 = nil
    L5_2 = A1_2.enemy_info
    L5_2 = L5_2.rating
    if L5_2 then
      L5_2 = A1_2.enemy_info
      L5_2 = L5_2.rating
      L6_2 = A1_2.enemy_info
      L6_2 = L6_2.start_rating
      L4_2 = L5_2 - L6_2
    end
    L5_2 = {}
    L5_2.is_opponent = true
    L6_2 = A1_2.enemy_info
    L6_2 = L6_2.stars
    if not L6_2 then
      L6_2 = 0
    end
    L5_2.stars = L6_2
    L6_2 = A1_2.enemy_info
    L6_2 = L6_2.name
    L5_2.name = L6_2
    L6_2 = A1_2.enemy_info
    L6_2 = L6_2.guild_name
    if not L6_2 then
      L6_2 = A1_2.enemy_info
      L6_2 = L6_2.squad_name
      if not L6_2 then
        L6_2 = ""
      end
    end
    L5_2.guild_name = L6_2
    L6_2 = A1_2.enemy_info
    L6_2 = L6_2.rating
    L5_2.rating = L6_2
    L5_2.rating_diff = L4_2
    L6_2 = A1_2.enemy_info
    L6_2 = L6_2.league
    L5_2.league = L6_2
    L6_2 = A1_2.enemy_info
    L6_2 = L6_2.vip_level
    L5_2.vip_level = L6_2
    L6_2 = A1_2.enemy_info
    L6_2 = L6_2.level
    if not L6_2 then
      L6_2 = A1_2.enemy_info
      L6_2 = L6_2.team_level
      if not L6_2 then
        L6_2 = A1_2.hero_info
        L6_2 = L6_2.team_level
      end
    end
    L5_2.level = L6_2
    L6_2 = A1_2.enemy_info
    L6_2 = L6_2.avatar
    L5_2.avatar = L6_2
    L6_2 = A1_2.enemy_info
    L6_2 = L6_2.uid
    L5_2.uid = L6_2
    A0_2.opponent = L5_2
    L5_2 = A0_2.my_log
    if L5_2 then
      L5_2 = A0_2.opponent
      L6_2 = A1_2.log
      L6_2 = L6_2.result
      L7_2 = L4_1.battle_result_code
      L7_2 = L7_2.lose
      L6_2 = L6_2 == L7_2
      L5_2.win = L6_2
    else
      L5_2 = A0_2.opponent
      L6_2 = A1_2.log
      L6_2 = L6_2.result
      L7_2 = L4_1.battle_result_code
      L7_2 = L7_2.win
      L6_2 = L6_2 == L7_2
      L5_2.win = L6_2
    end
  end
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_head_and_bnt
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_units_block
  L1_2(L2_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.log
  if L1_2 then
    L1_2 = A0_2.log
    L1_2 = L1_2.result
    if L1_2 then
      L1_2 = A0_2.log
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
    L4_2 = "players_place"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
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
    L4_2 = L7_1.fill_info
    L5_2 = A0_2.hero
    L6_2 = L3_2
    L7_2 = L1_2
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = L3_2
    L4_2 = L3_2.findSkinWidget
    L6_2 = "flag"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2.my_log
    if L4_2 then
      L4_2 = A0_2.log
      L4_2 = L4_2.player_power
      if L4_2 then
        goto lbl_58
      end
    end
    L4_2 = A0_2.log
    L4_2 = L4_2.enemy_power
    ::lbl_58::
    if L4_2 then
      L5_2 = {}
      L6_2 = 200
      L7_2 = L3_2.size
      L7_2 = L7_2.height
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L3_2.size = L5_2
      L6_2 = L3_2
      L5_2 = L3_2.createWidget
      L7_2 = "TextBox"
      L8_2 = "ng_label_autosize"
      L9_2 = MyGUI
      L9_2 = L9_2.IntCoord
      L10_2 = 51
      L11_2 = 10
      L12_2 = 57
      L13_2 = 12
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L10_2 = MyGUI
      L10_2 = L10_2.Align
      L10_2 = L10_2()
      L11_2 = ""
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
      L7_2 = L5_2
      L6_2 = L5_2.setProperty
      L8_2 = "FontName"
      L9_2 = "ng_main_12"
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = MyGUI
      L6_2 = L6_2.Align
      L6_2 = L6_2.parse
      L7_2 = "Center"
      L6_2 = L6_2(L7_2)
      L5_2.textAlign = L6_2
      L6_2 = TRSTR
      L6_2 = L6_2.icon_power
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = L4_2 + 0.5
      L7_2 = L7_2(L8_2)
      L6_2 = L6_2 .. L7_2
      L5_2.caption = L6_2
    end
    L5_2 = A0_2.hero
    L5_2 = L5_2.win
    if not L5_2 then
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "player_panel"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.colour = "#307192"
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "player_win"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = false
    end
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "player_label_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  end
  L2_2 = A0_2.opponent
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "opponent_place"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
    L3_2 = A0_2.opponent
    L3_2 = L3_2.hide_guild_name
    if L3_2 then
      L3_2 = "ui/player_cell/opponent_boss_cell.layout"
      if L3_2 then
        goto lbl_135
      end
    end
    L3_2 = "ui/player_cell/opponent_player_cell.layout"
    ::lbl_135::
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = L3_2
    L7_2 = ""
    L8_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = L7_1.fill_info
    L6_2 = A0_2.opponent
    L7_2 = L4_2
    L8_2 = L1_2
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = L4_2
    L5_2 = L4_2.findSkinWidget
    L7_2 = "flag"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.opponent
    L5_2 = L5_2.hide_guild_name
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.findWidget
      L7_2 = "_frame"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.multistate = 2
    end
    L5_2 = A0_2.log
    L5_2 = L5_2.clone_bot
    if L5_2 then
      L5_2 = A0_2.log
      L5_2 = L5_2.clone_bot
      L5_2 = L5_2 ~= 0
    end
    L6_2 = A0_2.log
    L6_2 = L6_2.with_bot
    L6_2 = not L6_2
    L7_2 = A0_2.type
    L7_2 = L7_2 == "pvp_arena"
    L9_2 = L4_2
    L8_2 = L4_2.findWidget
    L10_2 = "offline_icon"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L7_2 or L9_2
    L9_2 = L5_2 or L9_2
    if L7_2 and not L5_2 then
      L9_2 = L6_2
    end
    L8_2.visible = L9_2
    if L6_2 then
      L9_2 = L4_2
      L8_2 = L4_2.findWidget
      L10_2 = "offline_icon"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = images
      L9_2 = L9_2.icons
      L9_2 = L9_2.online
      L8_2.image = L9_2
    elseif L5_2 then
      L9_2 = L4_2
      L8_2 = L4_2.findWidget
      L10_2 = "offline_icon"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = images
      L9_2 = L9_2.icons
      L9_2 = L9_2.offline
      L8_2.image = L9_2
    end
    L8_2 = A0_2.my_log
    if L8_2 then
      L8_2 = A0_2.log
      L8_2 = L8_2.enemy_power
      if L8_2 then
        goto lbl_224
      end
    end
    L8_2 = A0_2.log
    L8_2 = L8_2.player_power
    ::lbl_224::
    if L8_2 then
      L9_2 = {}
      L10_2 = 200
      L11_2 = L4_2.size
      L11_2 = L11_2.height
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L4_2.size = L9_2
      L10_2 = L4_2
      L9_2 = L4_2.createWidget
      L11_2 = "TextBox"
      L12_2 = "ng_label_autosize"
      L13_2 = MyGUI
      L13_2 = L13_2.IntCoord
      L14_2 = 90
      L15_2 = 10
      L16_2 = 57
      L17_2 = 12
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L14_2 = MyGUI
      L14_2 = L14_2.Align
      L14_2 = L14_2()
      L15_2 = ""
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      L11_2 = L9_2
      L10_2 = L9_2.setProperty
      L12_2 = "FontName"
      L13_2 = "ng_main_12"
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = MyGUI
      L10_2 = L10_2.Align
      L10_2 = L10_2.parse
      L11_2 = "Center"
      L10_2 = L10_2(L11_2)
      L9_2.textAlign = L10_2
      L10_2 = TRSTR
      L10_2 = L10_2.icon_power
      L11_2 = math
      L11_2 = L11_2.floor
      L12_2 = L8_2 + 0.5
      L11_2 = L11_2(L12_2)
      L10_2 = L10_2 .. L11_2
      L9_2.caption = L10_2
    else
      L9_2 = {}
      L10_2 = L4_2.position
      L10_2 = L10_2.left
      L10_2 = L10_2 + 50
      L11_2 = L4_2.position
      L11_2 = L11_2.top
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L4_2.position = L9_2
    end
    L9_2 = A0_2.opponent
    L9_2 = L9_2.win
    if not L9_2 then
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "opponent_panel"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.colour = "#307192"
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "opponent_win"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = false
    end
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "opponent_label_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  end
  L2_2 = A0_2.type
  L2_2 = L12_1[L2_2]
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "replay"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.log
    L3_2 = L3_2 ~= nil
    L2_2.visible = L3_2
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "share"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "replay"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "share"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  end
end

L11_1.setup_head_and_bnt = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_units
  L3_2 = A0_2.hero_units
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "ui/fight_stat/hero_cell.layout"
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_units
  L3_2 = A0_2.opponent_units
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "ui/fight_stat/opponent_cell.layout"
  L6_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
end

L11_1.setup_units_block = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = 6
  L6_2 = 15
  L7_2 = nil
  L8_2 = ipairs
  L9_2 = A1_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = MyGUI
    L13_2 = L13_2.LayoutManager
    L13_2 = L13_2.getInstancePtr
    L13_2 = L13_2()
    L14_2 = L13_2
    L13_2 = L13_2.loadLayout
    L15_2 = A3_2
    L16_2 = ""
    L17_2 = A2_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L13_2 = L13_2[1]
    L7_2 = L13_2.width
    L14_2 = L13_2.position
    L14_2.left = 0
    L15_2 = L11_2 - 1
    L15_2 = 37 * L15_2
    L15_2 = 6 + L15_2
    L16_2 = L12_2.wave_id
    L16_2 = L16_2 - 1
    L16_2 = L16_2 * L6_2
    L15_2 = L15_2 + L16_2
    L14_2.top = L15_2
    L13_2.position = L14_2
    L5_2 = L5_2 + 37
    L16_2 = L13_2
    L15_2 = L13_2.findWidget
    L17_2 = "damage_done"
    L15_2 = L15_2(L16_2, L17_2)
    L17_2 = L13_2
    L16_2 = L13_2.findWidget
    L18_2 = "damage_taken"
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L12_2.damage_done_max
    L15_2.progressRange = L17_2
    L17_2 = L12_2.damage_done
    L15_2.progressPosition = L17_2
    L17_2 = L12_2.damage_taken_max
    L16_2.progressRange = L17_2
    L17_2 = L12_2.damage_taken
    L16_2.progressPosition = L17_2
    L17_2 = log
    L17_2 = L17_2.debug
    L18_2 = "fight_stat:fill_units"
    L19_2 = L0_1.tostringf
    L20_2 = L12_2
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    L17_2(L18_2, L19_2, L20_2, L21_2)
    L18_2 = L13_2
    L17_2 = L13_2.findWidget
    L19_2 = "damage_done_label"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L9_1.int_to_string
    L19_2 = L12_2.damage_done
    L18_2 = L18_2(L19_2)
    L17_2.caption = L18_2
    L18_2 = L13_2
    L17_2 = L13_2.findWidget
    L19_2 = "damage_taken_label"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L9_1.int_to_string
    L19_2 = L12_2.damage_taken
    L18_2 = L18_2(L19_2)
    L17_2.caption = L18_2
    L18_2 = L13_2
    L17_2 = L13_2.findWidget
    L19_2 = "hero_cell"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L6_1.fill_layout
    L19_2 = L17_2
    L20_2 = L12_2
    L21_2 = {}
    L21_2.mirror = A4_2
    L18_2(L19_2, L20_2, L21_2)
    L18_2 = L12_2.is_dead
    if L18_2 then
      L18_2 = L6_1.set_dead
      L19_2 = L17_2
      L18_2(L19_2)
    end
  end
  L8_2 = #A1_2
  L8_2 = A1_2[L8_2]
  L8_2 = L8_2.wave_id
  L8_2 = L8_2 - 1
  L8_2 = L8_2 * L6_2
  L5_2 = L5_2 + L8_2
  L8_2 = A2_2.canvasSize
  L8_2.width = L7_2
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = A2_2.contentSize
  L10_2 = L10_2.height
  L11_2 = L5_2
  L12_2 = A2_2.height
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L8_2.height = L9_2
  A2_2.canvasSize = L8_2
end

L11_1.fill_units = L13_1

function L13_1(A0_2, ...)
  local L1_2
end

L11_1.fill_opponent_units = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L10_1
  L2_2 = L1_2
  L1_2 = L1_2.present
  L3_2 = "ReplayBattle"
  L4_2 = {}
  L5_2 = A0_2.type
  L4_2.type = L5_2
  L5_2 = A0_2.log
  L4_2.log = L5_2
  L5_2 = A0_2.hero
  L4_2.player = L5_2
  L5_2 = A0_2.opponent
  L4_2.opponent = L5_2
  L5_2 = A0_2.my_log
  L4_2.my_log = L5_2
  L5_2 = A0_2.full_data
  L4_2.full_data = L5_2
  L1_2(L2_2, L3_2, L4_2)
end

L11_1.on_replay_MouseButtonClick = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L11_1.on_share_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L11_1.on_window_back_pressed = L13_1
return L11_1
