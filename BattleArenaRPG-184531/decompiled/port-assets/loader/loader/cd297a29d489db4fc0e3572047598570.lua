local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "loader.version"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "loader.localization"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "loader.async"
L2_1 = L2_1(L3_1)
L3_1 = 0
L4_1 = {}
L5_1 = "g"
L6_1 = application
L6_1 = L6_1.is_china_build
if L6_1 then
  L6_1 = log
  L6_1 = L6_1.info
  L7_1 = "[protocol]"
  L8_1 = "init servers for china"
  L6_1(L7_1, L8_1)
  L6_1 = {}
  L6_1.stage = "https://stage-server.battle.rbwtech.net"
  L6_1.stage2 = "https://stage2-server.battle.rbwtech.net"
  L6_1.stage3 = "https://stage3-server.battle.rbwtech.net"
  L6_1.alpha = "https://alpha-server.battle.rbwtech.net"
  L6_1.prod = "https://alpha-server.battle.rbwtech.net"
  L6_1.beta = "https://beta-server.battle.rbwtech.net"
  L4_1.servers = L6_1
else
  L6_1 = log
  L6_1 = L6_1.info
  L7_1 = "[protocol]"
  L8_1 = "init servers for world"
  L6_1(L7_1, L8_1)
  L6_1 = {}
  L6_1.stage = "https://stage-server.battle.rbwtech.net"
  L6_1.stage2 = "https://stage2-server.battle.rbwtech.net"
  L6_1.stage3 = "https://stage3-server.battle.rbwtech.net"
  L6_1.alpha = "https://alpha-server.battle.rbwtech.net"
  L6_1.prod = "https://prod-server.battle.rbwtech.net"
  L6_1.beta = "https://beta-server.battle.rbwtech.net"
  L4_1.servers = L6_1
end
L6_1 = {}
L6_1.stage = "https://p.fxtools.gl/w/stage-server.battle.rbwtech.net"
L6_1.stage2 = "https://p.fxtools.gl/w/stage2-server.battle.rbwtech.net"
L6_1.prod = "https://p.fxtools.gl/w/prod-server.battle.rbwtech.net"
L6_1.beta = "https://p.fxtools.gl/w/beta-server.battle.rbwtech.net"
L4_1.alternate_servers = L6_1
L6_1 = nil
L7_1 = L0_1.is_alpha
L7_1 = L7_1()
if L7_1 then
  L7_1 = assert
  L8_1 = L4_1.servers
  L8_1 = L8_1.alpha
  L7_1 = L7_1(L8_1)
  L6_1 = L7_1
else
  L7_1 = L0_1.is_prod
  L7_1 = L7_1()
  if L7_1 then
    L7_1 = assert
    L8_1 = L4_1.servers
    L8_1 = L8_1.prod
    L7_1 = L7_1(L8_1)
    L6_1 = L7_1
  else
    L7_1 = assert
    L8_1 = L4_1.servers
    L8_1 = L8_1.stage
    L7_1 = L7_1(L8_1)
    L6_1 = L7_1
    L7_1 = platform
    L7_1 = L7_1.os
    if L7_1 == "emscripten" then
      L7_1 = L4_1.servers
      L7_1.dev = "https://localhost:8443"
    else
      L7_1 = L4_1.servers
      L7_1.dev = "http://localhost:3000"
    end
  end
end
L4_1.version = L5_1
L4_1.server = L6_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[protocol]"
  L4_2 = "configuration server:"
  L5_2 = A1_2.server
  L2_2(L3_2, L4_2, L5_2)
  A0_2.config = A1_2
  L2_2 = A1_2.server
  if not L2_2 then
    L2_2 = L6_1
  end
  A0_2.server = L2_2
  L2_2 = L4_1.servers
  L3_2 = A0_2.server
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L2_2 = L4_1.servers
    L3_2 = A0_2.server
    L2_2 = L2_2[L3_2]
    A0_2.server = L2_2
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[protocol]"
  L4_2 = "use server:"
  L5_2 = A0_2.server
  L2_2(L3_2, L4_2, L5_2)
end

L4_1.setup = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  if not A1_2 then
    L2_2 = L0_1.is_alpha
    L2_2 = L2_2()
    if L2_2 then
      A1_2 = "alpha"
    else
      L2_2 = L0_1.is_prod
      L2_2 = L2_2()
      if L2_2 then
        A1_2 = "prod"
      else
        L2_2 = false
        return L2_2
      end
    end
  end
  L2_2 = L4_1.alternate_servers
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = L4_1.alternate_servers
    L2_2 = L2_2[A1_2]
    A0_2.server = L2_2
    A0_2.used_alternative_server = true
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L4_1.setup_alternate_server = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.used_alternative_server
  return L1_2
