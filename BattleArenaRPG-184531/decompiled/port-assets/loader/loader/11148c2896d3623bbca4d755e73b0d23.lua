local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "loader.version"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2 or L4_2
  if not A0_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L2_2[L6_2] = L7_2
  end
  L3_2 = pairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L2_2[L6_2] = L7_2
  end
  return L2_2
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 == "table" then
    L2_2 = {}
    L3_2 = {}
    L4_2 = ipairs
    L5_2 = A0_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L2_1
      L12_2 = L8_2
      L11_2, L12_2, L13_2, L14_2, L15_2 = L11_2(L12_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      L2_2[L7_2] = true
    end
    L4_2 = pairs
    L5_2 = A0_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L2_2[L7_2]
      if not L9_2 then
        L9_2 = type
        L10_2 = L7_2
        L9_2 = L9_2(L10_2)
        if L9_2 == "string" then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L3_2
          L11_2 = L7_2
          L12_2 = "="
          L13_2 = L2_1
          L14_2 = L8_2
          L13_2 = L13_2(L14_2)
          L11_2 = L11_2 .. L12_2 .. L13_2
          L9_2(L10_2, L11_2)
        else
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L3_2
          L11_2 = "["
          L12_2 = L7_2
          L13_2 = "]="
          L14_2 = L2_1
          L15_2 = L8_2
          L14_2 = L14_2(L15_2)
          L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
          L9_2(L10_2, L11_2)
        end
      end
    end
    L4_2 = "{"
    L5_2 = table
    L5_2 = L5_2.concat
    L6_2 = L3_2
    L7_2 = ","
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = "}"
    L4_2 = L4_2 .. L5_2 .. L6_2
    return L4_2
  elseif L1_2 == "string" then
    L2_2 = "\""
    L3_2 = A0_2
    L4_2 = "\""
    L2_2 = L2_2 .. L3_2 .. L4_2
    return L2_2
  else
    L2_2 = tostring
    L3_2 = A0_2
    return L2_2(L3_2)
  end
end

L3_1 = application

function L4_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = log
  L0_2 = L0_2.info
  L1_2 = "[stat]"
  L2_2 = "configure_statistics"
  L0_2(L1_2, L2_2)
  L0_2 = pcall
  L1_2 = require
  L2_2 = "platform.setup"
  L0_2(L1_2, L2_2)
  L0_2 = application
  L0_2 = L0_2.app
  L1_2 = L0_2
  L0_2 = L0_2.IsProdBuild
  L0_2 = L0_2(L1_2)
  if L0_2 then
    L0_2 = platform
    L0_2 = L0_2.os
    if L0_2 == "ios" then
      L0_2 = application
      L0_2 = L0_2.collector
      L0_2.url = "https://smartx.collector.rbwtech.net/9f25ac35e8b867b237265741c49b31d9"
    else
      L0_2 = platform
      L0_2 = L0_2.os
      if L0_2 == "android" then
        L0_2 = application
        L0_2 = L0_2.is_amazon_build
        if L0_2 then
          L0_2 = application
          L0_2 = L0_2.collector
          L0_2.url = "https://smartx.collector.rbwtech.net/53912615d0c421d7f652de0774a2edea"
        else
          L0_2 = application
          L0_2 = L0_2.is_huawei_build
          if L0_2 then
            L0_2 = application
            L0_2 = L0_2.collector
            L0_2.url = "https://smartx.collector.rbwtech.net/305549f7a576d4116d3b6a9d0df204d1"
          else
            L0_2 = application
            L0_2 = L0_2.is_rustore_build
            if L0_2 then
              L0_2 = application
              L0_2 = L0_2.collector
              L0_2.url = "https://smartx.collector.rbwtech.net/ba64c6525f97934dde442afc26caae6b"
            else
              L0_2 = application
              L0_2 = L0_2.is_samsung_build
              if L0_2 then
                L0_2 = application
                L0_2 = L0_2.collector
                L0_2.url = "https://smartx.collector.rbwtech.net/edbdfb8258e111605021304371c26ad5"
              else
                L0_2 = application
                L0_2 = L0_2.collector
                L0_2.url = "https://smartx.collector.rbwtech.net/eb2d6b82b01f6c352249780488ce4bcc"
              end
            end
          end
        end
      else
        L0_2 = platform
        L0_2 = L0_2.os
        if L0_2 == "emscripten" then
          L0_2 = {}
          L0_2.mailru = "https://smartx.collector.rbwtech.net/7b56d54b2742ed0745729878ccc41f43"
          L0_2.fb = "https://smartx.collector.rbwtech.net/b3b09377956f7b28b314d1178e257343"
          L0_2.vk = "https://smartx.collector.rbwtech.net/e9ae0d6549f074c3375395fc8667fe2b"
          L0_2.od = "https://smartx.collector.rbwtech.net/f702bbb21ffa70df232b771fd0ac213f"
          L0_2.yandex = "https://smartx.collector.rbwtech.net/2298e8de36c5eff2d43b6c5f63fb06b3"
          L0_2.esprit = "https://smartx.collector.rbwtech.net/31a547ec50a09545be8ef38f030ec866"
          L0_2.web = "https://smartx.collector.rbwtech.net/8d83085493264e2c137e86a589217309"
          L0_2.ag = "https://smartx.collector.rbwtech.net/c02dc4589fd77794f71f77ce7d4a2070"
          L0_2.vk_fx = "https://smartx.collector.rbwtech.net/e9ae0d6549f074c3375395fc8667fe2b"
          L0_2.crazygames = "https://smartx.collector.rbwtech.net/bc3f53e3b9070673ab213734dfc8b8a7"
          L0_2.fbgames = "https://smartx.collector.rbwtech.net/9348ba0aca0377c6b5f03735cf29c06d"
          L0_2.joyplix = "https://smartx.collector.rbwtech.net/3ca281b11ba722d0458ade15cf0105f3"
          L1_2 = application
          L1_2 = L1_2.collector
          L2_2 = application
          L2_2 = L2_2.app
          L3_2 = L2_2
          L2_2 = L2_2.GetCanvasNetwork
          L2_2 = L2_2(L3_2)
          L2_2 = L0_2[L2_2]
          if not L2_2 then
            L2_2 = L0_2.fb
          end
          L1_2.url = L2_2
        else
          L0_2 = platform
          L0_2 = L0_2.os
          if L0_2 == "winrt" then
            L0_2 = application
            L0_2 = L0_2.collector
            L0_2.url = "https://smartx.collector.rbwtech.net/81db571deb9d8062923c9452fa880ae5"
          else
            L0_2 = platform
            L0_2 = L0_2.os
            if L0_2 == "mac" then
              L0_2 = application
              L0_2 = L0_2.collector
              L0_2.url = "https://smartx.collector.rbwtech.net/9c27ec0984383a62c97af28709ade04e"
            end
          end
        end
      end
    end
  else
    L0_2 = platform
    L0_2 = L0_2.os
    if L0_2 == "winrt" then
      L0_2 = application
      L0_2 = L0_2.collector
      L0_2.url = "https://smartx.collector.stage.rbwtech.net/c5b2f8680ff2e9f6c4166eaa296efb99"
    else
      L0_2 = platform
      L0_2 = L0_2.os
      if L0_2 ~= "mac" then
        L0_2 = platform
        L0_2 = L0_2.os
        if L0_2 ~= "osx" then
          goto lbl_129
        end
      end
      L0_2 = application
      L0_2 = L0_2.collector
      L0_2.url = "https://smartx.collector.stage.rbwtech.net/a23461064385874c0551a878b8e53e31"
      goto lbl_157
      ::lbl_129::
      L0_2 = platform
      L0_2 = L0_2.os
      if L0_2 == "emscripten" then
        L0_2 = {}
        L0_2.mailru = "https://smartx.collector.stage.rbwtech.net/8c3d923c46a4f7f5a068e130368104b7"
        L0_2.fb = "https://smartx.collector.stage.rbwtech.net/e6d067a37cec71ebfed6c21a1e94084a"
        L0_2.vk = "https://smartx.collector.stage.rbwtech.net/fa3c80563edc81cf9a1614bb0f51529f"
        L0_2.od = "https://smartx.collector.stage.rbwtech.net/8a6536bf868e32725b35c3e805ee1d21"
        L0_2.yandex = "https://smartx.collector.stage.rbwtech.net/d9ff39104fd527ae2ce1d48f938bbbd9"
        L0_2.esprit = "https://smartx.collector.stage.rbwtech.net/f4be2bc807fc2ad7523aef2f26fd9c14"
        L0_2.web = "https://smartx.collector.stage.rbwtech.net/6f9f233b3a00007dee3f3992af569b00"
        L0_2.ag = "https://smartx.collector.stage.rbwtech.net/cb53c9566483bb5935b52694fb039679"
        L0_2.vk_fx = "https://smartx.collector.stage.rbwtech.net/fa3c80563edc81cf9a1614bb0f51529f"
        L0_2.crazygames = "https://smartx.collector.stage.rbwtech.net/a7d276eafe42bf40a27e3d257d6373e4"
        L0_2.fbgames = "https://smartx.collector.stage.rbwtech.net/d149cc9e80f90ec13ec1c54b76414215"
        L0_2.joyplix = "https://smartx.collector.stage.rbwtech.net/085b94ae0ab7c006e3f0963083056baa"
        L1_2 = application
        L1_2 = L1_2.collector
        L2_2 = application
        L2_2 = L2_2.app
        L3_2 = L2_2
        L2_2 = L2_2.GetCanvasNetwork
        L2_2 = L2_2(L3_2)
        L2_2 = L0_2[L2_2]
        if not L2_2 then
          L2_2 = L0_2.fb
        end
        L1_2.url = L2_2
      end
    end
  end
  ::lbl_157::
  L0_2 = application
  L0_2 = L0_2.collector
  L0_2.timeout = 10
end

L3_1.configure_statistics = L4_1
L3_1 = {}
L4_1 = L0_1.build
L4_1 = L4_1()
L3_1.build = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = application
  L2_2 = L2_2.collector
  L2_2.uid = A1_2
  L2_2 = application
  L2_2 = L2_2.profile
  L2_2 = L2_2.installed
  if not L2_2 and A1_2 ~= "unknown" and A1_2 ~= "generate" then
    L2_2 = application
    L2_2 = L2_2.profile
    L2_2.installed = true
    L3_2 = A0_2
    L2_2 = A0_2.send_install
    L2_2(L3_2)
  else
  end
  L2_2 = Application
  L2_2 = L2_2[3]
  L2_2 = L2_2.RegisterFirebaseUser
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.app
    L3_2 = L2_2
    L2_2 = L2_2.RegisterFirebaseUser
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_version
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.send_device
  L2_2(L3_2)
end

L3_1.setup = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = nx
  L1_2 = L1_2.StatCollector
  L1_2 = L1_2[2]
  L1_2 = L1_2.content_version
  if L1_2 then
    L1_2 = L0_1.static
    L1_2 = L1_2()
    A0_2.content = L1_2
    L1_2 = application
    L1_2 = L1_2.collector
    L2_2 = A0_2.content
    L1_2.content_version = L2_2
  end
end

L3_1.update_version = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = application
  L2_2 = L2_2.collector
  L3_2 = L2_2
  L2_2 = L2_2.add_event
  L4_2 = "payment"
  L5_2 = {}
  L6_2 = A0_2.build
  L5_2.build = L6_2
  L6_2 = A0_2.context
  L6_2 = L6_2.session_id
  L5_2.session_id = L6_2
  L6_2 = A1_2.product_type
  L5_2.product_type = L6_2
  L6_2 = A1_2.product_id
  L5_2.product = L6_2
  L6_2 = A1_2.def_cost
  L5_2.amount = L6_2
  L6_2 = A1_2.gems
  L5_2.count = L6_2
  L6_2 = A1_2.currency_code
  L5_2.currency = L6_2
  L6_2 = A1_2.stat_cost
  L5_2.currency_amount = L6_2
  L6_2 = A0_2.context
  if L6_2 then
    L6_2 = A0_2.context
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L6_2 = L6_2.team
    L6_2 = L6_2.level
  end
  L5_2.user_level = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1.donate = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "string" then
    A0_2.mechanics = A1_2
  else
    L2_2 = A1_2[1]
    A0_2.mechanics = L2_2
    L2_2 = pairs
    L3_2 = A1_2
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = type
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      if L7_2 == "string" then
        A0_2[L5_2] = L6_2
      end
    end
  end
  return A0_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = A0_2.build
  L2_2.build = L3_2
  L3_2 = A1_2.currency
  L2_2.type = L3_2
  L3_2 = A1_2.currency_sub_type
  L2_2.sub_type = L3_2
  L3_2 = A1_2.amount
  L2_2.count = L3_2
  L3_2 = A1_2.item_id
  L2_2.item = L3_2
  L3_2 = A1_2.value
  L2_2.value = L3_2
  L3_2 = A0_2.context
  if L3_2 then
    L3_2 = A0_2.context
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.team
    L3_2 = L3_2.level
    L2_2.user_level = L3_2
    L3_2 = A0_2.context
    L3_2 = L3_2.test_group
    L2_2.test_group = L3_2
    L3_2 = A0_2.context
    L3_2 = L3_2.session_id
    L2_2.session_id = L3_2
  end
  L3_2 = L4_1
  L4_2 = L2_2
  L5_2 = A1_2.mechanics
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.event_name = "spent"
  L4_2 = application
  L4_2 = L4_2.collector
  L5_2 = L4_2
  L4_2 = L4_2.add_event
  L6_2 = "event"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = Application
  L4_2 = L4_2[3]
  L4_2 = L4_2.SendFirebaseEvent
  if L4_2 then
    L4_2 = application
    L4_2 = L4_2.app
    L5_2 = L4_2
    L4_2 = L4_2.SendFirebaseEvent
    L6_2 = "spent"
    L7_2 = json
    L7_2 = L7_2.encode
    L8_2 = L3_2
    L7_2, L8_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L3_1.spent = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = A0_2.build
  L2_2.build = L3_2
  L3_2 = A1_2.currency
  L2_2.type = L3_2
  L3_2 = A1_2.currency_sub_type
  L2_2.sub_type = L3_2
  L3_2 = A1_2.amount
  L2_2.count = L3_2
  L3_2 = A1_2.item_id
  L2_2.item = L3_2
  L3_2 = A1_2.value
  L2_2.value = L3_2
  L3_2 = A1_2.gid
  L2_2.gid = L3_2
  L3_2 = A0_2.context
  if L3_2 then
    L3_2 = A0_2.context
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.team
    L3_2 = L3_2.level
    L2_2.user_level = L3_2
    L3_2 = A0_2.context
    L3_2 = L3_2.test_group
    L2_2.test_group = L3_2
    L3_2 = A0_2.context
    L3_2 = L3_2.session_id
    L2_2.session_id = L3_2
  end
  L3_2 = L4_1
  L4_2 = L2_2
  L5_2 = A1_2.mechanics
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.event_name = "gain"
  L4_2 = application
  L4_2 = L4_2.collector
  L5_2 = L4_2
  L4_2 = L4_2.add_event
  L6_2 = "event"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = Application
  L4_2 = L4_2[3]
  L4_2 = L4_2.SendFirebaseEvent
  if L4_2 then
    L4_2 = application
    L4_2 = L4_2.app
    L5_2 = L4_2
    L4_2 = L4_2.SendFirebaseEvent
    L6_2 = "gain"
    L7_2 = json
    L7_2 = L7_2.encode
    L8_2 = L3_2
    L7_2, L8_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L3_1.receive = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A2_2
  L4_2 = A0_2.build
  L3_2.build = L4_2
  L4_2 = A0_2.context
  if L4_2 then
    L4_2 = L1_1
    L5_2 = A2_2
    L6_2 = {}
    L7_2 = A0_2.context
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.team
    L7_2 = L7_2.level
    L6_2.user_level = L7_2
    L7_2 = A0_2.context
    L7_2 = L7_2.test_group
    L6_2.test_group = L7_2
    L7_2 = A0_2.context
    L7_2 = L7_2.session_id
    L6_2.session_id = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  end
  L4_2 = L3_2[1]
  if L4_2 then
    L4_2 = L3_2[1]
    L3_2.mechanics = L4_2
    L3_2[1] = nil
  end
  L3_2.event_name = A1_2
  L4_2 = print
  L5_2 = "[stat-event] "
  L6_2 = A1_2
  L7_2 = "/"
  L8_2 = tostring
  L9_2 = A2_2.k1
  if not L9_2 then
    L9_2 = ""
  end
  L8_2 = L8_2(L9_2)
  L9_2 = "/"
  L10_2 = tostring
  L11_2 = A2_2.k2
  if not L11_2 then
    L11_2 = ""
  end
  L10_2 = L10_2(L11_2)
  L11_2 = ":"
  L12_2 = tostring
  L13_2 = A2_2.count
  if not L13_2 then
    L13_2 = ""
  end
  L12_2 = L12_2(L13_2)
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
  L4_2(L5_2)
  L4_2 = application
  L4_2 = L4_2.collector
  L5_2 = L4_2
  L4_2 = L4_2.add_event
  L6_2 = "event"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = Application
  L4_2 = L4_2[3]
  L4_2 = L4_2.SendFirebaseEvent
  if L4_2 then
    L4_2 = application
    L4_2 = L4_2.app
    L5_2 = L4_2
    L4_2 = L4_2.SendFirebaseEvent
    L6_2 = A1_2
    L7_2 = json
    L7_2 = L7_2.encode
    L8_2 = L3_2
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

L3_1.send_event = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = Application
  L3_2 = L3_2[3]
  L3_2 = L3_2.SendFirebaseEvent
  if L3_2 then
    L3_2 = application
    L3_2 = L3_2.app
    L4_2 = L3_2
    L3_2 = L3_2.SendFirebaseEvent
    L5_2 = A1_2
    L6_2 = json
    L6_2 = L6_2.encode
    L7_2 = A2_2
    L6_2, L7_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
end

L3_1.send_firebase_event = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = application
  L2_2 = L2_2.resources
  L2_2 = L2_2.MemoryUsed
  L2_2 = L2_2 / 1048576
  L3_2 = Application
  L3_2 = L3_2[3]
  L3_2 = L3_2.GetTexturesMemoryUsage
  if L3_2 then
    L3_2 = application
    L3_2 = L3_2.app
    L4_2 = L3_2
    L3_2 = L3_2.GetTexturesMemoryUsage
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2 / 1048576
  end
  L3_2 = application
  L3_2 = L3_2.app
  L4_2 = L3_2
  L3_2 = L3_2.GetHeapMemoryUsage
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 / 1048576
  L4_2 = {}
  L5_2 = A0_2.build
  L4_2.build = L5_2
  L4_2.location = A1_2
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = application
  L6_2 = L6_2.app
  L6_2 = L6_2.FPS
  L5_2 = L5_2(L6_2)
  L4_2.fps = L5_2
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L4_2.tex = L5_2
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = collectgarbage
  L7_2 = "count"
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 / 1024
  L5_2 = L5_2(L6_2)
  L4_2.mem = L5_2
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.heap = L5_2
  L5_2 = A0_2.context
  if L5_2 then
    L5_2 = A0_2.context
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.team
    L5_2 = L5_2.level
    L4_2.user_level = L5_2
    L5_2 = A0_2.context
    L5_2 = L5_2.test_group
    L4_2.test_group = L5_2
    L5_2 = A0_2.context
    L5_2 = L5_2.session_id
    L4_2.session_id = L5_2
  end
  L5_2 = application
  L5_2 = L5_2.collector
  L6_2 = L5_2
  L5_2 = L5_2.add_event
  L7_2 = "performance"
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L3_1.sent_performance = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = A0_2.build
  L1_2.build = L2_2
  L2_2 = L0_1.static
  L2_2 = L2_2()
  L1_2.content = L2_2
  L2_2 = A0_2.context
  if L2_2 then
    L2_2 = A0_2.context
    L2_2 = L2_2.model
    L2_2 = L2_2.user
    L2_2 = L2_2.team
    L2_2 = L2_2.level
    L1_2.user_level = L2_2
    L2_2 = A0_2.context
    L2_2 = L2_2.test_group
    L1_2.test_group = L2_2
    L2_2 = A0_2.context
    L2_2 = L2_2.session_id
    L1_2.session_id = L2_2
  end
  L2_2 = application
  L2_2 = L2_2.collector
  L3_2 = L2_2
  L2_2 = L2_2.add_event
  L4_2 = "login"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = Application
  L2_2 = L2_2[3]
  L2_2 = L2_2.SendFirebaseEvent
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.app
    L3_2 = L2_2
    L2_2 = L2_2.SendFirebaseEvent
    L4_2 = "login"
    L5_2 = json
    L5_2 = L5_2.encode
    L6_2 = L1_2
    L5_2, L6_2 = L5_2(L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end

L3_1.send_login = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = A0_2.build
  L1_2.build = L2_2
  L2_2 = L0_1.static
  L2_2 = L2_2()
  L1_2.content = L2_2
  L2_2 = application
  L2_2 = L2_2.collector
  L3_2 = L2_2
  L2_2 = L2_2.add_event
  L4_2 = "install"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1.send_install = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = platform
  L1_2 = L1_2.net
  if L1_2 then
    L1_2 = platform
    L1_2 = L1_2.net
    if L1_2 ~= "CTRadioAccessTechnologyHSDPA" then
      L1_2 = platform
      L1_2 = L1_2.net
      if L1_2 ~= "CTRadioAccessTechnologyHSUPA" then
        L1_2 = platform
        L1_2 = L1_2.net
        if L1_2 ~= "CTRadioAccessTechnologyeHRPD" then
          goto lbl_19
        end
      end
    end
    L1_2 = platform
    L1_2.net = "3G+"
  end
  ::lbl_19::
  L1_2 = {}
  L2_2 = A0_2.build
  L1_2.build = L2_2
  L2_2 = L0_1.static
  L2_2 = L2_2()
  L1_2.content = L2_2
  L2_2 = platform
  L2_2 = L2_2.device
  L1_2.device_name = L2_2
  L2_2 = platform
  L2_2 = L2_2.os_name
  if not L2_2 then
    L2_2 = platform
    L2_2 = L2_2.os
  end
  L1_2.os = L2_2
  L2_2 = platform
  L2_2 = L2_2.net
  L1_2.net = L2_2
  L2_2 = platform
  L2_2 = L2_2.ip
  L1_2.ip = L2_2
  L2_2 = platform
  L2_2 = L2_2.net_op
  L1_2.operator = L2_2
  L2_2 = L1_2.device_name
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.sub
    L3_2 = L1_2.device_name
    L4_2 = -50
    L2_2 = L2_2(L3_2, L4_2)
  end
  L1_2.device_name = L2_2
  L2_2 = L1_2.os
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.sub
    L3_2 = L1_2.os
    L4_2 = -50
    L2_2 = L2_2(L3_2, L4_2)
  end
  L1_2.os = L2_2
  L2_2 = L1_2.net
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.sub
    L3_2 = L1_2.net
    L4_2 = -10
    L2_2 = L2_2(L3_2, L4_2)
  end
  L1_2.net = L2_2
  L2_2 = L1_2.operator
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.sub
    L3_2 = L1_2.operator
    L4_2 = -10
    L2_2 = L2_2(L3_2, L4_2)
  end
  L1_2.operator = L2_2
  L2_2 = platform
  L2_2 = L2_2.os
  if L2_2 ~= "emscripten" then
    L2_2 = math
    L2_2 = L2_2.floor
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.width
    L4_2 = application
    L4_2 = L4_2.size
    L4_2 = L4_2.scale
    L3_2 = L3_2 * L4_2
    L2_2 = L2_2(L3_2)
    L1_2.screen_width = L2_2
    L2_2 = math
    L2_2 = L2_2.floor
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.height
    L4_2 = application
    L4_2 = L4_2.size
    L4_2 = L4_2.scale
    L3_2 = L3_2 * L4_2
    L2_2 = L2_2(L3_2)
    L1_2.screen_height = L2_2
  end
  L2_2 = application
  L2_2 = L2_2.collector
  L3_2 = L2_2
  L2_2 = L2_2.add_event
  L4_2 = "device"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1.send_device = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2
  L3_2 = A0_2.build
  L2_2.build = L3_2
  L3_2 = nil
  L4_2 = A0_2.context
  if L4_2 then
    L4_2 = L1_1
    L5_2 = A1_2
    L6_2 = {}
    L7_2 = A0_2.context
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.team
    L7_2 = L7_2.level
    L6_2.user_level = L7_2
    L7_2 = A0_2.context
    L7_2 = L7_2.test_group
    L6_2.test_group = L7_2
    L7_2 = A0_2.context
    L7_2 = L7_2.session_id
    L6_2.session_id = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2 = L4_2
  end
  L4_2 = L2_2[1]
  if L4_2 then
    L3_2 = L2_2[1]
    L2_2[1] = nil
  end
  L2_2.event_name = L3_2
  L4_2 = application
  L4_2 = L4_2.collector
  L5_2 = L4_2
  L4_2 = L4_2.add_event
  L6_2 = "users_state"
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

L3_1.send_user_state = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = application
  L4_2 = L4_2.collector
  L5_2 = L4_2
  L4_2 = L4_2.add_error
  L6_2 = 1
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L3_1.report_error = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = application
  L2_2 = L2_2.app
  L3_2 = L2_2
  L2_2 = L2_2.CallExtension
  L4_2 = "gtm_track_event"
  L5_2 = json
  L5_2 = L5_2.encode
  L6_2 = A1_2
  L5_2, L6_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L3_1.send_gtm_event = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L3_2.name = A1_2
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = "unknown"
  end
  L3_2.k1 = L4_2
  L3_2.severity = "warning"
  L4_2 = A0_2.build
  L3_2.build = L4_2
  L4_2 = A0_2.context
  if L4_2 then
    L4_2 = A0_2.context
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.team
    L4_2 = L4_2.level
    L3_2.user_level = L4_2
    L4_2 = A0_2.context
    L4_2 = L4_2.test_group
    L3_2.test_group = L4_2
    L4_2 = A0_2.context
    L4_2 = L4_2.session_id
    L3_2.session_id = L4_2
  end
  L4_2 = application
  L4_2 = L4_2.collector
  L5_2 = L4_2
  L4_2 = L4_2.add_event
  L6_2 = "error"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L3_1.send_warning_event = L5_1
return L3_1
