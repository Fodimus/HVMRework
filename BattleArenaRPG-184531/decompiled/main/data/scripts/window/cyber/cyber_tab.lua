local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.money_get"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "ui.tab_page_base"
L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
L9_1.name = "collection"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/cyber/cyber_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2._chips = L2_2
  L2_2 = {}
  A0_2.lines_states = L2_2
end

L9_1._init = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = A0_2.container
  L2_2 = L2_2.size
  L1_2.size = L2_2
  L1_2 = A0_2.window
  L1_2 = L1_2._season
  A0_2.season = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.sb_popup
  A0_2.sb_popup = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.popup
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.init_bg
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
end

L9_1.on_show = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 0
L13_1 = 0
L11_1[1] = L12_1
L11_1[2] = L13_1
L12_1 = {}
L13_1 = 0
L14_1 = 0
L12_1[1] = L13_1
L12_1[2] = L14_1
L13_1 = {}
L14_1 = 0
L15_1 = 0
L13_1[1] = L14_1
L13_1[2] = L15_1
L14_1 = {}
L15_1 = 0
L16_1 = 0
L14_1[1] = L15_1
L14_1[2] = L16_1
L15_1 = {}
L16_1 = 0
L17_1 = 0
L15_1[1] = L16_1
L15_1[2] = L17_1
L16_1 = {}
L17_1 = 0
L18_1 = 0
L16_1[1] = L17_1
L16_1[2] = L18_1
L17_1 = {}
L18_1 = 0
L19_1 = 0
L17_1[1] = L18_1
L17_1[2] = L19_1
L18_1 = {}
L19_1 = 0
L20_1 = 0
L18_1[1] = L19_1
L18_1[2] = L20_1
L19_1 = {}
L20_1 = 0
L21_1 = 0
L19_1[1] = L20_1
L19_1[2] = L21_1
L20_1 = {}
L21_1 = 0
L22_1 = 0
L20_1[1] = L21_1
L20_1[2] = L22_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L10_1[4] = L14_1
L10_1[5] = L15_1
L10_1[6] = L16_1
L10_1[7] = L17_1
L10_1[8] = L18_1
L10_1[9] = L19_1
L10_1[10] = L20_1
L11_1 = {}
L11_1._winter = "bg_winter"
L11_1._dark = "bg_dark"
L11_1._forest = "bg_forest"
L12_1 = {}
L13_1 = {}
L13_1.img = "bg_add_dark"
L14_1 = {}
L15_1 = 112
L16_1 = 26
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.pos = L14_1
L14_1 = {}
L15_1 = 245
L16_1 = 184
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.size = L14_1
L13_1.visible = false
L12_1._dark = L13_1
L13_1 = {}
L13_1.img = "bg_add_forest"
L14_1 = {}
L15_1 = 160
L16_1 = 108
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.pos = L14_1
L14_1 = {}
L15_1 = 130
L16_1 = 78
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.size = L14_1
L13_1.visible = true
L12_1._forest = L13_1
L13_1 = {}
L13_1._winter = -18
L13_1._dark = -14
L13_1._forest = -9
L14_1 = {}
L14_1._winter = -6
L14_1._dark = -19
L15_1 = {}
L15_1._winter = 0.48
L15_1._dark = 0.5
L16_1 = {}
L16_1._dark = 0.6
L16_1._forest = 0.6
L17_1 = {}
L17_1._dark = 0.94
L17_1._forest = 0.8
L18_1 = {}
L18_1._dark = 5

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2._lines
  if L1_2 then
    return
  end
  L1_2 = {}
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.cyber
  L5_2 = L3_2
  L4_2 = L3_2.get_season_def
  L4_2 = L4_2(L5_2)
  L5_2 = ""
  if L4_2 then
    L6_2 = L4_2.reskin
    if L6_2 then
      L6_2 = L4_2.reskin
      if L6_2 ~= "" then
        L6_2 = "_"
        L7_2 = L4_2.reskin
        L5_2 = L6_2 .. L7_2
      end
    end
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "lines_scene"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Sandbox
  L7_2 = L7_2.Container
  L7_2 = L7_2()
  L8_2 = L13_1[L5_2]
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = L14_1[L5_2]
  if not L9_2 then
    L9_2 = 0
  end
  L10_2 = L18_1[L5_2]
  if not L10_2 then
    L10_2 = 0
  end
  L11_2 = 1
  L12_2 = L2_1.cyber_settings
  L12_2 = L12_2.cyber_items
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = Sandbox
    L15_2 = L15_2.Container
    L15_2 = L15_2()
    L17_2 = L15_2
    L16_2 = L15_2.GetTransformModificator
    L16_2 = L16_2(L17_2)
    L17_2 = L10_1[L14_2]
    if not L17_2 then
      L17_2 = {}
      L18_2 = 0
      L19_2 = 0
      L17_2[1] = L18_2
      L17_2[2] = L19_2
    end
    L18_2 = Sandbox
    L18_2 = L18_2.Vector2f
    L19_2 = L17_2[1]
    L19_2 = L19_2 + L9_2
    L20_2 = L17_2[2]
    L20_2 = L20_2 + L8_2
    L18_2 = L18_2(L19_2, L20_2)
    L16_2.Translate = L18_2
    L18_2 = L3_1.load_skeleton_animation
    L19_2 = {}
    L20_2 = L15_1[L5_2]
    if not L20_2 then
      L20_2 = 0.48
    end
    L19_2.scale = L20_2
    L19_2.shared = true
    L20_2 = "/images/animations/cyber_lines"
    L21_2 = L5_2
    L22_2 = ".nxa"
    L20_2 = L20_2 .. L21_2 .. L22_2
    L19_2.skelet = L20_2
    L18_2 = L18_2(L19_2)
    L20_2 = L15_2
    L19_2 = L15_2.AddObject
    L21_2 = L18_2.container
    L19_2(L20_2, L21_2)
    L19_2 = A0_2.thread
    L20_2 = L19_2
    L19_2 = L19_2.AddThread
    L21_2 = L18_2.controller
    L19_2(L20_2, L21_2)
    L20_2 = L7_2
    L19_2 = L7_2.AddObject
    L21_2 = L15_2
    L19_2(L20_2, L21_2)
    L1_2[L14_2] = L18_2
    L20_2 = A0_2
    L19_2 = A0_2.get_line_anim_name
    L21_2 = L14_2
    L19_2, L20_2 = L19_2(L20_2, L21_2)
    L21_2 = L18_2.controller
    L22_2 = L21_2
    L21_2 = L21_2.StartAnimation
    L23_2 = L19_2
    L24_2 = 0
    L21_2(L22_2, L23_2, L24_2)
    L21_2 = A0_2.lines_states
    L21_2[L14_2] = L20_2
    if L10_2 ~= 0 then
      L21_2 = A0_2.root
      L22_2 = L21_2
      L21_2 = L21_2.findWidget
      L23_2 = "chip_"
      L24_2 = L14_2
      L23_2 = L23_2 .. L24_2
      L21_2 = L21_2(L22_2, L23_2)
      if L21_2 then
        L22_2 = {}
        L23_2 = L21_2.position
        L23_2 = L23_2.left
        L24_2 = L21_2.position
        L24_2 = L24_2.top
        L24_2 = L24_2 + L10_2
        L22_2[1] = L23_2
        L22_2[2] = L24_2
        L21_2.position = L22_2
      end
    end
  end
  L6_2.object = L7_2
  A0_2._lines = L1_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "back"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "back_image"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L11_1[L5_2]
  if L13_2 then
    L12_2.visible = true
    L11_2.visible = false
    L14_2 = application
    L14_2 = L14_2.resources
    L15_2 = L14_2
    L14_2 = L14_2.GetDelayedImage
    L16_2 = "gamedata/art/cyber/"
    L17_2 = L13_2
    L18_2 = ".nxi"
    L16_2 = L16_2 .. L17_2 .. L18_2
    L14_2 = L14_2(L15_2, L16_2)
    L12_2.image = L14_2
  else
    L11_2.visible = true
    L12_2.visible = false
  end
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "back_image2"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.visible = false
  L15_2 = L12_1[L5_2]
  if L15_2 then
    L16_2 = L15_2.size
    L14_2.size = L16_2
    L16_2 = L15_2.pos
    L14_2.position = L16_2
    L16_2 = L15_2.visible
    L14_2.visible = L16_2
    L16_2 = application
    L16_2 = L16_2.resources
    L17_2 = L16_2
    L16_2 = L16_2.GetDelayedImage
    L18_2 = "gamedata/art/cyber/"
    L19_2 = L15_2.img
    L20_2 = ".nxi"
    L18_2 = L18_2 .. L19_2 .. L20_2
    L16_2 = L16_2(L17_2, L18_2)
    L14_2.image = L16_2
  end
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "all_chips_lb"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = A0_2.season
  L17_2 = L17_2.card_reskin
  if L17_2 then
    L17_2 = "_"
    L18_2 = A0_2.season
    L18_2 = L18_2.card_reskin
    L17_2 = L17_2 .. L18_2
    if L17_2 then
      goto lbl_186
    end
  end
  L17_2 = ""
  ::lbl_186::
  L18_2 = TRSTR
  L19_2 = "cyber.collect_all_chips"
  L20_2 = L17_2
  L19_2 = L19_2 .. L20_2
  L18_2 = L18_2[L19_2]
  L16_2.caption = L18_2
