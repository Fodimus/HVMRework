local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.pvp_arena_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.hero"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "battle.pvp_lag_manager"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.unit_utils"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L12_1 = 0.9
L13_1 = 1
L14_1 = 1
L15_1 = 1
L16_1 = 2
L17_1 = "[pvp]"

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = Sandbox
  L2_2 = L2_2.ThreadsMgr
  L2_2 = L2_2()
  A0_2.thread = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_scene
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_background
  L2_2(L3_2)
  A0_2._update_pvp_speed = 0
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = "pvp_arena"
  end
  A0_2.type = L2_2
  A0_2._slow_time = 0
  A0_2._total_lag_time = 0
  A0_2._total_lag_count = 0
  A0_2._actions_counter = 1
  L2_2 = {}
  A0_2._retransmit_actions = L2_2
  A0_2._use_udp = true
  A0_2._last_sync_time = 0
  L2_2 = require
  L3_2 = "battle.ping_meter"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  A0_2._ping_meter = L2_2
end

L11_1._init = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  L2_2._battle = A0_2
  L2_2._id = A1_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A1_3.params
    L2_3 = L2_3.battle_id
    L3_3 = A0_3._id
    if L2_3 == L3_3 then
      L2_3 = A0_3._battle
      L3_3 = L2_3
      L2_3 = L2_3.on_battle_changed
      L4_3 = A1_3.params
      L2_3(L3_3, L4_3)
    else
      L2_3 = log
      L2_3 = L2_3.warning
      L3_3 = L17_1
      L4_3 = "different battle id"
      L5_3 = A1_3.params
      L5_3 = L5_3.battle_id
      L6_3 = A0_3._id
      L2_3(L3_3, L4_3, L5_3, L6_3)
    end
  end
  
  L2_2.on_global_battle_changed = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A1_3.params
    L2_3 = L2_3.battle_id
    L3_3 = A0_3._id
    if L2_3 == L3_3 then
      L2_3 = A0_3._battle
      L3_3 = L2_3
      L2_3 = L2_3.on_sync_response
      L4_3 = A1_3.params
      L2_3(L3_3, L4_3)
    else
      L2_3 = log
      L2_3 = L2_3.warning
      L3_3 = L17_1
      L4_3 = "different battle id"
      L5_3 = A1_3.params
      L5_3 = L5_3.battle_id
      L6_3 = A0_3._id
      L2_3(L3_3, L4_3, L5_3, L6_3)
    end
  end
  
  L2_2.on_global_update_battle = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3._battle
    L3_3 = L2_3
    L2_3 = L2_3.on_connection_lost
    L2_3(L3_3)
  end
  
  L2_2.on_connection_lost = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3._battle
    L3_3 = L2_3
    L2_3 = L2_3.on_connection_lost
    L2_3(L3_3)
  end
  
  L2_2.on_connection_retry = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3._battle
    L3_3 = L2_3
    L2_3 = L2_3.on_user_exit_room
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.on_user_exit_room = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3._battle
    L3_3 = L2_3
    L2_3 = L2_3.on_private_message
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.on_private_message = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3._battle
    L3_3 = L2_3
    L2_3 = L2_3.on_room_join_error
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.on_room_join_error = L3_2
  return L2_2
end

L11_1.create_room_delegate = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.battle_id = A1_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.get_user_profile_data
  L5_2 = "pvp_tcp_reset"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_2 - L3_2
  if L4_2 < 14400 then
    A0_2._use_udp = false
  end
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = L17_1
  L6_2 = "setup_battle, use udp"
  L7_2 = A0_2._use_udp
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_room_delegate
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.instance
  L5_2 = L5_2.smartfox
  L6_2 = L5_2
  L5_2 = L5_2.open_room
  L7_2 = "battle_room_"
  L8_2 = A1_2
  L7_2 = L7_2 .. L8_2
  L8_2 = L4_2
  L9_2 = true
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2._room = L5_2
  L5_2 = L7_1
  L5_2 = L5_2()
  A0_2._lag_manager = L5_2
  A0_2._closed = false
  A0_2._error = false
  L5_2 = {}
  L5_2.__array = true
  A0_2._actions = L5_2
  A0_2._battle_status = -1
  A0_2._prev_battle_status = -1
  L5_2 = {}
  A0_2._client_log = L5_2
  
  function L5_2(...)
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = os
    L0_3 = L0_3.timems
    L0_3 = L0_3()
    L0_3 = L0_3 / 1000
    L1_3 = log
    L1_3 = L1_3.debug
    L2_3 = string
    L2_3 = L2_3.format
    L3_3 = "[pvp] %d %04.2f "
    L4_3 = A0_2.model
    L4_3 = L4_3.tick
    L5_3 = L0_3
    L2_3 = L2_3(L3_3, L4_3, L5_3)
    L3_3, L4_3, L5_3, L6_3 = ...
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
    L1_3 = table
    L1_3 = L1_3.insert
    L2_3 = A0_2._client_log
    L3_3 = table
    L3_3 = L3_3.pack
    L4_3 = A0_2.model
    L4_3 = L4_3.tick
    L5_3 = L0_3
    L6_3 = ...
    L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3, L5_3, L6_3)
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
  end
  
  L6_2 = A0_2._lag_manager
  L7_2 = log
  L7_2 = L7_2.info
  L6_2.log = L7_2
  L6_2 = log
  L6_2 = L6_2.info
  A0_2.log = L6_2
end

L11_1.setup_battle = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  L2_2.fallback = true
  L3_2 = A1_2.name
  if not L3_2 then
    L3_2 = TRSTR
    L3_2 = L3_2["battle.user_red"]
  end
  L2_2.name = L3_2
  L3_2 = A1_2.avatar
  L2_2.avatar = L3_2
  L3_2 = A1_2.level
  if not L3_2 then
    L3_2 = L5_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.team
    L3_2 = L3_2.level
  end
  L2_2.level = L3_2
  L3_2 = A1_2.vip_level
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.vip_level = L3_2
  L3_2 = A1_2.squad_name
  if not L3_2 then
    L3_2 = A1_2.guild_name
    if not L3_2 then
      L3_2 = ""
    end
  end
  L2_2.guild_name = L3_2
  L3_2 = A1_2.fame
  if not L3_2 then
    L3_2 = A1_2.rating
    if not L3_2 then
      L3_2 = 0
    end
  end
  L2_2.rating = L3_2
  L3_2 = A1_2.league
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.league = L3_2
  L3_2 = A1_2.uid
  if not L3_2 then
    L3_2 = A0_2._opp_user_id
  end
  L2_2.uid = L3_2
  A0_2._fallback_enemy_info = L2_2
  L2_2 = A0_2._fallback_enemy_info
  L2_2 = L2_2.avatar
  if L2_2 == "bot" then
  end
