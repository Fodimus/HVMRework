local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.waterfall_offer.offer_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L6_1.name = "waterfall_offer_vip_modal"

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["waterfall.vip_offer.title"]
  L4_2 = L3_1.format_vip
  L5_2 = A0_2._offer
  L5_2 = L5_2.id
  L4_2 = L4_2(L5_2)
  L2_2.vip = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L6_1.title_text = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "sub_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = 83
  L4_2 = 83
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.size = L2_2
  L2_2 = {}
  L3_2 = L1_2.size
  L3_2 = L3_2.width
  L3_2 = 347 - L3_2
  L3_2 = L3_2 / 2
  L4_2 = L1_2.position
  L4_2 = L4_2.top
  L4_2 = L4_2 + 10
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.position = L2_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/waterfall/vip_badge.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sub_bg_light"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = {}
  L4_2 = 347
  L5_2 = 166
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.size = L3_2
  L3_2 = {}
  L4_2 = 0
  L5_2 = 94
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/waterfall/vip_gems.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "center_title"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = {}
  L5_2 = L3_2.size
  L5_2 = L5_2.width
  L6_2 = 40
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.size = L4_2
  L4_2 = {}
  L5_2 = L3_2.position
  L5_2 = L5_2.left
  L6_2 = L1_2.position
  L6_2 = L6_2.top
  L7_2 = L1_2.size
  L7_2 = L7_2.height
  L6_2 = L6_2 + L7_2
  L6_2 = L6_2 - 5
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L4_2 = 0
  L5_2 = A0_2._offer
  L6_2 = L5_2
  L5_2 = L5_2.get_rewards
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L5_1.reward_type
    L12_2 = L12_2.gems
    if L11_2 == L12_2 then
      L4_2 = L10_2.amount
    end
  end
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["waterfall.vip_offer.info"]
  L9_2 = "\n"
  L10_2 = L4_1.int_to_string
  L11_2 = L4_2
  L10_2 = L10_2(L11_2)
  L9_2 = L9_2 .. L10_2
  L7_2.count = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L3_2.caption = L6_2
end

L6_1.update_data = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not A2_2 then
    return
  end
  L6_2 = L6_1.baseclass
  L6_2 = L6_2.drop_rewards
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L12_2 = A5_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = A0_2
  L6_2 = A0_2.drop_resource
  L8_2 = A2_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "center_title"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = "gems"
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L6_1.drop_rewards = L7_1
return L6_1