end

L9_1.init_bg = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.cyber
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.has_donate_pass
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.model
  L6_2 = L6_2.inventory
  L6_2 = L6_2.cyber
  L6_2 = L6_2[A1_2]
  L7_2 = 0 < L6_2
  L8_2 = 0
  L9_2 = "inactive_line_"
  L10_2 = A1_2
  L9_2 = L9_2 .. L10_2
  if L7_2 then
    if L5_2 then
      L10_2 = "idle_gold"
      if L10_2 then
        goto lbl_29
      end
    end
    L10_2 = "idle_blue"
    ::lbl_29::
    L11_2 = "_line_"
    L12_2 = A1_2
    L9_2 = L10_2 .. L11_2 .. L12_2
    if L5_2 then
      L10_2 = 2
      if L10_2 then
        goto lbl_38
        L8_2 = L10_2 or L8_2
      end
    end
    L8_2 = 1
  end
  ::lbl_38::
  L10_2 = L9_2
  L11_2 = L8_2
  return L10_2, L11_2
end

L9_1.get_line_anim_name = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._lines
  if not L1_2 then
    return
  end
  L1_2 = 1
  L2_2 = L2_1.cyber_settings
  L2_2 = L2_2.cyber_items
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L6_2 = A0_2
    L5_2 = A0_2.get_line_anim_name
    L7_2 = L4_2
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    L7_2 = A0_2.lines_states
    L7_2 = L7_2[L4_2]
    if L6_2 ~= L7_2 then
      L7_2 = A0_2._lines
      L7_2 = L7_2[L4_2]
      L8_2 = A0_2.lines_states
      L8_2 = L8_2[L4_2]
      if L8_2 == 0 then
        if L6_2 == 1 then
          L8_2 = "start_to_blue"
          if L8_2 then
            goto lbl_29
          end
        end
        L8_2 = "start_to_gold"
        ::lbl_29::
        L9_2 = "_line_"
        L10_2 = L4_2
        L8_2 = L8_2 .. L9_2 .. L10_2
        L9_2 = L7_2.controller
        L10_2 = L9_2
        L9_2 = L9_2.StartAnimation
        L11_2 = L8_2
        L12_2 = 1
        L9_2(L10_2, L11_2, L12_2)
        L9_2 = L7_2.controller
        L10_2 = L9_2
        L9_2 = L9_2.AddAnimation
        L11_2 = L5_2
        L12_2 = 0
        L9_2(L10_2, L11_2, L12_2)
      else
        L8_2 = L7_2.controller
        L9_2 = L8_2
        L8_2 = L8_2.StartAnimation
        L10_2 = L5_2
        L11_2 = 0
        L8_2(L9_2, L10_2, L11_2)
      end
      L8_2 = A0_2.lines_states
      L8_2[L4_2] = L6_2
    end
  end
