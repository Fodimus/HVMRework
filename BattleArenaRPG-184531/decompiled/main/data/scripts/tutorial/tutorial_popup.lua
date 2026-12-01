local L0_187039 = require, "utils.common"
local L0_187039, L1_187040 = L0_187039("utils.common"), "utils.common"
L1_187040 = require
local L1_187040, L2_187041 = L1_187040("ui.notification_popup"), "ui.notification_popup"
L2_187041 = require
L2_187041 = L2_187041("ui.anim.bubble")
local L3_187042 = L0_187039.class, L1_187040
local L3_187042, L4_187043 = L3_187042(L1_187040), L1_187040

function L4_187043(A0_187044, A1_187045, A2_187046)
  local L3_187047
  L3_187047 = A2_187046 or {}
  A0_187044.widget = A1_187045
  A1_187045.visible = false
  A0_187044.show_sound = A1_187045:getUserString("ShowSound")
  A0_187044.fader = L2_187041(A1_187045)
  if A0_187044.widget:isUserString("origin") then
    local L7_187051 = MyGUI.IntPoint.parse
    repeat
      L7_187051 = L7_187051(A0_187044.widget:getUserString("origin"))
      A0_187044._origin = L7_187051
      do break end -- pseudo-goto
      L7_187051 = MyGUI
      L7_187051 = L7_187051.IntPoint
      L7_187051 = L7_187051(A0_187044.widget.width / 2, A0_187044.widget.height / 2)
      A0_187044._origin = L7_187051
    until true
  end
  L7_187051 = A0_187044.init_size
  local L5_187049 = A0_187044, L3_187047
  L7_187051(L5_187049, L3_187047)
  local L6_187050 = L3_187047
  L7_187051 = L3_187047.skin_prefix
  L7_187051 = L7_187051 or "ng_common_popup"
  A0_187044.skin_prefix = L7_187051
end

L3_187042._init = L4_187043

function L4_187043(A0_187052, A1_187053, A2_187054, A3_187055)
  A0_187052:_play_sound(A3_187055)
  local L4_187056, L5_187057 = A0_187052._setup, A0_187052, A1_187053
  L4_187056(L5_187057, A1_187053, A2_187054)
  L4_187056 = A0_187052.fader
  L5_187057 = L4_187056
  L4_187056 = L4_187056.show
  local L6_187058, L7_187059 = A0_187052:get_origin()
  L4_187056(L5_187057, L6_187058, L7_187059)
end

L3_187042.show = L4_187043

function L4_187043(A0_187060)
  A0_187060.fader:hide()
  local L2_187061 = A0_187060.fader.hide
end

L3_187042.hide = L4_187043

function L4_187043(A0_187062, A1_187063)
  local L2_187064, L3_187065 = A0_187062:is_visible(), A0_187062
  if L2_187064 then
    L3_187065 = A0_187062
    L2_187064 = A0_187062._update_position
    local L4_187066, L5_187067 = A0_187062.update_align, A0_187062, A1_187063
    local L4_187066, L5_187067, L6_187068 = L4_187066(L5_187067, A1_187063)
    L2_187064(L3_187065, L4_187066, L5_187067, L6_187068)
  end
end

L3_187042.realign = L4_187043
return L3_187042
