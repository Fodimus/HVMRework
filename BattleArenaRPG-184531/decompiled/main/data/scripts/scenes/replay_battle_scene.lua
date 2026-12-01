local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.stage_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.replay_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.pvp_replay_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.spaceport_replay_battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.pvp_battle"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.spaceport_battle"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.pvp_arena_battle"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.tournament_battle"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "battle.tournament_replay_battle"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.battle.battle_bastion"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "battle.bastion_replay_battle"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.defs"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "scenes.pvp_arena_battle_scene"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.message_box"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.battle.islands_battle"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "battle.islands_battle"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "model.battle.guild_boss_battle"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "battle.guild_boss_battle"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "scenes.guild_boss_battle_scene"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "model.battle.local_battle"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "battle.local_battle"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "model.battle.battle_clanwar"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "battle.clanwar_battle"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "model.battle.battle_boss_clanwar"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "model.battle.battle_immortal_boss_clanwar"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "model.battle.battle_titan_immortal_boss_clanwar"
L26_1 = L26_1(L27_1)
L27_1 = require
L28_1 = "model.battle.battle_titan_boss_clanwar"
L27_1 = L27_1(L28_1)
L28_1 = require
L29_1 = "battle.clanwar_boss_battle"
L28_1 = L28_1(L29_1)
L29_1 = require
L30_1 = "scenes.clanwar_boss_battle_scene"
L29_1 = L29_1(L30_1)
L30_1 = require
L31_1 = "model.battle.eq_arena_battle"
L30_1 = L30_1(L31_1)
L31_1 = require
L32_1 = "battle.eq_arena_battle"
L31_1 = L31_1(L32_1)
L32_1 = require
L33_1 = "scenes.base_battle_scene"
L32_1 = L32_1(L33_1)
L33_1 = require
L34_1 = "ui.scene_manager"
L33_1 = L33_1(L34_1)
L34_1 = require
L35_1 = "ui.player_cell"
L34_1 = L34_1(L35_1)
L35_1 = require
L36_1 = "utils.time"
L35_1 = L35_1(L36_1)
L36_1 = require
L37_1 = "scenes.battle_emoji"
L36_1 = L36_1(L37_1)
L37_1 = require
L38_1 = "ui.anim.edge_show"
L37_1 = L37_1(L38_1)
L38_1 = require
L39_1 = "ui.resource_label"
L38_1 = L38_1(L39_1)
L39_1 = require
L40_1 = "client.context"
L39_1 = L39_1(L40_1)
L40_1 = require
L41_1 = "scenes.clanwar_battle_scene"
L40_1 = L40_1(L41_1)
L41_1 = require
L42_1 = "model.constants"
L41_1 = L41_1(L42_1)
L42_1 = require
L43_1 = "battle.titan_button"
L42_1 = L42_1(L43_1)
L43_1 = require
L44_1 = "battle.hero_button"
L43_1 = L43_1(L44_1)
L44_1 = require
L45_1 = "utils.scene_speedup_manager"
L44_1 = L44_1(L45_1)
L45_1 = 1
L46_1 = L0_1.class
L47_1 = L32_1
L46_1 = L46_1(L47_1)
L46_1.name = "ReplayBattle"
L46_1.allow_pause_battle = true
L47_1 = L40_1.update_perks_widget
L46_1.update_perks_widget = L47_1

function L47_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L46_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = L44_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.speedup_manager = L1_2
  L1_2 = {}
  L1_2.fullscreen = true
  L1_2.name = "ui/battle/replay_screen.layout"
  A0_2.layout = L1_2
  L1_2 = pairs
  L2_2 = L36_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    A0_2[L4_2] = L5_2
  end
end

L46_1._init = L47_1

