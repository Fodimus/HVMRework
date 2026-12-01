local L0_72092, L1_72093, L2_72094, L3_72095, L4_72096, L5_72097, L6_72098, L7_72099
L0_72092 = {}
L0_72092.platform = "yandex"
L0_72092.name = "social.yandex"
L0_72092.icon = "yandex"
L0_72092.prefix = "yandex"
L1_72093 = {}
L0_72092._avatars = L1_72093
L1_72093 = {}
L0_72092.socials = L1_72093
L0_72092.connect_hidden = true
L0_72092.server_field = "yandex"
L0_72092.force_login_level = 5
L1_72093 = {
  L2_72094,
  L3_72095,
  L4_72096,
  L5_72097,
  L6_72098,
  L7_72099
}
L2_72094 = 5
L3_72095 = 10
L4_72096 = 15
L5_72097 = 20
L6_72098 = 25
L7_72099 = 30
L0_72092.login_levels = L1_72093

function L1_72093(A0_72100)
  local L1_72101
  L1_72101 = TRSTR
  L1_72101 = L1_72101["social.connect"]
  return L1_72101
end

L0_72092.get_connect_string = L1_72093

function L1_72093()
  local L0_72102 = application.app.CallExtension, application.app, "YandexGetPlayer"
  L0_72102 = L0_72102(application.app, "YandexGetPlayer", "")
  if not L0_72102 then
    log.info(L0_72092.platform, "failed to get player_info")
    local L3_72105 = log.info
    L3_72105 = nil
    return L3_72105
  end
  if L0_72102 == "" then
    L3_72105 = nil
    return L3_72105
  end
  L3_72105 = json
  L3_72105 = L3_72105.decode
  L3_72105 = L3_72105(L0_72102)
  L0_72102 = L3_72105
  if L0_72102 then
    L3_72105 = L0_72102.id
    if L3_72105 then
      L3_72105 = log
      L3_72105 = L3_72105.debug
      local L2_72104 = "[social]", L0_72092.prefix
      L3_72105(L2_72104, L0_72092.prefix, L0_72102.id)
      local L4_72106 = L0_72092.prefix
      L3_72105 = {}
      L2_72104 = L0_72092.prefix
      L3_72105.social_name = L2_72104
      L2_72104 = L0_72102.id
      L3_72105.id = L2_72104
      L2_72104 = L0_72102.signature
      L3_72105.signature = L2_72104
      L2_72104 = L0_72102.is_lite
      L3_72105.is_lite = L2_72104
      return L3_72105
    end
  end
  L3_72105 = nil
  return L3_72105
end

L0_72092.get_player = L1_72093

function L1_72093()
  local L0_72107, L1_72108 = L0_72092.get_player(), nil
  if L0_72107 then
    L1_72108 = true
    return L1_72108
  end
  L1_72108 = false
  return L1_72108
end

L0_72092.is_auth = L1_72093

function L1_72093()
  local L0_72109, L1_72110 = L0_72092.get_player(), nil
  if L0_72109 then
    L1_72110 = L0_72109.is_lite
    if not L1_72110 then
      L1_72110 = true
      return L1_72110
    end
  end
  L1_72110 = false
  return L1_72110
end

L0_72092.is_full_auth = L1_72093

function L1_72093(A0_72111)
  local L1_72112 = log.info, "[social]"
  L1_72112("[social]", L0_72092.prefix, "Call YandexLogin")
  L1_72112 = "unknown"
  if type(A0_72111) == "boolean" and A0_72111 then
    L1_72112 = "force_ui"
  end
  local L2_72113 = application.app.CallExtension, application.app, "YandexLogin"
  L2_72113 = L2_72113(application.app, "YandexLogin", L1_72112)
  if L2_72113 == "success" then
    L0_72092._is_connected = true
    local L3_72114 = require("client.context").on_social_login, L2_72113
    local L4_72115 = L2_72113, false
    local L5_72116 = false, L0_72092.prefix
    L3_72114(L4_72115, L5_72116, L0_72092.prefix)
  end
end

L0_72092.login = L1_72093

