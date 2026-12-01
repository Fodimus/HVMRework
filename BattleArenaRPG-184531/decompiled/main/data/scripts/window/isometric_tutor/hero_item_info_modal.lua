local L0_267039 = require, "utils.common"
local L0_267039, L1_267040 = L0_267039("utils.common"), "utils.common"
L1_267040 = require
L1_267040 = L1_267040("window.hero_item.hero_item_info_modal")
local L2_267041 = L0_267039.class, L1_267040
local L2_267041, L3_267042 = L2_267041(L1_267040), L1_267040
L2_267041.name = "tutorial_hero_isometric_tutor_item_info_modal"

function L3_267042(A0_267043)
  L2_267041.baseclass.on_show(A0_267043)
  A0_267043.root:findWidget("recipe").visible = false
  local L1_267044, L2_267045 = A0_267043.root.findWidget, A0_267043.root, "equip"
  L1_267044 = L1_267044(L2_267045, "equip")
  L2_267045 = A0_267043.root
  L2_267045 = L2_267045.width
  L2_267045 = L2_267045 - L1_267044.width
  L2_267045 = L2_267045 * 0.5
  local L3_267046 = MyGUI.IntPoint, L2_267045
  local L4_267047 = L2_267045, L1_267044.top
  local L3_267046, L5_267048 = L3_267046(L4_267047, L1_267044.top), L1_267044.top
  L1_267044.position = L3_267046
end

L2_267041.on_show = L3_267042

function L3_267042(A0_267049)
  L2_267041.baseclass.on_show(A0_267049)
  A0_267049.root:findWidget("recipe").visible = false
  local L1_267050, L2_267051 = A0_267049.root.findWidget, A0_267049.root, "equip"
  L1_267050 = L1_267050(L2_267051, "equip")
  L2_267051 = A0_267049.root
  L2_267051 = L2_267051.width
  L2_267051 = L2_267051 - L1_267050.width
  L2_267051 = L2_267051 * 0.5
  local L3_267052 = MyGUI.IntPoint, L2_267051
  local L4_267053 = L2_267051, L1_267050.top
  local L3_267052, L5_267054 = L3_267052(L4_267053, L1_267050.top), L1_267050.top
  L1_267050.position = L3_267052
end

L2_267041.on_show = L3_267042

function L3_267042(A0_267055, ...)
  L2_267041.baseclass.close_info(A0_267055, ...)
  local L1_267056, L2_267057 = A0_267055.root.findWidget, A0_267055.root, "recipe"
  local L1_267056, L3_267058 = L1_267056(L2_267057, "recipe"), "recipe"
  L1_267056.visible = false
end

L2_267041.close_info = L3_267042
return L2_267041