function L47_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "create replay battle"
  L3_2 = L0_1.tostringf
  L4_2 = A0_2.log
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L1_2 = nil
  L2_2 = A0_2.type
  if L2_2 == "stage" then
    L2_2 = L1_1.from_log
    L3_2 = A0_2.log
    L2_2 = L2_2(L3_2)
    L1_2 = L2_2
    L2_2 = L2_1
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    A0_2.battle = L2_2
  else
    L2_2 = A0_2.type
    if L2_2 == "pvp" then
      L2_2 = L12_1.stages
      L2_2 = L2_2.by_id
      L3_2 = A0_2.log
      L3_2 = L3_2.battle
      L3_2 = L3_2.stage
      L2_2 = L2_2[L3_2]
      L3_2 = L6_1.from_log
      L4_2 = A0_2.log
      L3_2 = L3_2(L4_2)
      L1_2 = L3_2
      L3_2 = L2_1
      L4_2 = L1_2
      L3_2 = L3_2(L4_2)
      A0_2.battle = L3_2
    else
      L2_2 = A0_2.type
      if L2_2 == "pvp_arena" then
        L2_2 = L7_1.from_log
        L3_2 = A0_2.log
        L4_2 = A0_2.my_log
        L2_2 = L2_2(L3_2, L4_2)
        L1_2 = L2_2
        L2_2 = L3_1
        L3_2 = L1_2
        L4_2 = A0_2.player
        L5_2 = A0_2.opponent
        L2_2 = L2_2(L3_2, L4_2, L5_2)
        A0_2.battle = L2_2
      else
        L2_2 = A0_2.type
        if L2_2 == "pvp_duel" then
          L2_2 = L7_1.from_log
          L3_2 = A0_2.log
          L4_2 = A0_2.my_log
          L2_2 = L2_2(L3_2, L4_2)
          L1_2 = L2_2
          L1_2.start_ticks = 0
          L2_2 = L3_1
          L3_2 = L1_2
          L4_2 = A0_2.player
          L5_2 = A0_2.opponent
          L2_2 = L2_2(L3_2, L4_2, L5_2)
          A0_2.battle = L2_2
          L2_2 = A0_2.battle
          
          function L3_2(A0_3, A1_3)
          end
          
          L2_2.show_soul = L3_2
        else
          L2_2 = A0_2.type
          if L2_2 == "spaceport" then
            L2_2 = L6_1.from_log
            L3_2 = A0_2.log
            L2_2 = L2_2(L3_2)
            L1_2 = L2_2
            L2_2 = L4_1
            L3_2 = L1_2
            L4_2 = false
            L5_2 = A0_2.battle_bg
            L2_2 = L2_2(L3_2, L4_2, L5_2)
            A0_2.battle = L2_2
          else
            L2_2 = A0_2.type
            if L2_2 == "tournament" then
              L2_2 = L8_1.from_log
              L3_2 = A0_2.log
              L2_2 = L2_2(L3_2)
              L1_2 = L2_2
              L2_2 = L9_1
              L3_2 = L1_2
              L4_2 = A0_2.player
              L5_2 = A0_2.opponent
              L6_2 = A0_2.battle_bg
              L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
              A0_2.battle = L2_2
            else
              L2_2 = A0_2.type
              if L2_2 == "islands" then
                L2_2 = L15_1.from_log
                L3_2 = A0_2.log
                L4_2 = A0_2.my_log
                L2_2 = L2_2(L3_2, L4_2)
                L1_2 = L2_2
                L2_2 = L16_1
                L3_2 = L1_2
                L4_2 = A0_2.player
                L5_2 = A0_2.opponent
                L2_2 = L2_2(L3_2, L4_2, L5_2)
                A0_2.battle = L2_2
              else
                L2_2 = A0_2.type
                if L2_2 == "guild_boss" then
                  L2_2 = L17_1.from_log
                  L3_2 = A0_2.log
                  L2_2 = L2_2(L3_2)
                  L1_2 = L2_2
                  L2_2 = L18_1
                  L3_2 = L1_2
                  L4_2 = false
                  L5_2 = A0_2.battle_bg
                  L2_2 = L2_2(L3_2, L4_2, L5_2)
                  A0_2.battle = L2_2
                else
                  L2_2 = A0_2.type
                  if L2_2 == "bastion" then
                    L2_2 = L10_1.from_log
                    L3_2 = A0_2.log
                    L2_2 = L2_2(L3_2)
                    L1_2 = L2_2
                    L2_2 = L11_1
                    L3_2 = L1_2
                    L4_2 = A0_2.player
                    L5_2 = A0_2.opponent
                    L6_2 = A0_2.battle_bg
                    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
                    A0_2.battle = L2_2
                  else
                    L2_2 = A0_2.type
                    if L2_2 == "local_battle" then
                      L2_2 = L20_1.from_log
                      L3_2 = A0_2.log
                      L4_2 = A0_2.my_log
                      L2_2 = L2_2(L3_2, L4_2)
                      L1_2 = L2_2
                      L2_2 = L21_1
                      L3_2 = L1_2
                      L4_2 = A0_2.player
                      L5_2 = A0_2.opponent
                      L2_2 = L2_2(L3_2, L4_2, L5_2)
                      A0_2.battle = L2_2
                    else
                      L2_2 = A0_2.type
                      if L2_2 == "clanwar" then
                        L2_2 = L22_1.from_log
                        L3_2 = A0_2.log
                        L2_2 = L2_2(L3_2)
                        L1_2 = L2_2
                        A0_2.battle_model = L1_2
                        L2_2 = L23_1
                        L3_2 = L1_2
                        L2_2 = L2_2(L3_2)
                        A0_2.battle = L2_2
                        L2_2 = A0_2.log
                        L2_2 = L2_2.heroes
                        if not L2_2 then
                          L2_2 = {}
                        end
                        L2_2 = L2_2[1]
                        if L2_2 then
                          L3_2 = L12_1.units
                          L3_2 = L3_2.by_id
                          L4_2 = L2_2.id
                          L3_2 = L3_2[L4_2]
                          if L3_2 then
                            goto lbl_188
                          end
                        end
                        L3_2 = nil
                        ::lbl_188::
                        L4_2 = L3_2 or L4_2
                        if L3_2 then
                          L4_2 = L3_2.unit_type
                          L5_2 = L41_1.unit_type
                          L5_2 = L5_2.titan
                          L4_2 = L4_2 == L5_2
                        end
                        if L4_2 then
                          L5_2 = A0_2.battle
                          L5_2.left_button_layout = "ui/hero_cell/replay_titan.layout"
                          L5_2 = A0_2.battle
                          L5_2.right_button_layout = "ui/hero_cell/replay_titan.layout"
                        end
                      else
                        L2_2 = A0_2.type
                        if L2_2 == "clanwar_boss" then
                          L2_2 = A0_2.log
                          L2_2 = L2_2.heroes
                          if not L2_2 then
                            L2_2 = {}
                          end
                          L2_2 = L2_2[1]
                          if L2_2 then
                            L3_2 = L12_1.units
                            L3_2 = L3_2.by_id
                            L4_2 = L2_2.id
                            L3_2 = L3_2[L4_2]
                            if L3_2 then
                              goto lbl_222
                            end
                          end
                          L3_2 = nil
                          ::lbl_222::
                          L4_2 = L3_2 or L4_2
                          if L3_2 then
                            L4_2 = L3_2.unit_type
                            L5_2 = L41_1.unit_type
                            L5_2 = L5_2.titan
                            L4_2 = L4_2 == L5_2
                          end
                          L5_2 = nil
                          L6_2 = A0_2.log
                          L6_2 = L6_2.immortal_boss
                          if L6_2 then
                            if L4_2 then
                              L6_2 = L26_1.from_log
                              L7_2 = A0_2.log
                              L6_2 = L6_2(L7_2)
                              L1_2 = L6_2
                            else
                              L6_2 = L25_1.from_log
                              L7_2 = A0_2.log
                              L6_2 = L6_2(L7_2)
                              L1_2 = L6_2
                            end
                          elseif L4_2 then
                            L6_2 = L27_1.from_log
                            L7_2 = A0_2.log
                            L6_2 = L6_2(L7_2)
                            L1_2 = L6_2
                          else
                            L6_2 = L24_1.from_log
                            L7_2 = A0_2.log
                            L6_2 = L6_2(L7_2)
                            L1_2 = L6_2
                          end
                          if L4_2 then
                            L5_2 = "ui/hero_cell/replay_titan.layout"
                          end
                          A0_2.battle_model = L1_2
                          L6_2 = L28_1
                          L7_2 = L1_2
                          L8_2 = A0_2.battle_bg
                          L6_2 = L6_2(L7_2, L8_2)
                          A0_2.battle = L6_2
                          L6_2 = A0_2.battle
                          L6_2.left_button_layout = L5_2
                        else
                          L2_2 = A0_2.type
                          if L2_2 == "eq_arena" then
                            L2_2 = L30_1.from_log
                            L3_2 = A0_2.log
                            L2_2 = L2_2(L3_2)
                            L1_2 = L2_2
                            L2_2 = L31_1
                            L2_2 = L2_2()
                            A0_2.battle = L2_2
                            L2_2 = A0_2.battle
                            L3_2 = L2_2
                            L2_2 = L2_2.setup_for_replay
                            L4_2 = L1_2
                            L2_2(L3_2, L4_2)
                          else
                            L2_2 = assert
                            L3_2 = false
                            L4_2 = "unknown type "
                            L5_2 = A0_2.type
                            L4_2 = L4_2 .. L5_2
                            L2_2(L3_2, L4_2)
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L2_2 = assert
  L3_2 = L1_2
  L2_2(L3_2)
