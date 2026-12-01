local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.vip.vip_chest_panel"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "vip_info"
L8_1 = 6
L9_1 = 3
L10_1 = 2

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/vip_info/window.layout"
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = {}
  end
  A0_2._data = L2_2
end

L7_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1
  L2_2 = A0_2
  L3_2 = A0_2.root
  L4_2 = false
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._vip_chest_panel = L1_2
  L1_2 = A0_2._data
  L1_2 = L1_2.hide_vip_up
  if L1_2 then
    L1_2 = A0_2._vip_chest_panel
    L1_2 = L1_2.hide_vip_up
    if L1_2 then
      L1_2 = A0_2._vip_chest_panel
      L2_2 = L1_2
      L1_2 = L1_2.hide_vip_up
      L1_2(L2_2)
    end
  end
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.level
  A0_2.my_level = L1_2
  L2_2 = L0_1.ifind
  L3_2 = L2_1.vip_levels
  L3_2 = L3_2.by_level_sorted
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.level
    L2_3 = L1_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.level_idx = L2_2
  L2_2 = A0_2.level_idx
  L3_2 = L2_1.vip_levels
  L3_2 = L3_2.by_level_sorted
  L3_2 = #L3_2
  if L2_2 == L3_2 then
    L2_2 = A0_2.level_idx
    L2_2 = L2_2 - 1
    A0_2.level_idx = L2_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "current_vip_level"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "current_vip_level_prefix"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.textSize
  L4_2 = L4_2.width
  L5_2 = L3_2.width
  if L4_2 < L5_2 then
    L5_2 = L3_2.width
    L5_2 = L5_2 - L4_2
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L4_2
    L8_2 = L3_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.size = L6_2
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L2_2.left
    L7_2 = L7_2 - L5_2
    L8_2 = L2_2.top
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.position = L6_2
  end
  L5_2 = L5_1.format_vip
  L6_2 = L1_2
  L5_2 = L5_2(L6_2)
  L2_2.caption = L5_2
  L5_2 = L2_1.vip_levels
  L5_2 = L5_2.by_level
  L6_2 = L1_2 + 1
  L5_2 = L5_2[L6_2]
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "current_vip_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "progress_label"
  L7_2 = L7_2(L8_2, L9_2)
  if L5_2 then
    L8_2 = L5_2.required_base_crystal
    L9_2 = L3_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.user
    L9_2 = L9_2.stats
    L9_2 = L9_2.vip_points
    L6_2.progressRange = L8_2
    L6_2.progressPosition = L9_2
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["vip_shop.vip_points_progress_format"]
    L13_2 = L4_1.int_to_string
    L14_2 = L9_2
    L13_2 = L13_2(L14_2)
    L11_2.points_have = L13_2
    L13_2 = L4_1.int_to_string
    L14_2 = L8_2
    L13_2 = L13_2(L14_2)
    L11_2.points_req = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L7_2.caption = L10_2
  else
    L6_2.progressRange = 100
    L6_2.progressPosition = 100
    L8_2 = TRSTR
    L8_2 = L8_2["vip_info.maximum"]
    L7_2.caption = L8_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.setup_chest
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.setup_info_container
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.realign_columns
  L8_2(L9_2)
end

L7_1.on_show = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_chest
  L1_2(L2_2)
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.setScrollPosForce
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = A0_2.level_idx
  L4_2 = L4_2 - 1
  L4_2 = -L4_2
  L5_2 = A0_2.horizontal_ext_width
  L4_2 = L4_2 * L5_2
  L5_2 = 0
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.realign_columns
  L1_2(L2_2)
end

L7_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._vip_chest_panel
  L2_2 = L1_2
  L1_2 = L1_2.update
  L1_2(L2_2)
end

L7_1.setup_chest = L11_1
L11_1 = "#29FF4D"

function L12_1(A0_2)
  local L1_2
  if A0_2 then
    L1_2 = "+"
    if L1_2 then
      goto lbl_7
    end
  end
  L1_2 = "-"
  ::lbl_7::
  return L1_2
