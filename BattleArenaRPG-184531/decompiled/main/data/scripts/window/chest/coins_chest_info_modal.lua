local L0_232096 = require, "utils.common"
local L0_232096, L1_232097 = L0_232096("utils.common"), "utils.common"
L1_232097 = require
local L1_232097, L2_232098 = L1_232097("window.chest.chest_info_base_modal"), "window.chest.chest_info_base_modal"
L2_232098 = require
local L2_232098, L3_232099 = L2_232098("client.context"), "client.context"
L3_232099 = require
local L3_232099, L4_232100 = L3_232099("client.utils"), "client.utils"
L4_232100 = require
local L4_232100, L5_232101 = L4_232100("model.constants"), "model.constants"
L5_232101 = require
local L5_232101, L6_232102 = L5_232101("model.defs"), "model.defs"
L6_232102 = require
local L6_232102, L7_232103 = L6_232102("utils.time"), "utils.time"
L7_232103 = require
local L7_232103, L8_232104 = L7_232103("ui.message_box"), "ui.message_box"
L8_232104 = require
L8_232104 = L8_232104("ui.string")
local L9_232105 = L0_232096.class, L1_232097
local L9_232105, L10_232106 = L9_232105(L1_232097), L1_232097
L9_232105.name = "coins_chest_info"

function L10_232106(A0_232107, A1_232108)
  L9_232105.baseclass._init(A0_232107, A1_232108.chest_type)
  A0_232107.layout = "ui/chest_info/window.layout"
  local L2_232109 = L2_232098.instance:server_time()
  local L3_232110, L4_232111 = L2_232098.instance.model.user.pvp_arena.get_current_league_level, L2_232098.instance.model.user.pvp_arena, L2_232109
  local L3_232110, L4_232111, L5_232112 = L3_232110(L4_232111, L2_232109)
  A0_232107.level = L4_232111
  A0_232107.league = L3_232110
  L3_232110 = A1_232108.level_price
  L4_232111 = A0_232107.level
  L3_232110 = L3_232110[L4_232111]
  A0_232107.price = L3_232110
end

L9_232105._init = L10_232106

function L10_232106(A0_232113)
  local L1_232114, L2_232115
  L1_232114 = L2_232098.instance
  L1_232114 = L1_232114.model
  L1_232114 = L1_232114.user
  L1_232114 = L1_232114.resources
  L1_232114 = L1_232114.gems
  L2_232115 = A0_232113.price
  if L1_232114 < L2_232115 then
    L2_232115 = L3_232099.colors
    L2_232115 = L2_232115.insufficient
    if L2_232115 then
      goto lbl_14
    end
  end
  L2_232115 = ""
  ::lbl_14::
  local L3_232116, L4_232117 = A0_232113.root.findWidget, A0_232113.root, "lost_time"
  L3_232116 = L3_232116(L4_232117, "lost_time")
  L4_232117 = L0_232096.format
  local L6_232119 = {L9_232122}, TRSTR["chest_info.purchase_format"], L2_232115
  local L9_232122 = TRSTR["chest_info.purchase_format"], L2_232115, L8_232104.int_to_string(A0_232113.price)
  L6_232119.cost = L2_232115 .. L8_232104.int_to_string(A0_232113.price)
  L6_232119.resource = "#ffffff" .. TRSTR.icon_gems
  L4_232117 = L4_232117(L6_232119)
  L3_232116.caption = L4_232117
end

L9_232105.setup_window = L10_232106
return L9_232105