end

L11_1.parse_opponent = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._fallback_enemy_info
  if not L1_2 then
    L1_2 = {}
    L1_2.fallback = true
    L2_2 = A0_2._opp_world
    L2_2 = L2_2.name
    if not L2_2 then
      L2_2 = TRSTR
      L3_2 = "battle.user_"
      L4_2 = A0_2._opp_color
      L3_2 = L3_2 .. L4_2
      L2_2 = L2_2[L3_2]
    end
    L1_2.name = L2_2
    L2_2 = A0_2._opp_world
    L2_2 = L2_2.avatar
    if not L2_2 then
      L2_2 = "bot"
    end
    L1_2.avatar = L2_2
    L2_2 = A0_2._opp_world
    L2_2 = L2_2.level
    L1_2.level = L2_2
    L2_2 = A0_2._opp_world
    L2_2 = L2_2.rating
    if not L2_2 then
      L2_2 = 0
    end
    L1_2.rating = L2_2
    L2_2 = A0_2._opp_world
    L2_2 = L2_2.league
    if not L2_2 then
      L2_2 = 0
    end
    L1_2.league = L2_2
    L2_2 = A0_2._opp_world
    L2_2 = L2_2.vip_level
    if not L2_2 then
      L2_2 = 0
    end
    L1_2.vip_level = L2_2
    L2_2 = A0_2._opp_world
    L2_2 = L2_2.squad_name
    if not L2_2 then
      L2_2 = ""
    end
    L1_2.guild_name = L2_2
  end
  return L1_2
end

L11_1.get_enemy_info_fb = L18_1

function L18_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.weak_bot
  A0_2.weak_bot = L2_2
end

L11_1.set_weak_bot = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2 or nil
  if not A0_2 then
    L1_2 = 0
  end
  if L1_2 < 0 then
    L1_2 = 0
  end
  L2_2 = L4_1.pvp_arena_leagues
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L3_2 = L2_2[L3_2]
  L3_2 = L3_2.id
  if L1_2 > L3_2 then
    L1_2 = L3_2
  end
  return L1_2
end

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._player_world
  if L1_2 then
    L1_2 = A0_2._player_world
    L1_2 = L1_2.league
    if L1_2 then
      goto lbl_15
    end
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L17_1
  L3_2 = "unknown player league"
  L1_2(L2_2, L3_2)
  L1_2 = 0
  do return L1_2 end
  ::lbl_15::
  L1_2 = A0_2._opp_world
  if L1_2 then
    L1_2 = A0_2._opp_world
    L1_2 = L1_2.league
    if L1_2 then
      goto lbl_29
    end
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L17_1
  L3_2 = "unknown opponent league"
  L1_2(L2_2, L3_2)
  L1_2 = 0
  do return L1_2 end
  ::lbl_29::
  L1_2 = L18_1
  L2_2 = A0_2._player_world
  L2_2 = L2_2.league
  L1_2 = L1_2(L2_2)
  L2_2 = L18_1
  L3_2 = A0_2._opp_world
  L3_2 = L3_2.league
  L2_2 = L2_2(L3_2)
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = L17_1
  L5_2 = "player league"
  L6_2 = L1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = L17_1
  L5_2 = "opponent league"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = L1_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end

L11_1.get_battle_legue = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.create_background
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.center_background
  L1_2(L2_2)
end

L11_1.create_background = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.background
  L1_2 = L1_2.Height
  if L1_2 ~= 0 then
    L2_2 = application
    L2_2 = L2_2.size
    L2_2 = L2_2.height
    L2_2 = L2_2 / L1_2
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.width
    L4_2 = A0_2.background
    L4_2 = L4_2.Width
    L3_2 = L3_2 / L4_2
    if L2_2 < L3_2 then
      L2_2 = L3_2
    end
    L4_2 = A0_2.background_container
    L5_2 = L4_2
    L4_2 = L4_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.background
    L5_2 = L5_2.Width
    L5_2 = L5_2 * L2_2
    L6_2 = application
    L6_2 = L6_2.size
    L6_2 = L6_2.width
    L5_2 = L5_2 - L6_2
    L5_2 = -L5_2
    L5_2 = L5_2 / 2
    L4_2.TranslateX = L5_2
  end
end

L11_1.center_background = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.setup_background_scale
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.center_background
  L1_2(L2_2)
end

L11_1.setup_background_scale = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._last_background_league
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_background_league
    L1_2 = L1_2(L2_2)
    A0_2._last_background_league = L1_2
  end
  L1_2 = application
  L1_2 = L1_2.background_file
  L2_2 = "gamedata/art/backgrounds/bg_arena_"
  L3_2 = A0_2._last_background_league
  L2_2 = L2_2 .. L3_2
  return L1_2(L2_2)
end

L11_1.get_background_file = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = nil
  L2_2 = A0_2._player_world
  if L2_2 then
    L2_2 = A0_2._opp_world
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.get_battle_legue
      L2_2 = L2_2(L3_2)
      L1_2 = L2_2
  end
  else
    L2_2 = L5_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L5_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.pvp_arena
    L4_2 = L3_2
    L3_2 = L3_2.get_current_league
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L1_2 = L3_2
  end
  return L1_2
end

L11_1.get_background_league = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_background_league
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._last_background_league
  if L2_2 then
    L2_2 = A0_2._last_background_league
    if L2_2 == L1_2 then
      goto lbl_14
    end
  end
  A0_2._last_background_league = L1_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.load_background
  L3_2 = A0_2
  L2_2(L3_2)
  ::lbl_14::
end

L11_1.load_background = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._opp_user_id
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_enemy_info_fb
    return L1_2(L2_2)
  end
  L1_2 = L5_1.instance
  L1_2 = L1_2.smartfox
  L2_2 = L1_2
  L1_2 = L1_2.get_user
  L3_2 = A0_2._opp_user_id
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = L17_1
    L4_2 = "failed get user from sf"
    L5_2 = A0_2._opp_user_id
    L2_2(L3_2, L4_2, L5_2)
    L3_2 = A0_2
    L2_2 = A0_2.get_enemy_info_fb
    L2_2 = L2_2(L3_2)
    L1_2 = L2_2
  end
  L2_2 = {}
  L3_2 = A0_2._opp_user_id
  L2_2.uid = L3_2
  L3_2 = L1_2.name
  if not L3_2 then
    L3_2 = TRSTR
    L3_2 = L3_2["battle.default_name_enemy"]
  end
  L2_2.name = L3_2
  L3_2 = L1_2.avatar
  L2_2.avatar = L3_2
  L3_2 = L1_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = A0_2._opp_world
  L3_2 = L3_2.rating
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.rating = L3_2
  L3_2 = A0_2._opp_world
  L3_2 = L3_2.league
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.league = L3_2
  L3_2 = L1_2.vip_level
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.vip_level = L3_2
  L3_2 = L1_2.squad_name
  if not L3_2 then
    L3_2 = L1_2.guild_name
    if not L3_2 then
      L3_2 = ""
    end
  end
  L2_2.guild_name = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.parse_opponent
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  return L2_2
end

