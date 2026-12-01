local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "scenes.pvp_arena_battle_scene"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "PvPDuelBattleScene"

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2._stat_mechanics = "duel"
  L1_2 = {}
  L2_2 = "duel"
  L1_2[1] = L2_2
  A0_2.mechanics = L1_2
  A0_2.battle_type = "duel"
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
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
  L2_2 = A0_2.pvp_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "offline_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "autoplay_block"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = L2_2.position
  L4_2 = L4_2.left
  L5_2 = L2_2.position
  L5_2 = L5_2.top
  L5_2 = L5_2 - 20
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
end

L4_1.present = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "PvPDuelBattleScene create_battle"
  L1_2(L2_2)
  L1_2 = A0_2.battle
  
  function L2_2(A0_3, A1_3)
  end
  
  L1_2.show_soul = L2_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.setup
  L3_2 = "duel"
  L1_2(L2_2, L3_2)
end

L4_1.create_battle = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1.set_pvp_duel_battle_result
  L3_2 = A1_2
  return L2_2(L3_2)
end

L4_1.create_result_command = L5_1

function L5_1(A0_2, A1_2, A2_2)
end

L4_1.update_ratings = L5_1

function L5_1(A0_2, A1_2)
  A1_2.type = "pvp_duel"
end

L4_1.fill_specific_data = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.create_battle
  L1_2(L2_2)
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.start
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_start
  L1_2(L2_2)
  L1_2 = A0_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2.battle
  L3_2 = L3_2.thread
  L1_2(L2_2, L3_2)
end

L4_1.start_battle_loading = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.bind_emoji_btns
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.pvp_gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "emoji_btn_open"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
end

L4_1.bind_emoji_btns = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.is_speedup_visible = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.is_autoplay_available
  L2_2 = A0_2
  return L1_2(L2_2)
end

L4_1.is_autoplay_available = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.save_profile_autoplay = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.save_profile_speedup = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.profile_field
  return L1_2
end

L4_1.get_profile_field = L5_1
return L4_1
