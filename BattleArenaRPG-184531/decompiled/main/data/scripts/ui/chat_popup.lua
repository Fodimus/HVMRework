local L0_188351 = require, "utils.common"
local L0_188351, L1_188352 = L0_188351("utils.common"), "utils.common"
L1_188352 = require
local L1_188352, L2_188353 = L1_188352("ui.notification_popup"), "ui.notification_popup"
L2_188353 = require
L2_188353 = L2_188353("ui.anim.bubble")
local L3_188354 = L0_188351.class, L1_188352
local L3_188354, L4_188355 = L3_188354(L1_188352), L1_188352

function L4_188355(A0_188356, A1_188357, A2_188358)
  local L3_188359
  L3_188359 = A2_188358 or {}
  A0_188356.widget = A1_188357
  A1_188357.visible = false
  A0_188356.show_sound = A1_188357:getUserString("ShowSound")
  A0_188356.fader = L2_188353(A1_188357)
  if A0_188356.widget:isUserString("origin") then
    local L7_188363 = MyGUI.IntPoint.parse
    repeat
      L7_188363 = L7_188363(A0_188356.widget:getUserString("origin"))
      A0_188356._origin = L7_188363
      do break end -- pseudo-goto
      L7_188363 = MyGUI
      L7_188363 = L7_188363.IntPoint
      L7_188363 = L7_188363(A0_188356.widget.width / 2, A0_188356.widget.height / 2)
      A0_188356._origin = L7_188363
    until true
  end
  L7_188363 = A0_188356.init_size
  local L5_188361 = A0_188356, L3_188359
  L7_188363(L5_188361, L3_188359)
  local L6_188362 = L3_188359
  L7_188363 = L3_188359.skin_prefix
  L7_188363 = L7_188363 or "ng_common_popup"
  A0_188356.skin_prefix = L7_188363
  A0_188356._visible = false
end

L3_188354._init = L4_188355

function L4_188355(A0_188364, A1_188365, A2_188366, A3_188367)
  if not A0_188364._visible then
    A0_188364._visible = true
    A0_188364:_play_sound(A3_188367)
    local L4_188368, L5_188369 = A0_188364._setup, A0_188364, A1_188365
    L4_188368(L5_188369, A1_188365, A2_188366)
    L4_188368 = A0_188364.fader
    L5_188369 = L4_188368
    L4_188368 = L4_188368.show
    local L6_188370, L7_188371 = A0_188364:get_origin()
    L4_188368(L5_188369, L6_188370, L7_188371)
  end
end

L3_188354.show = L4_188355

function L4_188355(A0_188372)
  if A0_188372._visible then
    A0_188372._visible = false
    A0_188372.fader:hide()
    local L2_188373 = A0_188372.fader.hide
  end
end

L3_188354.hide = L4_188355
return L3_188354
