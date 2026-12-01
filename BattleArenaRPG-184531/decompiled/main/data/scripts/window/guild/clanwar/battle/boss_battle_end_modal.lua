local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.guild.clanwar.battle.battle_end_modal"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L3_1.name = "clanwar_boss_battle_end"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/guild/clanwar/boss_battle_end_window.layout"
  L3_2 = A0_2
  L2_2 = A0_2.prepare_boss_data
  L4_2 = A1_2.opponent_data
  L5_2 = A0_2.log
  L5_2 = L5_2.enemies
  L6_2 = A0_2.log
  L6_2 = L6_2.boss_soul
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.opponent_data = L2_2
  L2_2 = A0_2.opponent_data
  L2_2.is_opponent = true
  L2_2 = A0_2.opponent_data
  L2_2.skip_guild_name = true
end

L3_1._init = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_font"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.changeWidgetSkin
  L4_2 = "ng_battle_end_header_gold"
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "ng_header_gold_label"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2["guild_boss.battle_finished"]
  L1_2.caption = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.reward_animation
  L2_2(L3_2)
end

L3_1.setup_win_window = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.move_down
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tournament_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.result
  L1_2 = L1_2.code
  L2_2 = L1_1.battle_result_code
  L2_2 = L2_2.timeout
  if L1_2 ~= L2_2 then
    L1_2 = A0_2.result
    L1_2 = L1_2.code
    L2_2 = L1_1.battle_result_code
    L2_2 = L2_2.draw
    if L1_2 ~= L2_2 then
      goto lbl_38
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_font"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.changeWidgetSkin
  L3_2 = "ng_battle_end_header_green"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "ng_header_green_label"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2.DRAW
  L1_2.caption = L2_2
  goto lbl_55
  ::lbl_38::
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_font"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.changeWidgetSkin
  L3_2 = "ng_battle_end_header_blue"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "ng_header_blue_label"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2.FAILED
  L1_2.caption = L2_2
  ::lbl_55::
end

L3_1.setup_lose_window = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "tournament_scores"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.scores
  L4_2 = TRSTR
  L4_2 = L4_2.icon_tournament_points
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
end

L3_1.reward_animation = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.log
  if L1_2 then
    L1_2 = {}
    L2_2 = L0_1.copy
    L3_2 = A0_2.log
    L3_2 = L3_2.heroes
    L2_2 = L2_2(L3_2)
    L1_2.heroes = L2_2
    L2_2 = L0_1.copy
    L3_2 = A0_2.log
    L3_2 = L3_2.enemies
    L2_2 = L2_2(L3_2)
    L1_2.enemies = L2_2
    L2_2 = ipairs
    L3_2 = L1_2.enemies
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.level
      L8_2 = A0_2.log
      L8_2 = L8_2.boss_soul
      if not L8_2 then
        L8_2 = 0
      end
      L7_2 = L7_2 + L8_2
      L6_2.level = L7_2
      L6_2.rank = 19
    end
    L2_2 = A0_2.player_data
    L1_2.hero_info = L2_2
    L2_2 = A0_2.opponent_data
    L1_2.enemy_info = L2_2
    L1_2.type = "clanwar_boss"
    L2_2 = A0_2.log
    L1_2.log = L2_2
    L1_2.my_log = true
    L2_2 = require
    L3_2 = "window.fight_stat.fight_stat_controller"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.show_stat_wnd
    L4_2 = L1_2
    L3_2(L4_2)
  end
end

L3_1.on_statistic_MouseButtonClick = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = L9_2.id
    L10_2.id = L11_2
    L11_2 = L9_2.stars
    if not L11_2 then
      L11_2 = 1
    end
    L10_2.stars = L11_2
    L10_2.rank = 19
    L11_2 = L9_2.level
    if not L11_2 then
      L11_2 = 1
    end
    L12_2 = A3_2 or L12_2
    if not A3_2 then
      L12_2 = 0
    end
    L11_2 = L11_2 + L12_2
    L10_2.level = L11_2
    L11_2 = L9_2.is_dead
    if not L11_2 then
      L11_2 = false
    end
    L10_2.is_dead = L11_2
    L11_2 = L9_2.exp
    if not L11_2 then
      L11_2 = 0
    end
    L10_2.exp = L11_2
    L11_2 = L9_2.hp_percent
    if not L11_2 then
      L11_2 = 0
    end
    L10_2.hp_percent = L11_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  A1_2.units = L4_2
  L5_2 = A1_2.level
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = A3_2 or L6_2
  if not A3_2 then
    L6_2 = 0
  end
  L5_2 = L5_2 + L6_2
  A1_2.level = L5_2
  A1_2.hide_guild_name = true
  return A1_2
end

L3_1.prepare_boss_data = L4_1
return L3_1
