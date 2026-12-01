local L0_206213 = require, "utils.common"
local L0_206213, L1_206214 = L0_206213("utils.common"), "utils.common"
L1_206214 = require
local L1_206214, L2_206215 = L1_206214("model.defs"), "model.defs"
L2_206215 = require
local L2_206215, L3_206216 = L2_206215("client.utils"), "client.utils"
L3_206216 = require
L3_206216 = L3_206216("window.actions.event_sale.event_sale_base")
local L4_206217 = L0_206213.class, L3_206216
local L4_206217, L5_206218 = L4_206217(L3_206216), L3_206216

function L5_206218(A0_206219, A1_206220, A2_206221, A3_206222)
  local L5_206223 = L4_206217.baseclass._init, A0_206219, A1_206220
  local L6_206224 = A0_206219, A1_206220, A2_206221
  local L7_206225 = A1_206220, A2_206221, A3_206222
  L5_206223(L6_206224, L7_206225, A2_206221, A3_206222)
  local L8_206226 = A2_206221
end

L4_206217._init = L5_206218

function L5_206218(A0_206227)
  local L1_206228
  L1_206228 = A0_206227.reward
  if L1_206228 then
    L1_206228 = A0_206227.reward
    L1_206228 = L1_206228.id
    if L1_206228 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_206228 = L1_206214.relics
  L1_206228 = L1_206228.by_id
  local L1_206228, L2_206229 = L1_206228[A0_206227.reward.id], A0_206227.reward.id
  if not L1_206228 then
    return
  end
  L2_206229 = L2_206215.get_relic_action_descr
  do return L2_206229(A0_206227.reward.id) end
  local L3_206230 = A0_206227.reward.id
end

L4_206217.get_popup_text = L5_206218

function L5_206218(A0_206231, A1_206232)
  local L2_206233 = A0_206231:get_popup_text()
  local L3_206234 = A1_206232.findWidget, A1_206232, "icon_container"
  L3_206234 = L3_206234(A1_206232, "icon_container")
  local L4_206235, L5_206236 = A0_206231.window.show_icon_popup, A0_206231.window, L3_206234
  local L6_206237 = L3_206234, L2_206233
  L4_206235(L5_206236, L6_206237, L2_206233)
  local L7_206238 = L2_206233
end

L4_206217.on_icon_click = L5_206218

function L5_206218(A0_206239)
  local L1_206240 = L4_206217.baseclass.fill_common_info, A0_206239
  L1_206240(A0_206239)
  L1_206240 = A0_206239.reward
  if L1_206240 then
    L1_206240 = A0_206239.reward
    L1_206240 = L1_206240.id
  end
  local L2_206241, L3_206242 = A0_206239.root.findWidget, A0_206239.root, "element_name_tb"
  L2_206241 = L2_206241(L3_206242, "element_name_tb")
  L3_206242 = L2_206215.get_relic_name
  local L3_206242, L4_206243 = L3_206242(L1_206240), L1_206240
  L2_206241.caption = L3_206242
end

L4_206217.fill_common_info = L5_206218
return L4_206217
