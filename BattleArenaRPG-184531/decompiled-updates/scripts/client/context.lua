local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.command_queue"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "loader.protocol"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.data_storage"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.checkers_queue"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "smartfox.api"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.tutorial"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.available"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.social"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.iap"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.iap_credits"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "loader.localization"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "tutorial.advisor"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.scene_manager"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "client.autostart"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "client.global_chat"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "client.video_ad"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "client.friends_request"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "client.fx_native_iap"
L22_1 = L22_1(L23_1)
L23_1 = L0_1.class
L24_1 = L1_1
L23_1 = L23_1(L24_1)
L24_1 = 3600
L25_1 = 300

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2._state_ready = false
  A0_2._is_user_registered_on_portal = false
  A0_2._next_command_sn = 0
  L1_2 = application
  L1_2 = L1_2.profile
  L1_2 = L1_2.user_id
  A0_2.user_id = L1_2
  L1_2 = application
  L1_2 = L1_2.profile
  L1_2 = L1_2.session_id
  A0_2.session_id = L1_2
  L1_2 = A0_2.user_id
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.CallExtension
    L3_2 = "user_id_changed"
    L4_2 = A0_2.user_id
    L1_2(L2_2, L3_2, L4_2)
  end
  A0_2.last_server_time = 0
  A0_2.last_local_time = 0
  A0_2.time_shift = 0
  A0_2.test_group = 0
  L1_2 = {}
  A0_2.command_events = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.init_user_profile_data
  L1_2(L2_2)
  L1_2 = L7_1
  L1_2 = L1_2()
  A0_2.checkers_queue = L1_2
  L1_2 = {}
  A0_2.delayed_actions = L1_2
  L1_2 = {}
  A0_2.events = L1_2
  L1_2 = TRSTR
  L1_2 = L1_2.default_user_name
  A0_2.user_name = L1_2
  A0_2.name_source = "default"
  L1_2 = L10_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.tutorial = L1_2
  L1_2 = L16_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.advisor = L1_2
  L1_2 = L11_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.available = L1_2
  L1_2 = L2_1
  L1_2 = L1_2()
  A0_2.command_queue = L1_2
  L1_2 = L9_1.create
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.smartfox = L1_2
  L1_2 = A0_2.smartfox
  L2_2 = L1_2
  L1_2 = L1_2.subscribe_global_events
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = require
  L2_2 = "client.guild"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.guild = L1_2
  L1_2 = require
  L2_2 = "client.resources"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.resources = L1_2
  L1_2 = {}
  A0_2._pending_popups = L1_2
  A0_2.app_review_enable = false
  L1_2 = {}
  A0_2._restored_payments = L1_2
  L1_2 = L18_1
  L1_2 = L1_2()
  A0_2.autostart = L1_2
  L1_2 = require
  L2_2 = "client.duel_controller"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.duel_controller = L1_2
  L1_2 = require
  L2_2 = "client.chat_popup_controller"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.chat_popup = L1_2
  L1_2 = require
  L2_2 = "client.tournament"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.tournament = L1_2
  L1_2 = require
  L2_2 = "client.server_frames_storage"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.server_frames_storage = L1_2
  L1_2 = require
  L2_2 = "client.collection"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.collection = L1_2
  L1_2 = require
  L2_2 = "client.guild_boss"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.guild_boss = L1_2
  L1_2 = L19_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.global_chat = L1_2
  L1_2 = require
  L2_2 = "client.chat_translator"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.chat_translator = L1_2
  L1_2 = require
  L2_2 = "client.short_offers"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.short_offers = L1_2
  L1_2 = require
  L2_2 = "client.bastion"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.bastion = L1_2
  L1_2 = require
  L2_2 = "client.clanwar"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.clanwar = L1_2
  L1_2 = require
  L2_2 = "client.equality_arena"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.equality_arena = L1_2
  L1_2 = require
  L2_2 = "client.titans"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.titans_pve = L1_2
  L1_2 = require
  L2_2 = "client.festive_controller"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.festive_controller = L1_2
  L1_2 = require
  L2_2 = "client.depths_chaos_event_controller"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.depths_chaos_event_controller = L1_2
  L1_2 = require
  L2_2 = "client.hero_event_context"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.hero_event = L1_2
  L1_2 = require
  L2_2 = "client.titans_arena"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.titans_arena = L1_2
  L1_2 = require
  L2_2 = "client.depths_chaos"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.depths_chaos = L1_2
  L1_2 = require
  L2_2 = "client.isometric_tutorial"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.isometric_tutorial = L1_2
  L1_2 = {}
  A0_2.chat_messages = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.is_canvas
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = require
    L2_2 = "client."
    L3_2 = application
    L3_2 = L3_2.app
    L4_2 = L3_2
    L3_2 = L3_2.GetCanvasNetwork
    L3_2 = L3_2(L4_2)
    L4_2 = "_notifications"
    L2_2 = L2_2 .. L3_2 .. L4_2
    L1_2 = L1_2(L2_2)
    A0_2.canvas_notifications = L1_2
  end
  L1_2 = L20_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.video_ad = L1_2
  L1_2 = require
  L2_2 = "client.islands"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.islands = L1_2
end

L23_1._init = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.guild
  if L1_2 then
    L1_2 = A0_2.guild
    L1_2 = L1_2.info
    if L1_2 then
      L1_2 = A0_2.guild
      L2_2 = L1_2
      L1_2 = L1_2.pending_join_request
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = ""
        return L1_2
      end
      L1_2 = A0_2.guild
      L1_2 = L1_2.info
      L1_2 = L1_2.name
      if not L1_2 then
        L1_2 = ""
      end
      return L1_2
    end
  end
  L1_2 = ""
  return L1_2
end

L23_1.get_guild_name = L26_1

function L26_1(A0_2)
  local L1_2
  L1_2 = A0_2.user_name
  if not L1_2 then
    L1_2 = TRSTR
    L1_2 = L1_2.default_user_name
  end
  return L1_2
end

L23_1.get_user_name = L26_1

function L26_1(A0_2)
  local L1_2
  L1_2 = L3_1.config
  L1_2 = L1_2.platform
  if not L1_2 then
    L1_2 = platform
    L1_2 = L1_2.os
  end
  return L1_2
end

L23_1.get_platform = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.get_user_name
  L2_2 = L2_2(L3_2)
  L1_2.name = L2_2
  L2_2 = A0_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L1_2.level = L2_2
  L2_2 = A0_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.vip_level
  L1_2.vip_level = L2_2
  L2_2 = A0_2.avatar
  L1_2.avatar = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_guild_name
  L2_2 = L2_2(L3_2)
  L1_2.squad_name = L2_2
  L2_2 = A0_2.user_id
  L1_2.uid = L2_2
  return L1_2
end

L23_1.get_me = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = application
  L2_2 = L2_2.app
  L2_2 = L2_2.TimeUSec
  L2_2 = L2_2 / 1000
  return L1_2(L2_2)
end

L23_1.local_time = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L23_1.baseclass
  L2_2 = L2_2.set_data_storage
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L5_1
  L3_2 = L2_2
  L2_2 = L2_2.set_dev_mode
  L5_2 = A0_2
  L4_2 = A0_2.is_developer
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L5_1
  L3_2 = L2_2
  L2_2 = L2_2.apply_tests
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L23_1.set_data_storage = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2.model
  L2_2 = L2_2.heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = false
    return L6_2
  end
  L1_2 = true
  return L1_2
end

L23_1.need_init_world = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.set_data_storage
  L4_2 = L4_1
  L5_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.need_init_world
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.available
    L3_2 = L2_2
    L2_2 = L2_2.load_world
    L2_2(L3_2)
    L2_2 = A0_2.checkers_queue
    L3_2 = L2_2
    L2_2 = L2_2.load_state
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.tutorial
    L3_2 = L2_2
    L2_2 = L2_2.on_ctx_changed
    L2_2(L3_2)
    L2_2 = A0_2.tournament
    L3_2 = L2_2
    L2_2 = L2_2.on_ctx_changed
    L2_2(L3_2)
    L2_2 = A0_2.bastion
    L3_2 = L2_2
    L2_2 = L2_2.on_ctx_changed
    L2_2(L3_2)
    L2_2 = A0_2.clanwar
    L3_2 = L2_2
    L2_2 = L2_2.on_ctx_changed
    L2_2(L3_2)
    L2_2 = A0_2.hero_event
    L3_2 = L2_2
    L2_2 = L2_2.on_ctx_changed
    L2_2(L3_2)
    L2_2 = L17_1.current_scene
    if L2_2 then
      L2_2 = L17_1.current_scene
      L3_2 = L2_2
      L2_2 = L2_2.process_events
      L4_2 = {}
      L4_2.world_change = true
      L2_2(L3_2, L4_2)
    end
  else
    L2_2 = A0_2.available
    L3_2 = L2_2
    L2_2 = L2_2.on_init_world
    L2_2(L3_2)
  end
end

L23_1.load_world = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L0_1.copy
  L2_2 = A0_2.command_queue
  L3_2 = L2_2
  L2_2 = L2_2.get_processed
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L2_2 = A0_2.command_queue
  L3_2 = L2_2
  L2_2 = L2_2.restore
  L4_2 = {}
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = L1_2 or L3_2
  if not L1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.cmd
    L7_2 = L8_1[L7_2]
    L8_2 = L6_2.params
    L7_2 = L7_2(L8_2)
    L8_2 = log
    L8_2 = L8_2.info
    L9_2 = "reapply_command for"
    L10_2 = L6_2.cmd
    L8_2(L9_2, L10_2)
    L9_2 = A0_2
    L8_2 = A0_2.reapply_command
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      L8_2 = log
      L8_2 = L8_2.error
      L9_2 = "fail reapply_command for"
      L10_2 = L6_2.cmd
      L8_2(L9_2, L10_2)
    end
  end
end

L23_1.apply_cache_commands = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.apply_updates
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.available
  L3_2 = L2_2
  L2_2 = L2_2.reset_cache
  L2_2(L3_2)
end

L23_1.update_world = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._time_shift_detected
  if L2_2 then
    return
  end
  A0_2.last_server_time = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.local_time
  L2_2 = L2_2(L3_2)
  A0_2.last_local_time = L2_2
  L2_2 = A0_2.last_server_time
  L3_2 = A0_2.last_local_time
  L2_2 = L2_2 - L3_2
  A0_2.time_shift = L2_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "update time"
  L4_2 = A0_2.last_server_time
  L5_2 = A0_2.last_local_time
  L6_2 = A0_2.time_shift
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L23_1.update_time = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.local_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.time_shift
  L1_2 = L1_2 + L2_2
  return L1_2
end

L23_1.server_time_ms = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = math
  L1_2 = L1_2.floor
  L3_2 = A0_2
  L2_2 = A0_2.server_time_ms
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 / 1000
  return L1_2(L2_2)
end

L23_1.server_time = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.system
  L2_2 = L2_2.popups
  if L2_2 then
    L2_2 = next
    L3_2 = A1_2.system
    L3_2 = L3_2.popups
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = ipairs
      L3_2 = A1_2.system
      L3_2 = L3_2.popups
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A0_2._pending_popups
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L2_2 = next
  L3_2 = A0_2._pending_popups
  return L2_2(L3_2)
end