end

L9_1.update_lines = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.cyber
  L4_2 = L2_2
  L3_2 = L2_2.get_season_def
  L3_2 = L3_2(L4_2)
  L4_2 = ""
  if L3_2 then
    L5_2 = L3_2.reskin
    L4_2 = L5_2 or L4_2
    if not L5_2 then
      L4_2 = ""
    end
  end
  L5_2 = true
  L6_2 = "ui/cyber/cyber_item.layout"
  if L4_2 and (L4_2 == "dark" or L4_2 == "forest") then
    L5_2 = false
    L6_2 = "ui/cyber/cyber_item_dark.layout"
  end
  L7_2 = 1
  L8_2 = L2_1.cyber_settings
  L8_2 = L8_2.cyber_items
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "chip_"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      if L5_2 then
        L12_2 = L5_1.get_cyber_item_reskin_image
        L13_2 = "bg_chip"
        L14_2 = L4_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.image = L12_2
      end
      L12_2 = MyGUI
      L12_2 = L12_2.LayoutManager
      L12_2 = L12_2.getInstancePtr
      L12_2 = L12_2()
      L13_2 = L12_2
      L12_2 = L12_2.loadLayout
      L14_2 = L6_2
      L15_2 = ""
      L16_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L12_2 = L12_2[1]
      L13_2 = L5_1.setup_button_click
      L14_2 = L12_2
      
      function L15_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_chip_click
        L2_3 = L12_2
        L3_3 = L10_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L13_2(L14_2, L15_2)
      L13_2 = A0_2._chips
      L13_2[L10_2] = L12_2
    end
  end