end

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2 or L1_2
  if not (A0_2 and 0 < A0_2) or not A0_2 then
    L1_2 = "-"
  end
  return L1_2
end

function L14_1(A0_2)
  local L1_2, L2_2
  if A0_2 and 0 < A0_2 then
    L1_2 = tostring
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    L2_2 = "%"
    L1_2 = L1_2 .. L2_2
    if L1_2 then
      goto lbl_13
    end
  end
  L1_2 = "-"
  ::lbl_13::
  return L1_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L2_1.chest_shops
  L2_2 = L2_2.by_type
  L2_2 = L2_2[A0_2]
  L3_2 = {}
  L4_2 = false
  L5_2 = ipairs
  L6_2 = L2_2.chests
  L6_2 = L6_2.by_num_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A1_2.by_chest_type
    L11_2 = L9_2.chest_type_name
    L10_2 = L10_2[L11_2]
    if L10_2 then
      L11_2 = L10_2.max_buy
      if L11_2 then
        goto lbl_20
      end
    end
    L11_2 = -1
    ::lbl_20::
    L12_2 = L9_2.num
    L3_2[L12_2] = L11_2
    if L11_2 == -1 then
      L4_2 = true
    end
  end
  if L4_2 then
    L5_2 = TRSTR
    L5_2 = L5_2["vip_info.not_limited"]
    return L5_2
  end
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L5_2 = L5_2 + L10_2
  end
  return L5_2
end

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1
  L2_2 = "gold"
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1
  L2_2 = "arena_coins"
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1
  L2_2 = "spaceport_coins"
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1
  L2_2 = "tournament_coins"
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1
  L2_2 = "skin_coins"
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1
  L2_2 = "dungeon_coins"
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2
  if A0_2 then
    if A1_2 then
      L2_2 = "+"
      if L2_2 then
        goto lbl_14
      end
    end
    L2_2 = L11_1
    L3_2 = "+"
    L2_2 = L2_2 .. L3_2
    if L2_2 then
      goto lbl_14
    end
  end
  L2_2 = "-"
  ::lbl_14::
  return L2_2
end

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A0_2 and 0 < A0_2 then
    L2_2 = A1_2 or L2_2
    if not A1_2 then
      L2_2 = 0
    end
    L2_2 = A0_2 - L2_2
    if 0 < L2_2 then
      L3_2 = tostring
      L4_2 = A0_2
      L3_2 = L3_2(L4_2)
      L4_2 = " ("
      L5_2 = L11_1
      L6_2 = "+"
      L7_2 = tostring
      L8_2 = L2_2
      L7_2 = L7_2(L8_2)
      L8_2 = "#FFFFFF)"
      L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
      return L3_2
    end
    return A0_2
  end
  L2_2 = "-"
  return L2_2
end

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A0_2 and 0 < A0_2 then
    L2_2 = A1_2 or L2_2
    if not A1_2 then
      L2_2 = 0
    end
    L2_2 = A0_2 - L2_2
    if 0 < L2_2 then
      L3_2 = tostring
      L4_2 = A0_2
      L3_2 = L3_2(L4_2)
      L4_2 = "% ("
      L5_2 = L11_1
      L6_2 = "+"
      L7_2 = tostring
      L8_2 = L2_2
      L7_2 = L7_2(L8_2)
      L8_2 = "%#FFFFFF)"
      L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
      return L3_2
    end
    L3_2 = tostring
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    L4_2 = "%"
    L3_2 = L3_2 .. L4_2
    return L3_2
  end
  L2_2 = "-"
  return L2_2