L23_1.process_popups = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "client_context:process_server_result"
  L3_2(L4_2)
  L3_2 = A1_2.system
  if L3_2 then
    L3_2 = A1_2.system
    L4_2 = L3_2.user_id
    A0_2._state_ready = L4_2
    L4_2 = A0_2.user_id
    L5_2 = L3_2.user_id
    A0_2.user_id = L5_2
    if L4_2 then
      L5_2 = L3_2.user_id
      if L4_2 == L5_2 then
        goto lbl_22
      end
    end
    L6_2 = A0_2
    L5_2 = A0_2.change_user_id
    L7_2 = L3_2.user_id
    L5_2(L6_2, L7_2)
    ::lbl_22::
    L5_2 = L3_2.session_id
    A0_2.session_id = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.update_time
    L7_2 = L3_2.download_time
    L5_2(L6_2, L7_2)
    L5_2 = L3_1.config
    L6_2 = A0_2.user_id
    L5_2.user_id = L6_2
    L5_2 = L3_1.config
    L6_2 = A0_2.session_id
    L5_2.session_id = L6_2
    L5_2 = L3_2.action_counter
    A0_2.action_counter = L5_2
    L5_2 = L3_2.name
    if L5_2 then
      L5_2 = L3_2.name
      A0_2.user_name = L5_2
    end
    L5_2 = L3_2.avatar
    if L5_2 then
      L5_2 = L3_2.avatar
      A0_2.avatar = L5_2
    end
    L5_2 = L3_2.name_source
    if L5_2 then
      L5_2 = L3_2.name_source
      A0_2.name_source = L5_2
    end
    L6_2 = A0_2
    L5_2 = A0_2.is_canvas
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L12_1.platform
      if L5_2 ~= "yandex" then
        goto lbl_59
      end
    end
    L5_2 = L3_2.better_review_mode
    A0_2.app_review_enable = L5_2
    ::lbl_59::
    L5_2 = L3_2.fx_native_url
    if L5_2 then
      L5_2 = L3_2.fx_native_url
      L22_1.fx_native_url = L5_2
    end
    L5_2 = L3_2.smartfox
    if L5_2 then
      L5_2 = L3_2.smartfox
      A0_2.smartfox_config = L5_2
    end
    L5_2 = L3_2.env
    if L5_2 then
      L5_2 = L3_2.env
      A0_2.server_env = L5_2
    end
    L5_2 = L3_2.stats
    if L5_2 then
      L5_2 = L3_2.stats
      L6_2 = L5_2.url
      if L6_2 then
        L6_2 = L5_2.url
        if L6_2 ~= "" then
          L6_2 = L5_2.key
          if L6_2 then
            L6_2 = L5_2.key
            if L6_2 ~= "" then
              L6_2 = L5_2.url
              L7_2 = "/"
              L8_2 = L5_2.key
              L6_2 = L6_2 .. L7_2 .. L8_2
              L7_2 = log
              L7_2 = L7_2.info
              L8_2 = "[ctx]"
              L9_2 = "reconfigure stat"
              L10_2 = L6_2
              L7_2(L8_2, L9_2, L10_2)
              L7_2 = application
              L7_2 = L7_2.collector
              L7_2.url = L6_2
          end
        end
      end
      else
        L6_2 = log
        L6_2 = L6_2.info
        L7_2 = "[ctx]"
        L8_2 = "stat"
        L9_2 = L0_1.tostring
        L10_2 = L5_2
        L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L9_2(L10_2)
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      end
    end
    L5_2 = L3_2.fb_id
    if L5_2 then
      L5_2 = L3_2.fb_id
      A0_2._assigned_fb_id = L5_2
    end
    L5_2 = L3_2.gc_id
    if L5_2 then
      L5_2 = L3_2.gc_id
      A0_2._assigned_gc_id = L5_2
    end
    L5_2 = L3_2.gps_id
    if L5_2 then
      L5_2 = L3_2.gps_id
      A0_2._assigned_gps_id = L5_2
    end
    L5_2 = L3_2.mailru_id
    if L5_2 then
      L5_2 = L3_2.mailru_id
      A0_2._assigned_mailru_id = L5_2
    end
    L5_2 = L3_2.vk_id
    if L5_2 then
      L5_2 = L3_2.vk_id
      A0_2._assigned_vk_id = L5_2
    end
    L5_2 = L3_2.od_id
    if L5_2 then
      L5_2 = L3_2.od_id
      A0_2._assigned_od_id = L5_2
    end
    L5_2 = L3_2.apple_id
    if L5_2 then
      L5_2 = L3_2.apple_id
      A0_2._assigned_apple_id = L5_2
    end
    L5_2 = L3_2.huawei_id
    if L5_2 then
      L5_2 = L3_2.huawei_id
      A0_2._assigned_huawei_id = L5_2
    end
    L5_2 = L3_2.google_id
    if L5_2 then
      L5_2 = L3_2.google_id
      A0_2._assigned_google_id = L5_2
    end
    L5_2 = L3_2.web_id
    if L5_2 then
      L5_2 = L3_2.web_id
      A0_2._assigned_web_id = L5_2
    end
    L5_2 = L3_2.errors
    if L5_2 then
      L5_2 = L3_2.errors
      L5_2 = #L5_2
      if 0 < L5_2 and not A2_2 then
        L5_2 = {}
        L6_2 = require
        L7_2 = "loader.version"
        L6_2 = L6_2(L7_2)
        L7_2 = ipairs
        L8_2 = A1_2.system
        L8_2 = L8_2.errors
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L11_2.code
          if L12_2 then
            L12_2 = L11_2.code
            if L12_2 == "changes_does_not_match" then
              L12_2 = table
              L12_2 = L12_2.insert
              L13_2 = L5_2
              L14_2 = "changes_does_not_match:"
              L15_2 = L11_2.action
              L15_2 = L15_2.cmd
              L14_2 = L14_2 .. L15_2
              L12_2(L13_2, L14_2)
          end
          else
            L12_2 = L11_2.message_code
            if L12_2 then
              L12_2 = L11_2.message_code
              if L12_2 == "command_sn_mismatch" then
                L12_2 = L6_2.is_prod
                L12_2 = L12_2()
                if L12_2 then
              end
              else
                L12_2 = table
                L12_2 = L12_2.insert
                L13_2 = L5_2
                L14_2 = TRSTR
                L15_2 = "server.error."
                L16_2 = L11_2.message_code
                L15_2 = L15_2 .. L16_2
                L14_2 = L14_2[L15_2]
                L12_2(L13_2, L14_2)
              end
            else
              L12_2 = L11_2.code
              if L12_2 then
                L12_2 = L11_2.code
                if L12_2 == "expected" then
              end
              else
                L12_2 = L11_2.code
                if L12_2 then
                  L12_2 = L11_2.code
                  if L12_2 == "throw" then
                    L12_2 = table
                    L12_2 = L12_2.insert
                    L13_2 = L5_2
                    L14_2 = L0_1.format
                    L15_2 = {}
                    L16_2 = "Throw \"${text}\" on ${cmd}"
                    L17_2 = L11_2.text
                    if not L17_2 then
                      L17_2 = "Exception"
                    end
                    L15_2.text = L17_2
                    L17_2 = L11_2.action
                    if L17_2 then
                      L17_2 = L11_2.action
                      L17_2 = L17_2.cmd
                      if L17_2 then
                        goto lbl_248
                      end
                    end
                    L17_2 = "unknown"
                    ::lbl_248::
                    L15_2.cmd = L17_2
                    L15_2[1] = L16_2
                    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2)
                    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
                end
                else
                  L12_2 = table
                  L12_2 = L12_2.insert
                  L13_2 = L5_2
                  L14_2 = L0_1.tostringf
                  L15_2 = L11_2
                  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2)
                  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
                end
              end
            end
          end
        end
        L7_2 = #L5_2
        if 0 < L7_2 then
          L7_2 = L6_1.show
          L8_2 = {}
          L9_2 = TRSTR
          L9_2 = L9_2["server.report_error"]
          L8_2.caption = L9_2
          L9_2 = table
          L9_2 = L9_2.concat
          L10_2 = L5_2
          L11_2 = "\n"
          L9_2 = L9_2(L10_2, L11_2)
          L8_2.text = L9_2
          L7_2(L8_2)
        end
      end
    end
    L5_2 = A1_2.system
    L5_2 = L5_2.report_error
    if L5_2 then
      L5_2 = type
      L6_2 = A1_2.system
      L6_2 = L6_2.report_error
      L5_2 = L5_2(L6_2)
      if L5_2 == "string" then
        L5_2 = application
        L5_2 = L5_2.stat
        L6_2 = L5_2
        L5_2 = L5_2.report_error
        L7_2 = "report_error"
        L8_2 = A1_2.system
        L8_2 = L8_2.report_error
        L9_2 = application
        L9_2 = L9_2.parse_backtrace
        L10_2 = debug
        L10_2 = L10_2.traceback
        L11_2 = nil
        L12_2 = 2
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2, L12_2)
        L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
        L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      end
    end
    L6_2 = A0_2
    L5_2 = A0_2.process_popups
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.process_server_update
    L7_2 = L3_2
    L5_2(L6_2, L7_2)
    L5_2 = L3_2.next_command_sn
    if L5_2 then
      L5_2 = L3_2.next_command_sn
      L6_2 = A0_2._next_command_sn
      if L5_2 > L6_2 then
        L5_2 = L3_2.next_command_sn
        A0_2._next_command_sn = L5_2
      end
    end
    L5_2 = application
    L5_2 = L5_2.collector
    L6_2 = A0_2.session_id
    L5_2.session_id = L6_2
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[ctx]"
    L7_2 = "update session id"
    L8_2 = A0_2.session_id
    L9_2 = "name"
    L10_2 = A0_2.user_name
    L11_2 = "avatar"
    L12_2 = A0_2.avatar
    L13_2 = "name_source"
    L14_2 = A0_2.name_source
    L15_2 = "sn"
    L16_2 = tostring
    L17_2 = A0_2._next_command_sn
    L16_2 = L16_2(L17_2)
    L17_2 = "/"
    L18_2 = tostring
    L19_2 = L3_2.next_command_sn
    L18_2 = L18_2(L19_2)
    L16_2 = L16_2 .. L17_2 .. L18_2
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  else
    L3_2 = log
    L3_2 = L3_2.warning
    L4_2 = "not found state.system"
    L3_2(L4_2)
  end
  L3_2 = A1_2.actions_to_execute
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.load_actions
    L5_2 = A1_2.actions_to_execute
    L3_2(L4_2, L5_2)
  end
  L3_2 = false
  L4_2 = A1_2.update_world
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.update_world
    L6_2 = A1_2.world
    L4_2(L5_2, L6_2)
  else
    L4_2 = A1_2.world
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.load_world
      L6_2 = A1_2.world
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.system
      L3_2 = L4_2 or L3_2
      if L4_2 then
        L5_2 = L4_2.errors
        L3_2 = L5_2 or L3_2
        if L5_2 then
          L5_2 = L4_2.errors
          L5_2 = #L5_2
          L3_2 = 0 < L5_2
        end
      end
    end
  end
  L4_2 = A1_2.login_password
  if L4_2 then
    L4_2 = A1_2.login_password
    A0_2.login_password = L4_2
  end
  L4_2 = A1_2.squad
  if L4_2 then
    L4_2 = A0_2.guild
    L5_2 = L4_2
    L4_2 = L4_2.load_state
    L6_2 = A1_2.squad
    L7_2 = A1_2.squad_world_id
    if L7_2 then
      L7_2 = A1_2.squad_world
      if L7_2 then
        goto lbl_397
      end
    end
    L7_2 = nil
    ::lbl_397::
    L8_2 = A1_2.squad_world_id
    L4_2(L5_2, L6_2, L7_2, L8_2)
  else
    L4_2 = A1_2.squad_world
    if L4_2 then
      L4_2 = A1_2.squad_world_id
      if L4_2 then
        L4_2 = A0_2.guild
        L5_2 = L4_2
        L4_2 = L4_2.load_world
        L6_2 = A1_2.squad_world
        L7_2 = A1_2.squad_world_id
        L4_2(L5_2, L6_2, L7_2)
    end
    else
      L4_2 = A1_2.squad_world_id
      if L4_2 then
        L4_2 = A0_2.guild
        L5_2 = L4_2
        L4_2 = L4_2.update_world_id
        L6_2 = A1_2.squad_world_id
        L4_2(L5_2, L6_2)
      end
    end
  end
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.apply_cache_commands
    L6_2 = A1_2.system
    L4_2(L5_2, L6_2)
  end
  L4_2 = A1_2.products_to_consume
  if L4_2 then
    L4_2 = ipairs
    L5_2 = A1_2.products_to_consume
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = json
      L9_2 = L9_2.decode
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L10_2 = L9_2.type
        if L10_2 then
          L10_2 = L9_2.type
          if L10_2 == "CREDIT" then
            L10_2 = L14_1
            L11_2 = L10_2
            L10_2 = L10_2.confirm_purchase
            L12_2 = L8_2
            L13_2 = true
            L10_2(L11_2, L12_2, L13_2)
        end
      end
      else
        L10_2 = L13_1
        L11_2 = L10_2
        L10_2 = L10_2.confirm_purchase
        L12_2 = L8_2
        L13_2 = true
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
  L4_2 = application
  L6_2 = A0_2
  L5_2 = A0_2.is_force_ui_60fps
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = 1
    if L5_2 then
      goto lbl_465
    end
  end
  L5_2 = 2
  ::lbl_465::
  L4_2.ui_frame_interval = L5_2
  L4_2 = require
  L5_2 = "ui.scene_manager"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.current_scene
  if L5_2 then
    L5_2 = L4_2.current_scene
    L5_2 = L5_2.is_a
    L6_2 = require
    L7_2 = "scenes.base_battle_scene"
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2[L6_2]
    if not L5_2 then
      L5_2 = application
      L5_2 = L5_2.app
      L6_2 = application
      L6_2 = L6_2.ui_frame_interval
      L5_2.FrameInterval = L6_2
    end
  end
  L4_2 = A0_2.tutorial
  L5_2 = L4_2
  L4_2 = L4_2.on_ctx_changed
  L4_2(L5_2)
end

L23_1.process_server_result = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "delayed_actions:load_actions"
  L4_2 = L0_1.tostring
  L5_2 = A1_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L2_2 = {}
  A0_2.delayed_actions = L2_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.delayed_actions
    L9_2 = L0_1.copy
    L10_2 = A1_2[L5_2]
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
  end
end

L23_1.load_actions = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.not_ready_for_execute
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L23_1.not_ready_for_execute = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = false
  L2_2 = ipairs
  L3_2 = A0_2.delayed_actions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.not_ready_for_execute
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L8_2 = log
      L8_2 = L8_2.info
      L9_2 = "delayed_actions: not_ready "
      L10_2 = L6_2.cmd
      L9_2 = L9_2 .. L10_2
      L8_2(L9_2)
    else
      L8_2 = log
      L8_2 = L8_2.info
      L9_2 = "delayed_actions: processing action "
      L10_2 = L0_1.tostring
      L11_2 = L6_2
      L10_2 = L10_2(L11_2)
      L9_2 = L9_2 .. L10_2
      L8_2(L9_2)
      L8_2 = L6_2.cmd
      L8_2 = L8_1[L8_2]
      L9_2 = L6_2.cmd
      if L9_2 == "start_guild_chest" then
        L1_2 = true
      end
      L9_2 = L6_2.cmd
      if L9_2 == "send_challenge_reward" then
        L9_2 = A0_2.server_frames_storage
        L10_2 = L9_2
        L9_2 = L9_2.reset
        L9_2(L10_2)
      end
      L9_2 = A0_2.clanwar
      L10_2 = L9_2
      L9_2 = L9_2.need_force_for_execute
      L11_2 = L6_2.cmd
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L1_2 = true
      end
      if L8_2 then
        L9_2 = L6_2.cmd_params
        if not L9_2 then
          L9_2 = {}
        end
        L10_2 = L6_2.apply_at
        L9_2.delayed_apply_at = L10_2
        L10_2 = L8_2
        L11_2 = L9_2
        L10_2 = L10_2(L11_2)
        L11_2 = L6_2.id
        L10_2.action_id = L11_2
        L12_2 = A0_2
        L11_2 = A0_2.execute
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      else
        L9_2 = log
        L9_2 = L9_2.error
        L10_2 = "unknown delayed command "
        L11_2 = tostring
        L12_2 = L6_2.cmd
        L11_2 = L11_2(L12_2)
        L10_2 = L10_2 .. L11_2
        L9_2(L10_2)
      end
    end
  end
  L2_2 = {}
  A0_2.delayed_actions = L2_2
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.force_commit
    L4_2 = false
    L2_2(L3_2, L4_2)
  end
end

L23_1.process_delayed_actions = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L6_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  L3_2(L4_2)
  return L2_2
end

L23_1.get_sorted_avatars = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_opened_avatars_by_type
  L4_2 = A0_2
  L3_2 = A0_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L23_1.get_avatars = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_avatars
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.titans
  L3_2 = L3_2[A1_2]
  if L3_2 then
    L3_2 = true
    return L3_2
  else
    L3_2 = L2_2.pets
    L3_2 = L3_2[A1_2]
    if L3_2 then
      L3_2 = true
      return L3_2
    else
      L3_2 = L2_2.heroes
      L3_2 = L3_2[A1_2]
      if L3_2 then
        L3_2 = true
        return L3_2
      else
        L3_2 = false
        return L3_2
      end
    end
  end
end

L23_1.has_avatar = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_opened_avatars_by_type
  L4_2 = A0_2
  L3_2 = A0_2.server_time
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_sorted_avatars
  L5_2 = L1_2.heroes
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.heroes = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_sorted_avatars
  L5_2 = L1_2.pets
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.pets = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_sorted_avatars
  L5_2 = L1_2.titans
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.titans = L3_2
  return L2_2
end