end

L46_1.create_battle = L47_1

function L47_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.log
  A0_2.log = L2_2
  L2_2 = A1_2.type
  A0_2.type = L2_2
  L2_2 = A1_2.player
  A0_2.player = L2_2
  L2_2 = A1_2.opponent
  A0_2.opponent = L2_2
  L2_2 = A1_2.my_log
  A0_2.my_log = L2_2
  L2_2 = A0_2.type
  if L2_2 == "spaceport" then
    L2_2 = A1_2.full_data
    L2_2 = L2_2.battle_bg
    A0_2.battle_bg = L2_2
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "spaceport replay bg"
    L4_2 = A0_2.battle_bg
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.type
  if L2_2 == "tournament" then
    A0_2.battle_bg = "bg_tournament"
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "tournament replay bg"
    L4_2 = A0_2.battle_bg
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.type
  if L2_2 == "guild_boss" then
    L2_2 = A1_2.log
    L2_2 = L2_2.boss_config
    L2_2 = L2_2.background
    A0_2.battle_bg = L2_2
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "guild_boss replay bg"
    L4_2 = A0_2.battle_bg
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.type
  if L2_2 == "bastion" then
    A0_2.battle_bg = "bg_bastion"
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "bastion replay bg"
    L4_2 = A0_2.battle_bg
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.type
  if L2_2 == "clanwar_boss" then
    L2_2 = A1_2.log
    L2_2 = L2_2.boss_config
    L2_2 = L2_2.background
    A0_2.battle_bg = L2_2
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "clanwar_boss replay bg"
    L4_2 = A0_2.battle_bg
    L2_2(L3_2, L4_2)
  end
  L2_2 = L46_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2.type
  if L2_2 ~= "pvp_arena" then
    L2_2 = A0_2.type
    if L2_2 ~= "pvp_duel" then
      L2_2 = A0_2.type
      if L2_2 ~= "spaceport" then
        L2_2 = A0_2.type
        if L2_2 ~= "tournament" then
          L2_2 = A0_2.type
          if L2_2 ~= "bastion" then
            L2_2 = A0_2.type
            if L2_2 ~= "guild_expedition" then
              L2_2 = A0_2.type
              if L2_2 ~= "local_battle" then
                L2_2 = A0_2.type
                if L2_2 ~= "clanwar" then
                  L2_2 = A0_2.type
                  if L2_2 ~= "islands" then
                    L2_2 = A0_2.type
                    if L2_2 ~= "eq_arena" then
                      goto lbl_253
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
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
  L5_2 = "ui/battle/pvp_arena_screen.layout"
  L6_2 = ""
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.pvp_gui = L3_2
  L3_2 = A0_2.pvp_gui
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/player_cell/player_cell.layout"
  L6_2 = ""
  L7_2 = A0_2.pvp_gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "hero"
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2, L9_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/player_cell/opponent_player_cell.layout"
  L6_2 = ""
  L7_2 = A0_2.pvp_gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "opponent"
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2, L9_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L3_2 = L3_2[1]
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2.size
  L3_2.size = L4_2
  L4_2 = L34_1.fill_info
  L5_2 = A1_2.player
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = false
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L34_1.fill_info
  L6_2 = A1_2.opponent
  L7_2 = L4_2
  L8_2 = false
  L5_2(L6_2, L7_2, L8_2)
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
  L8_2 = A0_2.pvp_gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "time"
  L8_2 = L8_2(L9_2, L10_2)
  A0_2.time_label = L8_2
  L9_2 = A0_2
  L8_2 = A0_2.bind_emoji_speech
  L8_2(L9_2)
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "player_auras"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L10_2 = L8_2.position
  L10_2 = L10_2.left
  L10_2 = L10_2 + 45
  L11_2 = L8_2.position
  L11_2 = L11_2.top
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.position = L9_2
  L9_2 = A0_2.gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "opponent_auras"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = {}
  L11_2 = L9_2.position
  L11_2 = L11_2.left
  L11_2 = L11_2 - 45
  L12_2 = L9_2.position
  L12_2 = L12_2.top
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.position = L10_2
  goto lbl_374
  ::lbl_253::
  L2_2 = A0_2.type
  if L2_2 ~= "guild_boss" then
    L2_2 = A0_2.type
    if L2_2 ~= "clanwar_boss" then
      goto lbl_374
    end
  end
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
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/player_cell/player_cell.layout"
  L8_2 = ""
  L9_2 = A0_2.battle_gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "hero"
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2 = L5_2[1]
  L6_2 = L34_1.fill_info
  L7_2 = A0_2.player
  L8_2 = L5_2
  L9_2 = false
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/player_cell/opponent_boss_cell.layout"
  L9_2 = ""
  L10_2 = A0_2.battle_gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "opponent"
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2 = L6_2[1]
  L6_2 = L34_1.fill_info
  L7_2 = A0_2.opponent
  L8_2 = L5_2
  L9_2 = false
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "_frame"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.multistate = 2
  L6_2 = L38_1
  L7_2 = A0_2.battle_gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "player_souls"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.player_souls_label = L6_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "opponent_hp_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "progress_label"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.progressRange = 100
  L6_2.progressPosition = 100
  L7_2.caption = "100%"
  L8_2 = {}
  L8_2.progress_w = L6_2
  L8_2.label = L7_2
  L8_2.target = 100
  L8_2.hp_visible_time = 0.5
  A0_2._boss_hp = L8_2
  ::lbl_374::
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pause"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pause"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonClick
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_pause
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = L39_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.is_developer
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "speedlow"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2.visible = true
      L4_2 = L2_2
      L3_2 = L2_2.eventMouseButtonClick
      
      function L5_2(A0_3)
        local L1_3, L2_3, L3_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.on_speedlow
        L3_3 = A0_3
        L1_3(L2_3, L3_3)
      end
      
      L3_2(L4_2, L5_2)
    end
  end
  L2_2 = A0_2.pvp_gui
  if L2_2 then
    L2_2 = L37_1.show_drop_down
    L3_2 = A0_2.pvp_gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "hero"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L45_1
    L2_2(L3_2, L4_2)
    L2_2 = L37_1.show_drop_down
    L3_2 = A0_2.pvp_gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "opponent"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L45_1
    L2_2(L3_2, L4_2)
    L2_2 = L37_1.show_drop_down
    L3_2 = A0_2.pvp_gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "timer_container"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L45_1
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.type
    if L2_2 ~= "pvp_arena" then
      L2_2 = A0_2.type
      if L2_2 ~= "tournament" then
        L2_2 = A0_2.type
        if L2_2 ~= "bastion" then
          L2_2 = A0_2.type
          if L2_2 ~= "clanwar" then
            L2_2 = A0_2.type
            if L2_2 ~= "eq_arena" then
              goto lbl_457
            end
          end
        end
      end
    end
    L2_2 = L38_1
    L3_2 = A0_2.pvp_gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "player_souls"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.player_souls_label = L2_2
    L2_2 = L38_1
    L3_2 = A0_2.pvp_gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "opponent_souls"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.opponent_souls_label = L2_2
    goto lbl_467
    ::lbl_457::
    L2_2 = A0_2.pvp_gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "souls_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    L2_2 = A0_2.pvp_gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "common_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  end
  ::lbl_467::
  L2_2 = L37_1.show_drop_down
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "player_auras"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L45_1
  L2_2(L3_2, L4_2)
  L2_2 = L37_1.show_drop_down
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent_auras"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L45_1
  L2_2(L3_2, L4_2)
  L2_2 = L37_1.show_drop_up
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "heroes_bg_left"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L45_1
  L2_2(L3_2, L4_2)
  L2_2 = L37_1.show_drop_up
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "heroes_bg_right"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L45_1
  L2_2(L3_2, L4_2)
  L2_2 = L37_1.show_drop_up
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pause"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L45_1
  L2_2(L3_2, L4_2)
