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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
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
  L12_2 = ipairs
  L13_2 = L10_2.relics
  L13_2 = L13_2.by_variant_sorted
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = MyGUI
    L17_2 = L17_2.LayoutManager
    L17_2 = L17_2.getInstancePtr
    L17_2 = L17_2()
    L18_2 = L17_2
    L17_2 = L17_2.loadLayout
    L19_2 = "ui/relic/item_small_reward.layout"
    L20_2 = ""
    L21_2 = L8_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L17_2 = L17_2[1]
    L18_2 = L4_1.fill_layout
    L19_2 = L17_2
    L20_2 = {}
    L21_2 = L16_2.id
    L20_2.id = L21_2
    L21_2 = L16_2.tag
    L20_2.tag = L21_2
    L18_2(L19_2, L20_2)
    L18_2 = {}
    L19_2 = L11_2
    L20_2 = 0
    L18_2[1] = L19_2
    L18_2[2] = L20_2
    L17_2.position = L18_2
    L17_2.inheritsPick = true
    L18_2 = L17_2.width
    L18_2 = L11_2 + L18_2
    L11_2 = L18_2 + 3
  end
  L12_2 = L10_2.relics
  L12_2 = L12_2.by_variant_sorted
  L12_2 = #L12_2
  L13_2 = L12_2 * L9_2
  L14_2 = L12_2 - 1
  L14_2 = 3 * L14_2
  L13_2 = L13_2 + L14_2
  L14_2 = math
  L14_2 = L14_2.max
  L15_2 = 180
  L16_2 = L13_2
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = MyGUI
  L15_2 = L15_2.IntSize
  L16_2 = L14_2
  L17_2 = 240
  L15_2 = L15_2(L16_2, L17_2)
  L2_2.size = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntSize
  L16_2 = L14_2
  L17_2 = 240
  L15_2 = L15_2(L16_2, L17_2)
  L3_2.size = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntSize
  L16_2 = L14_2
  L17_2 = 240
  L15_2 = L15_2(L16_2, L17_2)
  L4_2.size = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntSize
  L16_2 = L14_2
  L17_2 = 240
  L15_2 = L15_2(L16_2, L17_2)
  L5_2.size = L15_2
  L15_2 = 6
  L16_2 = A1_2.color
  L17_2 = A1_2.title
  L16_2 = L16_2 .. L17_2
  L2_2.caption = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = 0
  L18_2 = 0
  L16_2 = L16_2(L17_2, L18_2)
  L2_2.position = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L14_2
  L18_2 = L2_2.textSize
  L18_2 = L18_2.height
  L16_2 = L16_2(L17_2, L18_2)
  L2_2.size = L16_2
  L16_2 = L2_2.top
  L17_2 = L2_2.height
  L16_2 = L16_2 + L17_2
  L16_2 = L16_2 + L15_2
  L17_2 = A1_2.description
  if L17_2 then
    L3_2.visible = true
    L17_2 = A1_2.description
    L3_2.caption = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntPoint
    L18_2 = 0
    L19_2 = L16_2
    L17_2 = L17_2(L18_2, L19_2)
    L3_2.position = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L14_2
    L19_2 = L3_2.textSize
    L19_2 = L19_2.height
    L17_2 = L17_2(L18_2, L19_2)
    L3_2.size = L17_2
    L17_2 = L3_2.height
    L17_2 = L16_2 + L17_2
    L16_2 = L17_2 + L15_2
  else
    L3_2.visible = false
    L17_2 = MyGUI
    L17_2 = L17_2.IntPoint
    L18_2 = 0
    L19_2 = L16_2
    L17_2 = L17_2(L18_2, L19_2)
    L3_2.position = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L14_2
    L19_2 = 0
    L17_2 = L17_2(L18_2, L19_2)
    L3_2.size = L17_2
  end
  L17_2 = MyGUI
  L17_2 = L17_2.IntPoint
  L18_2 = L14_2 - L13_2
  L18_2 = L18_2 / 2
  L19_2 = L16_2
  L17_2 = L17_2(L18_2, L19_2)
  L8_2.position = L17_2
  L17_2 = MyGUI
  L17_2 = L17_2.IntSize
  L18_2 = L13_2
  L19_2 = L9_2
  L17_2 = L17_2(L18_2, L19_2)
  L8_2.size = L17_2
  L17_2 = L8_2.height
  L17_2 = L16_2 + L17_2
  L16_2 = L17_2 + L15_2
  L17_2 = A1_2.description_bottom
  if L17_2 then
    L4_2.visible = true
    L17_2 = A1_2.description_bottom
    L4_2.caption = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntPoint
    L18_2 = 0
    L19_2 = L16_2
    L17_2 = L17_2(L18_2, L19_2)
    L4_2.position = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L14_2
    L19_2 = L4_2.textSize
    L19_2 = L19_2.height
    L17_2 = L17_2(L18_2, L19_2)
    L4_2.size = L17_2
    L17_2 = L4_2.height
    L17_2 = L16_2 + L17_2
    L16_2 = L17_2 + L15_2
  else
    L4_2.visible = false
    L17_2 = MyGUI
    L17_2 = L17_2.IntPoint
    L18_2 = 0
    L19_2 = L16_2
    L17_2 = L17_2(L18_2, L19_2)
    L4_2.position = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L14_2
    L19_2 = 0
    L17_2 = L17_2(L18_2, L19_2)
    L4_2.size = L17_2
  end
  L17_2 = MyGUI
  L17_2 = L17_2.IntSize
  L18_2 = 60
  L19_2 = 22
  L17_2 = L17_2(L18_2, L19_2)
  L6_2.size = L17_2
  L17_2 = L6_2.width
  L17_2 = L14_2 - L17_2
  L17_2 = L17_2 / 2
  L18_2 = MyGUI
  L18_2 = L18_2.IntPoint
  L19_2 = math
  L19_2 = L19_2.floor
  L20_2 = L17_2
  L19_2 = L19_2(L20_2)
  L19_2 = L19_2 + 9
  L20_2 = L16_2 + 12
  L18_2 = L18_2(L19_2, L20_2)
  L6_2.position = L18_2
  L18_2 = L6_2.height
  L18_2 = L16_2 + L18_2
  L16_2 = L18_2 + L15_2
  L19_2 = L6_2
  L18_2 = L6_2.eventMouseButtonPressed
  
  function L20_2()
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
  
  L18_2(L19_2, L20_2)
  L18_2 = A1_2.status
  if L18_2 then
    L5_2.visible = true
    L18_2 = A1_2.status
    L5_2.caption = L18_2
    L18_2 = MyGUI
    L18_2 = L18_2.IntPoint
    L19_2 = 0
    L20_2 = L16_2
    L18_2 = L18_2(L19_2, L20_2)
    L5_2.position = L18_2
    L18_2 = MyGUI
    L18_2 = L18_2.IntSize
    L19_2 = L14_2
    L20_2 = L5_2.textSize
    L20_2 = L20_2.height
    L18_2 = L18_2(L19_2, L20_2)
    L5_2.size = L18_2
    L18_2 = L5_2.textSize
    L18_2 = L18_2.height
    L16_2 = L16_2 + L18_2
  else
    L5_2.visible = false
    L18_2 = MyGUI
    L18_2 = L18_2.IntPoint
    L19_2 = 0
    L20_2 = L3_2.top
    L21_2 = L3_2.height
    L20_2 = L20_2 + L21_2
    L18_2 = L18_2(L19_2, L20_2)
    L5_2.position = L18_2
    L18_2 = MyGUI
    L18_2 = L18_2.IntSize
    L19_2 = L14_2
    L20_2 = 0
    L18_2 = L18_2(L19_2, L20_2)
    L5_2.size = L18_2
  end
  L18_2 = MyGUI
  L18_2 = L18_2.IntPoint
  L19_2 = 12
  L20_2 = 12
  L18_2 = L18_2(L19_2, L20_2)
  L7_2.position = L18_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntSize
  L19_2 = L14_2
  L20_2 = L16_2
  L18_2 = L18_2(L19_2, L20_2)
  L7_2.size = L18_2
  L18_2 = A0_2.root
  L18_2 = L18_2.widget
  L19_2 = MyGUI
  L19_2 = L19_2.IntSize
  L20_2 = L7_2.width
  L20_2 = L20_2 + 18
  L21_2 = L16_2 + 24
  L19_2 = L19_2(L20_2, L21_2)
  L18_2.size = L19_2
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