end

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = L15_1
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.chest_shops
  L4_2 = L4_2.by_type
  L4_2 = L4_2[A0_2]
  L5_2 = nil
  L6_2 = 0
  L7_2 = {}
  L8_2 = false
  L9_2 = ipairs
  L10_2 = L4_2.chests
  L10_2 = L10_2.by_num_sorted
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = A1_2.by_chest_type
    L15_2 = L13_2.chest_type_name
    L14_2 = L14_2[L15_2]
    L15_2 = A2_2 or L15_2
    if A2_2 then
      L15_2 = A2_2.by_chest_type
      L16_2 = L13_2.chest_type_name
      L15_2 = L15_2[L16_2]
    end
    if L14_2 then
      L16_2 = L14_2.max_buy
      if L16_2 then
        goto lbl_31
      end
    end
    L16_2 = -1
    ::lbl_31::
    if L15_2 then
      L17_2 = L15_2.max_buy
      if L17_2 then
        goto lbl_42
      end
    end
    if L14_2 then
      L17_2 = 0
      if L17_2 then
        goto lbl_42
      end
    end
    L17_2 = -1
    ::lbl_42::
    L18_2 = L13_2.num
    L19_2 = L16_2 - L17_2
    L7_2[L18_2] = L19_2
    L18_2 = L13_2.num
    L18_2 = L7_2[L18_2]
    if L18_2 < 0 then
      L8_2 = true
    end
    L18_2 = math
    L18_2 = L18_2.abs
    L19_2 = L13_2.num
    L19_2 = L7_2[L19_2]
    L18_2 = L18_2(L19_2)
    L6_2 = L6_2 + L18_2
  end
  if L8_2 then
    L9_2 = " ("
    L10_2 = L11_1
    L11_2 = "+"
    L12_2 = TRSTR
    L12_2 = L12_2["vip_info.not_limited"]
    L5_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
  else
    L9_2 = 0
    L10_2 = ipairs
    L11_2 = L7_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L9_2 = L9_2 + L14_2
    end
    L10_2 = " ("
    L11_2 = L11_1
    L12_2 = "+"
    L13_2 = tostring
    L14_2 = L9_2
    L13_2 = L13_2(L14_2)
    L5_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
  end
  L9_2 = L5_2
  L10_2 = "#FFFFFF)"
  L5_2 = L9_2 .. L10_2
  if 0 < L6_2 then
    L9_2 = L3_2
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    return L9_2
  end
  return L3_2
end

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L25_1
  L3_2 = "gold"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L25_1
  L3_2 = "arena_coins"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L25_1
  L3_2 = "spaceport_coins"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L25_1
  L3_2 = "tournament_coins"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L25_1
  L3_2 = "skin_coins"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L25_1
  L3_2 = "dungeon_coins"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L32_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2 or nil
  if A0_2 then
    L2_2 = not A1_2
  end
  return L2_2
end

function L33_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2 or nil
  L2_2 = A0_2 and (not A1_2 or A1_2 < A0_2) and 0 < A0_2
  return L2_2
end

function L34_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L2_1.chest_shops
  L3_2 = L3_2.by_type
  L3_2 = L3_2[A0_2]
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L3_2.chests
  L6_2 = L6_2.by_num_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A1_2.by_chest_type
    L11_2 = L9_2.chest_type_name
    L10_2 = L10_2[L11_2]
    L11_2 = A2_2 or L11_2
    if A2_2 then
      L11_2 = A2_2.by_chest_type
      L12_2 = L9_2.chest_type_name
      L11_2 = L11_2[L12_2]
    end
    if L10_2 then
      L12_2 = L10_2.max_buy
      if L12_2 then
        goto lbl_24
      end
    end
    L12_2 = -1
    ::lbl_24::
    if L11_2 then
      L13_2 = L11_2.max_buy
      if L13_2 then
        goto lbl_35
      end
    end
    if L10_2 then
      L13_2 = 0
      if L13_2 then
        goto lbl_35
      end
    end
    L13_2 = -1
    ::lbl_35::
    L14_2 = math
    L14_2 = L14_2.abs
    L15_2 = L12_2 - L13_2
    L14_2 = L14_2(L15_2)
    L4_2 = L4_2 + L14_2
  end
  L5_2 = 0 < L4_2
  return L5_2
end

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L34_1
  L3_2 = "gold"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L34_1
  L3_2 = "arena_coins"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L37_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L34_1
  L3_2 = "spaceport_coins"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L34_1
  L3_2 = "tournament_coins"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L39_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L34_1
  L3_2 = "skin_coins"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L34_1
  L3_2 = "dungeon_coins"
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

