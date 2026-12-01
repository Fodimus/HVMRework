local L0_204037 = require, "utils.common"
local L0_204037, L1_204038 = L0_204037("utils.common"), "utils.common"
L1_204038 = require
local L1_204038, L2_204039 = L1_204038("client.context"), "client.context"
L2_204039 = require
L2_204039 = L2_204039("window.actions.depths_chaos.shop_tab")
local L3_204040 = L0_204037.class, L2_204039
local L3_204040, L4_204041 = L3_204040(L2_204039), L2_204039
L3_204040.name = "depths_chaos_souls_shop_tab"

function L4_204041(A0_204042, A1_204043)
  local L3_204044 = L3_204040.baseclass._init, A0_204042, A1_204043
  L3_204044(A0_204042, A1_204043)
  local L4_204045 = A0_204042
  A0_204042.category = "depths_chaos_souls"
end

L3_204040._init = L4_204041

function L4_204041(A0_204046)
  local L1_204047
  L1_204047 = L1_204038.instance
  L1_204047 = L1_204047.model
  L1_204047 = L1_204047.shop_depths_chaos_souls
  return L1_204047
end

L3_204040.get_model = L4_204041

function L4_204041(A0_204048, ...)
  L3_204040.baseclass.on_show(A0_204048, ...)
  A0_204048.window.root:findWidget("add_coins_panel").visible = false
  A0_204048.window.root:findWidget("add_coins2_panel").visible = false
  local L1_204049, L2_204050 = A0_204048.window.root.findWidget, A0_204048.window.root, "add_souls_panel"
  local L1_204049, L3_204051 = L1_204049(L2_204050, "add_souls_panel"), "add_souls_panel"
  L1_204049.visible = true
end

L3_204040.on_show = L4_204041
return L3_204040