L23_1.get_avatars_by_type = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "choose_name:"
  L4_2 = L0_1.tostring
  L5_2 = A1_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = A1_2.avatar
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.has_avatar
    L4_2 = A1_2.avatar
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      A1_2.avatar = nil
    end
  end
  L2_2 = {}
  L3_2 = A0_2.user_id
  L2_2.uid = L3_2
  L3_2 = A1_2.avatar
  if not L3_2 then
    L3_2 = A0_2.avatar
  end
  L2_2.avatar = L3_2
  L3_2 = A1_2.name
  if L3_2 then
    L3_2 = A1_2.name_source
    if L3_2 then
      L3_2 = A1_2.name
      L2_2.name = L3_2
      L3_2 = A1_2.name_source
      L2_2.name_source = L3_2
    end
  end
  L3_2 = L2_2.name
  if not L3_2 then
    L3_2 = L2_2.avatar
    if not L3_2 then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "empty change_name"
      L3_2(L4_2)
      return
    end
  end
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.exec_route
  L5_2 = "choose_name"
  L6_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "choose_name:"
  L7_2 = L3_2
  L8_2 = tostring
  L9_2 = L4_2
  L8_2, L9_2 = L8_2(L9_2)
  L5_2(L6_2, L7_2, L8_2, L9_2)
  if L3_2 then
    L5_2 = L3_2.result
    if L5_2 then
      L5_2 = A1_2.name_source
      if L5_2 then
        L5_2 = A1_2.name_source
        A0_2.name_source = L5_2
      end
      L5_2 = A1_2.avatar
      if L5_2 then
        L5_2 = A1_2.avatar
        A0_2.avatar = L5_2
        L5_2 = {}
        L6_2 = "avatar"
        L5_2.type = "avatar"
        L7_2 = L5_1
        L8_2 = L7_2
        L7_2 = L7_2.is_special_avatar
        L9_2 = A1_2.avatar
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L7_2 = "battle_pass"
          if L7_2 then
            goto lbl_87
          end
        end
        L7_2 = "common"
        ::lbl_87::
        L5_2.sub_type = L7_2
        L7_2 = A1_2.avatar
        L5_2.item = L7_2
        L5_2.count = 1
        L5_2[1] = L6_2
        L6_2 = application
        L6_2 = L6_2.stat
        L7_2 = L6_2
        L6_2 = L6_2.send_event
        L8_2 = "use"
        L9_2 = L5_2
        L6_2(L7_2, L8_2, L9_2)
      end
      L5_2 = A1_2.name
      if L5_2 then
        L5_2 = A1_2.name
        A0_2.user_name = L5_2
      end
      L5_2 = L17_1.current_scene
      if L5_2 then
        L5_2 = L17_1.current_scene
        L6_2 = L5_2
        L5_2 = L5_2.process_events
        L7_2 = {}
        L7_2.name_change = true
        L5_2(L6_2, L7_2)
      end
      L5_2 = A0_2.smartfox
      L6_2 = L5_2
      L5_2 = L5_2.set_user_variables
      L7_2 = {}
      L8_2 = A0_2.user_name
      L7_2.name = L8_2
      L8_2 = A0_2.avatar
      L7_2.avatar = L8_2
      L5_2(L6_2, L7_2)
    end
  end
end

L23_1.change_name = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    A0_2.user_name = A1_2
  end
  A0_2.name_source = "user"
  L2_2 = A0_2.smartfox
  L3_2 = L2_2
  L2_2 = L2_2.set_user_variables
  L4_2 = {}
  L5_2 = A0_2.user_name
  L4_2.name = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = L17_1.current_scene
  if L2_2 then
    L2_2 = L17_1.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.process_events
    L4_2 = {}
    L4_2.name_change = true
    L2_2(L3_2, L4_2)
  end
end

L23_1.set_user_name = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L23_1.instance
  if L3_2 then
    L3_2 = L23_1.instance
    L4_2 = L3_2
    L3_2 = L3_2._process_social_login
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L23_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.is_canvas
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = L23_1.instance
      L3_2 = L3_2.canvas_notifications
      L4_2 = L3_2
      L3_2 = L3_2.cancel_all
      L5_2 = L23_1.instance
      L3_2(L4_2, L5_2)
    end
  end
end

L23_1.on_social_login = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A0_2.name_source
    if L2_2 ~= "generated" then
      L2_2 = A0_2.name_source
      if L2_2 ~= "default" then
        goto lbl_18
      end
    end
    L3_2 = A0_2
    L2_2 = A0_2.get_user_name
    L2_2 = L2_2(L3_2)
    if A1_2 ~= L2_2 then
      L2_2 = application
      L2_2 = L2_2.thread
      L3_2 = L2_2
      L2_2 = L2_2.AddThread
      
      function L4_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.change_name
        L2_3 = {}
        L3_3 = A1_2
        L2_3.name = L3_3
        L2_3.name_source = "social"
        L0_3(L1_3, L2_3)
      end
      
      L2_2(L3_2, L4_2)
    end
  end
  ::lbl_18::
end

L23_1.check_change_name = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = application
  L2_2 = L2_2.profile
  L2_2.user_id = A1_2
  A0_2.user_id = A1_2
  L2_2 = application
  L2_2 = L2_2.app
  L3_2 = L2_2
  L2_2 = L2_2.CallExtension
  L4_2 = "user_id_changed"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L23_1.change_user_id = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = "_assigned_"
  L3_2 = A1_2
  L4_2 = "_id"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = A0_2[L2_2]
  L4_2 = true
  L5_2 = L12_1.get_social
  L5_2 = L5_2()
  L6_2 = L5_2.is_full_auth
  if L6_2 then
    L6_2 = L5_2.is_full_auth
    L6_2 = L6_2()
    L4_2 = L6_2
  end
  L6_2 = L3_2 or L6_2
  L6_2 = L3_2 and L3_2 ~= "" and L6_2
  return L6_2
end

L23_1.is_socail_assigned = L26_1

function L26_1(A0_2)
  local L1_2
  L1_2 = A0_2._is_user_registered_on_portal
  return L1_2
end

L23_1.is_user_registered_on_portal = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.get_social
  L1_2 = L1_2()
  L2_2 = L1_2.platform
  if L2_2 == "web" then
    L2_2 = L1_2.is_full_auth
    if L2_2 then
      L2_2 = L1_2.is_full_auth
      L2_2 = L2_2()
      A0_2._is_user_registered_on_portal = L2_2
      return
    end
  end
  A0_2._is_user_registered_on_portal = false
end

