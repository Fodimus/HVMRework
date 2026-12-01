local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "ui.anim.bubble"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = 3
L5_1 = L1_1.class
L6_1 = L0_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2, L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._widget
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "emoji"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._anim = L1_2
  L1_2 = A0_2._widget
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "emoji_bg"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._anim_bg = L1_2
  L1_2 = A0_2._widget
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "text"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._text = L1_2
  L1_2 = L2_1.settings
  L1_2 = L1_2.pvp_emoji_time
  if not L1_2 then
    L1_2 = L4_1
  end
  A0_2._emoji_show_time = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.on_hide_complete
  L1_2(L2_2)
  L1_2 = A0_2._anim_bg
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonPressed
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._text
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonPressed
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = L3_1.load_spine_skeleton
  L2_2 = "/images/animations/emoji.nxa"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.data
  L3_2 = L2_2
  L2_2 = L2_2.SetDefaultMix
  L4_2 = 0
  L2_2(L3_2, L4_2)
end

L5_1._init = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = L4_1
  A0_2.show_time = L1_2
  L1_2 = ui_event_sound
  L2_2 = "aerosol_can_top_off_01"
  L1_2(L2_2)
end

L5_1.show = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.show_time
  if L2_2 then
    L2_2 = A0_2.show_time
    L2_2 = L2_2 - A1_2
    A0_2.show_time = L2_2
    L2_2 = A0_2.show_time
    if L2_2 < 0 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L5_1.update = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = assert
  L3_2 = A0_2._anim
  L2_2(L3_2)
  L2_2 = A0_2._anim
  L2_2.visible = true
  L2_2 = A0_2._anim_bg
  L2_2.visible = true
  L2_2 = A0_2._text
  L2_2.visible = false
  L2_2 = A0_2._anim
  L2_2 = L2_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.StartAnimation
  L4_2 = A1_2
  L5_2 = 0
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.show
  L2_2(L3_2)
end

L5_1.show_anim = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._anim
  L2_2.visible = false
  L2_2 = A0_2._anim_bg
  L2_2.visible = false
  L2_2 = A0_2._text
  L2_2.visible = true
  L2_2 = A0_2._text
  L2_2.caption = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.show
  L2_2(L3_2)
end

L5_1.show_text = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_hide_complete
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.show_time = nil
  L1_2 = A0_2._anim
  L1_2.visible = false
  L1_2 = A0_2._text
  L1_2.visible = false
end

L5_1.on_hide_complete = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.hide
  L1_2(L2_2)
  A0_2.show_time = nil
end

L5_1.close = L6_1
L6_1 = {}

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.pvp_gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "opp_speech"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L5_1
    L3_2 = L1_2
    L4_2 = {}
    L2_2 = L2_2(L3_2, L4_2)
    A0_2._opp_speech = L2_2
  end
  L2_2 = A0_2.pvp_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "my_speech"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2 = L2_2
  if L1_2 then
    L2_2 = L5_1
    L3_2 = L1_2
    L4_2 = {}
    L2_2 = L2_2(L3_2, L4_2)
    A0_2._my_speech = L2_2
  end
  L2_2 = A0_2.pvp_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "emoji_panel"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.visible = false
    L3_2 = L2_2.Color
    L3_2.Alpha = 0
  end
end

L6_1.bind_emoji_speech = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._emoji_disabled
  if L2_2 then
    return
  end
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "on_opp_emoji"
  L4_2 = L1_1.tostring
  L5_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  if A1_2 then
    L2_2 = A1_2.type
    if L2_2 == "anim" then
      L2_2 = A1_2.variant
      if L2_2 then
        L2_2 = A0_2._opp_speech
        if L2_2 then
          L2_2 = A0_2._opp_speech
          L3_2 = L2_2
          L2_2 = L2_2.show_anim
          L4_2 = A1_2.variant
          L2_2(L3_2, L4_2)
      end
    end
  end
  elseif A1_2 then
    L2_2 = A1_2.type
    if L2_2 == "text" then
      L2_2 = A1_2.variant
      if L2_2 then
        L2_2 = A0_2._opp_speech
        if L2_2 then
          L2_2 = A0_2._opp_speech
          L3_2 = L2_2
          L2_2 = L2_2.show_text
          L4_2 = TRSTR
          L5_2 = A1_2.variant
          L4_2 = L4_2[L5_2]
          L2_2(L3_2, L4_2)
        end
      end
    end
  end
end

L6_1.on_opp_emoji = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "on_my_emoji"
  L4_2 = L1_1.tostring
  L5_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  if A1_2 then
    L2_2 = A1_2.type
    if L2_2 == "anim" then
      L2_2 = A1_2.variant
      if L2_2 then
        L2_2 = A0_2._my_speech
        if L2_2 then
          L2_2 = A0_2._my_speech
          L3_2 = L2_2
          L2_2 = L2_2.show_anim
          L4_2 = A1_2.variant
          L2_2(L3_2, L4_2)
      end
    end
  end
  elseif A1_2 then
    L2_2 = A1_2.type
    if L2_2 == "text" then
      L2_2 = A1_2.variant
      if L2_2 then
        L2_2 = A0_2._my_speech
        if L2_2 then
          L2_2 = A0_2._my_speech
          L3_2 = L2_2
          L2_2 = L2_2.show_text
          L4_2 = TRSTR
          L5_2 = A1_2.variant
          L4_2 = L4_2[L5_2]
          L2_2(L3_2, L4_2)
        end
      end
    end
  end
end

L6_1.on_my_emoji = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._my_speech
  if L2_2 then
    L2_2 = A0_2._my_speech
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2._opp_speech
  if L2_2 then
    L2_2 = A0_2._opp_speech
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L6_1.update_emoji_speech = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  A0_2._emoji_disabled = true
  L1_2 = A0_2._opp_speech
  if L1_2 then
    L1_2 = A0_2._opp_speech
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
end

L6_1.disable_emoji = L7_1
return L6_1