end

L46_1.present = L47_1

function L47_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.type
  if L3_2 == "guild_boss" then
    L3_2 = L19_1.on_unit_dead
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
    return
  else
    L3_2 = A0_2.type
    if L3_2 == "clanwar_boss" then
      L3_2 = L29_1.on_unit_dead
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L3_2(L4_2, L5_2, L6_2)
      return
    else
      L3_2 = A0_2.type
      if L3_2 ~= "pvp_arena" then
        L3_2 = A0_2.type
        if L3_2 ~= "tournament" then
          L3_2 = A0_2.type
          if L3_2 ~= "bastion" then
            L3_2 = A0_2.type
            if L3_2 ~= "clanwar" then
              L3_2 = A0_2.type
              if L3_2 ~= "eq_arena" then
                return
              end
            end
          end
        end
      end
    end
  end
  L3_2 = L13_1.on_unit_dead
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L46_1.on_unit_dead = L47_1

function L47_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  L4_2 = 0
  return L4_2
end

L46_1._start_heroes_align_left = L47_1

function L47_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A2_2.position
  L4_2.left = A1_2
  A2_2.position = L4_2
  L5_2 = A2_2.width
  L5_2 = A1_2 + L5_2
  A1_2 = L5_2 - 2
  return A1_2
end

L46_1._next_heroes_align_left = L47_1

