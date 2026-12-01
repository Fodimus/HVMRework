local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "alerts.buy_skillpoints"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.actions"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L0_1
L5_1 = L5_1(L6_1)
L5_1.parent_visible = true

function L6_1(A0_2)
  local L1_2
end

L5_1.check_actions = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ad_view_ad"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L5_1.setup_view_ad_bnt = L6_1

function L6_1(A0_2, A1_2)
end

L5_1.on_ad_view_ad_MouseButtonClick = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  L3_2 = A0_2.info
  L3_2 = L3_2.purchase_cnt
  L4_2 = A0_2.info
  L4_2 = L4_2.purchase_max
  if L3_2 < L4_2 then
    L3_2 = A0_2.info
    L3_2 = L3_2.cost
    if L2_2 < L3_2 then
      L3_2 = L4_1.need_more_gems_tutorial
      L4_2 = {}
      L5_2 = "actions.not_enought_resource_for_buy_"
      L6_2 = A0_2.point_name
      L7_2 = "_format"
      L5_2 = L5_2 .. L6_2 .. L7_2
      L4_2.text_format = L5_2
      L5_2 = A0_2.info
      L5_2 = L5_2.cost
      L4_2.cost = L5_2
      
      function L5_2()
        local L0_3, L1_3, L2_3
        L0_3 = L1_2.model
        L0_3 = L0_3.user
        L0_3 = L0_3.resources
        L0_3 = L0_3.gems
        L1_3 = A0_2.info
        L1_3 = L1_3.cost
        if L0_3 >= L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.add_points
          L1_3(L2_3)
        else
          L1_3 = A0_2.data
          L1_3 = L1_3.fail_callback
          if L1_3 then
            L1_3 = A0_2.data
            L1_3 = L1_3.fail_callback
            L1_3()
          end
        end
      end
      
      L4_2.wait_callback = L5_2
      L5_2 = A0_2.data
      L5_2 = L5_2.fail_callback
      L4_2.fail_callback = L5_2
      L3_2(L4_2)
    else
      L4_2 = A0_2
      L3_2 = A0_2.add_points
      L3_2(L4_2)
    end
  else
    L3_2 = L1_2.model
    L3_2 = L3_2.user
    L4_2 = L3_2
    L3_2 = L3_2.get_vip_level_settings
    L3_2 = L3_2(L4_2)
    L5_2 = A0_2
    L4_2 = A0_2.check_vip_level_requirements
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L5_1.on_buy_button_MouseButtonClick = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L5_2 = "actions.cannot_purchase_"
  L6_2 = A0_2.point_name
  L7_2 = "_today"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.text = L4_2
  L4_2 = {}
  L5_2 = A0_2.data
  L5_2 = L5_2.fail_callback
  L4_2.on = L5_2
  L3_2.ok = L4_2
  L2_2(L3_2)
end

L5_1.check_vip_level_requirements = L6_1
return L5_1