L41_1 = {}
L42_1 = {}
L42_1.field = "buy_energy_max"
L42_1.icon = "quests_icons/task_energy_icon.nxi"
L42_1.format = L13_1
L42_1.ext_format = L23_1
L42_1.is_better = L33_1
L43_1 = {}
L43_1.field = "level_bonus"
L43_1.icon = "coins_heaps/gems.jpg"
L43_1.format = L14_1
L43_1.ext_format = L24_1
L43_1.is_better = L33_1
L44_1 = {}
L44_1.field = "buy_skillpoints_cd_reset"
L44_1.icon = "skill_icon/10016.jpg"
L44_1.format = L13_1
L44_1.ext_format = L23_1
L44_1.is_better = L33_1
L45_1 = {}
L45_1.field = "raid_multiple"
L45_1.icon = "vip/icon_vip_yellow.nxi"
L45_1.format = L12_1
L45_1.ext_format = L22_1
L45_1.is_better = L32_1
L46_1 = {}
L46_1.field = "max_skillpoints"
L46_1.icon = "skill_icon/10001.jpg"
L46_1.format = L13_1
L46_1.ext_format = L23_1
L46_1.is_better = L33_1
L47_1 = {}
L47_1.field = "crystals_max_enchancement"
L47_1.icon = "quests_icons/daily_quest_icon_enhance.nxi"
L47_1.format = L12_1
L47_1.ext_format = L22_1
L47_1.is_better = L32_1
L48_1 = {}
L48_1.field = "summon_trade_ship"
L48_1.icon = "vip/icon_vip_red.nxi"
L48_1.format = L12_1
L48_1.ext_format = L22_1
L48_1.is_better = L32_1
L49_1 = {}
L49_1.field = "summon_pirate_ship"
L49_1.icon = "vip/icon_vip_blue.nxi"
L49_1.format = L12_1
L49_1.ext_format = L22_1
L49_1.is_better = L32_1
L50_1 = {}
L50_1.field = "max_mercenary_heroes"
L50_1.icon = "quests_icons/daily_quest_icon_mercenary.nxi"
L50_1.format = L13_1
L50_1.ext_format = L23_1
L50_1.is_better = L33_1
L51_1 = {}
L51_1.field = "spaceport_money_bonus"
L51_1.icon = "quests_icons/daily_quest_icon_spaceport.nxi"
L51_1.format = L14_1
L51_1.ext_format = L24_1
L51_1.is_better = L33_1
L52_1 = {}
L52_1.field = "speedup_available"
L52_1.icon = "vip/icon_vip_speedup.nxi"
L52_1.format = L12_1
L52_1.ext_format = L22_1
L52_1.is_better = L32_1
L53_1 = {}
L53_1.name = "shop_chest_max_buy_money"
L53_1.field = "shop_chest_max_buy"
L53_1.icon = "coins_heaps/money.jpg"
L53_1.format = L16_1
L53_1.ext_format = L26_1
L53_1.is_better = L35_1
L54_1 = {}
L54_1.name = "shop_chest_max_buy_arena"
L54_1.field = "shop_chest_max_buy"
L54_1.icon = "coins_heaps/arena_coins.jpg"
L54_1.format = L17_1
L54_1.ext_format = L27_1
L54_1.is_better = L36_1
L55_1 = {}
L55_1.name = "shop_chest_max_buy_spaceport"
L55_1.field = "shop_chest_max_buy"
L55_1.icon = "coins_heaps/spaceport_coins.jpg"
L55_1.format = L18_1
L55_1.ext_format = L28_1
L55_1.is_better = L37_1
L56_1 = {}
L56_1.name = "shop_chest_max_buy_tournament"
L56_1.field = "shop_chest_max_buy"
L56_1.icon = "coins_heaps/tournament_coins.jpg"
L56_1.format = L19_1
L56_1.ext_format = L29_1
L56_1.is_better = L38_1
L57_1 = {}
L57_1.name = "shop_chest_max_buy_skin"
L57_1.field = "shop_chest_max_buy"
L57_1.icon = "coins_heaps/skin_coins.jpg"
L57_1.format = L20_1
L57_1.ext_format = L30_1
L57_1.is_better = L39_1
L58_1 = {}
L58_1.name = "shop_chest_max_buy_dungeon"
L58_1.field = "shop_chest_max_buy"
L58_1.icon = "coins_heaps/dungeon_coins.jpg"
L58_1.format = L21_1
L58_1.ext_format = L31_1
L58_1.is_better = L40_1
L59_1 = {}
L59_1.field = "free_pair_chest"
L59_1.icon = "vip/vip_free_pair_chest.nxi"
L59_1.format = L12_1
L59_1.ext_format = L22_1
L59_1.is_better = L32_1
L60_1 = {}
L60_1.field = "buy_exercises_daily_limit"
L60_1.icon = "quests_icons/daily_quest_icon_guards_island.nxi"
L60_1.format = L13_1
L60_1.ext_format = L23_1
L60_1.is_better = L33_1
L61_1 = {}
L61_1.field = "max_shop_refreshes"
L61_1.icon = "vip/icon_vip_shop_refresh.nxi"
L61_1.format = L13_1
L61_1.ext_format = L23_1
L61_1.is_better = L33_1
L62_1 = {}
L62_1.field = "max_spaceport_refreshes"
L62_1.icon = "quests_icons/daily_quest_icon_spaceport.nxi"
L62_1.format = L13_1
L62_1.ext_format = L23_1
L62_1.is_better = L33_1
L63_1 = {}
L63_1.field = "pvp_arena_chests_automod"
L63_1.icon = "vip/icon_vip_pvp_chest_automode.nxi"
L63_1.format = L12_1
L63_1.ext_format = L22_1
L63_1.is_better = L32_1
L64_1 = {}
L64_1.field = "buy_relic_coins_max"
L64_1.icon = "coins_heaps/relic_coins.jpg"
L64_1.format = L13_1
L64_1.ext_format = L23_1
L64_1.is_better = L33_1
L65_1 = {}
L65_1.field = "video_offer_double"
L65_1.icon = "vip/video_offer_chest.nxi"
L65_1.format = L12_1
L65_1.ext_format = L22_1
L65_1.is_better = L32_1
L66_1 = {}
L66_1.field = "spaceport_auto"
L66_1.icon = "quests_icons/daily_quest_icon_spaceport.nxi"
L66_1.format = L12_1
L66_1.ext_format = L22_1
L66_1.is_better = L32_1
L67_1 = {}
L67_1.field = "attackpoints_resets"
L67_1.icon = "vip/icon_vip_yellow.nxi"
L67_1.format = L13_1
L67_1.ext_format = L23_1
L67_1.is_better = L33_1
L68_1 = {}
L68_1.field = "buy_elixir_max"
L68_1.icon = "coins_heaps/elixir.jpg"
L68_1.format = L13_1
L68_1.ext_format = L23_1
L68_1.is_better = L33_1
L69_1 = {}
L69_1.field = "islands_auto"
L69_1.icon = "quests_icons/daily_quest_icon_islands_battle.nxi"
L69_1.format = L12_1
L69_1.ext_format = L22_1
L69_1.is_better = L32_1
L70_1 = {}
L70_1.field = "buy_tournament_tickets_max"
L70_1.icon = "coins_heaps/tournament_tickets.jpg"
L70_1.format = L13_1
L70_1.ext_format = L23_1
L70_1.is_better = L33_1
L71_1 = {}
L71_1.field = "guild_expedition_auto"
L71_1.icon = "vip/icon_vip_guild_expedition.nxi"
L71_1.format = L12_1
L71_1.ext_format = L22_1
L71_1.is_better = L32_1
L72_1 = {}
L72_1.field = "max_dungeon_restart"
L72_1.icon = "quests_icons/daily_quest_icon_dungeon_battle.nxi"
L72_1.format = L13_1
L72_1.ext_format = L23_1
L72_1.is_better = L33_1
L73_1 = {}
L73_1.field = "dungeon_auto"
L73_1.icon = "quests_icons/daily_quest_icon_dungeon_battle.nxi"
L73_1.format = L12_1
L73_1.ext_format = L22_1
L73_1.is_better = L32_1
L74_1 = {}
L74_1.field = "guild_boss_auto"
L74_1.icon = "quests_icons/guild_boss.nxi"
L74_1.format = L12_1
L74_1.ext_format = L22_1
L74_1.is_better = L32_1
L75_1 = {}
L75_1.field = "buy_assignments_keys_max"
L75_1.icon = "coins_heaps/assignments_coins.jpg"
L75_1.format = L13_1
L75_1.ext_format = L23_1
L75_1.is_better = L33_1
L76_1 = {}
L76_1.field = "buy_bastion_tickets_max"
L76_1.icon = "coins_heaps/bastion_tickets.jpg"
L76_1.format = L13_1
L76_1.ext_format = L23_1
L76_1.is_better = L33_1
L41_1[1] = L42_1
L41_1[2] = L43_1
L41_1[3] = L44_1
L41_1[4] = L45_1
L41_1[5] = L46_1
L41_1[6] = L47_1
L41_1[7] = L48_1
L41_1[8] = L49_1
L41_1[9] = L50_1
L41_1[10] = L51_1
L41_1[11] = L52_1
L41_1[12] = L53_1
L41_1[13] = L54_1
L41_1[14] = L55_1
L41_1[15] = L56_1
L41_1[16] = L57_1
L41_1[17] = L58_1
L41_1[18] = L59_1
L41_1[19] = L60_1
L41_1[20] = L61_1
L41_1[21] = L62_1
L41_1[22] = L63_1
L41_1[23] = L64_1
L41_1[24] = L65_1
L41_1[25] = L66_1
L41_1[26] = L67_1
L41_1[27] = L68_1
L41_1[28] = L69_1
L41_1[29] = L70_1
L41_1[30] = L71_1
L41_1[31] = L72_1
L41_1[32] = L73_1
L41_1[33] = L74_1
L41_1[34] = L75_1
L41_1[35] = L76_1
L7_1.info_fields = L41_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  A0_2.columns = L2_2
  L2_2 = nil
  L3_2 = 1
  L4_2 = L8_1
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = L1_2
    L7_2 = L1_2.createWidget
    L9_2 = "Widget"
    L10_2 = "PanelEmpty"
    L11_2 = MyGUI
    L11_2 = L11_2.IntCoord
    L12_2 = 0
    L13_2 = 0
    L14_2 = 1
    L15_2 = 1
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L12_2 = MyGUI
    L12_2 = L12_2.Align
    L12_2 = L12_2()
    L13_2 = ""
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L9_2 = A0_2
    L8_2 = A0_2.create_column
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.columns
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    if not L2_2 then
      L2_2 = L7_2.size
    end
  end
  L3_2 = tonumber
  L5_2 = L1_2
  L4_2 = L1_2.getUserString
  L6_2 = "HorizotalItemSpace"
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_2.width
  L5_2 = L3_2 + L4_2
  A0_2.horizontal_ext_width = L5_2
  L5_2 = L1_2.viewSize
  L5_2 = L5_2.width
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 0
  L8_2 = 2 * L4_2
  L8_2 = L5_2 - L8_2
  L8_2 = L8_2 - L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.vip_levels
  L7_2 = L7_2.by_level_sorted
  L7_2 = #L7_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L7_2 * L4_2
  L10_2 = L7_2 - 1
  L10_2 = L10_2 * L3_2
  L9_2 = L9_2 + L10_2
  L9_2 = L9_2 + L6_2
  L10_2 = L2_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L1_2.canvasSize = L8_2
  A0_2.container = L1_2
  L8_2 = A0_2.container
  L9_2 = L8_2
  L8_2 = L8_2.setScrollPosForce
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = A0_2.level_idx
  L11_2 = L11_2 - 1
  L11_2 = -L11_2
  L12_2 = A0_2.horizontal_ext_width
  L11_2 = L11_2 * L12_2
  L12_2 = 0
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
end

