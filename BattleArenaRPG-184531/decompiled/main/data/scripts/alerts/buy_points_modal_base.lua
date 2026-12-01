local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L2_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/buy_points.layout"
  A0_2.data = A1_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L9_1.check_actions = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_layout
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_actions
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_view_ad_bnt
  L1_2(L2_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_layout
  L2_2(L3_2)
end

L9_1.update = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "more"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "full"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.info
  L3_2 = L3_2.current
  L4_2 = A0_2.info
  L4_2 = L4_2.max
  L3_2 = L3_2 >= L4_2
  L4_2 = not L3_2
  L1_2.visible = L4_2
  if L3_2 then
    L4_2 = TRSTR
    L5_2 = A0_2.point_name
    L6_2 = ".full"
    L5_2 = L5_2 .. L6_2
    L4_2 = L4_2[L5_2]
    L2_2.caption = L4_2
  else
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = "alert.buy_"
    L8_2 = A0_2.point_name
    L9_2 = ".more"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2 = L6_2[L7_2]
    L7_2 = L1_1.timediff_tostring
    L8_2 = A0_2.info
    L8_2 = L8_2.next_get_time
    L7_2 = L7_2(L8_2)
    L5_2.next = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L1_2.caption = L4_2
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = "alert.buy_"
    L8_2 = A0_2.point_name
    L9_2 = ".full"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2 = L6_2[L7_2]
    L7_2 = L1_1.timediff_tostring
    L8_2 = A0_2.info
    L8_2 = L8_2.max_get_time
    L7_2 = L7_2(L8_2)
    L5_2.full = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L2_2.caption = L4_2
  end
end

L9_1.fill_points_with_time = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L7_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_action_info
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  L4_2 = A0_2.info
  L4_2 = L4_2.max
  if L4_2 then
    L4_2 = A0_2.info
    L4_2 = L4_2.current
    L5_2 = A0_2.info
    L5_2 = L5_2.max
    if L4_2 > L5_2 then
      L4_2 = L8_1.colors
      L3_2 = L4_2.overfill
  end
  else
    L4_2 = A0_2.info
    L4_2 = L4_2.current
    if L4_2 == 0 then
      L4_2 = L8_1.colors
      L3_2 = L4_2.insufficient
    else
      L3_2 = "#ffffff"
    end
  end
  L4_2 = A0_2.root
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L8_2 = "alert.buy_"
  L9_2 = A0_2.point_name
  L10_2 = ".caption"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2 = L7_2[L8_2]
  L8_2 = L3_2
  L9_2 = L3_1.int_to_string
  L10_2 = A0_2.info
  L10_2 = L10_2.current
  L9_2 = L9_2(L10_2)
  L10_2 = "#ffffff"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2.amount = L8_2
  L8_2 = L3_1.int_to_string
  L9_2 = A0_2.info
  L9_2 = L9_2.max
  L8_2 = L8_2(L9_2)
  L6_2.max = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.info
  L4_2 = L4_2.max
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_points_with_time
    L4_2(L5_2)
  end
  L4_2 = L1_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_vip_level
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "paid_retries"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["spaceport.paid_retries_format"]
  L9_2 = L4_1.format_vip
  L10_2 = L4_2
  L9_2 = L9_2(L10_2)
  L7_2.vip_level = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "progress"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "progress_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.info
  L8_2 = L8_2.purchase_max
  L6_2.progressRange = L8_2
  L8_2 = A0_2.info
  L8_2 = L8_2.purchase_cnt
  L6_2.progressPosition = L8_2
  L8_2 = L3_1.int_to_string
  L9_2 = A0_2.info
  L9_2 = L9_2.purchase_cnt
  L8_2 = L8_2(L9_2)
  L9_2 = "/"
  L10_2 = L3_1.int_to_string
  L11_2 = A0_2.info
  L11_2 = L11_2.purchase_max
  L10_2 = L10_2(L11_2)
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
  L8_2 = L1_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.resources
  L8_2 = L8_2.gems
  L9_2 = A0_2.info
  L9_2 = L9_2.cost
  if L8_2 >= L9_2 then
    L9_2 = ""
    if L9_2 then
      goto lbl_117
    end
  end
  L9_2 = L8_1.colors
  L9_2 = L9_2.insufficient
  ::lbl_117::
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "buy_button"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.info
  L11_2 = L11_2.purchase_cnt
  L12_2 = A0_2.info
  L12_2 = L12_2.purchase_max
  if L11_2 < L12_2 then
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L14_2 = "alert.buy_"
    L15_2 = A0_2.point_name
    L16_2 = ".button_text"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2 = L13_2[L14_2]
    L14_2 = A0_2.amount
    L12_2.amount = L14_2
    L14_2 = L9_2
    L15_2 = A0_2.info
    L15_2 = L15_2.cost
    L16_2 = "#ffffff"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L12_2.price = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
  else
    L11_2 = TRSTR
    L11_2 = L11_2["vip_info.upgrade_vip"]
    L10_2.caption = L11_2
    L11_2 = L7_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.user
    L12_2 = L11_2
    L11_2 = L11_2.get_vip_level_settings
    L11_2 = L11_2(L12_2)
    L11_2 = L11_2.is_last
    if L11_2 then
      L10_2.enabled = false
    end
  end
end

L9_1.fill_layout = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L7_1.instance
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
      L3_2 = L5_1.need_more_gems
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

L9_1.on_buy_button_MouseButtonClick = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.is_last
  if not L2_2 then
    L2_2 = A1_2.level
    if L2_2 == 0 then
      L3_2 = require
      L4_2 = "window.vip_offer.vip_offer_modal"
      L3_2 = L3_2(L4_2)
      L3_2 = L3_2()
      L5_2 = L3_2
      L4_2 = L3_2.show
      L4_2(L5_2)
    else
      L3_2 = L6_1.show
      L4_2 = {}
      L5_2 = TRSTR
      L6_2 = "actions.cannot_purchase_"
      L7_2 = A0_2.point_name
      L8_2 = "_today"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L5_2 = L5_2[L6_2]
      L6_2 = "\n"
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L10_2 = "actions.purchase_"
      L11_2 = A0_2.point_name
      L12_2 = "_format"
      L10_2 = L10_2 .. L11_2 .. L12_2
      L9_2 = L9_2[L10_2]
      L11_2 = A0_2
      L10_2 = A0_2.get_resets
      L12_2 = A1_2
      L10_2 = L10_2(L11_2, L12_2)
      L8_2.count = L10_2
      L8_2.level = L2_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L8_2 = "\n"
      L9_2 = TRSTR
      L9_2 = L9_2["actions.want_upgrade_vip_level"]
      L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
      L4_2.text = L5_2
      L5_2 = {}
      
      function L6_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = require
        L1_3 = "window.vip.vip_shop_modal"
        L0_3 = L0_3(L1_3)
        L0_3 = L0_3()
        L2_3 = L0_3
        L1_3 = L0_3.show
        L1_3(L2_3)
        L1_3 = application
        L1_3 = L1_3.thread
        L2_3 = L1_3
        L1_3 = L1_3.AddThread
        
        function L3_3()
          local L0_4, L1_4, L2_4, L3_4
          L0_4 = L0_3
          L1_4 = L0_4
          L0_4 = L0_4.wait_close
          L0_4(L1_4)
          L0_4 = L7_1.instance
          L1_4 = L0_4.model
          L1_4 = L1_4.user
          L2_4 = L1_4
          L1_4 = L1_4.get_vip_level_settings
          L1_4 = L1_4(L2_4)
          L2_4 = L2_2
          L3_4 = L1_4.level
          if L2_4 < L3_4 then
            L2_4 = A0_2
            L3_4 = L2_4
            L2_4 = L2_4.add_points
            L2_4(L3_4)
          else
            L2_4 = A0_2.data
            L2_4 = L2_4.fail_callback
            if L2_4 then
              L2_4 = A0_2.data
              L2_4 = L2_4.fail_callback
              L2_4()
            end
          end
        end
        
        L1_3(L2_3, L3_3)
      end
      
      L5_2.on = L6_2
      L4_2.ok = L5_2
      L5_2 = {}
      L5_2.red = true
      L6_2 = A0_2.data
      L6_2 = L6_2.fail_callback
      L5_2.on = L6_2
      L4_2.cancel = L5_2
      L3_2(L4_2)
    end
  else
    L2_2 = L6_1.show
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
end

L9_1.check_vip_level_requirements = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_view_ad_bnt
  L1_2(L2_2)
end

L9_1.on_show_modal = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.setup_view_ad_bnt = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_view_ad_bnt
  L2_2(L3_2)
end

L9_1.process_events = L10_1
return L9_1
