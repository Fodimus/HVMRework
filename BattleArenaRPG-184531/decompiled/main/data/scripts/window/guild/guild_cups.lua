local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.notification_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.guild.guild_challenge_cup_info_modal"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L5_1 = 36

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/guild/guild_cups_cell.layout"
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  A0_2.root = L4_2
  L4_2 = A0_2.root
  L5_2 = A1_2.size
  L4_2.size = L5_2
  A0_2.window = A2_2
  L5_2 = A0_2
  L4_2 = A0_2.setup
  L4_2(L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "all_cups"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = L3_1
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3.get_guild_info_controller
    L1_3, L2_3 = L1_3(L2_3)
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
  end
  
  L4_2(L5_2, L6_2)
end

L4_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L2_2 = A1_2.challenges_cups
    if L2_2 then
      L2_2 = next
      L3_2 = A1_2.challenges_cups
      L2_2 = L2_2(L3_2)
    end
  end
  L3_2 = A1_2 or L3_2
  if A1_2 then
    L3_2 = A1_2.boss_cups
    if L3_2 then
      L3_2 = next
      L4_2 = A1_2.boss_cups
      L3_2 = L3_2(L4_2)
    end
  end
  L4_2 = A1_2 or L4_2
  if A1_2 then
    L4_2 = A1_2.clanwar_cups
    if L4_2 then
      L4_2 = next
      L5_2 = A1_2.clanwar_cups
      L4_2 = L4_2(L5_2)
    end
  end
  L5_2 = A1_2 or L5_2
  if A1_2 then
    L5_2 = A1_2.festive_cups
    if L5_2 then
      L5_2 = A1_2.festive_cups
      L5_2 = L5_2[1]
    end
  end
  L6_2 = A1_2 or L6_2
  if A1_2 then
    L6_2 = A1_2.depths_chaos_event_cups
    if L6_2 then
      L6_2 = A1_2.depths_chaos_event_cups
      L6_2 = L6_2[1]
    end
  end
  L7_2 = L2_2 or L7_2
  L7_2 = L3_2 or L7_2
  L7_2 = L4_2 or L7_2
  L7_2 = L5_2 or L7_2
  if not L2_2 and not L3_2 and not L4_2 and not L5_2 then
    L7_2 = L6_2
  end
  if L7_2 then
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "have_cups"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "all_cups"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.enabled = true
    L8_2 = A0_2.cup_popup
    if not L8_2 then
      L8_2 = L2_1
      L9_2 = MyGUI
      L9_2 = L9_2.LayoutManager
      L9_2 = L9_2.getInstancePtr
      L9_2 = L9_2()
      L10_2 = L9_2
      L9_2 = L9_2.loadLayout
      L11_2 = "ui/common/baloon_title.layout"
      L12_2 = ""
      L13_2 = A0_2.root
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L9_2 = L9_2[1]
      L8_2 = L8_2(L9_2)
      A0_2.cup_popup = L8_2
    end
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "cups_panel"
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L1_1.merge_guild_cups
      L10_2 = {}
      L11_2 = A1_2.challenges_cups
      L10_2.challenges = L11_2
      L11_2 = A1_2.boss_cups
      L10_2.boss = L11_2
      L11_2 = A1_2.clanwar_cups
      L10_2.clanwar = L11_2
      L11_2 = A1_2.festive_cups
      L10_2.festive = L11_2
      L11_2 = A1_2.depths_chaos_event_cups
      L10_2.depths_chaos_event = L11_2
      L9_2 = L9_2(L10_2)
      L10_2 = 9
      L11_2 = L9_2[1]
      L12_2 = L1_1.merge_same_cups_array
      L13_2 = L11_2.cups
      L12_2 = L12_2(L13_2)
      L11_2.cups = L12_2
      L12_2 = L8_2.size
      L12_2 = L12_2.width
      L13_2 = math
      L13_2 = L13_2.min
      L14_2 = L11_2.cups
      L14_2 = #L14_2
      L15_2 = L10_2
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L5_1
      L13_2 = L13_2 * L14_2
      L12_2 = L12_2 - L13_2
      L12_2 = L12_2 / 2
      L12_2 = L12_2 + 5
      L13_2 = ipairs
      L14_2 = L11_2.cups
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        if L16_2 <= L10_2 then
          L18_2 = L1_1.create_guild_cup_widget
          L19_2 = L8_2
          L20_2 = {}
          L21_2 = A0_2.cup_popup
          L20_2.popup = L21_2
          L20_2.cup = L17_2
          L21_2 = {}
          L22_2 = L12_2
          L23_2 = 0
          L21_2[1] = L22_2
          L21_2[2] = L23_2
          L20_2.pos = L21_2
          L21_2 = {}
          L22_2 = 26
          L23_2 = 30
          L21_2[1] = L22_2
          L21_2[2] = L23_2
          L20_2.size = L21_2
          L18_2(L19_2, L20_2)
          L18_2 = L5_1
          L12_2 = L12_2 + L18_2
        end
      end
    else
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "have_cups"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = true
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "all_cups"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.enabled = false
    end
  else
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "have_cups"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = true
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "all_cups"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.enabled = false
  end
end

L4_1.setup = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.save_data
  if not L1_2 then
    return
  end
end

L4_1.update = L6_1
return L4_1