L23_1.init_user_registered_on_portal = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2._state_ready
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = "on_social_login skip, not ready"
    L4_2(L5_2)
    return
  end
  if A1_2 and A1_2 == "progress" then
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = "on_social_login skip, status progress"
    L4_2(L5_2)
    return
  end
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "[social]"
  L6_2 = "on_social_login"
  L7_2 = A1_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  if A2_2 and A1_2 then
    if A1_2 == "success" then
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.send_event
      L6_2 = "app_start"
      L7_2 = {}
      L8_2 = application
      L8_2 = L8_2.app_start_seq
      L7_2.k1 = L8_2
      L8_2 = application
      L8_2 = L8_2.get_start_time
      L8_2 = L8_2()
      L7_2.count = L8_2
      L7_2.k2 = "login_done"
      L7_2.type = A3_2
      L4_2(L5_2, L6_2, L7_2)
    else
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.send_event
      L6_2 = "app_start"
      L7_2 = {}
      L8_2 = application
      L8_2 = L8_2.app_start_seq
      L7_2.k1 = L8_2
      L8_2 = application
      L8_2 = L8_2.get_start_time
      L8_2 = L8_2()
      L7_2.count = L8_2
      L7_2.k2 = "login_failed"
      L7_2.k3 = A1_2
      L7_2.type = A3_2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
  L4_2 = {}
  L5_2 = {}
  L5_2.name = "social_login"
  L4_2[1] = L5_2
  L5_2 = A0_2.checkers_queue
  L6_2 = L5_2
  L5_2 = L5_2.process
  L7_2 = A0_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L12_1.get_social_ids
  L5_2 = L5_2()
  L6_2 = next
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = log
    L6_2 = L6_2.debug
    L7_2 = "empty users"
    L6_2(L7_2)
    return
  end
  L6_2 = L5_2.platform
  L7_2 = L5_2.fb
  L8_2 = L5_2.apple
  L9_2 = L5_2.vk
  L10_2 = L6_2 or L10_2
  if L6_2 then
    L10_2 = L6_2.nickname
    if not L10_2 then
      L10_2 = L6_2.name
    end
  end
  if not L10_2 and L7_2 then
    L10_2 = L7_2.name
  end
  L11_2 = false
  if L7_2 then
    L12_2 = L7_2.id
    L13_2 = A0_2._assigned_fb_id
    if not L13_2 then
      L13_2 = ""
    end
    if L12_2 ~= L13_2 then
      L11_2 = true
    end
  end
  if L8_2 then
    L12_2 = A0_2._assigned_apple_id
    if not L12_2 then
      L12_2 = ""
    end
    if L8_2 ~= L12_2 then
      L11_2 = true
    end
  end
  if L9_2 then
    L12_2 = L9_2.id
    L13_2 = A0_2._assigned_vk_id
    if not L13_2 then
      L13_2 = ""
    end
    if L12_2 ~= L13_2 then
      L11_2 = true
    end
  end
  L12_2 = "_assigned_"
  L13_2 = L12_1.prefix
  L14_2 = "_id"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L12_2 = A0_2[L12_2]
  if L6_2 then
    L13_2 = L6_2.id
    L14_2 = L12_2 or L14_2
    if not L12_2 then
      L14_2 = ""
    end
    if L13_2 ~= L14_2 then
      L11_2 = true
    end
  end
  L13_2 = L12_1.platform
  if L13_2 then
    L13_2 = L12_1.platform
    if L13_2 == "vk_fx" then
      L13_2 = "vk"
    end
    L14_2 = A0_2.model
    L14_2 = L14_2.user
    L14_2 = L14_2.stats
    L15_2 = L14_2
    L14_2 = L14_2.need_count_friends
    L16_2 = L13_2
    L14_2 = L14_2(L15_2, L16_2)
    if L14_2 then
      L14_2 = L21_1
      L15_2 = L12_1.get_social
      L15_2, L16_2, L17_2 = L15_2()
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      A0_2.friends_request = L14_2
    end
  end
  if L6_2 then
    L13_2 = A0_2._social_login_stat
    L13_2 = L13_2.social
    if not L13_2 then
      L13_2 = application
      L13_2 = L13_2.stat
      L14_2 = L13_2
      L13_2 = L13_2.send_event
      L15_2 = "login"
      L16_2 = {}
      L17_2 = L12_1.prefix
      L16_2.k1 = L17_2
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = A0_2._social_login_stat
      L13_2.social = true
    end
  end
  if L7_2 then
    L13_2 = A0_2._social_login_stat
    L13_2 = L13_2.fb
    if not L13_2 then
      L13_2 = application
      L13_2 = L13_2.stat
      L14_2 = L13_2
      L13_2 = L13_2.send_event
      L15_2 = "login"
      L16_2 = {}
      L16_2.k1 = "fb"
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = A0_2._social_login_stat
      L13_2.fb = true
    end
  end
  if L8_2 then
    L13_2 = A0_2._social_login_stat
    L13_2 = L13_2.apple_auth
    if not L13_2 then
      L13_2 = application
      L13_2 = L13_2.stat
      L14_2 = L13_2
      L13_2 = L13_2.send_event
      L15_2 = "login"
      L16_2 = {}
      L16_2.k1 = "apple_auth"
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = A0_2._social_login_stat
      L13_2.apple_auth = true
    end
  end
  if L9_2 then
    L13_2 = A0_2._social_login_stat
    L13_2 = L13_2.vk
    if not L13_2 then
      L13_2 = application
      L13_2 = L13_2.stat
      L14_2 = L13_2
      L13_2 = L13_2.send_event
      L15_2 = "login"
      L16_2 = {}
      L16_2.k1 = "vk"
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = A0_2._social_login_stat
      L13_2.vk = true
    end
  end
  if not L11_2 then
    L13_2 = log
    L13_2 = L13_2.info
    L14_2 = "[social]"
    L15_2 = "all accounts known, skip"
    L13_2(L14_2, L15_2)
    L14_2 = A0_2
    L13_2 = A0_2.check_change_name
    L15_2 = L10_2
    L13_2(L14_2, L15_2)
    return
  end
  L13_2 = application
  L13_2 = L13_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  
  function L15_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = "social login:"
    L2_3 = L10_2
    L0_3(L1_3, L2_3)
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = "current social:"
    L2_3 = L12_2
    L0_3(L1_3, L2_3)
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = "current FB:"
    L2_3 = A0_2._assigned_fb_id
    L0_3(L1_3, L2_3)
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = "current VK:"
    L2_3 = A0_2._assigned_vk_id
    L0_3(L1_3, L2_3)
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = "current apple user id:"
    L2_3 = A0_2._assigned_apple_id
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.force_commit
    L2_3 = false
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.process_commands
    L0_3(L1_3)
    L0_3 = {}
    L1_3 = A0_2.user_id
    L0_3.uid = L1_3
    L1_3 = L12_1.platform
    L0_3.platform = L1_3
    L1_3 = L7_2
    if L1_3 then
      L1_3 = L7_2.id
    end
    L0_3.fb_id = L1_3
    L1_3 = L9_2
    if L1_3 then
      L1_3 = L9_2.id
    end
    L0_3.vk_id = L1_3
    L1_3 = L8_2
    L0_3.apple_id = L1_3
    L1_3 = L12_1.server_field
    if not L1_3 then
      L1_3 = "gc"
    end
    L2_3 = "_id"
    L1_3 = L1_3 .. L2_3
    L2_3 = L6_2
    if L2_3 then
      L2_3 = L6_2.id
    end
    L0_3[L1_3] = L2_3
    L1_3 = L6_2
    if L1_3 then
      L1_3 = L6_2.signature
      if L1_3 then
        L1_3 = L12_1.server_field
        L2_3 = "_signature"
        L1_3 = L1_3 .. L2_3
        L2_3 = L6_2.signature
        L0_3[L1_3] = L2_3
      end
      L1_3 = L6_2.token
      if L1_3 then
        L1_3 = L12_1.server_field
        L2_3 = "_token"
        L1_3 = L1_3 .. L2_3
        L2_3 = L6_2.token
        L0_3[L1_3] = L2_3
      end
    end
    L1_3 = L3_1
    L2_3 = L1_3
    L1_3 = L1_3.exec_route
    L3_3 = "send_social_status"
    L4_3 = L0_3
    L1_3, L2_3 = L1_3(L2_3, L3_3, L4_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.check_change_name
    L5_3 = L10_2
    L3_3(L4_3, L5_3)
    if L1_3 then
      L3_3 = L1_3.action
      if L3_3 then
        L3_3 = L1_3.action
        if L3_3 == "true" then
          L3_3 = log
          L3_3 = L3_3.info
          L4_3 = "[social] server report do nothing"
          L3_3(L4_3)
          L3_3 = L1_3.fb_added
          if L3_3 then
            L3_3 = L1_3.new_gc_id
            if L3_3 then
              L3_3 = "_assigned_"
              L4_3 = L12_1.prefix
              L5_3 = "_id"
              L3_3 = L3_3 .. L4_3 .. L5_3
              L4_3 = L1_3.new_gc_id
              A0_2[L3_3] = L4_3
              L3_3 = log
              L3_3 = L3_3.info
              L4_3 = "[social] new gc id"
              L5_3 = L1_3.new_gc_id
              L3_3(L4_3, L5_3)
            end
            L3_3 = L1_3.new_fb_id
            if L3_3 then
              L3_3 = L1_3.new_fb_id
              A0_2._assigned_fb_id = L3_3
              L3_3 = log
              L3_3 = L3_3.info
              L4_3 = "[social] new gc id"
              L5_3 = L1_3.new_fb_id
              L3_3(L4_3, L5_3)
            end
            L3_3 = L1_3.new_vk_id
            if L3_3 then
              L3_3 = L1_3.new_vk_id
              A0_2._assigned_vk_id = L3_3
              L3_3 = log
              L3_3 = L3_3.info
              L4_3 = "[social] new gc id"
              L5_3 = L1_3.new_vk_id
              L3_3(L4_3, L5_3)
            end
          else
            L3_3 = L6_2
            if L3_3 then
              L3_3 = L12_1.force_login_level
              if L3_3 then
                L3_3 = log
                L3_3 = L3_3.info
                L4_3 = "[social] mark as assigned"
                L3_3(L4_3)
                L3_3 = "_assigned_"
                L4_3 = L12_1.prefix
                L5_3 = "_id"
                L3_3 = L3_3 .. L4_3 .. L5_3
                L4_3 = L6_2.id
                A0_2[L3_3] = L4_3
              end
            end
          end
        else
          L3_3 = L1_3.action
          if L3_3 ~= "list" then
            goto lbl_440
          end
          L3_3 = L1_3.users
          if not L3_3 then
            goto lbl_440
          end
          L3_3 = log
          L3_3 = L3_3.info
          L4_3 = "[social] server report users:"
          L5_3 = L1_3.users
          L5_3 = #L5_3
          L3_3(L4_3, L5_3)
          L3_3 = nil
          L4_3 = nil
          L5_3 = {}
          L6_3 = ipairs
          L7_3 = L1_3.users
          L6_3, L7_3, L8_3 = L6_3(L7_3)
          for L9_3, L10_3 in L6_3, L7_3, L8_3 do
            L11_3 = L10_3.force
            if L11_3 then
              if L3_3 then
                L11_3 = log
                L11_3 = L11_3.error
                L12_3 = "forced present for second user"
                L11_3(L12_3)
              end
              L3_3 = L10_3.uid
              L4_3 = L10_3.level
            end
            L11_3 = L10_3.uid
            if L11_3 then
              L11_3 = table
              L11_3 = L11_3.insert
              L12_3 = L5_3
              L13_3 = L10_3
              L11_3(L12_3, L13_3)
            end
          end
          if L3_3 then
            L6_3 = A0_2.user_id
            if L3_3 ~= L6_3 then
              L6_3 = log
              L6_3 = L6_3.info
              L7_3 = "[social] switch to user "
              L8_3 = L3_3
              L6_3(L7_3, L8_3)
              L6_3 = application
              L6_3 = L6_3.collector
              L7_3 = L6_3
              L6_3 = L6_3.add_event
              L8_3 = "migration"
              L9_3 = {}
              L10_3 = A0_2.exec_time
              if not L10_3 then
                L10_3 = A0_2
                L11_3 = L10_3
                L10_3 = L10_3.server_time
                L10_3 = L10_3(L11_3)
              end
              L9_3.created_at = L10_3
              L10_3 = A0_2.session_id
              L9_3.session_id = L10_3
              L10_3 = A0_2.user_id
              L9_3.uid = L10_3
              L10_3 = A0_2.model
              L10_3 = L10_3.user
              L10_3 = L10_3.team
              L10_3 = L10_3.level
              L9_3.user_level = L10_3
              L10_3 = A0_2._social_login_stat
              L10_3 = L10_3.social
              if L10_3 then
                L10_3 = L12_1.prefix
                if L10_3 then
                  goto lbl_252
                end
              end
              L10_3 = A0_2._social_login_stat
              L10_3 = L10_3.fb
              if L10_3 then
                L10_3 = "fb"
                if L10_3 then
                  goto lbl_252
                end
              end
              L10_3 = A0_2._social_login_stat
              L10_3 = L10_3.apple_auth
              if L10_3 then
                L10_3 = "apple_auth"
                if L10_3 then
                  goto lbl_252
                end
              end
              L10_3 = A0_2._social_login_stat
              L10_3 = L10_3.vk
              if L10_3 then
                L10_3 = "vk"
              end
              ::lbl_252::
              L9_3.social = L10_3
              L9_3.uid_old = L3_3
              L9_3.level_old = L4_3
              L6_3(L7_3, L8_3, L9_3)
              L6_3 = application
              L6_3 = L6_3.thread
              L6_3.Speed = 0
              L6_3 = L6_1.show
              L7_3 = {}
              L8_3 = TRSTR
              L8_3 = L8_3.restore_account_caption
              L7_3.caption = L8_3
              L8_3 = TRSTR
              L8_3 = L8_3.restore_account_text
              L7_3.text = L8_3
              L7_3.layer = "TutorialPopups"
              L8_3 = {}
              
              function L9_3()
                local L0_4, L1_4, L2_4
                L0_4 = A0_2
                L1_4 = L0_4
                L0_4 = L0_4.change_user_id
                L2_4 = L3_3
                L0_4(L1_4, L2_4)
                L0_4 = application
                L0_4 = L0_4.thread
                L0_4.Speed = 1
                L0_4 = application
                L0_4 = L0_4.app
                L1_4 = L0_4
                L0_4 = L0_4.Restart
                L0_4(L1_4)
              end
              
              L8_3.on = L9_3
              L7_3.ok = L8_3
              L6_3(L7_3)
          end
          else
            L6_3 = #L5_3
            if not (1 < L6_3) then
              goto lbl_440
            end
            L6_3 = require
            L7_3 = "alerts.select_account_modal"
            L6_3 = L6_3(L7_3)
            L7_3 = L5_3
            L6_3 = L6_3(L7_3)
            L8_3 = L6_3
            L7_3 = L6_3.show
            L7_3(L8_3)
            L8_3 = L6_3
            L7_3 = L6_3.wait_close
            L7_3(L8_3)
            L7_3 = L6_3.selected_user
            if L7_3 then
              L7_3 = L7_2
              if L7_3 then
                L7_3 = L7_2.id
                L8_3 = L6_3.selected_user
                L8_3 = L8_3.fb_id
                if L7_3 ~= L8_3 then
                  L7_3 = log
                  L7_3 = L7_3.info
                  L8_3 = "logout fb"
                  L9_3 = L7_2.id
                  L10_3 = L6_3.selected_user
                  L10_3 = L10_3.fb_id
                  L7_3(L8_3, L9_3, L10_3)
                  L7_3 = L12_1.logout
                  L8_3 = "fb"
                  L7_3(L8_3)
                end
              end
              L7_3 = L9_2
              if L7_3 then
                L7_3 = L9_2.id
                L8_3 = L6_3.selected_user
                L8_3 = L8_3.vk_id
                if L7_3 ~= L8_3 then
                  L7_3 = log
                  L7_3 = L7_3.info
                  L8_3 = "logout vk"
                  L9_3 = L9_2.id
                  L10_3 = L6_3.selected_user
                  L10_3 = L10_3.vk_id
                  L7_3(L8_3, L9_3, L10_3)
                  L7_3 = L12_1.logout
                  L8_3 = "vk"
                  L7_3(L8_3)
                end
              end
              L7_3 = L6_2
              if L7_3 then
                L7_3 = L6_2.id
                L8_3 = L6_3.selected_user
                L8_3 = L8_3.gc_id
                if L7_3 ~= L8_3 then
                  L7_3 = log
                  L7_3 = L7_3.info
                  L8_3 = "logout social"
                  L9_3 = L6_2.id
                  L10_3 = L6_3.selected_user
                  L10_3 = L10_3.gc_id
                  L7_3(L8_3, L9_3, L10_3)
                  L7_3 = L12_1.logout
                  L7_3()
                end
              end
              L7_3 = L8_2
              if L7_3 then
                L7_3 = L8_2
                L8_3 = L6_3.selected_user
                L8_3 = L8_3.apple_id
                if L7_3 ~= L8_3 then
                  L7_3 = log
                  L7_3 = L7_3.info
                  L8_3 = "logout social"
                  L9_3 = L8_2
                  L10_3 = L6_3.selected_user
                  L10_3 = L10_3.apple_id
                  L7_3(L8_3, L9_3, L10_3)
                  L7_3 = L12_1.logout
                  L8_3 = "apple"
                  L7_3(L8_3)
                end
              end
            end
            L7_3 = L6_3.accepted
            if not L7_3 then
              goto lbl_440
            end
            L7_3 = L6_3.selected_uid
            if not L7_3 then
              goto lbl_440
            end
            L7_3 = L6_3.selected_uid
            L8_3 = A0_2.user_id
            if L7_3 == L8_3 then
              goto lbl_440
            end
            L7_3 = application
            L7_3 = L7_3.collector
            L8_3 = L7_3
            L7_3 = L7_3.add_event
            L9_3 = "migration"
            L10_3 = {}
            L11_3 = A0_2.exec_time
            if not L11_3 then
              L11_3 = A0_2
              L12_3 = L11_3
              L11_3 = L11_3.server_time
              L11_3 = L11_3(L12_3)
            end
            L10_3.created_at = L11_3
            L11_3 = A0_2.session_id
            L10_3.session_id = L11_3
            L11_3 = A0_2.user_id
            L10_3.uid = L11_3
            L11_3 = A0_2.model
            L11_3 = L11_3.user
            L11_3 = L11_3.team
            L11_3 = L11_3.level
            L10_3.user_level = L11_3
            L11_3 = A0_2._social_login_stat
            L11_3 = L11_3.social
            if L11_3 then
              L11_3 = L12_1.prefix
              if L11_3 then
                goto lbl_417
              end
            end
            L11_3 = A0_2._social_login_stat
            L11_3 = L11_3.fb
            if L11_3 then
              L11_3 = "fb"
              if L11_3 then
                goto lbl_417
              end
            end
            L11_3 = A0_2._social_login_stat
            L11_3 = L11_3.vk
            if L11_3 then
              L11_3 = "vk"
              if L11_3 then
                goto lbl_417
              end
            end
            L11_3 = A0_2._social_login_stat
            L11_3 = L11_3.apple_auth
            if L11_3 then
              L11_3 = "apple_auth"
            end
            ::lbl_417::
            L10_3.social = L11_3
            L11_3 = L6_3.selected_uid
            L10_3.uid_old = L11_3
            L11_3 = L6_3.selected_user
            L11_3 = L11_3.level
            L10_3.level_old = L11_3
            L7_3(L8_3, L9_3, L10_3)
            L7_3 = A0_2
            L8_3 = L7_3
            L7_3 = L7_3.change_user_id
            L9_3 = L6_3.selected_uid
            L7_3(L8_3, L9_3)
            L7_3 = application
            L7_3 = L7_3.app
            L8_3 = L7_3
            L7_3 = L7_3.Restart
            L7_3(L8_3)
            return
          end
        end
    end
    else
      L3_3 = log
      L3_3 = L3_3.debug
      L4_3 = "send_social_status failed"
      L3_3(L4_3)
    end
    ::lbl_440::
  end
  
  L13_2(L14_2, L15_2)
end

L23_1._process_social_login = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.find
    L8_2 = A0_2._restored_payments
    
    function L9_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.product_id
      L2_3 = L6_2.product_id
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L7_2 = log
      L7_2 = L7_2.info
      L8_2 = "[iap]"
      L9_2 = "restored payment"
      L10_2 = L6_2.product_id
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2._restored_payments
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    else
      L7_2 = log
      L7_2 = L7_2.info
      L8_2 = "[iap]"
      L9_2 = "already wait restore payment"
      L10_2 = L6_2.product_id
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

L23_1.process_iap_restored = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = "set_push_token"
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_platform
    L0_3 = L0_3(L1_3)
    L1_3 = L3_1
    L2_3 = L1_3
    L1_3 = L1_3.exec_route
    L3_3 = "save_social_tokens"
    L4_3 = {}
    L5_3 = A0_2.user_id
    L4_3.uid = L5_3
    L4_3.platform = L0_3
    L5_3 = A1_2
    L4_3.token = L5_3
    L1_3, L2_3 = L1_3(L2_3, L3_3, L4_3)
    L3_3 = log
    L3_3 = L3_3.debug
    L4_3 = L1_3
    L5_3 = L2_3
    L3_3(L4_3, L5_3)
  end
  
  L2_2(L3_2, L4_2)
end

L23_1.set_push_token = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = application
  L1_2.hide_banned_names = false
  L1_2 = L12_1.platform
  if L1_2 == "mailru" or L1_2 == "od" or L1_2 == "vk" or L1_2 == "vk_fx" or L1_2 == "yandex" then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[names]"
    L4_2 = "enable hide name by social"
    L2_2(L3_2, L4_2)
    L2_2 = application
    L2_2.hide_banned_names = true
  else
    L2_2 = require
    L3_2 = "client.geo_ip"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.request_geo_ip
    
    function L4_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_3 or nil
      if A0_3 then
        L1_3 = A0_3.country
      end
      if L1_3 and L1_3 == "RU" then
        L2_3 = log
        L2_3 = L2_3.info
        L3_3 = "[names]"
        L4_3 = "enable hide name by ip"
        L2_3(L3_3, L4_3)
        L2_3 = application
        L2_3.hide_banned_names = true
      end
    end
    
    L3_2(L4_2)
  end
end

L23_1.check_hide_names = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = false
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "client_context:load_state"
  L3_2(L4_2)
  L3_2 = {}
  A0_2._social_login_stat = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.process_server_result
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.init_user_registered_on_portal
  L3_2(L4_2)
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "soclial login start"
  L3_2(L4_2)
  L3_2 = application
  L3_2 = L3_2.stat
  L3_2.context = A0_2
  L3_2 = A0_2.smartfox_config
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "client_context smartfox_config"
    L5_2 = L0_1.tostringf
    L6_2 = A0_2.smartfox_config
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L3_2 = A0_2.smartfox
    L4_2 = L3_2
    L3_2 = L3_2.connect
    L5_2 = A0_2.smartfox_config
    L3_2(L4_2, L5_2)
  else
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "client_context smartfox_config empty"
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.need_init_world
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L2_2 = true
    L4_2 = A0_2
    L3_2 = A0_2.execute
    L5_2 = L8_1.init
    L6_2 = {}
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    if L3_2 then
      L3_2 = L5_1
      L4_2 = L3_2
      L3_2 = L3_2.apply_tests
      L5_2 = A0_2.data_storage
      L3_2(L4_2, L5_2)
    end
  end
  L3_2 = require
  L4_2 = "client.utils"
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.process_delayed_actions
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  L4_2 = L8_1.login
  L5_2 = {}
  L6_2 = application
  L6_2 = L6_2.app
  L6_2 = L6_2.UTCOffset
  L5_2.tz = L6_2
  L6_2 = L3_2.get_device_region
  L6_2 = L6_2()
  L5_2.region = L6_2
  L6_2 = L15_1.language
  L5_2.locale = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.execute
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = L5_1
    L6_2 = L5_2
    L5_2 = L5_2.apply_tests
    L7_2 = A0_2.data_storage
    L5_2(L6_2, L7_2)
    L5_2 = L3_2.stat_state
    L6_2 = "user_state_basic"
    L5_2(L6_2)
    L5_2 = L3_2.stat_rewards
    L6_2 = L4_2.rewards
    L7_2 = {}
    L8_2 = "login"
    L7_2[1] = L8_2
    L5_2(L6_2, L7_2)
    L5_2 = L3_2.stat_pvp_cancel
    L6_2 = L4_2.pvp_cancel
    L7_2 = A0_2
    L5_2(L6_2, L7_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.check_hide_names
  L5_2(L6_2)
  L5_2 = A0_2.tutorial
  L6_2 = L5_2
  L5_2 = L5_2.is_line_complete
  L7_2 = "intro"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.send_event
  L8_2 = "app_start"
  L9_2 = {}
  L10_2 = application
  L10_2 = L10_2.app_start_seq
  L9_2.k1 = L10_2
  L10_2 = application
  L10_2 = L10_2.get_start_time
  L10_2 = L10_2()
  L9_2.count = L10_2
  L9_2.k2 = "login_start"
  L10_2 = L5_2 or L10_2
  if L5_2 then
    L10_2 = "ui"
  end
  L9_2.k3 = L10_2
  L10_2 = L12_1.prefix
  L9_2.type = L10_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L12_1.login_on_start
  L7_2 = L5_2
  L8_2 = A0_2
  L9_2 = A0_2.user_name
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = require
  L7_2 = "loader.version"
  L6_2 = L6_2(L7_2)
  L7_2 = L12_1.init_social_stat
  L8_2 = L6_2.host
  L8_2 = L8_2()
  L9_2 = "/"
  L10_2 = L6_2.static
  L10_2 = L10_2()
  L8_2 = L8_2 .. L9_2 .. L10_2
  L9_2 = A0_2.user_id
  L10_2 = A0_2.model
  L10_2 = L10_2.user
  L10_2 = L10_2.team
  L10_2 = L10_2.level
  if not L10_2 then
    L10_2 = 1
  end
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = application
  L7_2 = L7_2.app
  L8_2 = L7_2
  L7_2 = L7_2.GetInstallData
  L7_2 = L7_2(L8_2)
  if L7_2 ~= "" then
    L8_2 = json
    L8_2 = L8_2.decode
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = type
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if L9_2 == "table" then
        L9_2 = log
        L9_2 = L9_2.info
        L10_2 = "install data:"
        L11_2 = L0_1.tostringf
        L12_2 = L8_2
        L11_2, L12_2 = L11_2(L12_2)
        L9_2(L10_2, L11_2, L12_2)
        L9_2 = L8_2.referrer
        if L9_2 then
          L10_2 = A0_2
          L9_2 = A0_2.process_referrer
          L11_2 = L8_2.referrer
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
  L8_2 = application
  L8_2 = L8_2.app
  L9_2 = L8_2
  L8_2 = L8_2.ClearInstallData
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.process_deep_link
  L10_2 = false
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.smartfox_config
  if L8_2 then
    L8_2 = A0_2.smartfox
    L9_2 = L8_2
    L8_2 = L8_2.login
    L10_2 = A0_2.user_id
    L11_2 = A0_2.login_password
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = A0_2.global_chat
  L9_2 = L8_2
  L8_2 = L8_2.chat_init
  L10_2 = A0_2.smartfox_config
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.video_ad
  L9_2 = L8_2
  L8_2 = L8_2.setup
  L8_2(L9_2)
  L8_2 = A0_2.islands
  L9_2 = L8_2
  L8_2 = L8_2.load_state
  L8_2(L9_2)
  L8_2 = A0_2.tournament
  L9_2 = L8_2
  L8_2 = L8_2.on_state_loaded
  L8_2(L9_2)
  L8_2 = A0_2.clanwar
  L9_2 = L8_2
  L8_2 = L8_2.on_state_loaded
  L8_2(L9_2)
  if L2_2 then
    L9_2 = A0_2
    L8_2 = A0_2.get_platform
    L8_2 = L8_2(L9_2)
    if L8_2 == "fb" then
      L8_2 = application
      L8_2 = L8_2.stat
      L9_2 = L8_2
      L8_2 = L8_2.send_gtm_event
      L10_2 = {}
      L10_2.event = "BattleArena_Registration"
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

L23_1.load_state = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "loader.url"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.parseQuery
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.deep_link_action
    if L4_2 then
      L4_2 = application
      L4_2 = L4_2.process_deep_link
      L5_2 = L3_2.deep_link_action
      L4_2(L5_2)
    end
  end
end

L23_1.process_referrer = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1
  L2_2 = L1_2
  L1_2 = L1_2.get
  L3_2 = "get_top_v1"
  L4_2 = {}
  L5_2 = A0_2.user_id
  L4_2.uid = L5_2
  L5_2 = A0_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L5_2 = L5_2.rating
  L4_2.rating = L5_2
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)
  if L1_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L1_2
    return L3_2(L4_2)
  else
    L3_2 = nil
    L4_2 = L2_2
    return L3_2, L4_2
  end
end

L23_1.get_player_top = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1
  L2_2 = L1_2
  L1_2 = L1_2.get
  L3_2 = "get_top_v1"
  L4_2 = {}
  L5_2 = A0_2.user_id
  L4_2.uid = L5_2
  L5_2 = A0_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L5_2 = L5_2.rating
  L4_2.rating = L5_2
  L5_2 = A0_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_region
  L5_2 = L5_2(L6_2)
  L4_2.region = L5_2
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)
  if L1_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L1_2
    return L3_2(L4_2)
  else
    L3_2 = nil
    L4_2 = L2_2
    return L3_2, L4_2
  end