end

L4_1.is_alternative_server_used = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.config
  L2_2.user_id = A1_2
end

L4_1.update_user_id = L7_1
L7_1 = {}
L8_1 = "mr1lad"
L9_1 = "mr1lext"
L10_1 = "cookie_1link"
L11_1 = "cookie_fbc"
L12_1 = "cookie_fbp"
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L7_1[4] = L11_1
L7_1[5] = L12_1
L8_1 = {}
L9_1 = "_1ld"
L10_1 = "fb_source"
L11_1 = "fbs"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = assert
  L3_2 = A0_2.config
  L2_2(L3_2)
  L2_2 = {}
  L3_2 = platform
  L3_2 = L3_2.os
  if L3_2 == "emscripten" then
    L3_2 = application
    L3_2 = L3_2.app
    L4_2 = L3_2
    L3_2 = L3_2.GetInstallData
    L3_2 = L3_2(L4_2)
    if L3_2 ~= "" then
      L4_2 = json
      L4_2 = L4_2.decode
      L5_2 = L3_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = type
        L6_2 = L4_2
        L5_2 = L5_2(L6_2)
        if L5_2 == "table" then
          L5_2 = ipairs
          L6_2 = L7_1
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L10_2 = L4_2[L9_2]
            if L10_2 then
              L10_2 = L4_2[L9_2]
              L2_2[L9_2] = L10_2
            end
          end
          L5_2 = L4_2["new-user"]
          if L5_2 then
            L5_2 = ipairs
            L6_2 = L8_1
            L5_2, L6_2, L7_2 = L5_2(L6_2)
            for L8_2, L9_2 in L5_2, L6_2, L7_2 do
              L10_2 = L4_2[L9_2]
              if L10_2 then
                L10_2 = L4_2[L9_2]
                L2_2[L9_2] = L10_2
              end
            end
          end
        end
      end
    end
  end
  L3_2 = application
  L3_2 = L3_2.get_world_params
  if L3_2 then
    L3_2 = application
    L3_2 = L3_2.get_world_params
    L4_2 = L2_2
    L6_2 = A0_2
    L5_2 = A0_2.get_default_params
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end
  L2_2.need_world = 1
  L4_2 = A0_2
  L3_2 = A0_2.exec
  L5_2 = A1_2
  L6_2 = L2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L4_1.load_state = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = application
  L3_2 = L3_2.is_online
  if L3_2 then
    L3_2 = application
    L4_2 = L3_2
    L3_2 = L3_2.is_online
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "network down"
      L3_2(L4_2)
      L3_2 = nil
      L4_2 = {}
      L4_2.error = "network"
      L4_2.text = "device offline"
      return L3_2, L4_2
    end
  end
  L3_2 = assert
  L4_2 = A0_2.config
  L3_2(L4_2)
  L3_2 = A0_2.server
  L4_2 = "/"
  L5_2 = A1_2
  L3_2 = L3_2 .. L4_2 .. L5_2
  if A2_2 then
    L4_2 = "?"
    L5_2 = pairs
    L6_2 = A2_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L3_2
      L11_2 = L4_2
      L12_2 = L8_2
      L13_2 = "="
      L14_2 = L9_2
      L3_2 = L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
      L4_2 = "&"
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.exec_get
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L4_1.get = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1
  L2_2 = L2_2 + 1
  L3_1 = L2_2
  L2_2 = L3_1
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "GET["
  L5_2 = L2_2
  L6_2 = "]"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L5_2 = "\""
  L6_2 = A1_2
  L7_2 = "\""
  L5_2 = L5_2 .. L6_2 .. L7_2
  L3_2(L4_2, L5_2)
  L3_2 = application
  L3_2 = L3_2.network
  L4_2 = L3_2
  L3_2 = L3_2.SimpleGET
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = nil
    L5_2 = "exec failed"
    return L4_2, L5_2
  end
  L4_2 = L2_1.wait_property
  L5_2 = L3_2
  L6_2 = "Completed"
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L3_2.Error
  if L4_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "network error"
    L6_2 = L3_2.ErrorText
    L4_2(L5_2, L6_2)
    L4_2 = nil
    L5_2 = {}
    L5_2.error = "network"
    L6_2 = L3_2.ErrorText
    L5_2.text = L6_2
    return L4_2, L5_2
  else
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "["
    L6_2 = L2_2
    L7_2 = "] network response"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L6_2 = L3_2.StatusCode
    L7_2 = L3_2.Data
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L3_2.StatusCode
    if L4_2 ~= 200 then
      L4_2 = nil
      L5_2 = {}
      L5_2.error = "http"
      L6_2 = L3_2.StatusCode
      L5_2.code = L6_2
      L6_2 = L3_2.Data
      L5_2.text = L6_2
      return L4_2, L5_2
    end
    L4_2 = L3_2.Data
    return L4_2
  end