function L47_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A3_2.container
  L4_2 = L4_2.width
  L5_2 = A2_2.width
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 - 6
  return L4_2
end

L46_1._start_heroes_align_right = L47_1

function L47_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A2_2.position
  L4_2.left = A1_2
  A2_2.position = L4_2
  L5_2 = A2_2.width
  L5_2 = A1_2 - L5_2
  A1_2 = L5_2 + 2
  return A1_2
end

L46_1._next_heroes_align_right = L47_1

function L47_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.model
  L2_2 = L2_2.def
  L3_2 = L2_2.unit_type
  L4_2 = L41_1.unit_type
  L4_2 = L4_2.titan
  if L3_2 == L4_2 then
    L3_2 = L42_1
    return L3_2
  else
    L3_2 = L43_1
    return L3_2
  end
end

L46_1.find_hero_bnt_class = L47_1

function L47_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_left"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2 = assert
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "heroes_right"
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_heroes_buttons_impl
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_sorted_heroes
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L8_2 = L8_2.player_camp
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.heroes = L6_2
  L5_2.container = L1_2
  L6_2 = A0_2.battle
  L6_2 = L6_2.left_button_layout
  if not L6_2 then
    L6_2 = "ui/hero_cell/replay_hero.layout"
  end
  L5_2.button_layout = L6_2
  L6_2 = A0_2._start_heroes_align_left
  L5_2.start_align = L6_2
  L6_2 = A0_2._next_heroes_align_left
  L5_2.next_align = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.heroes_buttons_left = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_heroes_buttons_impl
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_sorted_heroes
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L8_2 = L8_2.enemy_camp
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.heroes = L6_2
  L5_2.container = L2_2
  L6_2 = A0_2.battle
  L6_2 = L6_2.right_button_layout
  if not L6_2 then
    L6_2 = "ui/hero_cell/replay_hero.layout"
  end
  L5_2.button_layout = L6_2
  L6_2 = A0_2._start_heroes_align_right
  L5_2.start_align = L6_2
  L6_2 = A0_2._next_heroes_align_right
  L5_2.next_align = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.heroes_buttons_right = L3_2