end

L9_1.fill_data = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.cyber
  L4_2 = L2_2
  L3_2 = L2_2.get_season_def
  L3_2 = L3_2(L4_2)
  L4_2 = ""
  if L3_2 then
    L5_2 = L3_2.reskin
    L4_2 = L5_2 or L4_2
    if not L5_2 then
      L4_2 = ""
    end
  end
  L5_2 = 1
  L6_2 = L2_1.cyber_settings
  L6_2 = L6_2.cyber_items
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L1_2.model
    L9_2 = L9_2.inventory
    L9_2 = L9_2.cyber
    L9_2 = L9_2[L8_2]
    L10_2 = A0_2._chips
    L10_2 = L10_2[L8_2]
    if L10_2 then
      L11_2 = L4_1.fill_cyber_chip
      L12_2 = L10_2
      L13_2 = {}
      L14_2 = "chip_"
      L15_2 = L8_2
      L14_2 = L14_2 .. L15_2
      L13_2.name = L14_2
      L13_2.reskin = L4_2
      L13_2.amount = L9_2
      L14_2 = {}
      L11_2(L12_2, L13_2, L14_2)
      if L4_2 and (L4_2 == "dark" or L4_2 == "forest") then
        L11_2 = A0_2.root
        L12_2 = L11_2
        L11_2 = L11_2.findWidget
        L13_2 = "chip_"
        L14_2 = L8_2
        L13_2 = L13_2 .. L14_2
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          if L9_2 and 0 < L9_2 then
            L12_2 = L5_1.get_cyber_item_reskin_image
            L13_2 = "bg_chip"
            L14_2 = L4_2
            L12_2 = L12_2(L13_2, L14_2)
            L11_2.image = L12_2
            L11_2.colour = "#FFFFFF"
          else
            L12_2 = L5_1.get_cyber_item_reskin_image
            L13_2 = "chip_disabled"
            L14_2 = L4_2
            L12_2 = L12_2(L13_2, L14_2)
            L11_2.image = L12_2
            L11_2.colour = "#444444"
          end
        end
      end
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.update_lines
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_btn
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_cube
  L5_2(L6_2)
end

L9_1.update_data = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
end

