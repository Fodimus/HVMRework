local L0_188019, L3_188022 = require, "utils.common"
L0_188019 = L0_188019(L3_188022)
L3_188022 = require
L3_188022 = L3_188022("utils.animation")
local L2_188021 = L0_188019.class()

function L2_188021._init(A0_188023, A1_188024)
  local L2_188025
  A0_188023._widget = A1_188024
  L2_188025 = nil
  if A1_188024:isUserString("icon") then
    L2_188025 = images:get((A1_188024:getUserString("icon"))) or error("not found " .. A1_188024:getUserString("icon"))
  elseif A1_188024:isUserString("resource") then
    local L7_188030 = A1_188024:getUserString("resource"), require("client.utils"), error, "unknown resource " .. A1_188024:getUserString("resource")
    L2_188025 = require("client.utils").get_currency_image((A1_188024:getUserString("resource"))) or error("unknown resource " .. A1_188024:getUserString("resource"))
  end
  L7_188030 = A1_188024.isTypeOf
  local L7_188030, L5_188028 = L7_188030(A1_188024, "ImageWidget"), A1_188024
  if L7_188030 and L2_188025 then
    A1_188024.image = L2_188025
  end
  A0_188023._icon = L2_188025
  L7_188030 = Sandbox
  L7_188030 = L7_188030.Processor
  L7_188030 = L7_188030()
  A0_188023._processor = L7_188030
  L7_188030 = A0_188023._widget
  L7_188030 = L7_188030.Transform
  if L7_188030 then
    L7_188030 = A0_188023._widget
    L7_188030 = L7_188030.Transform
    A0_188023._transform = L7_188030
    L7_188030 = A0_188023._widget
    L7_188030 = L7_188030.Thread
    A0_188023._thread = L7_188030
    L7_188030 = A0_188023._widget
    L5_188028 = {
      A0_188023._widget.width / 2,
      A0_188023._widget.height / 2
    }
    L7_188030.Origin = L5_188028
  end
end

function L2_188021.get_image(A0_188031)
  return A0_188031._icon
end

function L2_188021.get_pos(A0_188032)
  local L1_188033, L2_188034, L3_188035, L4_188036, L5_188037
  L1_188033 = A0_188032._widget
  L1_188033 = L1_188033.absolutePosition
  L2_188034 = {L3_188035, L4_188036}
  L3_188035 = L1_188033.left
  L4_188036 = A0_188032._widget
  L4_188036 = L4_188036.width
  L4_188036 = L4_188036 / 2
  L3_188035 = L3_188035 + L4_188036
  L4_188036 = L1_188033.top
  L5_188037 = A0_188032._widget
  L5_188037 = L5_188037.height
  L5_188037 = L5_188037 / 2
  L4_188036 = L4_188036 + L5_188037
  return L2_188034
end

function L2_188021.animate(A0_188038)
  local L1_188039 = A0_188038._thread
  if A0_188038._thread then
    L1_188039 = L2_188021.do_animate
    local L2_188040 = A0_188038._thread, A0_188038._transform
    local L3_188041 = A0_188038._transform, A0_188038._processor
    L1_188039(L2_188040, L3_188041, A0_188038._processor)
    local L4_188042 = A0_188038._processor
  end
end

function L2_188021.do_animate(A0_188043, A1_188044, A2_188045, A3_188046)
  local L4_188047, L5_188048
  L4_188047 = 1
  L5_188048 = A3_188046 and A3_188046 or 1.5
  local L6_188049 = Sandbox.ControllerScale, A1_188044
  local L6_188049, L7_188050 = L6_188049(A1_188044), A1_188044
  L7_188050 = {
    L8_188051,
    {
      {
        L6_188049,
        Begin = L5_188048,
        End = L4_188047
      },
      time = 0.3
    }
  }
  L7_188050.processor = A2_188045
  local L8_188051 = {
    {
      L6_188049,
      Begin = A1_188044.Scale,
      End = L5_188048
    },
    time = 0.2
  }
  L8_188051 = L1_188020.build_sequency
  L8_188051 = L8_188051(L7_188050)
  A0_188043:AddThread(L8_188051)
  local L11_188054 = A0_188043.AddThread
  L11_188054 = L8_188051.Start
  L11_188054(L8_188051)
  local L10_188053 = L8_188051
  return L8_188051
end

function L2_188021.do_pulse_animate(A0_188055, A1_188056, A2_188057, A3_188058, A4_188059)
  local L5_188060, L6_188061
  local L7_188062
  L5_188060 = A3_188058 and A3_188058 or 1.5
  L6_188061 = A4_188059 or 1.5
  L7_188062 = L0_188019.new
  local L8_188063 = {
    Sandbox.ControllerScale(A1_188056),
    Begin = A1_188056.Scale,
    End = L5_188060
  }
  L7_188062 = L7_188062(L8_188063)
  L8_188063 = L0_188019.new
  local L10_188065 = {
    Sandbox.ControllerBidirect(L7_188062)
  }, Sandbox.ControllerBidirect, L7_188062
  L8_188063 = L8_188063(L10_188065)
  L10_188065 = Sandbox
  L10_188065 = L10_188065.Processor
  L10_188065 = A2_188057 or L10_188065()
  local L13_188068 = L0_188019.new({
    L10_188065,
    Loop = true,
    Time = L6_188061,
    Controller = L8_188063
  }), A0_188055:AddThread((L0_188019.new({
    L10_188065,
    Loop = true,
    Time = L6_188061,
    Controller = L8_188063
  })))
  L13_188068:Start()
  local L12_188067 = L13_188068.Start
  return L13_188068
end

function L2_188021.animate_widget(A0_188069, A1_188070, A2_188071)
  local L3_188072 = A0_188069.Transform
  if not A0_188069.Transform then
    L3_188072 = error
    L3_188072("widget not animated")
  end
  L3_188072 = {
    L4_188073,
    A0_188069.height / 2
  }
  local L4_188073 = A0_188069.width / 2, A0_188069.height
  A0_188069.Origin = L3_188072
  L4_188073 = L2_188021.do_animate
  local L5_188074 = A0_188069.Thread, A0_188069.Transform
  local L6_188075 = A0_188069.Transform, A1_188070
  local L7_188076 = A1_188070, A2_188071
  do return L4_188073(L5_188074, L6_188075, L7_188076, A2_188071) end
  local L8_188077 = A2_188071
end

function L2_188021.pulse_widget(A0_188078, A1_188079, A2_188080, A3_188081, A4_188082)
  local L5_188083 = A0_188078.Transform
  if not A0_188078.Transform then
    L5_188083 = error
    L5_188083("widget not animated")
  end
  L5_188083 = {
    L6_188084,
    A0_188078.height / 2
  }
  local L6_188084 = A0_188078.width / 2, A0_188078.height
  L5_188083 = A4_188082 or {
    L6_188084,
    A0_188078.height / 2
  }
  A0_188078.Origin = L5_188083
  L6_188084 = L2_188021.do_pulse_animate
  local L7_188085 = A0_188078.Thread, A0_188078.Transform
  local L8_188086 = A0_188078.Transform, A1_188079
  local L9_188087 = A1_188079, A2_188080
  local L10_188088 = A2_188080, A3_188081
  do return L6_188084(L7_188085, L8_188086, L9_188087, L10_188088, A3_188081) end
  local L11_188089 = A3_188081
end

return L2_188021