end

L4_1.exec_get = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2.server
  L5_2 = "/"
  L6_2 = A1_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L6_2 = A0_2
  L5_2 = A0_2.exec_post
  L7_2 = L4_2
  L8_2 = assert
  L9_2 = json
  L9_2 = L9_2.encode
  L10_2 = A2_2
  L9_2, L10_2 = L9_2(L10_2)
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A3_2
  return L5_2(L6_2, L7_2, L8_2, L9_2)
end

L4_1.post = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = assert
  L3_2 = A0_2.config
  L3_2 = L3_2.user_id
  L2_2 = L2_2(L3_2)
  L1_2.user_id = L2_2
  L2_2 = A0_2.config
  L2_2 = L2_2.session_id
  if not L2_2 then
    L2_2 = "new_session"
  end
  L1_2.session_id = L2_2
  L2_2 = L0_1.build
  L2_2 = L2_2()
  L1_2.build = L2_2
  L2_2 = L0_1.static
  L2_2 = L2_2()
  L1_2.content = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_platform
  L2_2 = L2_2(L3_2)
  L1_2.platform = L2_2
  L2_2 = L1_1.language
  L1_2.locale = L2_2
  return L1_2
end

L4_1.get_default_params = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.config
  L1_2 = L1_2.platform
  if not L1_2 then
    L1_2 = platform
    L1_2 = L1_2.os
  end
  return L1_2
end

L4_1.get_platform = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = assert
  L4_2 = A0_2.config
  L3_2(L4_2)
  L3_2 = A0_2.server
  L4_2 = "/v1"
  L5_2 = L5_1
  L3_2 = L3_2 .. L4_2 .. L5_2
  if A1_2 then
    L4_2 = next
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      A1_2 = nil
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_default_params
  L4_2 = L4_2(L5_2)
  L4_2.actions = A1_2
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = application
  L6_2 = L6_2.app
  L6_2 = L6_2.UTCOffset
  L6_2 = L6_2 / 60
  L5_2 = L5_2(L6_2)
  L4_2.tz = L5_2
  if A2_2 then
    L5_2 = pairs
    L6_2 = A2_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L4_2[L8_2] = L9_2
    end
  end
  L5_2 = assert
  L6_2 = json
  L6_2 = L6_2.encode
  L7_2 = L4_2
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L7_2 = A0_2
  L6_2 = A0_2.exec_post
  L8_2 = L3_2
  L9_2 = L5_2
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L8_2 = L6_2
    L9_2 = L7_2
    return L8_2, L9_2
  end
  L8_2 = json
  L8_2 = L8_2.decode
  L9_2 = L6_2
  L8_2, L9_2 = L8_2(L9_2)
  L7_2 = L9_2
  L6_2 = L8_2
  if not L6_2 then
    L8_2 = L6_2
    L9_2 = {}
    L9_2.error = "decode"
    L9_2.text = L7_2
    return L8_2, L9_2
  end
  return L6_2
end

L4_1.exec = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = application
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.exec
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3, L1_3 = L0_3(L1_3, L2_3, L3_3)
    L2_3 = A3_2
    L3_3 = L0_3
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
  end
  
  L4_2(L5_2, L6_2)
end

L4_1.exec_async = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = assert
  L4_2 = A0_2.config
  L3_2(L4_2)
  L3_2 = A0_2.server
  L4_2 = "/"
  L5_2 = A1_2
  L6_2 = L5_1
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  L4_2 = assert
  L5_2 = json
  L5_2 = L5_2.encode
  L6_2 = A2_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.exec_post
  L7_2 = L3_2
  L8_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L7_2 = L5_2
    L8_2 = L6_2
    return L7_2, L8_2
  end
  L7_2 = json
  L7_2 = L7_2.decode
  L8_2 = L5_2
  L7_2, L8_2 = L7_2(L8_2)
  L6_2 = L8_2
  L5_2 = L7_2
  if not L5_2 then
    L7_2 = L5_2
    L8_2 = {}
    L8_2.error = "decode"
    L8_2.text = L6_2
    return L7_2, L8_2
  end
  return L5_2
end

