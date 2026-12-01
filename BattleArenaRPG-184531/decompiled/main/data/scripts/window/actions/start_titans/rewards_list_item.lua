local L0_220512, L6_220518 = require, "utils.common"
L0_220512 = L0_220512(L6_220518)
L6_220518 = require
local L6_220518, L2_220514 = L6_220518("model.defs"), "model.defs"
L2_220514 = require
local L2_220514, L3_220515 = L2_220514("model.constants"), "model.constants"
L3_220515 = require
local L3_220515, L4_220516 = L3_220515("ui.rewards_fill"), "ui.rewards_fill"
L4_220516 = require
L4_220516 = L4_220516("client.utils")
local L5_220517 = L0_220512.class()

function L5_220517._init(A0_220519, A1_220520, A2_220521)
  A0_220519.window = A1_220520
  A0_220519.info = A2_220521
  A0_220519.layout = "ui/actions/vip_cache/rewards_list_item.layout"
end

function L5_220517.createWidget(A0_220522, A1_220523)
  local L2_220524, L3_220525 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_220522.layout
  local L4_220526 = A0_220522.layout, ""
  local L5_220527 = "", A1_220523
  local L2_220524, L6_220528 = L2_220524(L3_220525, L4_220526, L5_220527, A1_220523), A1_220523
  L2_220524 = L2_220524[1]
  A0_220522.widget = L2_220524
  L2_220524 = A0_220522.widget
  return L2_220524
end

function L5_220517.updateWidget(A0_220529, A1_220530)
  local L2_220531 = A1_220530.findWidget, A1_220530, "title"
  L2_220531 = L2_220531(A1_220530, "title")
  local L3_220532, L4_220533 = A1_220530.findWidget, A1_220530, "reward_container"
  L3_220532 = L3_220532(L4_220533, "reward_container")
  L4_220533 = {}
  L4_220533.reward_id = A0_220529.info.id
  L4_220533.reward_amount = A0_220529.info.amount
  L4_220533.reward_type = A0_220529.info.type
  if L4_220533.reward_type == L2_220514.extra_reward_type.item then
    L2_220531.caption = L4_220516.get_titan_name(L1_220513:get_titan_with_stone(L4_220533.reward_id).id)
  end
  L3_220532:destroyAllChilds()
  local L5_220534 = L3_220532.destroyAllChilds
  L5_220534 = L3_220515.fill_guild_bp_reward
  local L6_220535 = L3_220532, L4_220533
  L5_220534 = L5_220534(L6_220535, L4_220533, {
    completed = A0_220529.info.used
  })
  if L5_220534 then
    L6_220535 = {
      (L3_220532.size.width - L5_220534.size.width) * 0.5,
      (L3_220532.size.height - L5_220534.size.height) * 0.5
    }
    local L7_220536 = MyGUI.IntPoint, L6_220535[1]
    local L8_220537 = L6_220535[1], L6_220535[2]
    local L7_220536, L9_220538 = L7_220536(L8_220537, L6_220535[2]), L6_220535[2]
    L5_220534.position = L7_220536
  end
end

return L5_220517