end

L46_1.setup_heroes_buttons = L47_1

function L47_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_left"
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = assert
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "heroes_right"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.realign_heroes_buttons_impl
  L5_2 = {}
  L6_2 = A0_2.heroes_buttons_left
  L5_2.buttons = L6_2
  L5_2.container = L1_2
  L6_2 = A0_2.battle
  L6_2 = L6_2.left_button_layout
  if not L6_2 then
    L6_2 = "ui/hero_cell/replay_hero.layout"
  end
  L5_2.button_layout = L6_2
  L6_2 = A0_2._start_heroes_align_left
  L5_2.start_align = L6_2
  L6_2 = A0_2._next_heroes_align_left
  L5_2.next_align = L6_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.realign_heroes_buttons_impl
  L5_2 = {}
  L6_2 = A0_2.heroes_buttons_right
  L5_2.buttons = L6_2
  L5_2.container = L2_2
  L6_2 = A0_2.battle
  L6_2 = L6_2.right_button_layout
  if not L6_2 then
    L6_2 = "ui/hero_cell/replay_hero.layout"
  end
  L5_2.button_layout = L6_2
  L6_2 = A0_2._start_heroes_align_right
  L5_2.start_align = L6_2
  L6_2 = A0_2._next_heroes_align_right
  L5_2.next_align = L6_2
  L3_2(L4_2, L5_2)