L7_1.setup_info_container = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = L10_1
  L3_2 = nil
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/vip_info/vip_column_header.layout"
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = 0
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L5_2 = L4_2.height
  L2_2 = L2_2 + L5_2
  L5_2 = ipairs
  L6_2 = L7_1.info_fields
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = "item"
    L11_2 = tostring
    L12_2 = L8_2
    L11_2 = L11_2(L12_2)
    L10_2 = L10_2 .. L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.LayoutManager
    L11_2 = L11_2.getInstancePtr
    L11_2 = L11_2()
    L12_2 = L11_2
    L11_2 = L11_2.loadLayout
    L13_2 = "ui/vip_info/vip_field_cell.layout"
    L14_2 = L10_2
    L15_2 = A1_2
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = L11_2[1]
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = 0
    L14_2 = L2_2
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.position = L12_2
    L12_2 = L11_2.height
    L2_2 = L2_2 + L12_2
    if not L3_2 then
      L3_2 = L11_2.width
    end
    L12_2 = L9_2.name
    if not L12_2 then
      L12_2 = L9_2.field
    end
    L14_2 = L11_2
    L13_2 = L11_2.findWidget
    L15_2 = L10_2
    L16_2 = "icon"
    L15_2 = L15_2 .. L16_2
    L13_2 = L13_2(L14_2, L15_2)
    L15_2 = L13_2
    L14_2 = L13_2.findSkinWidget
    L16_2 = "normal_icon"
    L14_2 = L14_2(L15_2, L16_2)
    L16_2 = L13_2
    L15_2 = L13_2.findSkinWidget
    L17_2 = "normal_frame"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = application
    L16_2 = L16_2.resources
    L17_2 = L16_2
    L16_2 = L16_2.GetImage
    L18_2 = "gamedata/art/"
    L19_2 = L9_2.icon
    L18_2 = L18_2 .. L19_2
    L16_2 = L16_2(L17_2, L18_2)
    L14_2.image = L16_2
    L17_2 = L11_2
    L16_2 = L11_2.findWidget
    L18_2 = L10_2
    L19_2 = "description"
    L18_2 = L18_2 .. L19_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = TRSTR
    L18_2 = "vip_info."
    L19_2 = L12_2
    L20_2 = ".descr"
    L18_2 = L18_2 .. L19_2 .. L20_2
    L17_2 = L17_2[L18_2]
    L16_2.caption = L17_2
  end
  L5_2 = L10_1
  L2_2 = L2_2 + L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L3_2
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.size = L5_2
end

