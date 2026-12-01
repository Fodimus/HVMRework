local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.relic_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.guild.battle_pass.reward_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L6_1
  L7_2 = L4_2
  L6_2 = L4_2.loadLayout
  L8_2 = "ui/guild/battle_pass/skin_rnd_reward_popup.layout"
  L9_2 = ""
  L10_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L5_2 = L5_2(L6_2)
  A0_2.root = L5_2
  L5_2 = assert
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  A0_2._window = L5_2
  L5_2 = A3_2 or L5_2
  if not A3_2 then
    L5_2 = "guild_bp"
  end
  A0_2._action = L5_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.show
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L7_1.show = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "title"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "description"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "description_bottom"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "status"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "preview"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "content"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "skins_cont"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 40
  L10_2 = L1_1.relics_random_lists
  L10_2 = L10_2.by_id
  L11_2 = A1_2.relics_rnd
  L10_2 = L10_2[L11_2]
  L12_2 = L8_2
  L11_2 = L8_2.destroyAllChilds
  L11_2(L12_2)
  L11_2 = 0
  L12_2 = 0
  L13_2 = L10_2.relics
  L13_2 = L13_2.by_variant_sorted
  L13_2 = #L13_2
  L14_2 = 6
  L15_2 = math
  L15_2 = L15_2.ceil
  L16_2 = L13_2 / L14_2
  L15_2 = L15_2(L16_2)
  if L13_2 > L14_2 then
    L13_2 = L14_2
  end
  L16_2 = L13_2 * L9_2
  L17_2 = L13_2 - 1
  L17_2 = 3 * L17_2
  L16_2 = L16_2 + L17_2
  L17_2 = MyGUI
  L17_2 = L17_2.IntSize
  L18_2 = L16_2
  L19_2 = L15_2 * L9_2
  L17_2 = L17_2(L18_2, L19_2)
  L8_2.size = L17_2
  L17_2 = 0
  L18_2 = ipairs
  L19_2 = L10_2.relics
  L19_2 = L19_2.by_variant_sorted
  L18_2, L19_2, L20_2 = L18_2(L19_2)
  for L21_2, L22_2 in L18_2, L19_2, L20_2 do
    L17_2 = L17_2 + 1
    if L14_2 < L17_2 then
      L17_2 = 1
      L11_2 = 0
      L12_2 = L12_2 + L9_2
    end
    L23_2 = MyGUI
    L23_2 = L23_2.LayoutManager
    L23_2 = L23_2.getInstancePtr
    L23_2 = L23_2()
    L24_2 = L23_2
    L23_2 = L23_2.loadLayout
    L25_2 = "ui/relic/item_small_reward.layout"
    L26_2 = ""
    L27_2 = L8_2
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
    L23_2 = L23_2[1]
    L24_2 = L4_1.fill_layout
    L25_2 = L23_2
    L26_2 = {}
    L27_2 = L22_2.id
    L26_2.id = L27_2
    L27_2 = L22_2.tag
    L26_2.tag = L27_2
    L24_2(L25_2, L26_2)
    L24_2 = {}
    L25_2 = L11_2
    L26_2 = L12_2
    L24_2[1] = L25_2
    L24_2[2] = L26_2
    L23_2.position = L24_2
    L23_2.inheritsPick = true
    L24_2 = L23_2.width
    L24_2 = L11_2 + L24_2
    L11_2 = L24_2 + 3
  end
  L18_2 = math
  L18_2 = L18_2.max
  L19_2 = 180
  L20_2 = L16_2
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = MyGUI
  L19_2 = L19_2.IntSize
  L20_2 = L18_2
  L21_2 = 240
  L19_2 = L19_2(L20_2, L21_2)
  L2_2.size = L19_2
  L19_2 = MyGUI
  L19_2 = L19_2.IntSize
  L20_2 = L18_2
  L21_2 = 240
  L19_2 = L19_2(L20_2, L21_2)
  L3_2.size = L19_2
  L19_2 = MyGUI
  L19_2 = L19_2.IntSize
  L20_2 = L18_2
  L21_2 = 240
  L19_2 = L19_2(L20_2, L21_2)
  L4_2.size = L19_2
  L19_2 = MyGUI
  L19_2 = L19_2.IntSize
  L20_2 = L18_2
  L21_2 = 240
  L19_2 = L19_2(L20_2, L21_2)
  L5_2.size = L19_2
  L19_2 = 6
  L20_2 = A1_2.color
  L21_2 = A1_2.title
  L20_2 = L20_2 .. L21_2
  L2_2.caption = L20_2
  L20_2 = MyGUI
  L20_2 = L20_2.IntPoint
  L21_2 = 0
  L22_2 = 0
  L20_2 = L20_2(L21_2, L22_2)
  L2_2.position = L20_2
  L20_2 = MyGUI
  L20_2 = L20_2.IntSize
  L21_2 = L18_2
  L22_2 = L2_2.textSize
  L22_2 = L22_2.height
  L20_2 = L20_2(L21_2, L22_2)
  L2_2.size = L20_2
  L20_2 = L2_2.top
  L21_2 = L2_2.height
  L20_2 = L20_2 + L21_2
  L20_2 = L20_2 + L19_2
  L21_2 = A1_2.description
  if L21_2 then
    L3_2.visible = true
    L21_2 = A1_2.description
    L3_2.caption = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = 0
    L23_2 = L20_2
    L21_2 = L21_2(L22_2, L23_2)
    L3_2.position = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntSize
    L22_2 = L18_2
    L23_2 = L3_2.textSize
    L23_2 = L23_2.height
    L21_2 = L21_2(L22_2, L23_2)
    L3_2.size = L21_2
    L21_2 = L3_2.height
    L21_2 = L20_2 + L21_2
    L20_2 = L21_2 + L19_2
  else
    L3_2.visible = false
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = 0
    L23_2 = L20_2
    L21_2 = L21_2(L22_2, L23_2)
    L3_2.position = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntSize
    L22_2 = L18_2
    L23_2 = 0
    L21_2 = L21_2(L22_2, L23_2)
    L3_2.size = L21_2
  end
  L21_2 = MyGUI
  L21_2 = L21_2.IntPoint
  L22_2 = L18_2 - L16_2
  L22_2 = L22_2 / 2
  L23_2 = L20_2
  L21_2 = L21_2(L22_2, L23_2)
  L8_2.position = L21_2
  L21_2 = L8_2.height
  L21_2 = L20_2 + L21_2
  L20_2 = L21_2 + L19_2
  L21_2 = A1_2.description_bottom
  if L21_2 then
    L4_2.visible = true
    L21_2 = A1_2.description_bottom
    L4_2.caption = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = 0
    L23_2 = L20_2
    L21_2 = L21_2(L22_2, L23_2)
    L4_2.position = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntSize
    L22_2 = L18_2
    L23_2 = L4_2.textSize
    L23_2 = L23_2.height
    L21_2 = L21_2(L22_2, L23_2)
    L4_2.size = L21_2
    L21_2 = L4_2.height
    L21_2 = L20_2 + L21_2
    L20_2 = L21_2 + L19_2
  else
    L4_2.visible = false
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = 0
    L23_2 = L20_2
    L21_2 = L21_2(L22_2, L23_2)
    L4_2.position = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntSize
    L22_2 = L18_2
    L23_2 = 0
    L21_2 = L21_2(L22_2, L23_2)
    L4_2.size = L21_2
  end
  L21_2 = MyGUI
  L21_2 = L21_2.IntSize
  L22_2 = 60
  L23_2 = 22
  L21_2 = L21_2(L22_2, L23_2)
  L6_2.size = L21_2
  L21_2 = L6_2.width
  L21_2 = L18_2 - L21_2
  L21_2 = L21_2 / 2
  L22_2 = MyGUI
  L22_2 = L22_2.IntPoint
  L23_2 = math
  L23_2 = L23_2.floor
  L24_2 = L21_2
  L23_2 = L23_2(L24_2)
  L23_2 = L23_2 + 9
  L24_2 = L20_2 + 12
  L22_2 = L22_2(L23_2, L24_2)
  L6_2.position = L22_2
  L22_2 = L6_2.height
  L22_2 = L20_2 + L22_2
  L20_2 = L22_2 + L19_2
  L23_2 = L6_2
  L22_2 = L6_2.eventMouseButtonPressed
  
  function L24_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.hide
    L0_3(L1_3)
    L0_3 = require
    L1_3 = "window.new_relics_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = A1_2.relics_rnd
    L2_3 = {}
    L3_3 = A1_2.status
    L2_3.status = L3_3
    L2_3.preview = true
    L3_3 = A0_2._action
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
  end
  
  L22_2(L23_2, L24_2)
  L22_2 = A1_2.status
  if L22_2 then
    L5_2.visible = true
    L22_2 = A1_2.status
    L5_2.caption = L22_2
    L22_2 = MyGUI
    L22_2 = L22_2.IntPoint
    L23_2 = 0
    L24_2 = L20_2
    L22_2 = L22_2(L23_2, L24_2)
    L5_2.position = L22_2
    L22_2 = MyGUI
    L22_2 = L22_2.IntSize
    L23_2 = L18_2
    L24_2 = L5_2.textSize
    L24_2 = L24_2.height
    L22_2 = L22_2(L23_2, L24_2)
    L5_2.size = L22_2
    L22_2 = L5_2.textSize
    L22_2 = L22_2.height
    L20_2 = L20_2 + L22_2
  else
    L5_2.visible = false
    L22_2 = MyGUI
    L22_2 = L22_2.IntPoint
    L23_2 = 0
    L24_2 = L3_2.top
    L25_2 = L3_2.height
    L24_2 = L24_2 + L25_2
    L22_2 = L22_2(L23_2, L24_2)
    L5_2.position = L22_2
    L22_2 = MyGUI
    L22_2 = L22_2.IntSize
    L23_2 = L18_2
    L24_2 = 0
    L22_2 = L22_2(L23_2, L24_2)
    L5_2.size = L22_2
  end
  L22_2 = MyGUI
  L22_2 = L22_2.IntPoint
  L23_2 = 12
  L24_2 = 12
  L22_2 = L22_2(L23_2, L24_2)
  L7_2.position = L22_2
  L22_2 = MyGUI
  L22_2 = L22_2.IntSize
  L23_2 = L18_2
  L24_2 = L20_2
  L22_2 = L22_2(L23_2, L24_2)
  L7_2.size = L22_2
  L22_2 = A0_2.root
  L22_2 = L22_2.widget
  L23_2 = MyGUI
  L23_2 = L23_2.IntSize
  L24_2 = L7_2.width
  L24_2 = L24_2 + 18
  L25_2 = L20_2 + 24
  L23_2 = L23_2(L24_2, L25_2)
  L22_2.size = L23_2
end

L7_1.update_info = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L7_1.close = L8_1
return L7_1
