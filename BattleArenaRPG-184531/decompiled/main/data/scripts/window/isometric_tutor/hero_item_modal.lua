local L0_267059 = require, "utils.common"
local L0_267059, L1_267060 = L0_267059("utils.common"), "utils.common"
L1_267060 = require
L1_267060 = L1_267060("window.hero_item.hero_item_modal")
local L2_267061 = L0_267059.class, L1_267060
local L2_267061, L3_267062 = L2_267061(L1_267060), L1_267060
L2_267061.name = "tutorial_hero_get_item"

function L3_267062(A0_267063, A1_267064, A2_267065)
  local L4_267066 = L2_267061.baseclass._init, A0_267063, A1_267064
  local L5_267067 = A0_267063, A1_267064, A2_267065
  L4_267066(L5_267067, A1_267064, A2_267065)
  local L6_267068 = A1_267064
end

L2_267061._init = L3_267062

function L3_267062(A0_267069)
  L2_267061.baseclass.on_show(A0_267069)
  A0_267069.root:findWidget("recipe").visible = false
  local L1_267070, L2_267071 = A0_267069.root.findWidget, A0_267069.root, "equip"
  L1_267070 = L1_267070(L2_267071, "equip")
  L2_267071 = A0_267069.root
  L2_267071 = L2_267071.width
  L2_267071 = L2_267071 - L1_267070.width
  L2_267071 = L2_267071 * 0.5
  local L3_267072 = MyGUI.IntPoint, L2_267071
  local L4_267073 = L2_267071, L1_267070.top
  local L3_267072, L5_267074 = L3_267072(L4_267073, L1_267070.top), L1_267070.top
  L1_267070.position = L3_267072
end

L2_267061.on_show = L3_267062

function L3_267062(A0_267075)
  L2_267061.baseclass.on_show_modal(A0_267075)
  A0_267075.root:findWidget("recipe").visible = false
  local L1_267076, L2_267077 = A0_267075.root.findWidget, A0_267075.root, "equip"
  L1_267076 = L1_267076(L2_267077, "equip")
  L2_267077 = A0_267075.root
  L2_267077 = L2_267077.width
  L2_267077 = L2_267077 - L1_267076.width
  L2_267077 = L2_267077 * 0.5
  local L3_267078 = MyGUI.IntPoint, L2_267077
  local L4_267079 = L2_267077, L1_267076.top
  local L3_267078, L5_267080 = L3_267078(L4_267079, L1_267076.top), L1_267076.top
  L1_267076.position = L3_267078
end

L2_267061.on_show_modal = L3_267062

function L3_267062(A0_267081, ...)
  L2_267061.baseclass.close_info(A0_267081, ...)
  local L1_267082, L2_267083 = A0_267081.root.findWidget, A0_267081.root, "recipe"
  local L1_267082, L3_267084 = L1_267082(L2_267083, "recipe"), "recipe"
  L1_267082.visible = false
end

L2_267061.close_info = L3_267062
return L2_267061
