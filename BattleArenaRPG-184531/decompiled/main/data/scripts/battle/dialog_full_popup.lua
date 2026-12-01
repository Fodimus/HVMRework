local L0_77133, L4_77137, L5_77138 = require, "utils.common", nil
L0_77133 = L0_77133(L4_77137)
L4_77137 = require
L5_77138 = "battle.dialog_popup"
L4_77137 = L4_77137(L5_77138)
L5_77138 = L0_77133.class
local L5_77138, L3_77136 = L5_77138(L4_77137), L4_77137

function L3_77136(A0_77139, A1_77140, A2_77141)
  L2_77135.baseclass._init(A0_77139, A1_77140)
  local L5_77143 = L2_77135.baseclass._init
  A0_77139.side = "right"
  A0_77139._scene = A2_77141
  L5_77143 = A0_77139.init_size
  L5_77143(A0_77139)
end

L5_77138._init = L3_77136

function L3_77136(A0_77144)
  local L1_77145
  L1_77145 = {}
  A0_77144.size_data = L1_77145
  L1_77145 = A0_77144.widget
  if L1_77145:isUserString("OriginSize") then
    A0_77144.size_data.origin_size = MyGUI.IntSize.parse(L1_77145:getUserString("OriginSize"))
    A0_77144.size_data._has_origin_size = true
  end
  local L2_77146, L3_77147 = L1_77145.isUserString, L1_77145, "MaxSize"
  L2_77146 = L2_77146(L3_77147, "MaxSize")
  if L2_77146 then
    L2_77146 = A0_77144.size_data
    L3_77147 = MyGUI
    L3_77147 = L3_77147.IntSize
    L3_77147 = L3_77147.parse
    local L4_77148, L5_77149 = L1_77145.getUserString, L1_77145, "MaxSize"
    local L4_77148, L5_77149, L6_77150 = L4_77148(L5_77149, "MaxSize")
    L3_77147 = L3_77147(L4_77148, L5_77149, L6_77150)
    L2_77146.max_size = L3_77147
    L2_77146 = A0_77144.size_data
    L2_77146._has_max_size = true
  end
end

L5_77138.init_size = L3_77136

function L3_77136(A0_77151, A1_77152, A2_77153)
  if A0_77151:is_visible() then
    A0_77151:hide()
  end
  ui_event_sound("tab_change")
  A0_77151.last_text = A2_77153
  local L3_77154, L4_77155 = A0_77151._setup, A0_77151, A1_77152
  L3_77154(L4_77155, A1_77152, A2_77153)
  L3_77154 = A0_77151.fader
  L4_77155 = L3_77154
  L3_77154 = L3_77154.show
  local L5_77156, L6_77157 = A0_77151:get_origin()
  L3_77154(L4_77155, L5_77156, L6_77157)
end

L5_77138.show = L3_77136

function L3_77136(A0_77158, A1_77159, A2_77160)
  A2_77160 = A2_77160 or A0_77158.last_text
  A0_77158:setup_text(A2_77160)
  local L3_77161, L4_77162 = A0_77158.update_position, A0_77158, A1_77159
  L3_77161(L4_77162, A1_77159)
  local L5_77163 = A1_77159
end

L5_77138._setup = L3_77136

function L3_77136(A0_77164, A1_77165)
  local L2_77166, L3_77167, L4_77168, L5_77169, L6_77170
  if A1_77165 then
    L2_77166 = A0_77164.side
    if L2_77166 == "left" then
      L2_77166 = A0_77164.widget
      L2_77166 = L2_77166.width
      L2_77166 = L2_77166 + 10
      if L2_77166 then
        goto lbl_12
      end
    end
    L2_77166 = -10
    ::lbl_12::
    L3_77167 = A0_77164.widget
    L3_77167 = L3_77167.height
    L3_77167 = L3_77167 - 60
    L4_77168 = {L5_77169, L6_77170}
    L5_77169 = A1_77165.x
    L5_77169 = L5_77169 - L2_77166
    L6_77170 = A1_77165.y
    L6_77170 = L6_77170 - L3_77167
    L5_77169 = A0_77164.widget
    L5_77169.position = L4_77168
  end
end

L5_77138.update_position = L3_77136

function L3_77136(A0_77171, A1_77172)
  A0_77171.side = A1_77172
  local L2_77173 = A0_77171.widget.findWidget, A0_77171.widget, "content"
  L2_77173 = L2_77173(A0_77171.widget, "content")
  if A1_77172 == "left" then
    A0_77171.widget:changeWidgetSkin("tutorial_popup_bg_down_right")
    L2_77173.position = MyGUI.IntPoint(5, L2_77173.top)
  else
    A0_77171.widget:changeWidgetSkin("tutorial_popup_bg_down_left")
    local L3_77174 = MyGUI.IntPoint, 13
    local L4_77175 = 13, L2_77173.top
    local L3_77174, L5_77176 = L3_77174(L4_77175, L2_77173.top), L2_77173.top
    L2_77173.position = L3_77174
  end
end

L5_77138.set_align = L3_77136

function L3_77136(A0_77177)
  if A0_77177:is_visible() then
    A0_77177:hide()
  end
  local L1_77178 = MyGUI.Gui.getInstancePtr().destroyWidget, MyGUI.Gui.getInstancePtr(), A0_77177.widget
  L1_77178(MyGUI.Gui.getInstancePtr(), A0_77177.widget)
  local L3_77179 = MyGUI.Gui.getInstancePtr()
  A0_77177.widget = nil