L11_1.get_enemy_info = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = A0_2._opp_heroes
  return L1_2
end

L11_1.get_enemy_heroes = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.model
  L1_2 = L1_2.start_ticks
  if not L1_2 then
    L1_2 = 0
    return L1_2
  end
  L1_2 = A0_2.model
  L1_2 = L1_2.start_ticks
  L2_2 = A0_2.model
  L2_2 = L2_2.tick
  L1_2 = L1_2 - L2_2
  L2_2 = A0_2.model
  L2_2 = L2_2.tick_interval
  L1_2 = L1_2 * L2_2
  return L1_2
end

L11_1.get_start_time = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L1_2.level = L2_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_name
  L2_2 = L2_2(L3_2)
  L1_2.name = L2_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L2_2 = L2_2.rating
  if not L2_2 then
    L2_2 = 0
  end
  L1_2.rating = L2_2
  L2_2 = A0_2._player_world
  if L2_2 then
    L2_2 = A0_2._player_world
    L2_2 = L2_2.league
    if L2_2 then
      goto lbl_29
    end
  end
  L2_2 = 0
  ::lbl_29::
  L1_2.league = L2_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_level
  L2_2 = L2_2(L3_2)
  L1_2.vip_level = L2_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L1_2.level = L2_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_guild_name
  L2_2 = L2_2(L3_2)
  L1_2.guild_name = L2_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.avatar
  L1_2.avatar = L2_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.user_id
  L1_2.uid = L2_2
  return L1_2
end

