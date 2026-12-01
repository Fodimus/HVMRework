local L0_294981 = require, "utils.common"
local L0_294981, L1_294982 = L0_294981("utils.common"), "utils.common"
L1_294982 = require
local L1_294982, L2_294983 = L1_294982("ui.utils"), "ui.utils"
L2_294983 = require
local L2_294983, L3_294984 = L2_294983("model.defs"), "model.defs"
L3_294984 = require
local L3_294984, L4_294985 = L3_294984("ui.rune_cell"), "ui.rune_cell"
L4_294985 = require
L4_294985 = L4_294985("window.rune.rank_simple_delegate")
local L5_294986 = L0_294981.class, L4_294985
local L5_294986, L6_294987 = L5_294986(L4_294985), L4_294985

function L6_294987(A0_294988, A1_294989, A2_294990, A3_294991)
  local L4_294992 = L1_294982.setup_scroll_list_as_static_container, A1_294989
  L4_294992(A1_294989)
  local L5_294993 = A1_294989
  A0_294988.list_w = A1_294989
  A0_294988.items = A2_294990
  A0_294988.window = A3_294991
  L4_294992 = L2_294983.titans_runes_rank_up
  L4_294992 = L4_294992.by_id_sorted
  L4_294992 = #L4_294992
  A0_294988._max_q = L4_294992
end

L5_294986._init = L6_294987

function L6_294987(A0_294994, A1_294995, A2_294996, A3_294997)
  if not A3_294997.update then
    return
  end
  A1_294995:findWidget("cell").visible = true
  local L4_294998, L5_294999 = A1_294995.findWidget, A1_294995, "item_container"
  local L4_294998, L6_295000 = L4_294998(L5_294999, "item_container"), "item_container"
  L5_294999 = A2_294996.count
  L6_295000 = L3_294984.fill_layout
  local L7_295001 = L4_294998, {
    id = A2_294996.id,
    amount = L5_294999,
    level = A2_294996.level,
    always_show_amount = true
  }
  local L8_295002 = {
    id = A2_294996.id,
    amount = L5_294999,
    level = A2_294996.level,
    always_show_amount = true
  }, {selected = true, disabled = true}
  L6_295000(L7_295001, L8_295002, {selected = true, disabled = true})
  local L9_295003 = {selected = true, disabled = true}
end

L5_294986.updateWidget = L6_294987
return L5_294986
