local L0_206295 = require, "utils.common"
local L0_206295, L1_206296 = L0_206295("utils.common"), "utils.common"
L1_206296 = require
local L1_206296, L2_206297 = L1_206296("model.defs"), "model.defs"
L2_206297 = require
local L2_206297, L3_206298 = L2_206297("model.constants"), "model.constants"
L3_206298 = require
local L3_206298, L4_206299 = L3_206298("ui.string"), "ui.string"
L4_206299 = require
local L4_206299, L5_206300 = L4_206299("client.context"), "client.context"
L5_206300 = require
local L5_206300, L6_206301 = L5_206300("client.utils"), "client.utils"
L6_206301 = require
local L6_206301, L7_206302 = L6_206301("ui.utils"), "ui.utils"
L7_206302 = require
L7_206302 = L7_206302("window.actions.event_sale.event_sale_base")
local L8_206303 = L0_206295.class, L7_206302
local L8_206303, L9_206304 = L8_206303(L7_206302), L7_206302

function L9_206304(A0_206305, A1_206306, A2_206307, A3_206308)
  local L5_206309 = L8_206303.baseclass._init, A0_206305, A1_206306
  local L6_206310 = A0_206305, A1_206306, A2_206307
  local L7_206311 = A1_206306, A2_206307, A3_206308
  L5_206309(L6_206310, L7_206311, A2_206307, A3_206308)
  local L8_206312 = A2_206307
end

L8_206303._init = L9_206304

function L9_206304(A0_206313)
  local L1_206314
  L1_206314 = A0_206313.has_quantum_converter
  if L1_206314 then
    L1_206314 = "ui/actions/event_sale/event_sale_skin_big.layout"
    if L1_206314 then
      goto lbl_8
    end
  end
  L1_206314 = "ui/actions/event_sale/event_sale_skin.layout"
  ::lbl_8::
  return L1_206314
end

L8_206303.get_layout = L9_206304

function L9_206304(A0_206315)
  local L1_206316 = L8_206303.baseclass.fill_common_info, A0_206315
  L1_206316(A0_206315)
  L1_206316 = A0_206315.reward
  if L1_206316 then
    L1_206316 = A0_206315.reward
    L1_206316 = L1_206316.id
  end
  local L5_206320 = A0_206315.root:findWidget("element_name_tb"), TRSTR, "skin.", L1_206316, ".name"
  local L6_206321 = TRSTR, "skin." .. L1_206316 .. ".name"
  L6_206321 = L6_206321["skin." .. L1_206316 .. ".name"]
  L5_206320.caption = L6_206321
  L5_206320 = A0_206315.root
  L6_206321 = L5_206320
  L5_206320 = L5_206320.findWidget
  L5_206320 = L5_206320(L6_206321, "skin_descr_info")
  L6_206321 = L6_206301.setup_button_click
  local L4_206319 = L5_206320, function()
    local L0_206322
    L0_206322 = L1_206296.skin_unlocks
    L0_206322 = L0_206322.by_id
    local L0_206322, L1_206323 = L0_206322[L1_206316], L1_206316
    L1_206323 = L0_206295.format
    local L9_206331 = {
      TRSTR["hero_skin.action_popup"],
      line_space = "\n",
      color = "#0fe7ff"
    }, TRSTR["hero_skin.action_popup"], "#ffffff", L3_206298.int_to_string(L0_206322.price), TRSTR, "icon_", L2_206297.currency[L0_206322.currency]
    L9_206331.skin_coins = "#ffffff" .. L3_206298.int_to_string(L0_206322.price) .. TRSTR["icon_" .. L2_206297.currency[L0_206322.currency]]
    L1_206323 = L1_206323(L9_206331)
    L9_206331 = A0_206315.window
    L9_206331 = L9_206331.show_popup
    local L3_206325 = L9_206331, L2_206317
    local L4_206326 = L2_206317, L1_206323
    L9_206331(L3_206325, L4_206326, L1_206323)
    local L5_206327 = L1_206323
  end
  L6_206321(L4_206319, function()
    local L0_206322
    L0_206322 = L1_206296.skin_unlocks
    L0_206322 = L0_206322.by_id
    local L0_206322, L1_206323 = L0_206322[L1_206316], L1_206316
    L1_206323 = L0_206295.format
    local L9_206331 = {
      TRSTR["hero_skin.action_popup"],
      line_space = "\n",
      color = "#0fe7ff"
    }, TRSTR["hero_skin.action_popup"], "#ffffff", L3_206298.int_to_string(L0_206322.price), TRSTR, "icon_", L2_206297.currency[L0_206322.currency]
    L9_206331.skin_coins = "#ffffff" .. L3_206298.int_to_string(L0_206322.price) .. TRSTR["icon_" .. L2_206297.currency[L0_206322.currency]]
    L1_206323 = L1_206323(L9_206331)
    L9_206331 = A0_206315.window
    L9_206331 = L9_206331.show_popup
    local L3_206325 = L9_206331, L2_206317
    local L4_206326 = L2_206317, L1_206323
    L9_206331(L3_206325, L4_206326, L1_206323)
    local L5_206327 = L1_206323
  end)
end

L8_206303.fill_common_info = L9_206304

function L9_206304(A0_206332, A1_206333)
  local L2_206334, L3_206335
  L2_206334 = A0_206332.reward
  if L2_206334 then
    L2_206334 = A0_206332.reward
    L2_206334 = L2_206334.id
  end
  L3_206335 = nil
  L3_206335 = {
    reward_id = L2_206334,
    reward_tag = "",
    reward_type = A0_206332.reward.type
  }
  local L4_206336 = A1_206333.findWidget, A1_206333, "icon_container"
  L4_206336 = L4_206336(A1_206333, "icon_container")
  local L5_206337, L6_206338 = A0_206332.window.show_icon_popup, A0_206332.window, L4_206336
  local L7_206339 = L4_206336, L3_206335
  L5_206337(L6_206338, L7_206339, L3_206335)
  local L8_206340 = L3_206335
end

L8_206303.on_icon_click = L9_206304
return L8_206303