function L1_72093()
  local L0_72117, L1_72118
  L0_72092._is_connected = false
end

L0_72092.logout = L1_72093

function L1_72093(...)
  local L1_72119 = log.info, "[social]", L0_72092.prefix
  L1_72119("[social]", L0_72092.prefix, "Called show_login_ui")
  local L3_72120 = "[social]"
end

L0_72092.show_login_ui = L1_72093

function L1_72093()
  local L1_72121 = log.info, "[", L0_72092.prefix
  local L3_72122 = "[", L0_72092.prefix, "]", "is connected = "
  local L4_72123 = L0_72092.prefix, "]", "is connected = ", L0_72092._is_connected
  L1_72121(L3_72122, L4_72123, "]", "is connected = ", L0_72092._is_connected)
  L1_72121 = L0_72092._is_connected
  return L1_72121
end

L0_72092.is_connected = L1_72093

function L1_72093(A0_72124)
  local L4_72128 = log.info, "[", L0_72092.prefix, "]", "on_YandexLogin_response"
  local L5_72129 = "[", L0_72092.prefix, "]", "on_YandexLogin_response", A0_72124
  L4_72128(L5_72129, L0_72092.prefix, "]", "on_YandexLogin_response", A0_72124)
  local L6_72130 = L0_72092.prefix
  if A0_72124 == "success" or A0_72124 == "pending" then
    L0_72092._is_connected = true
    if A0_72124 == "pending" then
      goto lbl_26
    end
    L4_72128 = require
    L5_72129 = "client.context"
    L4_72128 = L4_72128(L5_72129)
    L4_72128 = L4_72128.on_social_login
    L5_72129 = A0_72124
    repeat
      L6_72130 = false
      L4_72128(L5_72129, L6_72130, L0_72092.prefix)
      do break end -- pseudo-goto
      L0_72092._is_connected = false
    until true
  end
  ::lbl_26::
  L4_72128 = require
  L5_72129 = "ui.scene_manager"
  L4_72128 = L4_72128(L5_72129)
  L6_72130 = L4_72128
  L5_72129 = L4_72128.on_app_activated
  L5_72129(L6_72130)
end

L0_72092.on_YandexLogin_response = L1_72093

function L1_72093(A0_72131, A1_72132)
  local L2_72133 = L0_72092.get_player()
  ::lbl_3::
  if L2_72133 then
    A0_72131[L0_72092.prefix .. "_id"] = L2_72133.id
    A0_72131[L0_72092.prefix .. "_signature"] = L2_72133.signature
    return
  end
  if A1_72132.user_id and A1_72132.user_id ~= "unknown" then
    return
  end
  local L3_72134 = coroutine.yield, 1
  L3_72134(1)
  local L4_72135 = 1
  L3_72134 = L0_72092.get_player
  L3_72134 = L3_72134()
  L2_72133 = L3_72134
  goto lbl_3
end

L0_72092.get_world_params = L1_72093

function L1_72093()
  local L0_72136 = log.info, "["
  local L1_72137 = "[", L0_72092.prefix
  local L3_72138 = L0_72092.prefix, "]", "get_friends"
  L0_72136(L1_72137, L3_72138, "]", "get_friends")
  local L4_72139 = "]"
  L0_72136 = {}
  return L0_72136
end

L0_72092.get_friends = L1_72093

function L1_72093(A0_72140)
  return true
end

L0_72092.SendScores = L1_72093

function L1_72093(A0_72141)
  return true
end

L0_72092.SendAchievements = L1_72093

function L1_72093()
  log.info("[", L0_72092.prefix, "]", "Called review_app")
  local L4_72145 = log.info
  L4_72145 = application
  L4_72145 = L4_72145.app
  L4_72145 = L4_72145.CallExtension
  local L1_72143 = L4_72145, "review_app"
  L4_72145(L1_72143, "review_app", "")
  local L3_72144 = "review_app"
end

L0_72092.review_app = L1_72093

function L1_72093()
  local L1_72146
  L1_72146 = true
  return L1_72146
end

L0_72092.not_show_scores = L1_72093
return L0_72092