end

L5_77138.discard = L3_77136

function L3_77136(A0_77180, A1_77181)
  local L2_77182, L3_77183
  L2_77182 = false
  local L3_77183, L7_77187 = A0_77180.size, nil
  L7_77187 = L3_77183.width
  L7_77187 = L7_77187 + 10
  L3_77183.width = L7_77187
  L7_77187 = L3_77183.width
  if L7_77187 >= A1_77181.max_size.width then
    L7_77187 = A0_77180.findWidget
    local L5_77185 = A0_77180, "descr"
    local L7_77187, L6_77186 = L7_77187(L5_77185, "descr"), "descr"
    L5_77185 = L7_77187.textSize
    L6_77186 = math
    L6_77186 = L6_77186.min
    local L8_77188 = A1_77181.max_size.width, math.max, A1_77181.origin_size
    local L9_77189 = math.max, A1_77181.origin_size.width, L5_77185.width
    local L9_77189, L10_77190 = L9_77189(A1_77181.origin_size.width, L5_77185.width)
    L6_77186 = L6_77186(L8_77188, L9_77189, L10_77190, L9_77189(A1_77181.origin_size.width, L5_77185.width))
    L3_77183.width = L6_77186
    L2_77182 = true
  end
  A0_77180.size = L3_77183
  return L2_77182
end

function L5_77138.setup_text(A0_77197, A1_77198)
  local L2_77199, L3_77200
  L2_77199 = A0_77197.widget
  L3_77200 = A0_77197.size_data
  L2_77199.size = A0_77197.size_data.origin_size
  local L4_77201 = L2_77199.findWidget, L2_77199, "descr"
  L4_77201 = L4_77201(L2_77199, "descr")
  L4_77201.caption = A1_77198
  if L3_77200 then
    local L5_77202, L6_77203 = L4_77201.getUserString, L4_77201, "NeedResize"
    local L5_77202, L7_77204 = L5_77202(L6_77203, "NeedResize"), "NeedResize"
    if L5_77202 == "true" then
      L5_77202 = L4_77201.textSize
      L6_77203 = false
      L7_77204 = 0
      ::lbl_20::
      if (L5_77202.width > L4_77201.width or L5_77202.height > L4_77201.height) and not L6_77203 then
        if L7_77204 == 3 and L4_77201.height < L3_77200.max_size.height then
          L4_77137(L2_77199, L3_77200)
          L5_77202 = L4_77201.textSize
          L7_77204 = 0
          goto lbl_20
        end
        local L8_77205 = L3_77136, L2_77199
        local L9_77206 = L2_77199, L3_77200
        local L8_77205, L10_77207 = L8_77205(L9_77206, L3_77200), L3_77200
        L6_77203 = L8_77205
        L5_77202 = L4_77201.textSize
        L7_77204 = L7_77204 + 1
        goto lbl_20
      end
      L6_77203 = false
      while true do
        L8_77205 = L5_77202.height
        L9_77206 = L4_77201.height
        if not (L8_77205 > L9_77206) or L6_77203 then
          break
        end
        L8_77205 = L2_77199.size
        L9_77206 = L8_77205.height
        L9_77206 = L9_77206 + 10
        L8_77205.height = L9_77206
        L9_77206 = L8_77205.height
        L10_77207 = L3_77200.max_size
        L10_77207 = L10_77207.height
        if L9_77206 >= L10_77207 then
          L9_77206 = L3_77200.max_size
          L9_77206 = L9_77206.height
          L8_77205.height = L9_77206
          L6_77203 = true
        end
        L2_77199.size = L8_77205
        L5_77202 = L4_77201.textSize
      end
    end
  end
  L5_77202 = {L6_77203, L7_77204}
  L6_77203 = L2_77199.width
  L6_77203 = L6_77203 * 0.5
  L7_77204 = L2_77199.height
  L7_77204 = L7_77204 * 0.5
  L2_77199.Origin = L5_77202
end

function L5_77138.hide(A0_77208)
  local L1_77209 = L2_77135.baseclass.hide, A0_77208
  L1_77209(A0_77208)
  local L2_77210 = A0_77208
  A0_77208._show_timer = nil
  A0_77208.stable_speeker = nil
  L1_77209 = A0_77208._scene
  L1_77209.speeker = nil
end

function L5_77138.update(A0_77211, A1_77212)
  if A0_77211._show_timer and A0_77211:is_visible() then
    A0_77211._show_timer = A0_77211._show_timer - A1_77212
    if A0_77211._show_timer <= 0 then
      A0_77211:hide()
      return
    end
  end
  if A0_77211.stable_speeker then
    local L2_77213, L3_77214 = A0_77211:is_visible(), A0_77211
    if L2_77213 then
      L2_77213 = A0_77211.stable_speeker
      L3_77214 = L2_77213.root
      L3_77214 = L3_77214.LocalToGlobal
      L3_77214 = L3_77214(L3_77214, L2_77213:get_speech_pos())
      local L4_77215, L5_77216 = A0_77211.update_position, A0_77211, L3_77214
      L4_77215(L5_77216, L3_77214)
      local L6_77217 = L3_77214
    end
  end
end

return L5_77138