end

L46_1.realign_hero_buttons = L47_1

function L47_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = nil
  L2_2 = L14_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["battle.pause.header"]
  L3_2.caption = L4_2
  L4_2 = TRSTR
  L4_2 = L4_2["battle.replay_pause_text"]
  L3_2.text = L4_2
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["battle.replay_continue"]
  L4_2.text = L5_2
  L3_2.ok = L4_2
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["battle.replay_close"]
  L4_2.text = L5_2
  
  function L5_2()
    local L0_3, L1_3
    L1_2.continue = false
  end
  
  L4_2.on = L5_2
  L4_2.red = true
  L3_2.cancel = L4_2
  L3_2.disable_outside = true
  L2_2 = L2_2(L3_2)
  L1_2 = L2_2
  L1_2.continue = true
  return L1_2
end

L46_1.create_pause_window = L47_1

function L47_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L46_1.is_autoplay_visible = L47_1

function L47_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L46_1.is_speedup_visible = L47_1

function L47_1(A0_2, A1_2)
end

L46_1.on_hero_click = L47_1

function L47_1(A0_2, A1_2)
end

L46_1.on_hero_key_pressed = L47_1

function L47_1(A0_2, A1_2)
end

L46_1.set_hero_button_click = L47_1

function L47_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._is_done = true
  L1_2 = L33_1
  L2_2 = L1_2
  L1_2 = L1_2.get_next
  L1_2 = L1_2(L2_2)
  if L1_2 == "PvPArenaBattleScene" or L1_2 == "PvPDuelBattleScene" or L1_2 == "ReplayBattle" or L1_2 == "SpaceportBattleScene" or L1_2 == "TournamentBattleScene" or L1_2 == "GuildBossBattleScene" or L1_2 == "ClanwarBattleScene" or L1_2 == "ClanwarBossBattleScene" or L1_2 == "LocalBattleScene" or L1_2 == "EqualityArenaBattleScene" then
    L2_2 = L33_1
    L3_2 = L2_2
    L2_2 = L2_2.absorb_prev_scene
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.pop_delayed
    L2_2(L3_2)
  end