L9_1.on_show_modal = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.cyber
  L4_2 = L2_2
  L3_2 = L2_2.get_season_def
  L3_2 = L3_2(L4_2)
  L4_2 = ""
  if L3_2 then
    L5_2 = L3_2.reskin
    if L5_2 then
      L5_2 = L3_2.reskin
      if L5_2 ~= "" then
        L5_2 = "_"
        L6_2 = L3_2.reskin
        L4_2 = L5_2 .. L6_2
      end
    end
  end
  L5_2 = A0_2._cube
  if not L5_2 then
    L6_2 = L1_2
    L5_2 = L1_2.server_time
    L5_2 = L5_2(L6_2)
    L7_2 = L2_2
    L6_2 = L2_2.has_donate_pass
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = "_gold"
      if L7_2 then
        goto lbl_32
      end
    end
    L7_2 = "_common"
    ::lbl_32::
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "chest_scene"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Sandbox
    L9_2 = L9_2.Container
    L9_2 = L9_2()
    L11_2 = L9_2
    L10_2 = L9_2.GetTransformModificator
    L10_2 = L10_2(L11_2)
    L11_2 = Sandbox
    L11_2 = L11_2.Vector2f
    L12_2 = L8_2.width
    L12_2 = L12_2 * 0.5
    L13_2 = L8_2.height
    L14_2 = L17_1[L4_2]
    if not L14_2 then
      L14_2 = 0.75
    end
    L13_2 = L13_2 * L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.Translate = L11_2
    L11_2 = L3_1.load_skeleton_animation
    L12_2 = {}
    L13_2 = L16_1[L4_2]
    if not L13_2 then
      L13_2 = 0.53
    end
    L12_2.scale = L13_2
    L13_2 = "/images/chests/cyber_cube"
    L14_2 = L7_2
    L15_2 = L4_2
    L16_2 = ".nxa"
    L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2
    L12_2.skelet = L13_2
    L11_2 = L11_2(L12_2)
    L8_2.object = L9_2
    L13_2 = L9_2
    L12_2 = L9_2.AddObject
    L14_2 = L11_2.container
    L12_2(L13_2, L14_2)
    L12_2 = A0_2.thread
    L13_2 = L12_2
    L12_2 = L12_2.AddThread
    L14_2 = L11_2.controller
    L12_2(L13_2, L14_2)
    A0_2._cube = L11_2
  end
  L5_2 = L1_2.model
  L5_2 = L5_2.cyber
  L6_2 = L5_2
  L5_2 = L5_2.is_ready
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._cube
  L6_2 = L6_2.controller
  L7_2 = L6_2
  L6_2 = L6_2.StartAnimation
  if L5_2 then
    L8_2 = "chest_ready"
    if L8_2 then
      goto lbl_89
    end
  end
  L8_2 = "static"
  ::lbl_89::
  L9_2 = 0
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L12_1[L4_2]
  if L6_2 then
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "back_image2"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L5_2 or L8_2
    if not L5_2 then
      L8_2 = L6_2.visible
    end
    L7_2.visible = L8_2
  end
end

L9_1.update_cube = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.cyber
  L3_2 = L2_2
  L2_2 = L2_2.has_cyber_rewards
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L9_1.get_need_notification = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = 0.5
  L4_2 = A0_2.window
  L5_2 = L4_2
  L4_2 = L4_2.get_effects_scene
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = A2_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = A2_2.size
  L7_2 = L7_2.width
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L7_2 = A2_2.absolutePosition
  L7_2 = L7_2.top
  L8_2 = A2_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = ipairs
    L1_3 = A1_2
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L5_3 = L8_1.number_effect
      L6_3 = A0_2.thread
      L7_3 = L4_2
      L8_3 = nil
      L9_3 = L4_3
      L10_3 = L5_2
      L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      L5_3 = L0_1.pause
      L6_3 = L3_2
      L5_3(L6_3)
    end
  end
  
  L6_2(L7_2, L8_2)
end

L9_1.show_fly_popups = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.inventory
  L4_2 = L4_2.cyber
  L4_2 = L4_2[A2_2]
  L5_2 = A0_2.season
  L5_2 = L5_2.card_reskin
  if L5_2 then
    L5_2 = "_"
    L6_2 = A0_2.season
    L6_2 = L6_2.card_reskin
    L5_2 = L5_2 .. L6_2
    if L5_2 then
      goto lbl_17
    end
  end
  L5_2 = ""
  ::lbl_17::
  if 0 < L4_2 then
    L6_2 = A0_2.popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = A1_2
    L9_2 = TRSTR
    L10_2 = "cyber_item"
    L11_2 = L5_2
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L10_2 = "\n"
    L11_2 = TRSTR
    L11_2 = L11_2["hint.find_in_chest"]
    L9_2 = L9_2 .. L10_2 .. L11_2
    L6_2(L7_2, L8_2, L9_2)
  else
    L6_2 = A0_2.popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = A1_2
    L9_2 = TRSTR
    L10_2 = "cyber.find_in_chest"
    L11_2 = L5_2
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L6_2(L7_2, L8_2, L9_2)
  end
end

