local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.unlock_skin_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = L2_1.class
L9_1 = L6_1
L8_1 = L8_1(L9_1)
L8_1.name = "unlock_epic_skin"
L8_1.parent_visible = false

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/hero_info/unlock_epic_skin.layout"
  A0_2.hero = A1_2
  A0_2.skin_id = A2_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L7_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L7_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.tz
  L3_2 = L0_1
  L4_2 = L3_2
  L3_2 = L3_2.get_skin_donate
  L5_2 = A0_2.skin_id
  L6_2 = L1_2
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "upgrade"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.donate
    L5_2 = L5_2.by_id
    L6_2 = L3_2.donate_id
    L5_2 = L5_2[L6_2]
    L6_2 = L5_1
    L7_2 = L6_2
    L6_2 = L6_2.get_localized_price
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.caption = L6_2
    L6_2 = "#ffea70"
    L7_2 = L2_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["vip_shop.base_gems_format"]
    L10_2 = L5_2.vip_points
    if not L10_2 then
      L10_2 = L5_2.gems
    end
    L8_2.points = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L7_2 = L6_2
    L8_2 = "    #ffffff"
    L9_2 = "+"
    L10_2 = L1_1.int_to_string
    L11_2 = L3_2.bonus
    L10_2 = L10_2(L11_2)
    L11_2 = TRSTR
    L12_2 = "icon_"
    L13_2 = L3_1.currency
    L13_2 = L13_2._tostring
    L14_2 = L3_2.currency
    L13_2 = L13_2[L14_2]
    L12_2 = L12_2 .. L13_2
    L11_2 = L11_2[L12_2]
    L6_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "vip_points"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.caption = L6_2
    L7_2 = L4_1.setup_button_click
    L8_2 = L4_2
    
    function L9_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.inapp_click
      L2_3 = L5_2
      L0_3(L1_3, L2_3)
    end
    
    L7_2(L8_2, L9_2)
  end
end

L8_1.setup_buttons = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "inapp_card"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L8_1.animation_started = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "inapp_card"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
end

L8_1.animation_completed = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.update_currency = L9_1
return L8_1