L7_1.create_column = L42_1

function L42_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = L2_1.vip_levels
  L4_2 = L4_2.by_level_sorted
  L4_2 = L4_2[A2_2]
  L5_2 = L2_1.vip_levels
  L5_2 = L5_2.by_level_sorted
  L6_2 = A2_2 - 1
  L5_2 = L5_2[L6_2]
  L6_2 = ipairs
  L7_2 = L7_1.info_fields
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = "item"
    L12_2 = tostring
    L13_2 = L9_2
    L12_2 = L12_2(L13_2)
    L11_2 = L11_2 .. L12_2
    L12_2 = L10_2.field
    L13_2 = L4_2[L12_2]
    L14_2 = A3_2 or L14_2
    if A3_2 then
      L14_2 = L5_2[L12_2]
    end
    L16_2 = A1_2
    L15_2 = A1_2.findWidget
    L17_2 = L11_2
    L18_2 = "value"
    L17_2 = L17_2 .. L18_2
    L15_2 = L15_2(L16_2, L17_2)
    L17_2 = A1_2
    L16_2 = A1_2.findWidget
    L18_2 = L11_2
    L19_2 = "bg"
    L18_2 = L18_2 .. L19_2
    L16_2 = L16_2(L17_2, L18_2)
    if A3_2 then
      L17_2 = L10_2.is_better
      L18_2 = L13_2
      L19_2 = L14_2
      L17_2 = L17_2(L18_2, L19_2)
      if L17_2 then
        L17_2 = L11_1
        L18_2 = L10_2.format
        L19_2 = L13_2
        L18_2 = L18_2(L19_2)
        L17_2 = L17_2 .. L18_2
        L15_2.caption = L17_2
    end
    else
      L17_2 = L10_2.format
      L18_2 = L13_2
      L17_2 = L17_2(L18_2)
      L15_2.caption = L17_2
    end
    L17_2 = L4_2.level
    L18_2 = A0_2.my_level
    L17_2 = L10_2.is_better
    L18_2 = L13_2
    L19_2 = nil
    L17_2 = L17_2 == L18_2 and L17_2
    L16_2.selected = L17_2
  end
