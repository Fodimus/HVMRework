local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1
L0_1 = dofile
L1_1 = "client/load.lua"
L0_1(L1_1)
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "scenes.main_scene"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "scenes.campaign_scene"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "scenes.stage_battle_scene"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "scenes.exercise_battle_scene"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "scenes.pvp_arena_battle_scene"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "scenes.replay_battle_scene"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "scenes.stage_battle_with_dialog_scene"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim_tap"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.load_image"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.specs"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.defs"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.constants"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.data_storage"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "client.context"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "client.social"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "client.notifications"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "loader.version"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "client.mr_stat"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "utils.profiler"
L21_1 = L21_1(L22_1)
L22_1 = 123
L23_1 = L16_1.override_main
if L23_1 then
  L23_1 = L16_1.override_main
  L23_1()
  return
end
L23_1 = 300
L25_1 = L12_1
L24_1 = L12_1.load
L24_1(L25_1)
L25_1 = L14_1
L24_1 = L14_1.load
L24_1(L25_1)
L24_1 = math
L24_1 = L24_1.randomseed
L25_1 = os
L25_1 = L25_1.time
L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L25_1()
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.init
L24_1(L25_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = L3_1
L24_1(L25_1, L26_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = L4_1
L24_1(L25_1, L26_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = L5_1
L24_1(L25_1, L26_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = L9_1
L24_1(L25_1, L26_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.spaceport_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = L7_1
L24_1(L25_1, L26_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = L8_1
L24_1(L25_1, L26_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.spaceport_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = L6_1
L24_1(L25_1, L26_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.tutorial_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.pvp_duel_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.portal_map_time_scene1"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.portal_map_trial_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.portal_map_bosses_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.arena_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.arena_training_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.boss_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.guild_expedition_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.guild_expedition_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.islands_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.islands_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.islands_revenge_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.islands_revenge_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.tournament_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.dungeon_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.dungeon_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.dungeon_reward_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.guild_boss_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.minigame_tower_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.assignments_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.paragon_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.paragon_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.bastion_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.local_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.clanwar_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.clanwar_enemy_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.clanwar_preview_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.clanwar_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.clanwar_boss_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.equality_arena_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.eq_arena_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.titans_home_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.titans_pve_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.titans_pve_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.hero_event_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.hero_event_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.titans_arena_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.titans_arena_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.test_isometric_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.depths_chaos_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.depths_chaos_normal_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.isometric_tutorial_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.isometric_tutorial_normal_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.isometric_tutorial_tower_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "scenes.isometric_quest_battle_scene"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L25_1 = L2_1
L24_1 = L2_1.register_scene
L26_1 = require
L27_1 = "editor.test_animation"
L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1 = L26_1(L27_1)
L24_1(L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1)
L24_1 = application
L24_1.ui_frame_interval = 1
L24_1 = application
L24_1 = L24_1.sound
L25_1 = application
L25_1 = L25_1.profile
L25_1 = L25_1.sound_volume
if not L25_1 then
  L25_1 = 70
end
L24_1.SoundsVolume = L25_1
L24_1 = application
L24_1 = L24_1.profile
L24_1 = L24_1.music_volume
if not L24_1 then
  L24_1 = 70
end
L25_1 = application
L25_1 = L25_1.sound
L25_1.MusicVolume = L24_1
L25_1 = collectgarbage
L26_1 = "collect"
L25_1(L26_1)
L25_1 = collectgarbage
L26_1 = "setpause"
L27_1 = 90
L25_1(L26_1, L27_1)
L25_1 = collectgarbage
L26_1 = "setstepmul"
L27_1 = 400
L25_1(L26_1, L27_1)
L25_1 = collectgarbage
L26_1 = "restart"
L25_1(L26_1)
L25_1 = application

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = application
  L2_2 = L2_2.use_ogg_music
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.find
    L3_2 = A1_2
    L4_2 = ".mp3"
    L5_2 = 1
    L6_2 = true
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    if L2_2 then
      L3_2 = string
      L3_2 = L3_2.sub
      L4_2 = A1_2
      L5_2 = 1
      L6_2 = L2_2 - 1
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L4_2 = ".ogg"
      A1_2 = L3_2 .. L4_2
    end
  end
  L2_2 = A0_2._current_music
  if L2_2 then
    L2_2 = A0_2._current_music
    if L2_2 == A1_2 then
      goto lbl_35
    end
  end
  L2_2 = application
  L2_2 = L2_2.sound
  L3_2 = L2_2
  L2_2 = L2_2.PlayMusic
  L4_2 = A1_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  A0_2._current_music = A1_2
  ::lbl_35::
end

L25_1.play_music = L26_1
L25_1 = application

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._current_music
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.sound
    L2_2 = L1_2
    L1_2 = L1_2.PlayMusic
    L3_2 = A0_2._current_music
    L4_2 = true
    L1_2(L2_2, L3_2, L4_2)
  end
end

L25_1.resume_music = L26_1
L25_1 = platform
L25_1 = L25_1.os
if L25_1 == "osx" then
  L25_1 = application
  L25_1.desktop_ui = true
end
L25_1 = application

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.onVisibleRectChanged
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L25_1.onVisibleRectChanged = L26_1
L25_1 = application

function L26_1()
  local L0_2, L1_2
  L0_2 = L2_1
  L1_2 = L0_2
  L0_2 = L0_2.onFullScreenChanged
  L0_2(L1_2)
end

L25_1.onFullScreenChanged = L26_1
L25_1 = application

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.onKeyboardFocusChanged
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L25_1.onKeyboardFocusChanged = L26_1
L25_1 = application

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = application
  L1_2 = L1_2.desktop_ui
  if not L1_2 then
    return
  end
  if A0_2 then
    L1_2 = "DEFAULT"
    L3_2 = A0_2
    L2_2 = A0_2.isUserString
    L4_2 = "Cursor"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.getUserString
      L4_2 = "Cursor"
      L2_2 = L2_2(L3_2, L4_2)
      L1_2 = L2_2
    else
      L3_2 = A0_2
      L2_2 = A0_2.isTypeOf
      L4_2 = "XButton"
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L1_2 = "HAND"
      end
    end
    L2_2 = GHL
    L2_2 = L2_2.SystemCursor
    if L2_2 then
      L2_2 = application
      L2_2 = L2_2.app
      L3_2 = GHL
      L3_2 = L3_2.SystemCursor
      L4_2 = "SYSTEM_CURSOR_"
      L5_2 = L1_2
      L4_2 = L4_2 .. L5_2
      L3_2 = L3_2[L4_2]
      L2_2.Cursor = L3_2
    end
    return
  end
  L1_2 = GHL
  L1_2 = L1_2.SystemCursor
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = GHL
    L2_2 = L2_2.SystemCursor
    L2_2 = L2_2.SYSTEM_CURSOR_DEFAULT
    L1_2.Cursor = L2_2
  end
end

L25_1.onMouseFocusChanged = L26_1
L25_1 = application

function L26_1()
  local L0_2, L1_2
  L0_2 = application
  L0_2 = L0_2.process_resize
  L0_2()
  L0_2 = L2_1
  L1_2 = L0_2
  L0_2 = L0_2.onResize
  L0_2(L1_2)
end

L25_1.onResize = L26_1
L25_1 = application
L26_1 = {}
L25_1._global_mouse_down_handlers = L26_1
L25_1 = application
L26_1 = {}
L25_1._global_mouse_up_handlers = L26_1
L25_1 = application
L26_1 = {}
L25_1._global_mouse_wheel_handlers = L26_1
L25_1 = application

function L26_1(A0_2, A1_2)
  local L2_2
  L2_2 = application
  L2_2 = L2_2._global_mouse_down_handlers
  L2_2[A0_2] = A1_2
end

L25_1.subscribeMouseDown = L26_1
L25_1 = application

function L26_1(A0_2)
  local L1_2
  L1_2 = application
  L1_2 = L1_2._global_mouse_down_handlers
  L1_2[A0_2] = nil
end

L25_1.unsubscribeMouseDown = L26_1
L25_1 = application

function L26_1(A0_2, A1_2)
  local L2_2
  L2_2 = application
  L2_2 = L2_2._global_mouse_up_handlers
  L2_2[A0_2] = A1_2
end

L25_1.subscribeMouseUp = L26_1
L25_1 = application

function L26_1(A0_2)
  local L1_2
  L1_2 = application
  L1_2 = L1_2._global_mouse_up_handlers
  L1_2[A0_2] = nil
end

L25_1.unsubscribeMouseUp = L26_1
L25_1 = application

function L26_1(A0_2, A1_2)
  local L2_2
  L2_2 = application
  L2_2 = L2_2._global_mouse_wheel_handlers
  L2_2[A0_2] = A1_2
end

L25_1.subscribeMouseWheel = L26_1
L25_1 = application

function L26_1(A0_2)
  local L1_2
  L1_2 = application
  L1_2 = L1_2._global_mouse_wheel_handlers
  L1_2[A0_2] = nil
end

L25_1.unsubscribeMouseWheel = L26_1
L25_1 = application

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.scale
  L4_2 = L10_1
  L5_2 = L4_2
  L4_2 = L4_2.show_touch_animation
  L6_2 = Sandbox
  L6_2 = L6_2.Vector2f
  L7_2 = A1_2 / L3_2
  L8_2 = A2_2 / L3_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L4_2 = pairs
  L5_2 = application
  L5_2 = L5_2._global_mouse_down_handlers
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2
    L10_2 = A0_2
    L11_2 = A1_2
    L12_2 = A2_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

L25_1.onMouseDown = L26_1
L25_1 = application

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = pairs
  L4_2 = application
  L4_2 = L4_2._global_mouse_up_handlers
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2
    L9_2 = A0_2
    L10_2 = A1_2
    L11_2 = A2_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L25_1.onMouseUp = L26_1
L25_1 = application

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = application
  L2_2 = L2_2._global_mouse_wheel_handlers
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2
    L7_2 = A0_2
    L6_2(L7_2)
  end
end

L25_1.onMouseWheel = L26_1
L25_1 = {}

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.on_key_down
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L25_1.onKeyDown = L26_1

function L26_1(A0_2, ...)
  local L1_2
  L1_2 = true
  return L1_2
end

L25_1.onKeyUp = L26_1

function L26_1(A0_2, ...)
  local L1_2
end

L25_1.onChar = L26_1
L26_1 = application
L26_1 = L26_1.app
L27_1 = L26_1
L26_1 = L26_1.SetKeyboardContext
L28_1 = L25_1
L26_1(L27_1, L28_1)
L26_1 = application

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = "on_"
  L3_2 = A0_2
  L4_2 = "_response"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = require
  L4_2 = "client.iap"
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.on_response
  L6_2 = L2_2
  L7_2 = A1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L17_1.get_social
  L4_2 = L4_2()
  L5_2 = L4_2[L2_2]
  if L5_2 then
    L5_2 = L4_2[L2_2]
    L6_2 = A1_2
    L5_2(L6_2)
  end
  L5_2 = L17_1.get_additional_socials
  L5_2 = L5_2()
  L6_2 = pairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.social
    if L11_2 then
      L11_2 = L10_2.social
      L11_2 = L11_2[L2_2]
      if L11_2 then
        L11_2 = L10_2.social
        L11_2 = L11_2[L2_2]
        L12_2 = A1_2
        L11_2(L12_2)
      end
    end
  end
  L6_2 = L18_1[L2_2]
  if L6_2 then
    L6_2 = L18_1[L2_2]
    L7_2 = L18_1
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = L16_1.instance
  if L6_2 then
    L6_2 = L16_1.instance
    if L6_2 then
      L6_2 = L16_1.instance
      L7_2 = L6_2
      L6_2 = L6_2.on_extension_response
      L8_2 = L2_2
      L9_2 = A1_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

L26_1.onExtensionResponse = L27_1
L26_1 = nil

function L27_1()
  local L0_2, L1_2
  L0_2 = L2_1
  L1_2 = L0_2
  L0_2 = L0_2.on_app_activated
  L0_2(L1_2)
  L0_2 = L16_1.instance
  if L0_2 then
    L0_2 = L16_1.instance
    L1_2 = L0_2
    L0_2 = L0_2.on_app_activated
    L0_2(L1_2)
  end
end

function L28_1()
  local L0_2, L1_2
  L0_2 = L26_1
  if L0_2 then
    L0_2 = os
    L0_2 = L0_2.time
    L0_2 = L0_2()
    L1_2 = L26_1
    L0_2 = L0_2 - L1_2
    L1_2 = L23_1
    if L0_2 > L1_2 then
      L0_2 = application
      L0_2 = L0_2.app
      L1_2 = L0_2
      L0_2 = L0_2.Restart
      L0_2(L1_2)
  end
  else
    L0_2 = L27_1
    L0_2()
    L0_2 = application
    L0_2 = L0_2.check_launch_from_notification
    L0_2()
    L0_2 = L18_1
    L1_2 = L0_2
    L0_2 = L0_2.cancel_all
    L0_2(L1_2)
  end
  L0_2 = nil
  L26_1 = L0_2
end

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.on_app_deactivated
  L1_2(L2_2)
  L1_2 = L16_1.instance
  if L1_2 then
    L1_2 = L16_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.on_app_deactivated
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  else
    return
  end
end

function L30_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L16_1.instance
  if L0_2 then
    L0_2 = L29_1
    L1_2 = true
    L0_2(L1_2)
    L0_2 = L16_1
    L1_2 = L0_2
    L0_2 = L0_2.is_canvas
    L0_2 = L0_2(L1_2)
    if L0_2 then
      L0_2 = L16_1.instance
      L0_2 = L0_2.canvas_notifications
      L1_2 = L0_2
      L0_2 = L0_2.schedule
      L2_2 = L16_1.instance
      L3_2 = L16_1.instance
      L4_2 = L3_2
      L3_2 = L3_2.server_time
      L3_2, L4_2 = L3_2(L4_2)
      L0_2(L1_2, L2_2, L3_2, L4_2)
    else
      L0_2 = L18_1
      L1_2 = L0_2
      L0_2 = L0_2.schedule
      L0_2(L1_2)
    end
    L0_2 = application
    L0_2 = L0_2.stat
    L1_2 = L0_2
    L0_2 = L0_2.send_event
    L2_2 = "session_end"
    L3_2 = {}
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = os
    L0_2 = L0_2.time
    L0_2 = L0_2()
    L26_1 = L0_2
  end
end

L31_1 = application

function L32_1()
  local L0_2, L1_2
  L0_2 = L27_1
  L0_2()
end

L31_1.onActivated = L32_1
L31_1 = application

function L32_1()
  local L0_2, L1_2
  L0_2 = L29_1
  L0_2()
end

L31_1.onDeactivated = L32_1
L31_1 = application

function L32_1()
  local L0_2, L1_2
  L0_2 = L30_1
  L0_2()
end

L31_1.onSuspended = L32_1
L31_1 = application

function L32_1()
  local L0_2, L1_2
  L0_2 = L28_1
  L0_2()
end

L31_1.onResumed = L32_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  if 1024 < A0_2 then
    L1_2 = string
    L1_2 = L1_2.format
    L2_2 = "%0.2fM"
    L3_2 = A0_2 / 1024
    return L1_2(L2_2, L3_2)
  else
    L1_2 = string
    L1_2 = L1_2.format
    L2_2 = "%0.2fK"
    L3_2 = A0_2
    return L1_2(L2_2, L3_2)
  end
end

function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = MyGUI
  L1_2 = L1_2.Gui
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.createWidget
  L3_2 = "SceneObjectWidget"
  L4_2 = "ng_common_object"
  L5_2 = MyGUI
  L5_2 = L5_2.IntCoord
  L6_2 = 0
  L7_2 = 0
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.width
  L9_2 = application
  L9_2 = L9_2.size
  L9_2 = L9_2.height
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = MyGUI
  L6_2 = L6_2.Align
  L7_2 = "Stretch"
  L6_2 = L6_2(L7_2)
  L7_2 = "Effects"
  L8_2 = "effects_scene"
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.Sprite
  L4_2 = L4_2()
  L3_2.Image = A0_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.object = L2_2
  return L1_2
end

create_transition_stub = L32_1
L32_1 = application

function L33_1()
  local L0_2, L1_2
  L0_2 = L17_1.disable_additional_social
  L1_2 = "vk"
  L0_2(L1_2)
  L0_2 = L17_1.disable_additional_social
  L1_2 = "fb"
  L0_2(L1_2)
end

L32_1.check_and_disable_socials = L33_1

function L32_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = application
  L2_2 = L2_2.check_and_disable_socials
  L2_2()
  L2_2 = application
  L2_2 = L2_2.profile
  L2_2 = L2_2.enable_platform_logs
  if L2_2 then
    L2_2 = log
    L3_2 = L2_2
    L2_2 = L2_2.SetPlatformLogEnabled
    L4_2 = true
    L2_2(L3_2, L4_2)
  end
  L2_2 = L18_1
  L3_2 = L2_2
  L2_2 = L2_2.clear_all
  L2_2(L3_2)
  L2_2 = L18_1
  L3_2 = L2_2
  L2_2 = L2_2.cancel_all
  L2_2(L3_2)
  L2_2 = nx
  L2_2 = L2_2.RemoteManager
  L2_2 = L2_2[3]
  L2_2 = L2_2.GetTotalDownloadedSize
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "Total Remote downloaded size:"
    L4_2 = L31_1
    L5_2 = application
    L5_2 = L5_2.remote
    L6_2 = L5_2
    L5_2 = L5_2.GetTotalDownloadedSize
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  else
    L2_2 = nx
    L2_2 = L2_2.RemoteManager
    L2_2 = L2_2[3]
    L2_2 = L2_2.GetTotalDownloadSize
    if L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "Total Remote downloaded size:"
      L4_2 = L31_1
      L5_2 = application
      L5_2 = L5_2.remote
      L6_2 = L5_2
      L5_2 = L5_2.GetTotalDownloadSize
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
  L2_2 = nx
  L2_2 = L2_2.ContentManager
  L2_2 = L2_2[3]
  L2_2 = L2_2.GetTotalDownloadedSize
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "Total Content downloaded size:"
    L4_2 = L31_1
    L5_2 = application
    L5_2 = L5_2.content
    L6_2 = L5_2
    L5_2 = L5_2.GetTotalDownloadedSize
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  else
    L2_2 = nx
    L2_2 = L2_2.ContentManager
    L2_2 = L2_2[3]
    L2_2 = L2_2.GetTotalDownloadSize
    if L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "Total Content downloaded size:"
      L4_2 = L31_1
      L5_2 = application
      L5_2 = L5_2.content
      L6_2 = L5_2
      L5_2 = L5_2.GetTotalDownloadSize
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
  L2_2 = create_transition_stub
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = coroutine
  L3_2 = L3_2.yield
  L3_2()
  L3_2 = L21_1.instrumentation_region_begin
  L4_2 = L22_1
  L3_2(L4_2)
  L3_2 = collectgarbage
  L3_2()
  L3_2 = collectgarbage
  L4_2 = "count"
  L3_2 = L3_2(L4_2)
  L4_2 = os
  L4_2 = L4_2.timems
  L4_2 = L4_2()
  L5_2 = coroutine
  L5_2 = L5_2.yield
  L5_2()
  L5_2 = nil
  L6_2 = application
  L6_2 = L6_2.use_bin_configs
  if L6_2 then
    L6_2 = os
    L6_2 = L6_2.timems
    L6_2 = L6_2()
    L5_2 = L6_2
    L6_2 = require
    L7_2 = "client.bin_defs"
    L6_2 = L6_2(L7_2)
    L8_2 = L6_2
    L7_2 = L6_2.load
    L9_2 = "gamedata/bin_tables.bin"
    L7_2(L8_2, L9_2)
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = "load: "
    L9_2 = os
    L9_2 = L9_2.timems
    L9_2 = L9_2()
    L9_2 = L9_2 - L5_2
    L10_2 = L31_1
    L12_2 = L6_2
    L11_2 = L6_2.get_mem_usage
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2, L13_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  else
    L6_2 = assert
    L7_2 = json
    L7_2 = L7_2.load
    L8_2 = "gamedata/tables.json"
    L9_2 = application
    L9_2 = L9_2.resources
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2, L9_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L7_2 = os
    L7_2 = L7_2.timems
    L7_2 = L7_2()
    L5_2 = L7_2
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = "tables.json: "
    L9_2 = L5_2 - L4_2
    L7_2(L8_2, L9_2)
    L7_2 = coroutine
    L7_2 = L7_2.yield
    L7_2()
    L7_2 = os
    L7_2 = L7_2.timems
    L7_2 = L7_2()
    L5_2 = L7_2
    L7_2 = L13_1
    L8_2 = L7_2
    L7_2 = L7_2.load_local
    L9_2 = L6_2.configs
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = json
      L1_3 = L1_3.load
      L2_3 = "gamedata/tables/"
      L3_3 = A0_3
      L4_3 = ".json"
      L2_3 = L2_3 .. L3_3 .. L4_3
      L3_3 = application
      L3_3 = L3_3.resources
      return L1_3(L2_3, L3_3)
    end
    
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = "local: "
    L9_2 = os
    L9_2 = L9_2.timems
    L9_2 = L9_2()
    L9_2 = L9_2 - L5_2
    L7_2(L8_2, L9_2)
    L7_2 = coroutine
    L7_2 = L7_2.yield
    L7_2()
    L7_2 = os
    L7_2 = L7_2.timems
    L7_2 = L7_2()
    L5_2 = L7_2
    L7_2 = L13_1
    L8_2 = L7_2
    L7_2 = L7_2.load
    L9_2 = L6_2.configs
    L7_2(L8_2, L9_2)
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = "load: "
    L9_2 = os
    L9_2 = L9_2.timems
    L9_2 = L9_2()
    L9_2 = L9_2 - L5_2
    L7_2(L8_2, L9_2)
    L7_2 = coroutine
    L7_2 = L7_2.yield
    L7_2()
    L7_2 = os
    L7_2 = L7_2.timems
    L7_2 = L7_2()
    L5_2 = L7_2
    L7_2 = L13_1
    L8_2 = L7_2
    L7_2 = L7_2.load_tests
    L9_2 = L6_2.ab_tests
    if not L9_2 then
      L9_2 = {}
    end
    L7_2(L8_2, L9_2)
    L6_2 = nil
  end
  L6_2 = coroutine
  L6_2 = L6_2.yield
  L6_2()
  L6_2 = collectgarbage
  L6_2()
  L6_2 = collectgarbage
  L7_2 = "count"
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 - L3_2
  L7_2 = os
  L7_2 = L7_2.timems
  L7_2 = L7_2()
  L7_2 = L7_2 - L4_2
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = "defs loading: "
  L10_2 = L31_1
  L11_2 = L6_2
  L10_2 = L10_2(L11_2)
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L21_1.instrumentation_region_end
  L9_2 = L22_1
  L8_2(L9_2)
  L8_2 = L16_1
  L8_2 = L8_2()
  L16_1.instance = L8_2
  L8_2 = A0_2.world
  if not L8_2 then
    L8_2 = MyGUI
    L8_2 = L8_2.Gui
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.destroyWidget
    L10_2 = L2_2
    L8_2(L9_2, L10_2)
    L8_2 = L16_1.instance
    L9_2 = L8_2
    L8_2 = L8_2.process_popups
    L10_2 = A0_2
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      L8_2 = error
      L9_2 = "invalid state"
      L8_2(L9_2)
    else
      L8_2 = L16_1.instance
      L8_2 = L8_2._pending_popups
      L8_2 = L8_2[1]
      return L8_2
    end
  end
  L8_2 = L16_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.load_state
  L10_2 = A0_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = application
    L9_2 = L9_2.app
    L10_2 = L9_2
    L9_2 = L9_2.CallExtension
    L11_2 = "send_fx_gtm_event"
    L12_2 = json
    L12_2 = L12_2.encode
    L13_2 = {}
    L13_2.event = "Install"
    L12_2, L13_2 = L12_2(L13_2)
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L9_2 = L20_1
  L10_2 = L9_2
  L9_2 = L9_2.login_user
  L11_2 = L16_1.instance
  L11_2 = L11_2.user_id
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = application
  L9_2 = L9_2.profile
  L9_2 = L9_2.notification_requested
  if L9_2 then
    L9_2 = application
    L9_2 = L9_2.app
    L10_2 = L9_2
    L9_2 = L9_2.RegisterNotifications
    L9_2(L10_2)
  end
  L9_2 = L18_1
  L10_2 = L9_2
  L9_2 = L9_2.init_push
  L11_2 = L16_1.instance
  L9_2(L10_2, L11_2)
  L9_2 = application
  L9_2 = L9_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  
  function L11_2()
    local L0_3, L1_3
    while true do
      L0_3 = L16_1.instance
      if not L0_3 then
        break
      end
      L0_3 = L16_1.instance
      L1_3 = L0_3
      L0_3 = L0_3.process
      L0_3(L1_3)
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L1_3 = 1
      L0_3(L1_3)
    end
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = MyGUI
  L9_2 = L9_2.Gui
  L9_2 = L9_2.getInstancePtr
  L9_2 = L9_2()
  L10_2 = L9_2
  L9_2 = L9_2.destroyWidget
  L11_2 = L2_2
  L9_2(L10_2, L11_2)
  L9_2 = L2_1
  L10_2 = L9_2
  L9_2 = L9_2.present
  L11_2 = "MainScene"
  L12_2 = {}
  L12_2.transition_image = A1_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = application
  L9_2 = L9_2.stat
  L10_2 = L9_2
  L9_2 = L9_2.send_login
  L9_2(L10_2)
  L9_2 = application
  L9_2 = L9_2.app
  L10_2 = L9_2
  L9_2 = L9_2.CallExtension
  L11_2 = "send_fx_gtm_event"
  L12_2 = json
  L12_2 = L12_2.encode
  L13_2 = {}
  L13_2.event = "Start_session"
  L12_2, L13_2 = L12_2(L13_2)
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = application
  L9_2 = L9_2.app
  L10_2 = L9_2
  L9_2 = L9_2.CallExtension
  L11_2 = "loading_ready"
  L9_2(L10_2, L11_2)
  L9_2 = application
  L9_2 = L9_2.app
  L10_2 = L9_2
  L9_2 = L9_2.CallExtension
  L11_2 = "game_started"
  L9_2(L10_2, L11_2)
  L9_2 = L16_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.start
  L9_2(L10_2)
end

start_game = L32_1