end

L23_1.get_player_local_top = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1
  L2_2 = L1_2
  L1_2 = L1_2.get
  L3_2 = "get_top_squads_v1"
  L4_2 = {}
  L5_2 = A0_2.user_id
  L4_2.uid = L5_2
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)
  if L1_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L1_2
    return L3_2(L4_2)
  else
    L3_2 = nil
    L4_2 = L2_2
    return L3_2, L4_2
  end
end

L23_1.get_squad_top = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1
  L2_2 = L1_2
  L1_2 = L1_2.get
  L3_2 = "get_squad_advertisements"
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L1_2
    return L3_2(L4_2)
  else
    L3_2 = nil
    L4_2 = L2_2
    return L3_2, L4_2
  end
end

L23_1.get_squad_advertisiments = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1
  L3_2 = L2_2
  L2_2 = L2_2.exec_route
  L4_2 = "get_user_info"
  L5_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L4_2 = L2_2.search_user
    return L4_2
  else
    L4_2 = nil
    L5_2 = L3_2
    return L4_2, L5_2
  end
end

L23_1.get_user_info = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1
  L3_2 = L2_2
  L2_2 = L2_2.exec_route
  L4_2 = "get_dungeons_top"
  L5_2 = {}
  L6_2 = A0_2.user_id
  L5_2.uid = L6_2
  L5_2.dungeon_level = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    return L2_2
  else
    L4_2 = nil
    L5_2 = L3_2
    return L4_2, L5_2
  end
end

L23_1.get_dungeons_top = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.exec_route
  L5_2 = "get_fortune_top"
  L6_2 = {}
  L7_2 = A0_2.user_id
  L6_2.uid = L7_2
  L6_2.season_id = A1_2
  L6_2.league = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = true
    L6_2 = L3_2
    return L5_2, L6_2
  else
    L5_2 = nil
    L6_2 = L4_2
    return L5_2, L6_2
  end
end

L23_1.get_fortune_top = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A0_2 then
    L1_2 = {}
    return L1_2
  end
  L1_2 = next
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = {}
    return L1_2
  end
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L6_2.id
    L7_2(L8_2, L9_2)
  end
  return L1_2
end

function L27_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2.data_storage
  L5_2 = L4_2
  L4_2 = L4_2.get_key
  L6_2 = "friends"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1
  L6_2 = L5_2
  L5_2 = L5_2.post
  L7_2 = "get_friends_top"
  L8_2 = {}
  L9_2 = A0_2.user_id
  L8_2.uid = L9_2
  L9_2 = L12_1.platform
  L8_2.platform = L9_2
  L9_2 = L26_1
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L8_2.friends = L9_2
  L9_2 = L26_1
  L10_2 = A2_2
  L9_2 = L9_2(L10_2)
  L8_2.fb_friends = L9_2
  L9_2 = next
  L10_2 = L4_2
  L9_2 = L9_2(L10_2)
  L9_2 = not L9_2
  L9_2 = L4_2 and L9_2
  L8_2.game_friends = L9_2
  L8_2.add_platform = A3_2
  L9_2 = true
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if L5_2 then
    L7_2 = json
    L7_2 = L7_2.decode
    L8_2 = L5_2
    return L7_2(L8_2)
  else
    L7_2 = nil
    L8_2 = L6_2
    return L7_2, L8_2
  end
end

L23_1.get_friends_top = L27_1

function L27_1(A0_2, A1_2, A2_2)
end

L23_1.on_error = L27_1

