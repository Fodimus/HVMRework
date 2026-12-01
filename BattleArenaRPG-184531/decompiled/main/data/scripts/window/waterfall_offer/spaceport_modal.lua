local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "waterfall_offer_spaceport_modal"

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1.on_show = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["waterfall.spaceport_offer.title"]
  return L1_2
end

L4_1.title_text = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "sub_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = 281
  L4_2 = 260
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
  L4_2 = L4_2 - 50
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.position = L2_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/waterfall/space_light.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sub_bg_light"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = {}
  L4_2 = 138
  L5_2 = 113
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.size = L3_2
  L3_2 = {}
  L4_2 = L2_2.size
  L4_2 = L4_2.width
  L4_2 = 347 - L4_2
  L4_2 = L4_2 / 2
  L5_2 = 22
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/waterfall/space.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rewards_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "center_title"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L6_2 = L4_2
  L5_2 = L4_2.changeWidgetSkin
  L7_2 = "nx_label_h2"
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2.left
  L7_2 = L3_2.position
  L7_2 = L7_2.top
  L8_2 = L4_2.size
  L8_2 = L8_2.height
  L7_2 = L7_2 - L8_2
  L7_2 = L7_2 - 10
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L5_2 = TRSTR
  L5_2 = L5_2["waterfall.spaceport_offer.info"]
  L4_2.caption = L5_2
end

L4_1.update_data = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = A0_2._offer
  L3_2 = L2_2
  L2_2 = L2_2.get_rewards
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L3_1.extra_reward_type
    L9_2 = L9_2.gems
    if L8_2 == L9_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = {}
      L11_2 = L7_2.id
      L10_2.id = L11_2
      L11_2 = L7_2.type
      L10_2.type = L11_2
      L11_2 = L7_2.amount
      L10_2.count = L11_2
      L11_2 = L3_1.extra_reward_type
      L11_2 = L11_2._tostring
      L12_2 = L7_2.type
      L11_2 = L11_2[L12_2]
      L10_2.resource_name = L11_2
      L8_2(L9_2, L10_2)
    else
      L8_2 = L7_2.type
      L9_2 = L3_1.extra_reward_type
      L9_2 = L9_2.spaceport_attempts
      if L8_2 == L9_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L1_2
        L10_2 = {}
        L11_2 = L7_2.id
        L10_2.id = L11_2
        L11_2 = L7_2.type
        L10_2.type = L11_2
        L11_2 = L7_2.amount
        L10_2.count = L11_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  return L1_2
end

L4_1.get_rewards = L5_1
return L4_1
