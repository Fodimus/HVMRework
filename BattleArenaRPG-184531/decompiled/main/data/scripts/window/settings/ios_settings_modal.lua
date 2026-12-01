local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.settings.settings_modal"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.social"
L3_1 = L3_1(L4_1)
L2_1.name = "ios_settings_modal"
L4_1 = L1_1.add_social_info
L2_1.add_social_info = L4_1
L4_1 = L1_1.add_promo_info
L2_1.add_promo_info = L4_1
L4_1 = {}
L4_1.vk = 0
L4_1.fb = 1
L4_1.apple = 2

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "social_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L3_1.get_additional_socials
  L3_2 = L3_2()
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.social
    if L9_2 then
      L9_2 = L8_2.hidden
      if not L9_2 then
        L9_2 = L8_2.social
        L9_2 = L9_2.disabled
        if not L9_2 then
          L9_2 = L8_2.social
          L9_2.net = L7_2
          L10_2 = L4_1[L7_2]
          if not L10_2 then
            L10_2 = 0
          end
          L9_2.priority = L10_2
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L2_2
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L2_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = 10
  L5_2 = false
  L6_2 = ipairs
  L7_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = nil
    L13_2 = A0_2
    L12_2 = A0_2.build_social_button
    L14_2 = L1_2
    L15_2 = L10_2
    L16_2 = L4_2
    L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L11_2 = L13_2
    L4_2 = L12_2
    if not L5_2 then
      L5_2 = L11_2
    end
  end
  L6_2 = next
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.hide_social_panel
    L6_2(L7_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.align_social_panel
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L2_1.configure_platform_socials = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/settings/social_button_ios.layout"
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = A3_2
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.configure_social_status
  L7_2 = L4_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "social_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.eventMouseButtonClick
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A2_2.is_connected
    L0_3 = L0_3()
    if L0_3 then
      L0_3 = A2_2.show_logout
      if L0_3 then
        L0_3 = A2_2.logout
        L0_3()
        L0_3 = application
        L0_3 = L0_3.stat
        L1_3 = L0_3
        L0_3 = L0_3.send_event
        L2_3 = "social_net"
        L3_3 = {}
        L4_3 = "logout"
        L5_3 = A2_2.prefix
        L3_3.k1 = L5_3
        L3_3[1] = L4_3
        L0_3(L1_3, L2_3, L3_3)
      end
    else
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_social_button_action
      L2_3 = A2_2
      L0_3(L1_3, L2_3)
    end
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.social_buttons
  if not L6_2 then
    L6_2 = {}
    A0_2.social_buttons = L6_2
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = A0_2.social_buttons
  L8_2 = {}
  L8_2.root = L4_2
  L8_2.social = A2_2
  L6_2(L7_2, L8_2)
  L6_2 = tonumber
  L8_2 = A1_2
  L7_2 = A1_2.getUserString
  L9_2 = "ItemSpace"
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L4_2.width
  L7_2 = A3_2 + L7_2
  L7_2 = L7_2 + L6_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L2_1.build_social_button = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.icon
  if not L5_2 then
    L5_2 = ""
  end
  if L5_2 == "FB" then
    L5_2 = "apple_login_FB"
  end
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "image"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = images
  L7_2 = L7_2.icons
  L7_2 = L7_2[L5_2]
  L6_2.image = L7_2
  L6_2 = A2_2.is_connected
  L6_2 = L6_2()
  if L6_2 then
    L6_2 = TRSTR
    L6_2 = L6_2["social.connected"]
    L4_2.caption = L6_2
  else
    L6_2 = TRSTR
    L6_2 = L6_2["social.disconnected"]
    L4_2.caption = L6_2
  end
end

L2_1.configure_social_status = L5_1
return L2_1