function L27_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2._time_shift_detected
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.server_time
    L3_2 = L3_2(L4_2)
  end
  A0_2.exec_time = L3_2
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "#### exec command #####"
  L5_2 = A1_2.name
  L6_2 = A0_2.exec_time
  L7_2 = L0_1.tostringf
  L8_2 = A1_2.args
  L7_2, L8_2 = L7_2(L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = L23_1.baseclass
  L3_2 = L3_2.execute
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.process_command_success
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L23_1._execute_impl = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.execute_drop
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.free
    L3_2(L4_2)
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L23_1.execute = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.on_command_begin
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2._execute_impl
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = A0_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.on_command_end
    L5_2 = A1_2
    L6_2 = L2_2
    return L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = nil
  return L3_2
end

L23_1.execute_drop = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.stat_events
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A1_2.stat_events
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = application
      L7_2 = L7_2.stat
      L8_2 = L7_2
      L7_2 = L7_2.send_event
      L9_2 = L6_2.event
      L10_2 = L6_2.mechanics
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L2_2 = A1_2.stat_errors
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A1_2.stat_errors
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = application
      L7_2 = L7_2.stat
      L8_2 = L7_2
      L7_2 = L7_2.report_error
      L9_2 = L6_2.name
      L10_2 = L6_2.reason
      L11_2 = L6_2.bt
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  end
end

L23_1.process_command_success = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = string
  L1_2 = L1_2.match
  L2_2 = A0_2
  L3_2 = "^%[string \"([^\"]*)\"%]:(%d+): (.*)"
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L4_2 = string
    L4_2 = L4_2.match
    L5_2 = A0_2
    L6_2 = "^(.*):(%d+): (.*)"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2 = L6_2
    L2_2 = L5_2
    L1_2 = L4_2
  end
  L4_2 = L1_2
  L5_2 = L2_2
  L6_2 = L3_2
  return L4_2, L5_2, L6_2
end

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "failed execute "
  L5_2 = A1_2.name
  L6_2 = ": "
  L7_2 = L0_1.tostringf
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L3_2(L4_2)
  L3_2 = ""
  L4_2 = type
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "table" then
    L4_2 = A2_2.error
    if L4_2 == "network" then
      L4_2 = TRSTR
      L3_2 = L4_2["error.network"]
    end
  end
  L4_2 = L6_1.show
  L5_2 = {}
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2.failed_exec_cmd_format
  L9_2 = A1_2.name
  L7_2.name = L9_2
  L7_2.err = L3_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.text = L6_2
  L4_2(L5_2)
  L4_2 = "failed"
  L5_2 = "unknown"
  L6_2 = ""
  L7_2 = type
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  if L7_2 == "table" then
    L7_2 = A2_2.code
    if L7_2 then
      L4_2 = A2_2.code
    end
  end
  L7_2 = type
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  if L7_2 == "table" then
    L7_2 = A2_2.text
    if L7_2 then
      L5_2 = A2_2.text
    end
  end
  L7_2 = type
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  if L7_2 == "table" then
    L7_2 = A2_2.backtrace
    if L7_2 then
      L6_2 = A2_2.backtrace
    end
  end
  L7_2 = application
  L7_2 = L7_2.stat
  L8_2 = L7_2
  L7_2 = L7_2.report_error
  L9_2 = "command_"
  L10_2 = A1_2.name
  L11_2 = "_"
  L12_2 = L4_2
  L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
  L10_2 = L5_2
  L11_2 = application
  L11_2 = L11_2.parse_backtrace
  L12_2 = L6_2
  L11_2, L12_2 = L11_2(L12_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
end

L23_1.report_error = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  if A2_2 ~= "" then
    L3_2 = A0_2._next_command_sn
    L4_2 = A0_2._next_command_sn
    L4_2 = L4_2 + 1
    A0_2._next_command_sn = L4_2
  end
  L4_2 = A1_2.guild_changes
  if L4_2 and L4_2 == "" then
    L4_2 = nil
  end
  A1_2.sn = L3_2
  L5_2 = A0_2.command_queue
  L6_2 = L5_2
  L5_2 = L5_2.add_command
  L7_2 = {}
  L8_2 = A1_2.name
  L7_2.cmd = L8_2
  L8_2 = A1_2.args
  L7_2.params = L8_2
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = A0_2.exec_time
  L8_2 = L8_2(L9_2)
  L7_2.at = L8_2
  L7_2.changes = A2_2
  L7_2.guild_changes = L4_2
  L8_2 = A1_2.action_id
  if not L8_2 then
    L8_2 = 0
  end
  L7_2.action_id = L8_2
  L7_2.sn = L3_2
  L8_2 = A1_2.squad_world_id
  L7_2.squad_world_id = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.args
  L5_2 = L5_2.force_reload_guild_world
  if L5_2 then
    A0_2.force_reload_guild_world = true
  end
  L5_2 = A0_2.available
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A2_2
  L8_2 = A1_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.autostart
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A0_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.checkers_queue
  L6_2 = L5_2
  L5_2 = L5_2.process
  L7_2 = A0_2
  L8_2 = A1_2.events
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.short_offers
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A1_2.events
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.bastion
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A1_2.events
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.equality_arena
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.titans_pve
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.festive_controller
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.depths_chaos_event_controller
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.hero_event
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.depths_chaos
  L6_2 = L5_2
  L5_2 = L5_2.process_cmd_result
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = L17_1.current_scene
  if L5_2 then
    L5_2 = L17_1.current_scene
    L6_2 = L5_2
    L5_2 = L5_2.process_events
    L7_2 = A1_2.events
    if not L7_2 then
      L7_2 = {}
    end
    L5_2(L6_2, L7_2)
  end
  L5_2 = A0_2.tutorial
  L6_2 = L5_2
  L5_2 = L5_2.on_ctx_changed
  L5_2(L6_2)
  L5_2 = string
  L5_2 = L5_2.find
  L6_2 = A2_2
  L7_2 = "actions/guild_chest/souls"
  L8_2 = 1
  L9_2 = true
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if L5_2 then
    L5_2 = A0_2.smartfox
    L6_2 = L5_2
    L5_2 = L5_2.set_user_variables
    L7_2 = {}
    L8_2 = A0_2.model
    L8_2 = L8_2.actions
    L8_2 = L8_2.guild_chest
    L8_2 = L8_2.souls
    L7_2.guild_chest_souls = L8_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = string
  L5_2 = L5_2.find
  L6_2 = A2_2
  L7_2 = "user/team/level=2"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "found levelup, check social"
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2._process_social_login
    L5_2(L6_2)
  end
  L5_2 = string
  L5_2 = L5_2.find
  L6_2 = A2_2
  L7_2 = "user/team/level"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A0_2.smartfox
    L6_2 = L5_2
    L5_2 = L5_2.set_user_variables
    L7_2 = {}
    L8_2 = A0_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.team
    L8_2 = L8_2.level
    L7_2.level = L8_2
    L5_2(L6_2, L7_2)
  end
end

L23_1.append_result = L28_1

function L28_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2.command_queue
  L6_2 = L5_2
  L5_2 = L5_2.exec_server_command
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  
  function L10_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.process_server_result
    L3_3 = A0_3
    L4_3 = A4_2
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.process_delayed_actions
    L1_3(L2_3)
  end
  
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L7_2 = L5_2
  L8_2 = L6_2
  return L7_2, L8_2
end

L23_1.exec_server_command = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.command_queue
  L3_2 = L2_2
  L2_2 = L2_2.force_commit
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L23_1.force_commit = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.exec_server_command
  L5_2 = nil
  L6_2 = nil
  L7_2 = A1_2
  L8_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L23_1.sync_commit = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.checkers_queue
  L4_2 = L3_2
  L3_2 = L3_2.lock
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.execute
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.sync_command_commit
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2.checkers_queue
  L6_2 = L5_2
  L5_2 = L5_2.unlock
  L5_2(L6_2)
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L23_1.exec_sync_command = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.sync_commit
  L5_2 = nil
  L6_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 or not L4_2 then
    L5_2 = false
    L6_2 = L4_2
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.process_server_response
  L7_2 = A1_2
  L8_2 = L3_2
  L9_2 = L4_2
  return L5_2(L6_2, L7_2, L8_2, L9_2)
end

L23_1.sync_command_commit = L28_1

function L28_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not A2_2 or not A3_2 then
    L4_2 = false
    L5_2 = A3_2
    return L4_2, L5_2
  end
  L4_2 = A3_2.system
  if L4_2 then
    L4_2 = A3_2.system
    L4_2 = L4_2.errors
    if L4_2 then
      L4_2 = A3_2.system
      L4_2 = L4_2.errors
      L5_2 = A3_2.system
      L5_2 = L5_2.errors
      L5_2 = #L5_2
      L4_2 = L4_2[L5_2]
      if L4_2 then
        L5_2 = type
        L6_2 = L4_2
        L5_2 = L5_2(L6_2)
        if L5_2 == "table" then
          L5_2 = L4_2.command_name
          if L5_2 then
            L5_2 = L4_2.command_name
            L6_2 = A1_2.name
            if L5_2 == L6_2 then
              L4_2.is_server_err = true
              L5_2 = false
              L6_2 = L4_2
              return L5_2, L6_2
            end
          end
          L5_2 = L4_2.action
          if L5_2 then
            L5_2 = L4_2.action
            L5_2 = L5_2.cmd
            L6_2 = A1_2.name
            if L5_2 == L6_2 then
              L4_2.is_server_err = true
              L5_2 = false
              L6_2 = L4_2
              return L5_2, L6_2
            end
          end
        end
      end
      L5_2 = A1_2.sn
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.debug
        L6_2 = "[sync]"
        L7_2 = "process errors for cmd with sn"
        L8_2 = A1_2.sn
        L5_2(L6_2, L7_2, L8_2)
        L5_2 = ipairs
        L6_2 = A3_2.system
        L6_2 = L6_2.errors
        L5_2, L6_2, L7_2 = L5_2(L6_2)
        for L8_2, L9_2 in L5_2, L6_2, L7_2 do
          L10_2 = type
          L11_2 = L9_2
          L10_2 = L10_2(L11_2)
          if L10_2 == "table" then
            L10_2 = L9_2.action
            if L10_2 then
              L10_2 = L9_2.action
              L10_2 = L10_2.sn
              if L10_2 then
                L10_2 = L9_2.action
                L10_2 = L10_2.sn
                L11_2 = A1_2.sn
                if L10_2 == L11_2 then
                  L9_2.is_server_err = true
                  L10_2 = false
                  L11_2 = L9_2
                  return L10_2, L11_2
                end
            end
            else
              L10_2 = A1_2.name
              if L10_2 == "donate" then
                L10_2 = L9_2.message_code
                if L10_2 then
                  L10_2 = L9_2.message_code
                  if L10_2 == "verification_failed" then
                    L10_2 = log
                    L10_2 = L10_2.debug
                    L11_2 = "[sync]"
                    L12_2 = "found donate error"
                    L10_2(L11_2, L12_2)
                    L10_2 = L9_2.err
                    if L10_2 then
                      L10_2 = type
                      L11_2 = L9_2.err
                      L10_2 = L10_2(L11_2)
                      if L10_2 == "string" then
                        L10_2 = string
                        L10_2 = L10_2.find
                        L11_2 = L9_2.err
                        L12_2 = "no_transaction"
                        L10_2 = L10_2(L11_2, L12_2)
                        if L10_2 then
                          L10_2 = L13_1
                          L11_2 = L10_2
                          L10_2 = L10_2.restore_payments
                          L10_2(L11_2)
                        end
                      end
                    end
                    L9_2.is_server_err = true
                    L10_2 = false
                    L11_2 = L9_2
                    return L10_2, L11_2
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L4_2 = true
  L5_2 = A3_2
  return L4_2, L5_2
end

L23_1.process_server_response = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ""
  L4_2 = type
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "string" then
    L3_2 = A1_2
  else
    L4_2 = type
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    if L4_2 == "table" then
      L4_2 = A1_2.error
      if L4_2 then
        L4_2 = type
        L5_2 = A1_2.error
        L4_2 = L4_2(L5_2)
        if L4_2 == "string" then
          L4_2 = A1_2.error
          if L4_2 == "network" then
            L4_2 = TRSTR
            L3_2 = L4_2.failed_commit_format
        end
      end
      else
        L4_2 = A1_2.code
        if L4_2 then
          L4_2 = A1_2.code
          if L4_2 == "throw" then
            L4_2 = A1_2.text
            if L4_2 then
              L3_2 = A1_2.text
          end
        end
        else
          L4_2 = A1_2.message_code
          if L4_2 then
            L4_2 = TRSTR
            L5_2 = "server.error."
            L6_2 = A1_2.message_code
            L5_2 = L5_2 .. L6_2
            L3_2 = L4_2[L5_2]
          end
        end
      end
    end
  end
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L7_2 = assert
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2[L7_2]
  L5_2.error = L3_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  return L4_2
end

L23_1.format_error_message = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.execute_drop
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if A2_2 then
    L4_2 = A2_2
    L5_2 = L3_2
    L4_2(L5_2)
  end
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.sync_commit
  L6_2 = nil
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 or not L5_2 then
    L6_2 = false
    L7_2 = L5_2
    return L6_2, L7_2
  end
  L6_2 = L5_2.system
  if L6_2 then
    L6_2 = L5_2.system
    L6_2 = L6_2.errors
    if L6_2 then
      L6_2 = L5_2.system
      L6_2 = L6_2.errors
      L7_2 = L5_2.system
      L7_2 = L7_2.errors
      L7_2 = #L7_2
      L6_2 = L6_2[L7_2]
      if L6_2 then
        L7_2 = L6_2.command_name
        if L7_2 then
          L7_2 = L6_2.command_name
          L8_2 = A1_2.name
          if L7_2 == L8_2 then
            L7_2 = false
            L8_2 = L6_2
            return L7_2, L8_2
          end
        end
      end
    end
  end
  return L3_2
end

L23_1.exec_drop_sync_command = L28_1
L28_1 = {}

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.Restart
  L1_2(L2_2)
end

L28_1.restart = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = next
  L2_2 = A0_2._pending_popups
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._pending_popups
    L1_2 = L1_2[1]
    L2_2 = table
    L2_2 = L2_2.remove
    L3_2 = A0_2._pending_popups
    L4_2 = 1
    L2_2(L3_2, L4_2)
    L2_2 = nil
    L3_2 = nil
    L4_2 = L1_2.buttons
    L4_2 = L4_2[1]
    if L4_2 then
      L4_2 = TRSTR
      L5_2 = L1_2.buttons
      L5_2 = L5_2[1]
      L5_2 = L5_2.text
      L3_2 = L4_2[L5_2]
      L4_2 = L1_2.buttons
      L4_2 = L4_2[1]
      L4_2 = L4_2.action
      L2_2 = L4_2 or L2_2
      if L4_2 then
        L4_2 = L1_2.buttons
        L4_2 = L4_2[1]
        L4_2 = L4_2.action
        L2_2 = L28_1[L4_2]
      end
    end
    L4_2 = L1_2.popup_type
    if L4_2 == "gdpr_delete_scheduled" then
      L4_2 = application
      L4_2 = L4_2.app
      L5_2 = L4_2
      L4_2 = L4_2.Restart
      L4_2(L5_2)
    end
    L4_2 = L6_1.show_and_wait
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = L1_2.title
    if not L7_2 then
      L7_2 = "info"
    end
    L6_2 = L6_2[L7_2]
    L5_2.caption = L6_2
    L6_2 = TRSTR
    L7_2 = L1_2.description
    L6_2 = L6_2[L7_2]
    L5_2.text = L6_2
    L6_2 = L1_2.no_close
    L6_2 = not L6_2
    L5_2.with_close = L6_2
    L5_2.layer = "SystemModal"
    L6_2 = L3_2 or L6_2
    if L3_2 then
      L6_2 = {}
      L6_2.text = L3_2
    end
    L5_2.ok = L6_2
    L4_2 = L4_2(L5_2)
    if L4_2 == "ok" and L2_2 then
      L4_2 = L2_2
      L4_2()
    end
  end
end

L23_1.process_pending_popups = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.command_queue
  L2_2 = L1_2
  L1_2 = L1_2.process
  L3_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L3_2 = require
    L4_2 = "ui.scene_manager"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.set_offline
    L5_2 = true
    L3_2(L4_2, L5_2)
  elseif L2_2 then
    L3_2 = require
    L4_2 = "ui.scene_manager"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.set_offline
    L5_2 = false
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.process_server_result
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.process_delayed_actions
    L3_2(L4_2)
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L23_1.process_commands = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2._restored_payments
  L1_2 = L1_2[1]
  if L1_2 then
    L2_2 = table
    L2_2 = L2_2.remove
    L3_2 = A0_2._restored_payments
    L4_2 = 1
    L2_2(L3_2, L4_2)
    L2_2 = "[iap]"
    L3_2 = L13_1
    L4_2 = json
    L4_2 = L4_2.decode
    L5_2 = L1_2.transaction
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L4_2.type
      if L5_2 then
        L5_2 = L4_2.type
        if L5_2 == "CREDIT" then
          L2_2 = "[iap_credits]"
          L3_2 = L14_1
        end
      end
    end
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = L2_2
    L7_2 = "process restored payment"
    L8_2 = L1_2.product_id
    L9_2 = L4_2.type
    L11_2 = L3_2
    L10_2 = L3_2.get_transaction_id
    L12_2 = L1_2.transaction
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2, L12_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L6_2 = L3_2
    L5_2 = L3_2.get_transaction_data
    L7_2 = L1_2.product_id
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L7_2 = L1_2.transaction
      if L7_2 then
        L7_2 = L3_1
        L8_2 = L7_2
        L7_2 = L7_2.exec_route
        L9_2 = "get_transaction_status"
        L10_2 = {}
        L11_2 = A0_2.user_id
        L10_2.user_id = L11_2
        L11_2 = L6_2.type
        L10_2.type = L11_2
        L11_2 = L6_2.sandbox
        L10_2.sandbox = L11_2
        L12_2 = A0_2
        L11_2 = A0_2.get_platform
        L11_2 = L11_2(L12_2)
        L10_2.platform = L11_2
        L11_2 = L5_2.id
        L10_2.product_id = L11_2
        L11_2 = L1_2.transaction
        L10_2.transaction = L11_2
        L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
        if L7_2 then
          L9_2 = L7_2.status
          if L9_2 then
            goto lbl_81
          end
        end
        L9_2 = log
        L9_2 = L9_2.error
        L10_2 = L2_2
        L11_2 = "failed exec route"
        L12_2 = L0_1.tostring
        L13_2 = L8_2
        L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L12_2(L13_2)
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A0_2._restored_payments
        L11_2 = L1_2
        L9_2(L10_2, L11_2)
        do return end
        ::lbl_81::
        L9_2 = log
        L9_2 = L9_2.info
        L10_2 = L2_2
        L11_2 = "status"
        L12_2 = L7_2.status
        L13_2 = L0_1.tostring
        L14_2 = L7_2
        L13_2, L14_2, L15_2, L16_2, L17_2 = L13_2(L14_2)
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        L9_2 = L7_2.status
        if L9_2 == "processed" then
          L10_2 = L3_2
          L9_2 = L3_2.confirm_purchase
          L11_2 = L1_2.transaction
          L12_2 = true
          L9_2(L10_2, L11_2, L12_2)
        else
          L9_2 = L7_2.status
          if L9_2 == "error" then
            L10_2 = L3_2
            L9_2 = L3_2.confirm_purchase
            L11_2 = L1_2.transaction
            L12_2 = false
            L9_2(L10_2, L11_2, L12_2)
          else
            L9_2 = L7_2.status
            if L9_2 == "unknown" then
              L10_2 = A0_2
              L9_2 = A0_2.get_purchased_time
              L11_2 = L1_2.transaction
              L9_2 = L9_2(L10_2, L11_2)
              L10_2 = L8_1.donate
              L11_2 = {}
              L12_2 = L5_2.id
              L11_2.product_id = L12_2
              L12_2 = L6_2.type
              L11_2.type = L12_2
              L12_2 = L6_2.sandbox
              L11_2.sandbox = L12_2
              L12_2 = L1_2.transaction
              L11_2.transaction = L12_2
              L12_2 = L6_2.currency
              L11_2.currency = L12_2
              L12_2 = L6_2.currency_amount
              L11_2.currency_amount = L12_2
              L11_2.purchased_at = L9_2
              L10_2 = L10_2(L11_2)
              L12_2 = A0_2
              L11_2 = A0_2.execute
              L13_2 = L10_2
              L11_2(L12_2, L13_2)
            else
              L9_2 = application
              L9_2 = L9_2.stat
              L10_2 = L9_2
              L9_2 = L9_2.report_error
              L11_2 = L7_2.status
              L12_2 = "process_restored_transactions"
              L13_2 = {}
              L14_2 = {}
              L15_2 = "iap"
              L16_2 = 0
              L17_2 = "process_restored_transactions"
              L14_2[1] = L15_2
              L14_2[2] = L16_2
              L14_2[3] = L17_2
              L13_2[1] = L14_2
              L9_2(L10_2, L11_2, L12_2, L13_2)
            end
          end
        end
    end
    else
      L7_2 = log
      L7_2 = L7_2.error
      L8_2 = L2_2
      L9_2 = "not found"
      L10_2 = "\""
      L11_2 = L1_2.product_id
      L12_2 = "\""
      L10_2 = L10_2 .. L11_2 .. L12_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

L23_1.process_restored_transactions = L29_1

function L29_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L6_1.show_and_wait
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2.restore_account_caption
  L2_2.caption = L3_2
  L3_2 = TRSTR
  L3_2 = L3_2.time_shift_message
  L2_2.text = L3_2
  L2_2.with_close = false
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["settings.reboot"]
  L3_2.text = L4_2
  L2_2.ok = L3_2
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.Restart
  L1_2(L2_2)
  while true do
    L1_2 = L0_1.pause
    L2_2 = 10
    L1_2(L2_2)
  end
end

L23_1.time_shift_detected = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.last_server_time
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.last_server_time
    L2_2 = L2_2 / 1000
    L3_2 = L24_1
    L3_2 = L2_2 - L3_2
    if not (L1_2 < L3_2) then
      L3_2 = L24_1
      L3_2 = L2_2 + L3_2
      if not (L1_2 > L3_2) then
        goto lbl_17
      end
    end
    A0_2._time_shift_detected = true
  end
  ::lbl_17::
end

L23_1.check_time_shift = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.data_storage
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.process_commands
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_pending_popups
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_check_server_update
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_time_shift
  L1_2(L2_2)
  L1_2 = A0_2._time_shift_detected
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.time_shift_detected
    L1_2(L2_2)
  end
  L1_2 = A0_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.check
  L1_2(L2_2)
  L1_2 = A0_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_active
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2.tutorial
    L2_2 = L1_2
    L1_2 = L1_2.is_line_complete
    L3_2 = "intro"
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = A0_2.checkers_queue
      L2_2 = L1_2
      L1_2 = L1_2.present
      L1_2(L2_2)
      L2_2 = A0_2
      L1_2 = A0_2.is_canvas
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2.canvas_notifications
        L2_2 = L1_2
        L1_2 = L1_2.process
        L3_2 = A0_2
        L5_2 = A0_2
        L4_2 = A0_2.server_time
        L4_2, L5_2 = L4_2(L5_2)
        L1_2(L2_2, L3_2, L4_2, L5_2)
      end
    end
  end
  L1_2 = A0_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.process
  L1_2(L2_2)
  L1_2 = A0_2.autostart
  L2_2 = L1_2
  L1_2 = L1_2.process
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.tournament
  L2_2 = L1_2
  L1_2 = L1_2.process
  L1_2(L2_2)
  L1_2 = A0_2.bastion
  L2_2 = L1_2
  L1_2 = L1_2.process
  L1_2(L2_2)
  L1_2 = A0_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.process
  L1_2(L2_2)
  L1_2 = A0_2.server_frames_storage
  L2_2 = L1_2
  L1_2 = L1_2.process
  L1_2(L2_2)
  L1_2 = A0_2.short_offers
  L2_2 = L1_2
  L1_2 = L1_2.process
  L1_2(L2_2)
  L1_2 = A0_2.guild_boss
  L2_2 = L1_2
  L1_2 = L1_2.process
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_deep_link
  L3_2 = true
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_restored_transactions
  L1_2(L2_2)
  L1_2 = A0_2.force_reload_guild_world
  if L1_2 then
    A0_2.force_reload_guild_world = nil
    L1_2 = A0_2.guild
    L2_2 = L1_2
    L1_2 = L1_2.update_guild_cache
    L1_2(L2_2)
  end
  L1_2 = A0_2.smartfox
  L2_2 = L1_2
  L1_2 = L1_2.is_kicked
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._last_check_kicked_at
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.server_time
      L1_2 = L1_2(L2_2)
      L2_2 = A0_2._last_check_kicked_at
      L1_2 = L1_2 - L2_2
      if not (20 < L1_2) then
        goto lbl_116
      end
    end
    L2_2 = A0_2
    L1_2 = A0_2.server_time
    L1_2 = L1_2(L2_2)
    A0_2._last_check_kicked_at = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.force_commit
    L3_2 = true
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2.process_commands
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = next
      L2_2 = A0_2._pending_popups
      L1_2 = L1_2(L2_2)
      if not L1_2 then
        L1_2 = A0_2.smartfox
        L2_2 = L1_2
        L1_2 = L1_2.reset_kick
        L1_2(L2_2)
        L2_2 = A0_2
        L1_2 = A0_2.connect_smartfox
        L1_2(L2_2)
      end
    end
  end
  ::lbl_116::
  L1_2 = A0_2.friends_request
  if L1_2 then
    L1_2 = A0_2.friends_request
    L2_2 = L1_2
    L1_2 = L1_2.update
    L1_2(L2_2)
    L1_2 = A0_2.friends_request
    L2_2 = L1_2
    L1_2 = L1_2.is_complete
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2.friends_request
      L2_2 = L1_2
      L1_2 = L1_2.result
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L2_2 = next
        L3_2 = L1_2
        L2_2 = L2_2(L3_2)
        if L2_2 then
          L3_2 = A0_2
          L2_2 = A0_2.process_social_friends
          L4_2 = L1_2
          L2_2(L3_2, L4_2)
        end
      end
      A0_2.friends_request = nil
    end
  end
end

L23_1.process = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  while true do
    L2_2 = A0_2.checkers_queue
    L3_2 = L2_2
    L2_2 = L2_2.force
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      break
    end
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "checker forced"
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L23_1.force_checker = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.checkers_queue
  L3_2 = L2_2
  L2_2 = L2_2.get_checker
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L23_1.get_checker = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A0_2.user_id
  L2_2.user_uid = L3_2
  L3_2 = L3_1.server
  L2_2.server = L3_2
  L3_2 = A0_2.command_queue
  L4_2 = L3_2
  L3_2 = L3_2.save
  L3_2 = L3_2(L4_2)
  L2_2.data = L3_2
  L3_2 = application
  L3_2 = L3_2.store_commands
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = A0_2.islands
  L4_2 = L3_2
  L3_2 = L3_2.store_state
  L3_2(L4_2)
  if A1_2 then
    L3_2 = A0_2.smartfox
    if L3_2 then
      L3_2 = A0_2.smartfox
      L4_2 = L3_2
      L3_2 = L3_2.disconnect
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2.short_offers
  L4_2 = L3_2
  L3_2 = L3_2.on_app_deactivated
  L3_2(L4_2)
  L3_2 = application
  L3_2 = L3_2.app
  L4_2 = L3_2
  L3_2 = L3_2.CallExtension
  L5_2 = "game_stopped"
  L3_2(L4_2, L5_2)
end

L23_1.on_app_deactivated = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.smartfox
  L2_2 = L1_2
  L1_2 = L1_2.connect
  L3_2 = A0_2.smartfox_config
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.smartfox
  L2_2 = L1_2
  L1_2 = L1_2.login
  L3_2 = A0_2.user_id
  L4_2 = A0_2.login_password
  L1_2(L2_2, L3_2, L4_2)
end

L23_1.connect_smartfox = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.check_time_shift
  L1_2(L2_2)
  L1_2 = A0_2.smartfox
  if L1_2 then
    L1_2 = A0_2.user_id
    if L1_2 then
      L1_2 = A0_2.login_password
      if L1_2 then
        L1_2 = A0_2.smartfox_config
        if L1_2 then
          L2_2 = A0_2
          L1_2 = A0_2.connect_smartfox
          L1_2(L2_2)
        end
      end
    end
  end
  L1_2 = L12_1.reconnect
  L1_2()
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.CallExtension
  L3_2 = "game_started"
  L1_2(L2_2, L3_2)
  L1_2 = L13_1
  L2_2 = L1_2
  L1_2 = L1_2.on_response
  L3_2 = "on_app_activated"
  L1_2(L2_2, L3_2)
end

L23_1.on_app_activated = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[ctx]"
  L4_2 = "on_global_make_sync_to_server"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.force_commit
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L23_1.on_global_make_sync_to_server = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = application
  L2_2 = L2_2.profile
  L2_2 = L2_2.deep_link_action
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "deep_link_action:"
    L4_2 = L0_1.tostringf
    L5_2 = application
    L5_2 = L5_2.profile
    L5_2 = L5_2.deep_link_action
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    
    function L2_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = application
      L1_3 = L1_3.stat
      L2_3 = L1_3
      L1_3 = L1_3.send_event
      L3_3 = "invite"
      L4_3 = {}
      L4_3.k1 = "send"
      L4_3.k2 = A0_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L3_2 = application
    L3_2 = L3_2.profile
    L3_2 = L3_2.deep_link_action
    L3_2 = L3_2.cmd
    if L3_2 == "guild_invite" then
      L3_2 = application
      L3_2 = L3_2.profile
      L3_2 = L3_2.deep_link_action
      L5_2 = A0_2
      L4_2 = A0_2.execute
      L6_2 = L8_1.create_message
      L7_2 = {}
      L8_2 = L3_2.sender
      L8_2 = L8_2.name
      L7_2.sender = L8_2
      L8_2 = L3_2.sender
      L8_2 = L8_2.uid
      L7_2.sender_id = L8_2
      L7_2.title = "guild.mail.invite.title"
      L7_2.text = "guild.mail.invite.text"
      L7_2.accept_action = "view_squad"
      L8_2 = {}
      L9_2 = L3_2.sender
      L9_2 = L9_2.name
      L8_2.sender = L9_2
      L9_2 = L3_2.sender
      L9_2 = L9_2.uid
      L8_2.sender_uid = L9_2
      L9_2 = L3_2.guild
      L9_2 = L9_2.name
      L8_2.squad_name = L9_2
      L9_2 = L3_2.guild
      L9_2 = L9_2.id
      L8_2.squad_id = L9_2
      L7_2.text_params = L8_2
      L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
      L4_2 = L2_2
      L5_2 = L3_2.cmd
      L4_2(L5_2)
    else
      L3_2 = application
      L3_2 = L3_2.profile
      L3_2 = L3_2.deep_link_action
      L3_2 = L3_2.cmd
      if L3_2 == "friend_invite" then
        L3_2 = application
        L3_2 = L3_2.profile
        L3_2 = L3_2.deep_link_action
        L4_2 = L3_2.sender
        if L4_2 then
          L4_2 = L3_2.sender
          L4_2 = L4_2.uid
          if L4_2 then
            L4_2 = L3_2.sender
            L4_2 = L4_2.uid
            L5_2 = A0_2.user_id
            if L4_2 ~= L5_2 then
              L5_2 = A0_2
              L4_2 = A0_2.execute
              L6_2 = L8_1.friends_add
              L7_2 = {}
              L8_2 = L3_2.sender
              L8_2 = L8_2.uid
              L7_2.friend_uid = L8_2
              L7_2.reply = false
              L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
              L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
              L4_2 = L2_2
              L5_2 = L3_2.cmd
              L4_2(L5_2)
            end
          end
        end
        L5_2 = A0_2
        L4_2 = A0_2.force_commit
        L6_2 = false
        L4_2(L5_2, L6_2)
      else
        L3_2 = application
        L3_2 = L3_2.profile
        L3_2 = L3_2.deep_link_action
        L3_2 = L3_2.cmd
        if L3_2 == "return_reward" then
          L3_2 = application
          L3_2 = L3_2.profile
          L5_2 = A0_2
          L4_2 = A0_2.server_time
          L4_2 = L4_2(L5_2)
          L3_2.return_reward = L4_2
          L3_2 = A0_2.autostart
          L4_2 = L3_2
          L3_2 = L3_2.reset_tick
          L3_2(L4_2)
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.profile
    L3_2.deep_link_action = nil
  else
    L2_2 = application
    L2_2 = L2_2.profile
    L2_2 = L2_2.deep_link_key
    if L2_2 and A1_2 then
      L2_2 = L3_1
      L3_2 = L2_2
      L2_2 = L2_2.exec_route
      L4_2 = "expand_shortlink"
      L5_2 = {}
      L6_2 = application
      L6_2 = L6_2.profile
      L6_2 = L6_2.deep_link_key
      L5_2.key = L6_2
      L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
      if L2_2 then
        L4_2 = L2_2.shortlink_data
        if L4_2 then
          L4_2 = type
          L5_2 = L2_2.shortlink_data
          L4_2 = L4_2(L5_2)
          if L4_2 == "table" then
            L4_2 = application
            L4_2 = L4_2.profile
            L5_2 = L2_2.shortlink_data
            L4_2.deep_link_action = L5_2
            L4_2 = log
            L4_2 = L4_2.info
            L5_2 = "expanded_shortlink"
            L6_2 = L0_1.tostring
            L7_2 = L2_2.shortlink_data
            L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
            L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
        end
      end
      else
        L4_2 = log
        L4_2 = L4_2.error
        L5_2 = "failed expand shortlink:"
        L6_2 = L0_1.tostring
        L7_2 = L2_2
        L6_2 = L6_2(L7_2)
        L7_2 = L0_1.tostring
        L8_2 = L3_2
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
      end
      L4_2 = application
      L4_2 = L4_2.profile
      L4_2.deep_link_key = nil
    end
  end
end

L23_1.process_deep_link = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.smartfox
  L3_2 = L2_2
  L2_2 = L2_2.set_user_variables
  L4_2 = {}
  L5_2 = A1_2.name
  L4_2.squad_name = L5_2
  L5_2 = A0_2.guild
  L5_2 = L5_2.id
  L4_2.squad_id = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.autostart
  L3_2 = L2_2
  L2_2 = L2_2.process_guild_info
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L23_1.process_guild_info = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = {}
    L0_3.cmd = "get_avg_level_rating"
    L1_3 = {}
    L2_3 = A0_2.model
    L2_3 = L2_3.user
    L2_3 = L2_3.team
    L2_3 = L2_3.level
    L1_3.level = L2_3
    L0_3.params = L1_3
    L1_3 = math
    L1_3 = L1_3.floor
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.server_time
    L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L2_3(L3_3)
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    L0_3.at = L1_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.exec_server_command
    L3_3 = L0_3
    L1_3, L2_3 = L1_3(L2_3, L3_3)
    if L1_3 and L2_3 then
      L3_3 = L2_3.avg_level_rating
      if L3_3 then
        L3_3 = L2_3.avg_level_rating
        L3_3 = L3_3.fame
        A0_2.average_rating = L3_3
        L3_3 = L17_1.current_scene
        if L3_3 then
          L3_3 = L17_1.current_scene
          L4_3 = L3_3
          L3_3 = L3_3.process_events
          L5_3 = {}
          L5_3.average_rating_change = true
          L3_3(L4_3, L5_3)
        end
    end
    else
      L3_3 = application
      L3_3 = L3_3.stat
      L4_3 = L3_3
      L3_3 = L3_3.send_event
      L5_3 = "cmd_err"
      L6_3 = {}
      L6_3.mechanics = "get_avg_level_rating"
      L7_3 = tostring
      L8_3 = type
      L9_3 = L2_3
      L8_3 = L8_3(L9_3)
      L8_3 = L2_3 or L8_3
      if L8_3 ~= "string" or not L2_3 then
        L8_3 = L2_3.error
      end
      L7_3 = L7_3(L8_3)
      L6_3.k1 = L7_3
      L3_3(L4_3, L5_3, L6_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L23_1.request_average_level = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L13_1
  L2_2 = L1_2
  L1_2 = L1_2.start
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = L14_1
  L2_2 = L1_2
  L1_2 = L1_2.init
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.request_average_level
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_platform
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.model
  L2_2 = L2_2.custom_gdpr
  L3_2 = L2_2
  L2_2 = L2_2.is_accepted
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = require
    L3_2 = "window.settings.custom_gdpr_modal"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.wait_show_animation
    L3_2(L4_2)
    L3_2 = coroutine
    L3_2 = L3_2.yield
    L4_2 = 1
    L3_2(L4_2)
    L3_2 = application
    L3_2 = L3_2.thread
    L3_2 = L3_2.Speed
    L4_2 = application
    L4_2 = L4_2.thread
    L4_2.Speed = 0
    L5_2 = L2_2
    L4_2 = L2_2.wait_close
    L4_2(L5_2)
    L4_2 = application
    L4_2 = L4_2.thread
    L4_2.Speed = L3_2
  end
  L2_2 = A0_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.vk_reward_avail
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.tutorial
    L3_2 = L2_2
    L2_2 = L2_2.is_line_complete
    L4_2 = "intro"
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L2_2 = require
      L3_2 = "alerts.vk_gift_anonce"
      L2_2 = L2_2(L3_2)
      L2_2 = L2_2()
      L4_2 = L2_2
      L3_2 = L2_2.show
      L3_2(L4_2)
      L4_2 = L2_2
      L3_2 = L2_2.wait_show_animation
      L3_2(L4_2)
      L3_2 = coroutine
      L3_2 = L3_2.yield
      L4_2 = 1
      L3_2(L4_2)
      L3_2 = application
      L3_2 = L3_2.thread
      L3_2 = L3_2.Speed
      L4_2 = application
      L4_2 = L4_2.thread
      L4_2.Speed = 0
      L5_2 = L2_2
      L4_2 = L2_2.wait_close
      L4_2(L5_2)
      L4_2 = application
      L4_2 = L4_2.thread
      L4_2.Speed = L3_2
    end
  end
  L2_2 = A0_2.tutorial
  L3_2 = L2_2
  L2_2 = L2_2.check
  L2_2(L3_2)
end

L23_1.start = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.autostart
  L2_2 = L1_2
  L1_2 = L1_2.reset
  L1_2(L2_2)
end

L23_1.on_guild_joined = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.smartfox
  L2_2 = L1_2
  L1_2 = L1_2.get_user
  L3_2 = A0_2.user_id
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2.ban_flag
  L3_2 = L2_2 or L3_2
  L3_2 = L2_2 and L2_2 ~= 0
  L4_2 = L1_2.ban_reason
  L5_2 = L2_2 or L5_2
  if not L3_2 or not L2_2 then
    L5_2 = nil
  end
  L6_2 = L4_2
  return L5_2, L6_2
end

L23_1.global_chat_banned = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.smartfox
  L2_2 = L1_2
  L1_2 = L1_2.get_user
  L3_2 = A0_2.user_id
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2.ban_complaints
  L3_2 = L2_2 or L3_2
  L3_2 = L2_2 and L2_2 ~= 0
  L4_2 = L2_2 or L4_2
  if not L3_2 or not L2_2 then
    L4_2 = nil
  end
  return L4_2
end

L23_1.complain_banned = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.smartfox
  L2_2 = L1_2
  L1_2 = L1_2.get_user
  L3_2 = A0_2.user_id
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2.moderator
  if L2_2 then
    L2_2 = L1_2.moderator
    L2_2 = L2_2 == 1
  end
  return L2_2
end

L23_1.is_me_moderator = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.get_social
  L2_2 = "fb"
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2.is_connected
  L2_2 = L2_2()
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2.post_support
  return L2_2
end

L23_1.need_share_link = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.gsub
  L3_2 = "%+"
  L4_2 = "-"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = L1_2
  L1_2 = L1_2.gsub
  L3_2 = "/"
  L4_2 = "_"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = L1_2
  L1_2 = L1_2.gsub
  L3_2 = "="
  L4_2 = ""
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2 = L1_2
  return A0_2
end

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = require
  L3_2 = "loader.remote_files"
  L2_2 = L2_2(L3_2)
  L3_2 = json
  L3_2 = L3_2.gen
  L3_2 = L3_2.new
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.map_open
  L4_2(L5_2)
  L4_2 = L15_1.language
  L6_2 = L3_2
  L5_2 = L3_2.string
  L7_2 = "l"
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.string
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.string
  L7_2 = "t"
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.string
  L7_2 = A1_2.title
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.string
  L7_2 = "d"
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.string
  L7_2 = A1_2.description
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.string
  L7_2 = "i"
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.string
  L7_2 = A1_2.img
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.map_close
  L5_2(L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_buffer
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.server
  L7_2 = "/canvas/post.html?data="
  L8_2 = L29_1
  L9_2 = Sandbox
  L9_2 = L9_2.utils
  L9_2 = L9_2.Base64Encode
  L10_2 = L5_2
  L9_2, L10_2 = L9_2(L10_2)
  L8_2 = L8_2(L9_2, L10_2)
  L6_2 = L6_2 .. L7_2 .. L8_2
  L7_2 = L12_1.get_social
  L8_2 = "fb"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.share_link
  L9_2 = L6_2
  L8_2(L9_2)
end

L23_1.share_fb = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L6_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L5_2 = "canvas_invite_friends.title_"
  L6_2 = A0_2
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L4_2 = TRSTR
  L5_2 = "canvas_invite_friends.text_"
  L6_2 = A0_2
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L3_2.text = L4_2
  L2_2(L3_2)
end

L23_1.on_invite_frineds_canvas_response = L30_1
L30_1 = {}
L30_1.on_VKCommunityJoin_response = "event_social_vk_community_join"
L30_1.on_VKPanelAdd_response = "event_social_vk_panel_add"
L30_1.on_VKCheckPromo_response = "social_vk_promo_gift"
L30_1.on_join_community_response = "event_social_vk_community_join"
L30_1.on_add_to_favority_response = "event_social_vk_panel_add"

function L31_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.video_ad
  L3_2 = L3_2[A1_2]
  if L3_2 then
    L3_2 = A0_2.video_ad
    L3_2 = L3_2[A1_2]
    L4_2 = A0_2.video_ad
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = L30_1[A1_2]
  L4_2 = A2_2
  L5_2 = json
  L5_2 = L5_2.decode
  L6_2 = A2_2
  L5_2, L6_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = type
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    if L7_2 == "table" then
      L4_2 = L5_2.status
  end
  else
    L7_2 = type
    L8_2 = L4_2
    L7_2 = L7_2(L8_2)
    if L7_2 ~= "string" then
      L4_2 = nil
    end
  end
  if L3_2 and L4_2 and L4_2 == "success" then
    L8_2 = A0_2
    L7_2 = A0_2.process_social_event
    L9_2 = L3_2
    L10_2 = L5_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L23_1.on_extension_response = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.update_in_progress
  if L2_2 then
    L2_2 = A0_2._server_update_in_progress
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.server_time
      L2_2 = L2_2(L3_2)
    end
    A0_2._server_update_in_progress = L2_2
  else
    A0_2._server_update_in_progress = nil
  end
end

L23_1.process_server_update = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._server_update_in_progress
  if L2_2 then
    L2_2 = A0_2._server_update_in_progress
    L2_2 = L1_2 - L2_2
    L3_2 = L25_1
    if L2_2 >= L3_2 then
      A0_2._server_update_in_progress = L1_2
      L3_2 = A0_2
      L2_2 = A0_2.force_commit
      L4_2 = true
      L2_2(L3_2, L4_2)
    end
  end
end

L23_1.process_check_server_update = L31_1

function L31_1(A0_2)
  local L1_2
  L1_2 = A0_2._server_update_in_progress
  L1_2 = L1_2 ~= nil
  return L1_2
end

L23_1.check_server_update = L31_1

function L31_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.model
  L3_2 = L3_2.quests_lines
  L4_2 = L3_2
  L3_2 = L3_2.get_active_with_event
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.execute
    L6_2 = L8_1.quest_event
    L7_2 = {}
    L7_2.event = A1_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
  elseif A2_2 then
    A2_2.name = A1_2
    L4_2 = {}
    L5_2 = A2_2
    L4_2[1] = L5_2
    L5_2 = A0_2.checkers_queue
    L6_2 = L5_2
    L5_2 = L5_2.process
    L7_2 = A0_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L23_1.process_social_event = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L12_1.platform
  if L2_2 == "vk_fx" then
    L2_2 = "vk"
  end
  L3_2 = "friends_"
  L4_2 = L2_2
  L3_2 = L3_2 .. L4_2
  L4_2 = A0_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2[L3_2]
  L5_2 = #A1_2
  if L4_2 ~= L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.execute
    L6_2 = L8_1.update_user_stats
    L7_2 = {}
    L7_2.field = L3_2
    L8_2 = #A1_2
    L7_2.value = L8_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L23_1.process_social_friends = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1
  L3_2 = L2_2
  L2_2 = L2_2.get_transaction_purchased_at
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_developer
  L3_2 = L3_2(L4_2)
  if L3_2 and L2_2 then
    L3_2 = math
    L3_2 = L3_2.floor
    L4_2 = A0_2.time_shift
    if not L4_2 then
      L4_2 = 0
    end
    L4_2 = L4_2 / 1000
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 + L3_2
  end
  return L2_2
end

L23_1.get_purchased_time = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2._execute_impl
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L23_1.reapply_command = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.command_queue
  L2_2 = L1_2
  L1_2 = L1_2.is_empty
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  while true do
    L1_2 = A0_2.command_queue
    L2_2 = L1_2
    L1_2 = L1_2.in_progress
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
  L2_2 = A0_2
  L1_2 = A0_2.force_commit
  L1_2(L2_2)
  L1_2 = A0_2.command_queue
  L2_2 = L1_2
  L1_2 = L1_2.process
  L3_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  return L1_2
end

L23_1.sync_commit_if_not_empty = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = application
  L1_2 = L1_2.profile
  L1_2 = L1_2.users_data
  if not L1_2 then
    L1_2 = application
    L1_2 = L1_2.profile
    L2_2 = {}
    L1_2.users_data = L2_2
  end
  L1_2 = application
  L1_2 = L1_2.profile
  L1_2 = L1_2.users_data
  L2_2 = nil
  L3_2 = pairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.user_id
    L9_2 = A0_2.user_id
    if L8_2 == L9_2 then
      L2_2 = L7_2
      break
    end
  end
  if not L2_2 then
    L3_2 = {}
    L4_2 = A0_2.user_id
    L3_2.user_id = L4_2
    L2_2 = L3_2
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L1_2
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
  A0_2._user_data = L2_2
end

L23_1.init_user_profile_data = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._user_data
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L3_2 = application
    L3_2 = L3_2.profile
    L2_2 = L3_2[A1_2]
    if L2_2 then
      L3_2 = A0_2._user_data
      L3_2[A1_2] = L2_2
      L3_2 = application
      L3_2 = L3_2.profile
      L3_2[A1_2] = nil
    end
  end
  return L2_2
end

L23_1.get_user_profile_data = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.model
  L1_2 = L1_2.bonus_cards
  L2_2 = L1_2
  L1_2 = L1_2.is_active
  L3_2 = "ads_skip"
  return L1_2(L2_2, L3_2)
end

L23_1.has_ads_subsription = L31_1

function L31_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2._user_data
  L3_2[A1_2] = A2_2
end

L23_1.set_user_profile_data = L31_1

function L31_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L23_1.is_force_ui_60fps = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1
  L2_2 = L1_2
  L1_2 = L1_2.post
  L3_2 = "user_gdpr_erasure"
  L4_2 = {}
  L4_2.action = "shedule_delete"
  L5_2 = A0_2.user_id
  L4_2.user = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_platform
  L5_2 = L5_2(L6_2)
  L4_2.platform = L5_2
  L5_2 = true
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  if L1_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L1_2
    return L3_2(L4_2)
  else
    L3_2 = nil
    L4_2 = L2_2
    return L3_2, L4_2
  end
end

L23_1.create_erasure_request = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1
  L2_2 = L1_2
  L1_2 = L1_2.check_payments_available
  return L1_2(L2_2)
end

L23_1.is_payments_available = L31_1

function L31_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2._preload_loaders
  if not L3_2 then
    L3_2 = {}
  end
  A0_2._preload_loaders = L3_2
  L3_2 = A0_2._preload_loaders
  L3_2 = L3_2[A1_2]
  if L3_2 then
    return
  end
  L3_2 = require
  L4_2 = "battle.resources_loader"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = {}
  L5_2.preload_delayed = true
  L5_2.delegate = nil
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = A2_2.backgrounds
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L4_2
    L10_2 = L4_2.add_delayed_file
    L12_2 = application
    L12_2 = L12_2.background_file
    L13_2 = L9_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
  L5_2 = ipairs
  L6_2 = A2_2.ui_images
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L4_2
    L10_2 = L4_2.add_image
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = ipairs
  L6_2 = A2_2.hero_animations
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L4_2
    L10_2 = L4_2.load_skelet
    L12_2 = L9_2
    L13_2 = {}
    L14_2 = "Loop"
    L13_2[1] = L14_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L5_2 = ipairs
  L6_2 = A2_2.hero_skelets
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L4_2
    L10_2 = L4_2.load_skelet
    L12_2 = L9_2
    L13_2 = {}
    L14_2 = "Idle"
    L13_2[1] = L14_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L6_2 = L4_2
  L5_2 = L4_2.start_iterate_loader
  L5_2(L6_2)
  L5_2 = A0_2._preload_loaders
  L5_2[A1_2] = L4_2
end

L23_1.start_preloading = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._preload_loaders
  if L2_2 then
    L2_2 = A0_2._preload_loaders
    L2_2 = L2_2[A1_2]
    if L2_2 then
      L2_2 = A0_2._preload_loaders
      L2_2 = L2_2[A1_2]
      L3_2 = L2_2
      L2_2 = L2_2.process
      L4_2 = 0.25
      L2_2 = L2_2(L3_2, L4_2)
      if not L2_2 then
        L2_2 = A0_2._preload_loaders
        L2_2[A1_2] = nil
        L2_2 = true
        return L2_2
      else
        L2_2 = false
        return L2_2
      end
    end
  end
  L2_2 = true
  return L2_2
end

L23_1.check_loaded = L31_1
return L23_1