L9_1.on_chip_click = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.update_btn
  L2_2(L3_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.cyber
  L5_2 = L3_2
  L4_2 = L3_2.is_ready
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.open_cyber_cube
    L4_2(L5_2)
  else
    L4_2 = A0_2.season
    L4_2 = L4_2.card_reskin
    if L4_2 then
      L4_2 = "_"
      L5_2 = A0_2.season
      L5_2 = L5_2.card_reskin
      L4_2 = L4_2 .. L5_2
      if L4_2 then
        goto lbl_24
      end
    end
    L4_2 = ""
    ::lbl_24::
    L5_2 = A0_2.popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A1_2
    L8_2 = TRSTR
    L9_2 = "cyber.collect_all_chips"
    L10_2 = L4_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L5_2(L6_2, L7_2, L8_2)
  end
end

L9_1.on_open_bnt_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = 1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "chest_scene"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L2_2.absoluteLeft
  L5_2 = L2_2.width
  L5_2 = L5_2 * 0.5
  L4_2 = L4_2 + L5_2
  L5_2 = L2_2.absoluteTop
  L6_2 = L2_2.height
  L6_2 = L6_2 * 0.5
  L5_2 = L5_2 + L6_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = L1_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.cyber
  L7_2 = L5_2
  L6_2 = L5_2.get_season_def
  L6_2 = L6_2(L7_2)
  L7_2 = ""
  if L6_2 then
    L8_2 = L6_2.reskin
    L7_2 = L8_2 or L7_2
    if not L8_2 then
      L7_2 = ""
    end
  end
  L8_2 = 1
  L9_2 = L2_1.cyber_settings
  L9_2 = L9_2.cyber_items
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = A0_2._chips
    L12_2 = L12_2[L11_2]
    if L12_2 then
      L13_2 = MyGUI
      L13_2 = L13_2.LayoutManager
      L13_2 = L13_2.getInstancePtr
      L13_2 = L13_2()
      L14_2 = L13_2
      L13_2 = L13_2.loadLayout
      L15_2 = "ui/cyber/cyber_item_fly.layout"
      L16_2 = ""
      L17_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L13_2 = L13_2[1]
      L14_2 = L4_1.fill_cyber_chip
      L15_2 = L13_2
      L16_2 = {}
      L17_2 = "chip_"
      L18_2 = L11_2
      L17_2 = L17_2 .. L18_2
      L16_2.name = L17_2
      L16_2.reskin = L7_2
      L17_2 = {}
      L17_2.visible = true
      L14_2(L15_2, L16_2, L17_2)
      L14_2 = L5_1.widget_to_drop
      L15_2 = L13_2
      L14_2 = L14_2(L15_2)
      L15_2 = L8_1.play
      L16_2 = {}
      L17_2 = A0_2.window
      L16_2.modal = L17_2
      L17_2 = L14_2.image
      L16_2.icon = L17_2
      L17_2 = L14_2.from
      L16_2.start_pos = L17_2
      L16_2.end_pos = L3_2
      L16_2.time = L1_2
      L16_2.hide_time = 0.2
      L17_2 = L14_2.image_scale
      L17_2 = L17_2 * 0.5
      L16_2.end_scale = L17_2
      L17_2 = {}
      L18_2 = 0
      L19_2 = -50
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L16_2.delta = L17_2
      L15_2(L16_2)
    end
  end
  L9_2 = A0_2
  L8_2 = A0_2.update_data
  L8_2(L9_2)
  L8_2 = L0_1.pause
  L9_2 = L1_2
  L8_2(L9_2)
end

L9_1.chip_fly_animate = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L2_2 = L2_2.is_lock
  if L2_2 then
    return
  end
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.lock
  L2_2(L3_2)
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
    L0_3 = L7_1.cyber_complete
    L1_3 = {}
    L0_3 = L0_3(L1_3)
    L1_3 = L1_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.execute_drop
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L2_3 = application
      L2_3 = L2_3.stat
      L3_3 = L2_3
      L2_3 = L2_3.send_event
      L4_3 = "cyber_complete"
      L5_3 = {}
      L6_3 = "cyber"
      L5_3.count = 1
      L5_3[1] = L6_3
      L2_3(L3_3, L4_3, L5_3)
      L2_3 = L1_1.instance
      L3_3 = L0_3.chest
      L4_3 = L2_3.model
      L4_3 = L4_3.user
      L5_3 = L4_3
      L4_3 = L4_3.get_chest_level
      L6_3 = L2_3
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = {}
      L5_3.mechanics = "cyber"
      L6_3 = L6_1.stat_rewards
      L7_3 = L0_3.rewards
      L8_3 = L5_3
      L9_3 = {}
      L9_3.mechanics = "cyber"
      L6_3(L7_3, L8_3, L9_3)
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.chip_fly_animate
      L6_3(L7_3)
      L6_3 = A0_2.root
      L7_3 = L6_3
      L6_3 = L6_3.findWidget
      L8_3 = "chest_scene"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = {}
      L8_3 = L6_3.absolutePosition
      L8_3 = L8_3.left
      L9_3 = L6_3.width
      L9_3 = L9_3 / 2
      L8_3 = L8_3 + L9_3
      L9_3 = L6_3.absolutePosition
      L9_3 = L9_3.top
      L10_3 = L6_3.height
      L10_3 = L10_3 / 2
      L9_3 = L9_3 + L10_3
      L7_3[1] = L8_3
      L7_3[2] = L9_3
      L8_3 = require
      L9_3 = "window.cyber.cyber_chest_opening_modal"
      L8_3 = L8_3(L9_3)
      L9_3 = L8_3
      L10_3 = {}
      L11_3 = {}
      L12_3 = L3_3.type
      L11_3.type = L12_3
      L11_3.league = L4_3
      L11_3.chest_pos = L7_3
      L11_3.scale = 0.3
      L10_3[1] = L11_3
      L11_3 = {}
      L12_3 = L0_3.rewards
      L11_3[1] = L12_3
      L12_3 = L1_3
      L9_3 = L9_3(L10_3, L11_3, L12_3)
      L11_3 = L9_3
      L10_3 = L9_3.show
      L10_3(L11_3)
      L11_3 = L9_3
      L10_3 = L9_3.wait_close
      L10_3(L11_3)
      L10_3 = A0_2.window
      L11_3 = L10_3
      L10_3 = L10_3.unlock
      L10_3(L11_3)
      L10_3 = A0_2.season
      L10_3 = L10_3.card_reskin
      if L10_3 then
        L10_3 = "_"
        L11_3 = A0_2.season
        L11_3 = L11_3.card_reskin
        L10_3 = L10_3 .. L11_3
        if L10_3 then
          goto lbl_88
        end
      end
      L10_3 = ""
      ::lbl_88::
      L11_3 = A0_2
      L12_3 = L11_3
      L11_3 = L11_3.show_fly_popups
      L13_3 = {}
      L14_3 = "#eb9d0e+1"
      L15_3 = TRSTR
      L16_3 = "cyber.progress_hint"
      L17_3 = L10_3
      L16_3 = L16_3 .. L17_3
      L15_3 = L15_3[L16_3]
      L14_3 = L14_3 .. L15_3
      L13_3[1] = L14_3
      L14_3 = A0_2.window
      L14_3 = L14_3.root
      L15_3 = L14_3
      L14_3 = L14_3.findWidget
      L16_3 = "progress"
      L14_3, L15_3, L16_3, L17_3 = L14_3(L15_3, L16_3)
      L11_3(L12_3, L13_3, L14_3, L15_3, L16_3, L17_3)
    end
    L2_3 = A0_2.window
    L3_3 = L2_3
    L2_3 = L2_3.unlock
    L2_3(L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L9_1.open_cyber_cube = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "open_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.cyber
  L5_2 = L3_2
  L4_2 = L3_2.is_ready
  L4_2 = L4_2(L5_2)
  L1_2.stateSelected = L4_2
end

L9_1.update_btn = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.cyber
  L5_2 = L3_2
  L4_2 = L3_2.is_ready
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.open_cyber_cube
    L4_2(L5_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.show_chest_info
    L4_2(L5_2)
  end
end

L9_1.on_chest_scene_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.show_chest_info
  L2_2(L3_2)
end

L9_1.on_chest_info_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.cyber.cyber_chest_info_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L9_1.show_chest_info = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2._chips
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = MyGUI
    L6_2 = L6_2.Gui
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.destroyWidget
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L1_2 = {}
  A0_2._chips = L1_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_hide = L19_1
return L9_1