end

L46_1.done = L47_1

function L47_1(A0_2)
  local L1_2
  A0_2._completed = true
  A0_2._finished = true
end

L46_1.on_complete = L47_1

function L47_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.done
  L1_2(L2_2)
end

L46_1.on_cancel = L47_1

function L47_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.model
  L2_2 = L1_2
  L1_2 = L1_2.restore_events
  L3_2 = A0_2.log
  L3_2 = L3_2.waves
  L4_2 = A0_2.battle
  L4_2 = L4_2.model
  L4_2 = L4_2.wave_id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.events
  L1_2(L2_2, L3_2)
end

L46_1.show_next_wave = L47_1
L47_1 = {}

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L46_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time_label
  if L2_2 then
    L2_2 = A0_2.time_label
    L3_2 = L35_1.format_time
    L4_2 = A0_2.battle
    L4_2 = L4_2.model
    L4_2 = L4_2.time
    L3_2 = L3_2(L4_2)
    L2_2.caption = L3_2
  end
  L2_2 = pairs
  L3_2 = A0_2.heroes_buttons_left
  if not L3_2 then
    L3_2 = L47_1
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = pairs
  L3_2 = A0_2.heroes_buttons_right
  if not L3_2 then
    L3_2 = L47_1
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_emoji_speech
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._completed
  if L2_2 then
    A0_2._completed = nil
    L3_2 = A0_2
    L2_2 = A0_2.done
    L2_2(L3_2)
  end
  L2_2 = A0_2.update_boss_progress
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_boss_progress
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L46_1.update = L48_1

function L48_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._completed
  if not L1_2 then
    L1_2 = A0_2._is_done
    if not L1_2 then
      L1_2 = L46_1.baseclass
      L1_2 = L1_2.on_app_deactivated
      L2_2 = A0_2
      L1_2(L2_2)
    end
  end
end

L46_1.on_app_deactivated = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.speedup_manager
  L3_2 = L2_2
  L2_2 = L2_2.slow_down_speed
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L46_1.on_speedlow = L48_1

function L48_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.speedup_manager
  L2_2 = L1_2
  L1_2 = L1_2.set_default_speed
  L1_2(L2_2)
end

L46_1.load_profile_settings = L48_1

function L48_1(A0_2)
  local L1_2
end

L46_1.save_profile_speedup = L48_1

function L48_1(A0_2)
  local L1_2
end

L46_1.save_profile_autoplay = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.type
  if L2_2 == "guild_boss" then
    L2_2 = L19_1.update_hp_progress
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.type
    if L2_2 == "clanwar_boss" then
      L2_2 = L29_1.update_hp_progress
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L46_1.update_hp_progress = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.type
  if L2_2 == "guild_boss" then
    L2_2 = L19_1.update_boss_progress
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.type
    if L2_2 == "clanwar_boss" then
      L2_2 = L29_1.update_boss_progress
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L46_1.update_boss_progress = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L46_1.baseclass
  L2_2 = L2_2.update_auras
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2.battle_model
  if L4_2 then
    L4_2 = A0_2.battle_model
    L4_2 = L4_2.left_perks
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.update_perks_widget
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
  return L2_2
end

L46_1.update_auras = L48_1
return L46_1