L11_1.get_hero_info = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L17_1
  L3_2 = "show_reconnection_popup"
  L4_2 = ">>>>>>>"
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._reconnection
  if not L1_2 then
    L1_2 = A0_2._closed
    if not L1_2 then
      L1_2 = A0_2._reconnection_show
      if not L1_2 then
        goto lbl_24
      end
    end
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L17_1
  L3_2 = "show_reconnection_popup"
  L4_2 = "<<<<<<"
  L5_2 = A0_2._reconnection
  L1_2(L2_2, L3_2, L4_2, L5_2)
  do return end
  ::lbl_24::
  A0_2._reconnection_show = true
  L1_2 = L9_1.show_system
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2.RECONNECTING
  L2_2.text = L3_2
  L2_2.mute_cancel = true
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2._canceled
    if not L0_3 then
      L0_3 = log
      L0_3 = L0_3.info
      L1_3 = L17_1
      L2_3 = "reconnection_popup on_cancel"
      L0_3(L1_3, L2_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.cancel
      L0_3(L1_3)
      L0_3 = A0_2.ui
      L1_3 = L0_3
      L0_3 = L0_3.on_cancel
      L0_3(L1_3)
    end
  end
  
  L2_2.on_cancel = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2._reconnection
    if L1_3 == A0_3 then
      L1_3 = log
      L1_3 = L1_3.info
      L2_3 = L17_1
      L3_3 = "reconnection_popup on_close"
      L4_3 = A0_3
      L1_3(L2_3, L3_3, L4_3)
      A0_2._reconnection = nil
    end
  end
  
  L2_2.on_close = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L17_1
  L4_2 = "show_reconnection_popup"
  L5_2 = L1_2
  L6_2 = A0_2._reconnection
  L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2._reconnection = L1_2
  A0_2._reconnection_show = false
end

L11_1.show_reconnection_popup = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._room
  L2_2 = L1_2
  L1_2 = L1_2.is_valid
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2._reconnection
    if L1_2 then
      L1_2 = A0_2._reconnection
      L2_2 = L1_2
      L1_2 = L1_2.close
      L1_2(L2_2)
      L1_2 = A0_2.complete
      if not L1_2 then
        L1_2 = A0_2._canceled
        if not L1_2 then
          L1_2 = log
          L1_2 = L1_2.info
          L2_2 = L17_1
          L3_2 = "battle close by reconnecting"
          L1_2(L2_2, L3_2)
          L2_2 = A0_2
          L1_2 = A0_2.cancel
          L1_2(L2_2)
          L1_2 = A0_2.ui
          L2_2 = L1_2
          L1_2 = L1_2.on_cancel
          L1_2(L2_2)
        end
      end
    end
  else
    L1_2 = A0_2._room
    L2_2 = L1_2
    L1_2 = L1_2.is_joined
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2._update_pvp_speed
      L2_2 = L12_1
      if L1_2 >= L2_2 then
        L1_2 = A0_2._reconnection
        if L1_2 then
          L1_2 = log
          L1_2 = L1_2.debug
          L2_2 = L17_1
          L3_2 = "reconnect complete"
          L1_2(L2_2, L3_2)
          L1_2 = A0_2._reconnection
          L2_2 = L1_2
          L1_2 = L1_2.close
          L1_2(L2_2)
          A0_2._reconnection = nil
          L1_2 = A0_2._lag_manager
          L2_2 = L1_2
          L1_2 = L1_2.on_connection_restored
          L1_2(L2_2)
        end
        A0_2._lag_count = nil
        L1_2 = A0_2.ui
        L2_2 = L1_2
        L1_2 = L1_2.hide_bad_link
        L1_2(L2_2)
      end
    end
  end
end

L11_1.process_reconnectig = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._room
  L2_2 = L1_2
  L1_2 = L1_2.is_joined
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._use_udp
    if L1_2 then
      L1_2 = os
      L1_2 = L1_2.time
      L1_2 = L1_2()
      L2_2 = A0_2._last_sync_time
      L1_2 = L1_2 - L2_2
      L2_2 = L16_1
      if L1_2 >= L2_2 then
        L1_2 = log
        L1_2 = L1_2.info
        L2_2 = L17_1
        L3_2 = "switch to tcp"
        L1_2(L2_2, L3_2)
        A0_2._use_udp = false
        A0_2._switch_udp_stat = true
        L1_2 = L5_1.instance
        L2_2 = L1_2
        L1_2 = L1_2.set_user_profile_data
        L3_2 = "pvp_tcp_reset"
        L4_2 = L5_1.instance
        L5_2 = L4_2
        L4_2 = L4_2.server_time
        L4_2, L5_2 = L4_2(L5_2)
        L1_2(L2_2, L3_2, L4_2, L5_2)
      end
    end
  end
end

L11_1.process_udp_switch = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._opp_leave_popup
  if not L2_2 then
    L2_2 = A0_2.thread
    if L2_2 then
      L2_2 = A0_2.complete
      if not L2_2 then
        L2_2 = A0_2._closed
        if not L2_2 then
          L2_2 = A0_2._opp_report_end
          if not L2_2 then
            L2_2 = A0_2._opp_user_id
            if L2_2 then
              L2_2 = A1_2.uid
              if L2_2 then
                L2_2 = A1_2.uid
                L3_2 = A0_2._opp_user_id
                if L2_2 == L3_2 then
                  L3_2 = A0_2
                  L2_2 = A0_2.show_leave_popup
                  L2_2(L3_2)
                end
              end
            end
          end
        end
      end
    end
  end
end

L11_1.on_user_exit_room = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._opp_leave_popup
  if L1_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = L17_1
    L3_2 = "close duplicate leave popup"
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2.close_leave_popup
    L1_2(L2_2)
  end
  L1_2 = L9_1.show
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["pvp.opp_leave_battle"]
  L2_2.text = L3_2
  L1_2 = L1_2(L2_2)
  A0_2._opp_leave_popup = L1_2
  A0_2._opp_leave_popup_timer = 1
end

L11_1.show_leave_popup = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._opp_leave_popup
  if L1_2 then
    L1_2 = A0_2._opp_leave_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2._opp_leave_popup = nil
  end
  A0_2._opp_leave_popup_timer = nil
end

L11_1.close_leave_popup = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  A0_2._opp_report_end = true
  L2_2 = A0_2
  L1_2 = A0_2.close_leave_popup
  L1_2(L2_2)
end

L11_1.set_opp_battle_end = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.data
  if L2_2 then
    L2_2 = A1_2.data
    L2_2 = L2_2.type
    if L2_2 then
      L2_2 = A1_2.data
      L2_2 = L2_2.type
      if L2_2 == "pvp" then
        L2_2 = A1_2.message
        if L2_2 == "end" then
          L2_2 = log
          L2_2 = L2_2.info
          L3_2 = L17_1
          L4_2 = "opp report end via private message"
          L2_2(L3_2, L4_2)
          L3_2 = A0_2
          L2_2 = A0_2.set_opp_battle_end
          L2_2(L3_2)
        else
          L2_2 = A1_2.message
          if L2_2 == "emoji" then
            L2_2 = log
            L2_2 = L2_2.info
            L3_2 = L17_1
            L4_2 = "opp send emoji private message"
            L2_2(L3_2, L4_2)
            L3_2 = A0_2
            L2_2 = A0_2.on_opp_emoji
            L4_2 = A1_2.data
            L4_2 = L4_2.emoji
            L2_2(L3_2, L4_2)
          end
        end
      end
    end
  end
end

L11_1.on_private_message = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._battle_started
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.cancel
    L1_2(L2_2)
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.show_reconnection_popup
  L1_2(L2_2)
end

L11_1.on_connection_lost = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.error
  L2_2 = L17_1
  L3_2 = "room join error"
  L1_2(L2_2, L3_2)
  return
end

L11_1.on_room_join_error = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = assert
  L2_2 = A0_2.battle_id
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = A0_2._room
  L1_2(L2_2)
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.squad
  L2_2 = A0_2.type
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2
  L1_2 = L1_2.dump
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  A0_2._my_heroes = L2_2
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L10_1.get_unit_model
    L8_2 = L5_1.instance
    L8_2 = L8_2.model
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2._my_heroes
    L11_2 = L7_2
    L10_2 = L7_2.dump
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L17_1
  L4_2 = "join_battle_room"
  L5_2 = A0_2.battle_id
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._room
  L3_2 = L2_2
  L2_2 = L2_2.extension_request
  L4_2 = "join_battle_room"
  L5_2 = {}
  L6_2 = A0_2.battle_id
  L5_2.battle_id = L6_2
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L11_1.join_room = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_1.normalize
    L8_2 = tonumber
    L9_2 = L5_2
    L8_2 = L8_2(L9_2)
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  return L1_2
end

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._battle_started
  if L1_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = L17_1
    L3_2 = "cancel"
    L1_2(L2_2, L3_2)
    A0_2._canceled = true
  end
  L2_2 = A0_2
  L1_2 = A0_2.close_room
  L1_2(L2_2)
end

L11_1.cancel = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.close_leave_popup
  L1_2(L2_2)
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = L17_1
  L3_2 = "close_room"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._reconnection
  if L1_2 then
    L1_2 = A0_2._reconnection
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2._reconnection = nil
  end
  A0_2._closed = true
  L1_2 = A0_2._room
  if L1_2 then
    L1_2 = A0_2._room
    L2_2 = L1_2
    L1_2 = L1_2.close
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
end

L11_1.close_room = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "start battle:"
  L4_2 = A0_2.battle_id
  L5_2 = "seed:"
  L6_2 = A0_2._battle_options
  L6_2 = L6_2.seed
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2._my_color
  L2_2 = L2_2 == "r"
  if L2_2 then
    L3_2 = A0_2._my_heroes
    if L3_2 then
      goto lbl_20
    end
  end
  L3_2 = A0_2._opp_heroes
  ::lbl_20::
  if L2_2 then
    L4_2 = A0_2._opp_heroes
    if L4_2 then
      goto lbl_26
    end
  end
  L4_2 = A0_2._my_heroes
  ::lbl_26::
  L6_2 = A0_2
  L5_2 = A0_2.get_battle_legue
  L5_2 = L5_2(L6_2)
  L6_2 = L2_1.create
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = L2_2
  L10_2 = L5_2
  L11_2 = A0_2._battle_options
  L11_2 = L11_2.seed
  L12_2 = L5_1.instance
  L13_2 = L12_2
  L12_2 = L12_2.server_time
  L12_2 = L12_2(L13_2)
  L13_2 = A0_2.weak_bot
  L14_2 = L5_1.instance
  L14_2 = L14_2.model
  L14_2 = L14_2.user
  L14_2 = L14_2.pvp_arena
  L14_2 = L14_2.clone_bot
  L15_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  if not A1_2 or A1_2 ~= "pvp" then
    L6_2.start_ticks = 0
  end
  L7_2 = not L2_2
  A0_2.invert_x = L7_2
  L7_2 = L11_1.baseclass
  L7_2 = L7_2._init
  L8_2 = A0_2
  L9_2 = L6_2
  L10_2 = A0_2.invert_x
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.model
  L8_2 = A0_2._battle_config
  L8_2 = L8_2.tick
  L8_2 = L8_2 / 1000
  L7_2.tick_interval = L8_2
  L7_2 = A0_2.model
  L8_2 = A0_2._battle_config
  L8_2 = L8_2.total_battle_length
  L9_2 = A0_2._battle_config
  L9_2 = L9_2.tick
  L8_2 = L8_2 * L9_2
  L8_2 = L8_2 / 1000
  L7_2.time = L8_2
  L7_2 = A0_2.model
  L8_2 = A0_2.model
  L8_2 = L8_2.time
  L7_2.initial_time = L8_2
  L7_2 = A0_2._lag_manager
  L8_2 = A0_2.model
  L8_2 = L8_2.tick_interval
  L7_2.tick_interval = L8_2
  A0_2._battle_started = true
  A0_2._need_start_sync = true
end

L11_1.setup = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.start = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2._opp_heroes
  if L1_2 then
    L1_2 = A0_2._my_heroes
    if L1_2 then
      L1_2 = A0_2._battle_status
      L1_2 = A0_2._battle_options
      L1_2 = L1_2 == 3 and L1_2 and L1_2
    end
  end
  return L1_2
end

L11_1.is_opponent_ready = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2._error
  if not L1_2 then
    L1_2 = A0_2._closed
  end
  return L1_2
end

L11_1.is_error_connect = L20_1

function L20_1(A0_2)
  local L1_2
  if A0_2 == "r" then
    L1_2 = "red"
    if L1_2 then
      goto lbl_7
    end
  end
  L1_2 = "blue"
  ::lbl_7::
  return L1_2
end

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2._closed
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.warning
    L3_2 = L17_1
    L4_2 = "on_battle_changed closed"
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = assert
  L3_2 = json
  L3_2 = L3_2.decode
  L4_2 = A1_2.data
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = L17_1
  L5_2 = "on_battle_changed"
  L6_2 = L0_1.tostringf
  L7_2 = A1_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  A0_2._battle_config = L2_2
  L3_2 = L2_2.status
  A0_2._battle_status = L3_2
  L3_2 = L2_2.battle_options
  if L3_2 then
    L3_2 = assert
    L4_2 = json
    L4_2 = L4_2.decode
    L5_2 = L2_2.battle_options
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2(L5_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    A0_2._battle_options = L3_2
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = L17_1
    L5_2 = "battle_options"
    L6_2 = L0_1.tostringf
    L7_2 = A0_2._battle_options
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
  L3_2 = L2_2.red_uid
  L4_2 = L5_1.instance
  L4_2 = L4_2.user_id
  if L3_2 == L4_2 then
    A0_2._my_color = "r"
    L3_2 = L2_2.blue_uid
    A0_2._opp_user_id = L3_2
  else
    L3_2 = L2_2.blue_uid
    L4_2 = L5_1.instance
    L4_2 = L4_2.user_id
    if L3_2 == L4_2 then
      A0_2._my_color = "b"
      L3_2 = L2_2.red_uid
      A0_2._opp_user_id = L3_2
    else
      L3_2 = log
      L3_2 = L3_2.error
      L4_2 = L17_1
      L5_2 = "wtf??"
      L3_2(L4_2, L5_2)
      A0_2._error = true
    end
  end
  L3_2 = A0_2._my_color
  if L3_2 == "r" then
    A0_2._opp_color = "b"
  else
    A0_2._opp_color = "r"
  end
  L3_2 = A0_2._lag_manager
  L4_2 = A0_2._my_color
  L3_2._my_color = L4_2
  L3_2 = ipairs
  L4_2 = A1_2.worlds
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.s
    L9_2 = A0_2._opp_color
    if L8_2 == L9_2 then
      L8_2 = assert
      L9_2 = json
      L9_2 = L9_2.decode
      L10_2 = L7_2.data
      L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L9_2 = L0_1.copy
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      A0_2._opp_world = L9_2
      L9_2 = A0_2._opp_world
      L9_2.rating = 0
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = L17_1
      L11_2 = "opp_world"
      L12_2 = L0_1.tostringf
      L13_2 = A0_2._opp_world
      L12_2, L13_2 = L12_2(L13_2)
      L9_2(L10_2, L11_2, L12_2, L13_2)
      L9_2 = L8_2.heroes
      if L9_2 then
        L9_2 = L19_1
        L10_2 = assert
        L11_2 = L8_2.heroes
        L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
        L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
        A0_2._opp_heroes = L9_2
        L9_2 = L8_2.battle_options
        A0_2._opp_battle_options = L9_2
      else
        L9_2 = log
        L9_2 = L9_2.error
        L10_2 = L17_1
        L11_2 = "invalid opp world"
        L12_2 = L0_1.tostring
        L13_2 = L8_2
        L12_2, L13_2 = L12_2(L13_2)
        L9_2(L10_2, L11_2, L12_2, L13_2)
        A0_2._error = true
      end
    else
      L8_2 = assert
      L9_2 = json
      L9_2 = L9_2.decode
      L10_2 = L7_2.data
      L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L9_2 = L8_2.battle_options
      A0_2._my_battle_options = L9_2
    end
  end
  L3_2 = A0_2._battle_status
  if L3_2 == 3 then
    L3_2 = A0_2._opp_heroes
    if not L3_2 then
    end
  end
  L3_2 = L20_1
  L4_2 = A0_2._opp_color
  L3_2 = L3_2(L4_2)
  L4_2 = "_fame"
  L3_2 = L3_2 .. L4_2
  L4_2 = A0_2._opp_world
  if L4_2 then
    L4_2 = L2_2[L3_2]
    if L4_2 then
      L4_2 = L2_2[L3_2]
      L5_2 = A0_2._opp_world
      L5_2.rating = L4_2
      L5_2 = log
      L5_2 = L5_2.debug
      L6_2 = L17_1
      L7_2 = "opp rating"
      L8_2 = L3_2
      L9_2 = L4_2
      L5_2(L6_2, L7_2, L8_2, L9_2)
    end
  end
  L4_2 = L20_1
  L5_2 = A0_2._opp_color
  L4_2 = L4_2(L5_2)
  L5_2 = "_league"
  L4_2 = L4_2 .. L5_2
  L5_2 = A0_2._opp_world
  if L5_2 then
    L5_2 = L2_2[L4_2]
    if L5_2 then
      L5_2 = L2_2[L4_2]
      L6_2 = A0_2._opp_world
      L6_2.league = L5_2
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = L17_1
      L8_2 = "opp league"
      L9_2 = L4_2
      L10_2 = L5_2
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
  end
  L5_2 = L20_1
  L6_2 = A0_2._opp_color
  L5_2 = L5_2(L6_2)
  L6_2 = "_user"
  L5_2 = L5_2 .. L6_2
  L6_2 = A1_2[L5_2]
  if L6_2 then
    L6_2 = pairs
    L7_2 = A1_2[L5_2]
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A0_2._opp_world
      L11_2[L9_2] = L10_2
    end
  end
  L6_2 = A0_2._player_world
  if not L6_2 then
    L6_2 = {}
    A0_2._player_world = L6_2
  end
  L6_2 = L20_1
  L7_2 = A0_2._my_color
  L6_2 = L6_2(L7_2)
  L7_2 = "_league"
  L4_2 = L6_2 .. L7_2
  L6_2 = L2_2[L4_2]
  if L6_2 then
    L6_2 = L2_2[L4_2]
    L7_2 = A0_2._player_world
    L7_2.league = L6_2
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = L17_1
    L9_2 = "my league"
    L10_2 = L4_2
    L11_2 = L6_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  L6_2 = A0_2._battle_status
  A0_2._prev_battle_status = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.load_background
  L6_2(L7_2)
end

L11_1.on_battle_changed = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._ping_meter
  L3_2 = L2_2
  L2_2 = L2_2.on_response
  L4_2 = A1_2.id
  L2_2(L3_2, L4_2)
end

L11_1.process_ping_data = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2._closed
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.warning
    L3_2 = L17_1
    L4_2 = "on_sync_response closed"
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = os
  L2_2 = L2_2.time
  L2_2 = L2_2()
  A0_2._last_sync_time = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.process_ping_data
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._lag_manager
  L3_2 = L2_2
  L2_2 = L2_2.process_sync_result
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A1_2.actions
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 then
      L7_2 = L6_2.ts
      L8_2 = A0_2.model
      L8_2 = L8_2.tick
      if L7_2 > L8_2 then
        L8_2 = L6_2.deploy_log
        if L8_2 then
          L8_2 = json
          L8_2 = L8_2.decode
          L9_2 = L6_2.deploy_log
          L8_2 = L8_2(L9_2)
        end
        L9_2 = ipairs
        L10_2 = L8_2 or L10_2
        if not L8_2 then
          L10_2 = {}
        end
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = L13_2.e
          if L14_2 then
            L14_2 = L13_2.e
            if L14_2 == "cms" then
              L14_2 = nil
              L15_2 = A0_2.model
              L16_2 = L15_2
              L15_2 = L15_2.get_unit
              L17_2 = L13_2.u
              L15_2 = L15_2(L16_2, L17_2)
              L14_2 = L15_2
              if L14_2 then
                L15_2 = L14_2.manual_skill_locked
                if L15_2 then
                  L14_2.manual_skill_locked = false
                  L14_2.manual_skill_locked_for = L7_2
                  L15_2 = A0_2.log
                  L16_2 = "shedule unlock hero at"
                  L17_2 = L13_2.u
                  L18_2 = L7_2
                  L15_2(L16_2, L17_2, L18_2)
              end
              elseif L14_2 then
                L15_2 = A0_2.log
                L16_2 = "hero not locked for cms:"
                L17_2 = L13_2.u
                L18_2 = L13_2.c
                L15_2(L16_2, L17_2, L18_2)
              else
                L15_2 = A0_2.log
                L16_2 = "not found hero for cms:"
                L17_2 = L13_2.u
                L18_2 = L13_2.c
                L15_2(L16_2, L17_2, L18_2)
              end
          end
          else
            L14_2 = L13_2.e
            if L14_2 then
              L14_2 = L13_2.e
              if L14_2 == "end" then
                L14_2 = L13_2.c
                if L14_2 then
                  L14_2 = L13_2.c
                  L15_2 = A0_2._my_color
                  if L14_2 ~= L15_2 then
                    L14_2 = log
                    L14_2 = L14_2.debug
                    L15_2 = L17_1
                    L16_2 = "received opponent battle end report"
                    L14_2(L15_2, L16_2)
                    L15_2 = A0_2
                    L14_2 = A0_2.set_opp_battle_end
                    L14_2(L15_2)
                  end
                end
              end
            end
          end
          L14_2 = A0_2.model
          L15_2 = L14_2
          L14_2 = L14_2.write_event
          L16_2 = L7_2
          L17_2 = L13_2
          L14_2 = L14_2(L15_2, L16_2, L17_2)
          if not L14_2 then
            L14_2 = A0_2.log
            L15_2 = "skip dublicated event"
            L14_2(L15_2)
          end
        end
      else
        L8_2 = A0_2.log
        L9_2 = "too old deploy_log received"
        L8_2(L9_2)
      end
      L8_2 = A0_2.log
      L9_2 = "receive action at "
      L10_2 = L7_2
      L11_2 = A0_2.model
      L11_2 = L11_2.tick
      L8_2(L9_2, L10_2, L11_2)
      L9_2 = A0_2
      L8_2 = A0_2.remove_deploy_data
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
    end
  end
end

L11_1.on_sync_response = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2._retransmit_actions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.sn
    if L7_2 then
      L7_2 = A1_2.sn
      L8_2 = L6_2.sn
      if L7_2 == L8_2 then
        L7_2 = A0_2.log
        L8_2 = "remove retransmit action"
        L9_2 = L6_2.sn
        L7_2(L8_2, L9_2)
        L7_2 = table
        L7_2 = L7_2.remove
        L8_2 = A0_2._retransmit_actions
        L9_2 = L5_2
        L7_2(L8_2, L9_2)
        return
      end
    end
  end
  L2_2 = A0_2.log
  L3_2 = "not found action"
  L4_2 = A1_2.sn
  L2_2(L3_2, L4_2)
end

L11_1.remove_deploy_data = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = A0_2.battle_id
  L1_2.battle_id = L2_2
  L2_2 = {}
  L2_2.__array = true
  L1_2.actions = L2_2
  L2_2 = A0_2._lag_manager
  L3_2 = L2_2
  L2_2 = L2_2.fill_sync_data
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = L1_2.last_ts
  L2_2 = L2_2 + 1
  L3_2 = ipairs
  L4_2 = A0_2._retransmit_actions
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.ts
    if L2_2 > L8_2 then
      L8_2 = A0_2.log
      L9_2 = "fix retransmit ts:"
      L10_2 = L7_2.ts
      L11_2 = L2_2
      L8_2(L9_2, L10_2, L11_2)
      L7_2.ts = L2_2
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2.actions
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = ipairs
  L4_2 = A0_2._actions
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.ts
    if L2_2 > L8_2 then
      L8_2 = A0_2.log
      L9_2 = "fix ts:"
      L10_2 = L7_2.ts
      L11_2 = L2_2
      L8_2(L9_2, L10_2, L11_2)
      L7_2.ts = L2_2
    end
    L8_2 = A0_2._my_color
    L9_2 = A0_2._actions_counter
    L8_2 = L8_2 .. L9_2
    L7_2.sn = L8_2
    L8_2 = A0_2._actions_counter
    L8_2 = L8_2 + 1
    A0_2._actions_counter = L8_2
    L8_2 = assert
    L9_2 = json
    L9_2 = L9_2.encode
    L10_2 = L7_2.deploy_log
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L7_2.deploy_log = L8_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2._retransmit_actions
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2.actions
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = A0_2.log
  L4_2 = "request at:"
  L5_2 = A0_2.model
  L5_2 = L5_2.tick
  L6_2 = L0_1.tostring
  L7_2 = L1_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2 = A0_2._lag_manager
  L4_2 = L3_2
  L3_2 = L3_2.start_sync
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._last_sync_time
  if L3_2 == 0 then
    L3_2 = os
    L3_2 = L3_2.time
    L3_2 = L3_2()
    A0_2._last_sync_time = L3_2
  end
  L3_2 = A0_2._ping_meter
  L4_2 = L3_2
  L3_2 = L3_2.on_request
  L5_2 = L1_2.id
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._room
  L4_2 = L3_2
  L3_2 = L3_2.extension_request
  L5_2 = "sync_battle"
  L6_2 = L1_2
  L7_2 = true
  L8_2 = A0_2._use_udp
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = {}
  L3_2.__array = true
  A0_2._actions = L3_2
  return L1_2
end

L11_1.get_ticks = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._opp_leave_popup_timer
  if L2_2 then
    L2_2 = A0_2._opp_leave_popup_timer
    L2_2 = L2_2 - A1_2
    A0_2._opp_leave_popup_timer = L2_2
    L2_2 = A0_2._opp_leave_popup_timer
    if L2_2 < 0 then
      L3_2 = A0_2
      L2_2 = A0_2.close_leave_popup
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2._closed
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.process_load_resources
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = A0_2._need_start_sync
  if L2_2 then
    A0_2._need_start_sync = nil
    L3_2 = A0_2
    L2_2 = A0_2.get_ticks
    L2_2(L3_2)
  end
  L2_2 = A1_2
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.is_playing
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.complete
    if not L3_2 then
      L3_2 = A0_2.model
      L3_2 = L3_2.tick
      L4_2 = A0_2.tick_time
      L5_2 = A0_2.model
      L5_2 = L5_2.tick_interval
      L4_2 = L4_2 / L5_2
      L3_2 = L3_2 + L4_2
      L4_2 = A0_2._lag_manager
      L5_2 = L4_2
      L4_2 = L4_2.need_sync
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L4_2 = A0_2._room
        L5_2 = L4_2
        L4_2 = L4_2.is_joined
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L5_2 = A0_2
          L4_2 = A0_2.get_ticks
          L4_2(L5_2)
        end
      end
      L4_2 = A0_2._lag_manager
      L5_2 = L4_2
      L4_2 = L4_2.get_speed
      L6_2 = L3_2
      L7_2 = A1_2
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L2_2 = L4_2 * A1_2
      L5_2 = A0_2._lag_graph
      if L5_2 then
        L5_2 = A0_2._lag_graph
        L6_2 = L5_2
        L5_2 = L5_2.add_value
        L7_2 = L2_2 / A1_2
        L7_2 = L7_2 - 0.5
        L5_2(L6_2, L7_2)
      end
      A0_2._update_pvp_speed = L4_2
    end
  end
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_reconnectig
  L3_2(L4_2)
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.is_playing
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.complete
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.process_pvp_autoplay
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
end

L11_1.update = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.manual_skill_locked_for
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.tick
    L3_2 = A1_2.manual_skill_locked_for
    if L2_2 < L3_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = A1_2.can_cast_manual
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.running
    if L2_2 then
      L2_2 = A1_2.manual_skill_locked
      L2_2 = not L2_2
    end
  end
  return L2_2
end

L11_1.unit_can_cast = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.check_ults
  L3_2 = A0_2.model
  L3_2 = L3_2.enemy_camp
  L4_2 = A0_2._opp_color
  L1_2(L2_2, L3_2, L4_2)
end

L11_1.process_bot_units = L21_1

function L21_1(A0_2, A1_2)
end

L11_1.process_autoplay = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.autoplay
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_ults
    L4_2 = A0_2.model
    L4_2 = L4_2.player_camp
    L5_2 = A0_2._my_color
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2._battle_options
  L2_2 = L2_2.get_bot
  if L2_2 then
    L2_2 = A0_2._battle_options
    L2_2 = L2_2.get_bot
    if L2_2 ~= 0 then
      L3_2 = A0_2
      L2_2 = A0_2.process_bot_units
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2._update_pvp_speed
  L3_2 = L12_1
  if L2_2 < L3_2 then
    L2_2 = A0_2._slow_time
    L2_2 = L2_2 + A1_2
    A0_2._slow_time = L2_2
    L2_2 = A0_2._slow_time
    L3_2 = L14_1
    if L2_2 > L3_2 then
      L2_2 = A0_2.ui
      L3_2 = L2_2
      L2_2 = L2_2.show_bad_link
      L2_2(L3_2)
      L3_2 = A0_2
      L2_2 = A0_2.process_udp_switch
      L2_2(L3_2)
    end
    L2_2 = A0_2.model
    L2_2 = L2_2.tick
    L3_2 = A0_2.model
    L3_2 = L3_2.tick_interval
    L2_2 = L2_2 * L3_2
    L3_2 = L15_1
    if L2_2 > L3_2 then
      L2_2 = A0_2._update_pvp_speed
      if L2_2 == 0 then
        L2_2 = A0_2._total_lag_time
        L2_2 = L2_2 + A1_2
        A0_2._total_lag_time = L2_2
        L2_2 = A0_2._lag_count
        if not L2_2 then
          A0_2._lag_count = true
          L2_2 = A0_2._total_lag_count
          L2_2 = L2_2 + 1
          A0_2._total_lag_count = L2_2
        end
      end
    end
  else
    A0_2._slow_time = 0
  end
end

L11_1.process_pvp_autoplay = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2
    L7_2 = A0_2.unit_can_cast
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = log
      L7_2 = L7_2.debug
      L8_2 = L17_1
      L9_2 = "[autoplay]"
      L10_2 = "unit cast manual skill)"
      L11_2 = A2_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
      L8_2 = A0_2
      L7_2 = A0_2.deploy_event
      L9_2 = {}
      L10_2 = L6_2.unit_id
      L9_2.u = L10_2
      L9_2.e = "cms"
      L9_2.c = A2_2
      L7_2(L8_2, L9_2)
      L6_2.manual_skill_locked = true
      L7_2 = A0_2._lag_manager
      L8_2 = L7_2
      L7_2 = L7_2.force_sync
      L7_2(L8_2)
    end
  end
end

L11_1.check_ults = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = nil
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = A0_2._lag_manager
    L5_2 = L4_2
    L4_2 = L4_2.get_action_tick
    L4_2 = L4_2(L5_2)
  end
  L5_2 = ipairs
  L6_2 = A0_2._actions
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.ts
    if L10_2 == L4_2 then
      L3_2 = L9_2
      break
    end
  end
  if not L3_2 then
    L5_2 = {}
    L5_2.ts = L4_2
    L6_2 = {}
    L5_2.deploy_log = L6_2
    L3_2 = L5_2
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A0_2._actions
    L7_2 = L3_2
    L5_2(L6_2, L7_2)
    L5_2 = A0_2.log
    L6_2 = "schedule action at "
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L3_2.deploy_log
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.log
  L6_2 = "schedule cms at "
  L7_2 = L4_2
  L8_2 = L0_1.tostring
  L9_2 = L3_2.deploy_log
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L11_1.deploy_event = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.deploy_event
  L4_2 = {}
  L5_2 = A1_2.unit_id
  L4_2.u = L5_2
  L4_2.e = "cms"
  L5_2 = A0_2._my_color
  L4_2.c = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_target_position
  L5_2 = L5_2(L6_2)
  L4_2.p = L5_2
  L2_2(L3_2, L4_2)
  A1_2.manual_skill_locked = true
  L2_2 = A0_2._lag_manager
  L3_2 = L2_2
  L2_2 = L2_2.force_sync
  L2_2(L3_2)
end

L11_1.cast_manual_skill = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L17_1
  L4_2 = "battle_end"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._canceled
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = L17_1
    L4_2 = "is canceled"
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = A0_2._room
  if L2_2 then
    L2_2 = A0_2._room
    L3_2 = L2_2
    L2_2 = L2_2.private_message
    L4_2 = A0_2._opp_user_id
    L5_2 = "end"
    L6_2 = {}
    L6_2.type = "pvp"
    L7_2 = L5_1.instance
    L7_2 = L7_2.user_id
    L6_2.uid = L7_2
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.deploy_event
  L4_2 = {}
  L4_2.s = A1_2
  L4_2.e = "end"
  L5_2 = A0_2._my_color
  L4_2.c = L5_2
  L5_2 = A0_2.model
  L5_2 = L5_2.tick
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._lag_manager
  L3_2 = L2_2
  L2_2 = L2_2.force_sync
  L2_2(L3_2)
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.battle_end
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_ticks
  L2_2(L3_2)
end

L11_1.battle_end = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.e
  if L2_2 == "emj" then
    L2_2 = A1_2.c
    L3_2 = A0_2._opp_color
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.on_opp_emoji
      L4_2 = {}
      L5_2 = A1_2.m
      L4_2.type = L5_2
      L5_2 = A1_2.v
      L4_2.variant = L5_2
      L2_2(L3_2, L4_2)
    end
  end
end

L11_1.process_log_event = L21_1

function L21_1(A0_2)
  local L1_2
end

L11_1.wave_end = L21_1

function L21_1(A0_2, A1_2)
end

L11_1.on_touch = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L11_1.baseclass
  L4_2 = L4_2.add_chest
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L11_1.add_chest = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2._client_log
  return L1_2
end

L11_1.get_client_log = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L17_1
  L3_2 = "PVPBattle:discard"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.background
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.GetDistortion
  L1_2 = L1_2(L2_2)
  L1_2.Scene = nil
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.discard = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L2_2 = L2_2.on_unit_dead
    if L2_2 then
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.add_popup
      L4_2 = {}
      L5_2 = TRSTR
      L5_2 = L5_2.icon_soul
      L4_2.str = L5_2
      L4_2.pause = 0.5
      
      function L5_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2.ui
        L2_3 = L1_3
        L1_3 = L1_3.on_unit_dead
        L3_3 = A0_3
        L4_3 = A1_2.delegate
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L4_2.on_end = L5_2
      L2_2(L3_2, L4_2)
    end
  end
end

L11_1.show_soul = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.deploy_event
  L4_2 = {}
  L4_2.e = "emj"
  L5_2 = A1_2.type
  L4_2.m = L5_2
  L5_2 = A1_2.variant
  L4_2.v = L5_2
  L5_2 = A0_2._my_color
  L4_2.c = L5_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_my_emoji
  L4_2 = {}
  L5_2 = A1_2.type
  L4_2.type = L5_2
  L5_2 = A1_2.variant
  L4_2.variant = L5_2
  L2_2(L3_2, L4_2)
end

L11_1.send_emoji = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L2_2 = L2_2.on_opp_emoji
    if L2_2 then
      L2_2 = A0_2.ui
      L3_2 = L2_2
      L2_2 = L2_2.on_opp_emoji
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L11_1.on_opp_emoji = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L2_2 = L2_2.on_my_emoji
    if L2_2 then
      L2_2 = A0_2.ui
      L3_2 = L2_2
      L2_2 = L2_2.on_my_emoji
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L11_1.on_my_emoji = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L17_1
  L3_2 = "on_app_activated"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.complete
  if not L1_2 then
    L1_2 = A0_2._battle_started
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.show_reconnection_popup
      L1_2(L2_2)
    end
  end
end

L11_1.on_app_activated = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2._total_lag_time
  L1_2.time = L2_2
  L2_2 = A0_2._total_lag_count
  L1_2.count = L2_2
  L2_2 = A0_2._ping_meter
  L3_2 = L2_2
  L2_2 = L2_2.get_ping
  L2_2 = L2_2(L3_2)
  L1_2.ping = L2_2
  L2_2 = A0_2._switch_udp_stat
  L1_2.reset_udp = L2_2
  return L1_2
end

L11_1.get_lag_stat = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = false
  L2_2 = {}
  return L1_2, L2_2
end

L11_1.get_preload_resources_config = L21_1
return L11_1
