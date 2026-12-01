local L0_206489 = require, "utils.common"
local L0_206489, L1_206490 = L0_206489("utils.common"), "utils.common"
L1_206490 = require
local L1_206490, L2_206491 = L1_206490("model.defs"), "model.defs"
L2_206491 = require
local L2_206491, L3_206492 = L2_206491("model.constants"), "model.constants"
L3_206492 = require
local L3_206492, L4_206493 = L3_206492("ui.string"), "ui.string"
L4_206493 = require
local L4_206493, L5_206494 = L4_206493("client.context"), "client.context"
L5_206494 = require
local L5_206494, L6_206495 = L5_206494("client.utils"), "client.utils"
L6_206495 = require
local L6_206495, L7_206496 = L6_206495("ui.utils"), "ui.utils"
L7_206496 = require
L7_206496 = L7_206496("window.actions.event_sale.event_sale_base")
local L8_206497 = L0_206489.class, L7_206496
local L8_206497, L9_206498 = L8_206497(L7_206496), L7_206496

function L9_206498(A0_206499, A1_206500, A2_206501, A3_206502)
  local L5_206503 = L8_206497.baseclass._init, A0_206499, A1_206500
  local L6_206504 = A0_206499, A1_206500, A2_206501
  local L7_206505 = A1_206500, A2_206501, A3_206502
  L5_206503(L6_206504, L7_206505, A2_206501, A3_206502)
  local L8_206506 = A2_206501
end

L8_206497._init = L9_206498

function L9_206498(A0_206507)
  local L4_206511 = L8_206497.baseclass.fill_common_info
  L4_206511(A0_206507)
  L4_206511 = A0_206507.root
  L4_206511 = L4_206511.findWidget
  local L2_206509 = L4_206511, "descr_info"
  L4_206511 = L4_206511(L2_206509, "descr_info")
  L4_206511.visible = true
  L2_206509 = L6_206495.setup_button_click
  local L3_206510 = L4_206511, function()
    local L0_206512
    L0_206512 = {}
    L0_206512.title = TRSTR["chest." .. (A0_206507.reward.tag or "") .. ".name"]
    L0_206512.color = "#efd955"
    L0_206512.description = TRSTR["universal_quantum.descr"]
    local L1_206513, L2_206514 = A0_206507.window.show_reward_popup, A0_206507.window, L1_206508
    L1_206513(L2_206514, L1_206508, L0_206512)
    local L4_206515 = L1_206508
  end
  L2_206509(L3_206510, function()
    local L0_206512
    L0_206512 = {}
    L0_206512.title = TRSTR["chest." .. (A0_206507.reward.tag or "") .. ".name"]
    L0_206512.color = "#efd955"
    L0_206512.description = TRSTR["universal_quantum.descr"]
    local L1_206513, L2_206514 = A0_206507.window.show_reward_popup, A0_206507.window, L1_206508
    L1_206513(L2_206514, L1_206508, L0_206512)
    local L4_206515 = L1_206508
  end)
end

L8_206497.fill_common_info = L9_206498
return L8_206497