end

L7_1.fill_column_data = L42_1

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L2_1.vip_levels
  L3_2 = L3_2.by_level_sorted
  L3_2 = L3_2[A1_2]
  L3_2 = L3_2.level
  if A2_2 < L3_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["vip_info.advantage_format"]
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = TRSTR
  L4_2 = L4_2["vip_info.advantage_gotten_format"]
  ::lbl_13::
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = L4_2
  L8_2 = L5_1.format_vip
  L9_2 = L3_2
  L8_2 = L8_2(L9_2)
  L6_2.vip_level = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  A0_2.caption = L5_2
end

function L43_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.level_idx
  L2_2 = L9_1
  L1_2 = L1_2 - L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWindowButtonWidget
  L4_2 = "prev"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWindowButtonWidget
  L5_2 = "next"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.level_idx
  L4_2 = 1 < L4_2
  L2_2.visible = L4_2
  L4_2 = A0_2.level_idx
  L4_2 = L4_2 + 1
  L5_2 = L2_1.vip_levels
  L5_2 = L5_2.by_level_sorted
  L5_2 = #L5_2
  L4_2 = L4_2 < L5_2
  L3_2.visible = L4_2
  L4_2 = ipairs
  L5_2 = A0_2.columns
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L1_2 + L7_2
    if 1 <= L9_2 then
      L10_2 = L2_1.vip_levels
      L10_2 = L10_2.by_level_sorted
      L10_2 = #L10_2
      if L9_2 <= L10_2 then
        L8_2.visible = true
        L10_2 = MyGUI
        L10_2 = L10_2.IntPoint
        L11_2 = L9_2 - 1
        L12_2 = A0_2.horizontal_ext_width
        L11_2 = L11_2 * L12_2
        L12_2 = 0
        L10_2 = L10_2(L11_2, L12_2)
        L8_2.position = L10_2
        L10_2 = L42_1
        L12_2 = L8_2
        L11_2 = L8_2.findWidget
        L13_2 = "vip_level_header"
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L9_2
        L13_2 = A0_2.my_level
        L10_2(L11_2, L12_2, L13_2)
        L11_2 = A0_2
        L10_2 = A0_2.fill_column_data
        L12_2 = L8_2
        L13_2 = L9_2
        L14_2 = L9_1
        L14_2 = L7_2 > L14_2
        L10_2(L11_2, L12_2, L13_2, L14_2)
    end
    else
      L8_2.visible = false
    end
  end
end

L7_1.realign_columns = L43_1

function L43_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.realign_columns
  L1_2(L2_2)
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.slideTo
  L3_2 = A0_2.level_idx
  L3_2 = L3_2 - 1
  L4_2 = A0_2.horizontal_ext_width
  L3_2 = L3_2 * L4_2
  L1_2(L2_2, L3_2)
end

L7_1.move_levels = L43_1

function L43_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.level_idx
  if L1_2 <= 1 then
    return
  end
  L1_2 = A0_2.level_idx
  L1_2 = L1_2 - 1
  A0_2.level_idx = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.move_levels
  L1_2(L2_2)
end

L7_1.on_window_prev_pressed = L43_1

function L43_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.level_idx
  L1_2 = L1_2 + 1
  L2_2 = L2_1.vip_levels
  L2_2 = L2_2.by_level_sorted
  L2_2 = #L2_2
  if L1_2 >= L2_2 then
    return
  end
  L1_2 = A0_2.level_idx
  L1_2 = L1_2 + 1
  A0_2.level_idx = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.move_levels
  L1_2(L2_2)
end

L7_1.on_window_next_pressed = L43_1
return L7_1