L4_1.exec_route = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.Error
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "["
    L4_2 = A1_2
    L5_2 = "] network error"
    L3_2 = L3_2 .. L4_2 .. L5_2
    L4_2 = A0_2.ErrorText
    L2_2(L3_2, L4_2)
    L2_2 = nil
    L3_2 = {}
    L3_2.error = "network"
    L4_2 = A0_2.ErrorText
    L3_2.text = L4_2
    return L2_2, L3_2
  else
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "["
    L4_2 = A1_2
    L5_2 = "] network response"
    L3_2 = L3_2 .. L4_2 .. L5_2
    L4_2 = A0_2.StatusCode
    L5_2 = A0_2.Data
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = A0_2.StatusCode
    if L2_2 ~= 200 then
      L2_2 = nil
      L3_2 = {}
      L3_2.error = "http"
      L4_2 = A0_2.StatusCode
      L3_2.code = L4_2
      L4_2 = A0_2.Data
      L3_2.text = L4_2
      return L2_2, L3_2
    end
    L2_2 = A0_2.Data
    return L2_2
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = application
  L4_2 = L4_2.is_online
  if L4_2 then
    L4_2 = application
    L5_2 = L4_2
    L4_2 = L4_2.is_online
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "network down"
      L4_2(L5_2)
      L4_2 = nil
      L5_2 = {}
      L5_2.error = "network"
      L5_2.text = "device offline"
      return L4_2, L5_2
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.start_post
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L6_2 = nil
    L7_2 = "exec failed"
    return L6_2, L7_2
  end
  L6_2 = A0_2.process_idle
  if L6_2 then
    ::lbl_32::
    L6_2 = L4_2.Completed
    if not L6_2 then
      L6_2 = coroutine
      L6_2 = L6_2.yield
      L6_2()
      L6_2 = A0_2.process_idle
      L6_2()
      goto lbl_32
    end
  else
    L6_2 = L2_1.wait_property
    L7_2 = L4_2
    L8_2 = "Completed"
    L9_2 = true
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = L9_1
  L7_2 = L4_2
  L8_2 = L5_2
  return L6_2(L7_2, L8_2)
end

L4_1.exec_post = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L3_1
  L4_2 = L4_2 + 1
  L3_1 = L4_2
  L4_2 = L3_1
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "POST["
  L7_2 = L4_2
  L8_2 = "]"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2(L6_2)
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "\""
  L7_2 = A1_2
  L8_2 = "\" --data \""
  L9_2 = A2_2
  L10_2 = "\""
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2
  L5_2(L6_2)
  L5_2 = nil
  L6_2 = L5_1
  if L6_2 == "g" and not A3_2 then
    L6_2 = application
    L6_2 = L6_2.network
    L7_2 = L6_2
    L6_2 = L6_2.XPOST
    L8_2 = A1_2
    L9_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2 = L6_2
  else
    L6_2 = application
    L6_2 = L6_2.network
    L7_2 = L6_2
    L6_2 = L6_2.SimplePOST
    L8_2 = A1_2
    L9_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2 = L6_2
  end
  L6_2 = L5_2
  L7_2 = L4_2
  return L6_2, L7_2
end

L4_1.start_post = L10_1
L10_1 = {}
L10_1.__index = L10_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._is_complete
  if not L1_2 then
    L1_2 = A0_2._req
    if not L1_2 then
      A0_2._error = "exec failed"
    else
      L1_2 = A0_2._req
      L1_2 = L1_2.Completed
      if not L1_2 then
        L1_2 = false
        return L1_2
      end
      L1_2 = L9_1
      L2_2 = A0_2._req
      L3_2 = A0_2._request
      L1_2, L2_2 = L1_2(L2_2, L3_2)
      if not L1_2 then
        A0_2._error = L2_2
      else
        L3_2 = json
        L3_2 = L3_2.decode
        L4_2 = L1_2
        L3_2, L4_2 = L3_2(L4_2)
        L2_2 = L4_2
        L1_2 = L3_2
        if not L1_2 then
          L3_2 = {}
          L3_2.error = "decode"
          L3_2.text = L2_2
          A0_2._error = L3_2
        else
          A0_2._result = L1_2
        end
      end
    end
    A0_2._is_complete = true
  end
  L1_2 = A0_2._is_complete
  return L1_2
end

L10_1.process = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2._result
  return L1_2
end

L10_1.result = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2._error
  return L1_2
end

L10_1.error = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = assert
  L4_2 = A0_2.config
  L3_2(L4_2)
  L3_2 = A0_2.server
  L4_2 = "/"
  L5_2 = A1_2
  L6_2 = L5_1
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  L4_2 = assert
  L5_2 = json
  L5_2 = L5_2.encode
  L6_2 = A2_2
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L6_2 = A0_2
  L5_2 = A0_2.start_post
  L7_2 = L3_2
  L8_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = setmetatable
  L8_2 = {}
  L8_2._req = L5_2
  L8_2._request = L6_2
  L9_2 = L10_1
  return L7_2(L8_2, L9_2)
end

L4_1.start_route = L11_1
return L4_1
