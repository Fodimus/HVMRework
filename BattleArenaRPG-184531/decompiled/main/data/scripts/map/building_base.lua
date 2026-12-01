local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L5_1 = 10
L6_1 = L2_1.colors
L6_1 = L6_1.selection

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2._def = A1_2
  L3_2 = assert
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  A0_2.map = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.create_root_container
  L3_2(L4_2)
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2._container_select = L3_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._container_select
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._container_select
  L4_2 = L3_2
  L3_2 = L3_2.GetColorModificator
  L3_2 = L3_2(L4_2)
  L4_2 = L6_1
  L3_2.Color = L4_2
  L3_2 = Sandbox
  L3_2 = L3_2.Vector2f
  L4_2 = L5_1
  L5_2 = L5_1
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._outline_offset = L3_2
  L3_2 = A0_2._container_select
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._outline_offset
  L4_2 = L4_2 * -1
  L3_2.Translate = L4_2
  L3_2 = A0_2._container
  A0_2._labels_container = L3_2
end

L4_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = nx
  L1_2 = L1_2.MapObject
  if L1_2 then
    L1_2 = nx
    L1_2 = L1_2.MapObject
    L2_2 = A0_2.map
    L2_2 = L2_2._container
    L1_2 = L1_2(L2_2)
    A0_2._container = L1_2
  else
    L1_2 = Sandbox
    L1_2 = L1_2.Container
    L1_2 = L1_2()
    A0_2._container = L1_2
  end
end

L4_1.create_root_container = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2._def
  L1_2 = L1_2.order
  if not L1_2 then
    L1_2 = 0
  end
  return L1_2
end

L4_1.get_order = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.map
  L2_2 = L2_2._active_actions
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    if L8_2 then
      L8_2 = L7_2.def
      L8_2 = L8_2.building
      if L8_2 then
        L8_2 = L0_1.is_element_in_table
        L9_2 = L7_2.def
        L9_2 = L9_2.building
        L10_2 = A1_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L8_2 = true
          L9_2 = L7_2
          return L8_2, L9_2
        end
      end
    end
  end
  L3_2 = false
  L4_2 = nil
  return L3_2, L4_2
end

L4_1.check_notification = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2._def
  L1_2 = L1_2.unlock
  if L1_2 then
    L2_2 = #L1_2
    if 0 < L2_2 then
      L2_2 = false
      L3_2 = nil
      L4_2 = nil
      L5_2 = ipairs
      L6_2 = L1_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L1_1.instance
        L10_2 = L10_2.model
        L10_2 = L10_2.user
        L11_2 = L10_2
        L10_2 = L10_2.check_area_unlock
        L12_2 = L9_2
        L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
        if L10_2 then
          L13_2 = true
          return L13_2
        else
          if L12_2 then
            L13_2 = math
            L13_2 = L13_2.min
            L14_2 = L3_2 or L14_2
            if not L3_2 then
              L14_2 = L12_2
            end
            L15_2 = L12_2
            L13_2 = L13_2(L14_2, L15_2)
            L3_2 = L13_2
          end
          L4_2 = L11_2
        end
      end
      L5_2 = false
      L6_2 = L4_2
      L7_2 = L3_2
      return L5_2, L6_2, L7_2
    end
  end
  L2_2 = true
  return L2_2
end

L4_1.is_unlocked = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = "#FFFFFF"
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = "#999999"
  ::lbl_7::
  L3_2 = L2_2
  L4_2 = TRSTR
  L5_2 = "building."
  L6_2 = A0_2._def
  L6_2 = L6_2.name
  L7_2 = ".name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2 .. L4_2
  return L3_2
end

L4_1.get_name = L7_1
L7_1 = 4
L8_1 = 0.5
L9_1 = 1
L10_1 = "main_10_ol"
L11_1 = "flag_01"
L12_1 = 10

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = A0_2.map
  L2_2 = L2_2.scale
  L2_2 = 1 / L2_2
  L1_2.scale = L2_2
  L1_2.voffset = 0
  L2_2 = A0_2._def
  L2_2 = L2_2.origin
  if not L2_2 then
    L2_2 = nil
  end
  L1_2.origin = L2_2
  return L1_2
end

L4_1.get_label_metrics = L13_1

function L13_1(A0_2)
  local L1_2
end

L4_1.on_label_changed = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = fonts
  L2_2 = L10_1
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.Height
  L3_2 = L1_2.Baseline
  L5_2 = A0_2
  L4_2 = A0_2.get_name
  L7_2 = A0_2
  L6_2 = A0_2.is_unlocked
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_label_metrics
  L5_2 = L5_2(L6_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  L7_2 = {}
  L8_2 = L5_2.origin
  L8_2 = L8_2.x
  L9_2 = L5_2.origin
  L9_2 = L9_2.y
  L10_2 = L5_2.voffset
  L9_2 = L9_2 + L10_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.Translate = L7_2
  L7_2 = L5_2.scale
  L6_2.Scale = L7_2
  L7_2 = L0_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.TextBox
  L9_2 = L9_2()
  L8_2.Font = L1_2
  L10_2 = Sandbox
  L10_2 = L10_2.FontAlign
  L10_2 = L10_2.ALIGN_CENTER
  L8_2.Align = L10_2
  L10_2 = {}
  L11_2 = 0
  L12_2 = -L2_2
  L12_2 = L12_2 / 2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2.Pos = L10_2
  L8_2.Text = L4_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  A0_2.lbl = L7_2
  L7_2 = A0_2.lbl
  L7_2 = L7_2.Size
  L7_2 = L7_2.w
  L8_2 = assert
  L9_2 = images
  L9_2 = L9_2.scenes
  L9_2 = L9_2.ui
  L9_2 = L9_2.panel_02
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2.OffsetL
  L10_2 = L8_2.OffsetR
  L11_2 = L8_2.Height
  L12_2 = images
  L12_2 = L12_2.scenes
  L12_2 = L12_2.ui
  L13_2 = L11_1
  L12_2 = L12_2[L13_2]
  L13_2 = L12_2.Width
  L13_2 = L13_2 + 20
  L14_2 = L7_2 + L9_2
  L14_2 = L14_2 + L10_2
  L15_2 = L7_1
  L15_2 = 2 * L15_2
  L14_2 = L14_2 + L15_2
  if L13_2 > L14_2 then
    L14_2 = L9_2 + L10_2
    L15_2 = L7_1
    L15_2 = 2 * L15_2
    L14_2 = L14_2 + L15_2
    L7_2 = L13_2 - L14_2
  end
  L14_2 = -L7_2
  L14_2 = L14_2 / 2
  L14_2 = L14_2 - L9_2
  L15_2 = L7_1
  L14_2 = L14_2 - L15_2
  L15_2 = L0_1.new
  L16_2 = {}
  L17_2 = Sandbox
  L17_2 = L17_2.SpriteBox
  L17_2 = L17_2()
  L18_2 = {}
  L19_2 = L14_2
  L20_2 = -L11_2
  L20_2 = L20_2 / 2
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L16_2.Pos = L18_2
  L16_2.Image = L8_2
  L18_2 = {}
  L19_2 = L7_2 + L9_2
  L19_2 = L19_2 + L10_2
  L20_2 = L7_1
  L20_2 = 2 * L20_2
  L19_2 = L19_2 + L20_2
  L20_2 = L11_2
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L16_2.Size = L18_2
  L16_2[1] = L17_2
  L15_2 = L15_2(L16_2)
  A0_2.lbl_bg = L15_2
  L16_2 = L6_2
  L15_2 = L6_2.AddObject
  L17_2 = A0_2.lbl_bg
  L15_2(L16_2, L17_2)
  L16_2 = L6_2
  L15_2 = L6_2.AddObject
  L17_2 = A0_2.lbl
  L15_2(L16_2, L17_2)
  L15_2 = A0_2._labels_container
  L16_2 = L15_2
  L15_2 = L15_2.AddObject
  L17_2 = L6_2
  L15_2(L16_2, L17_2)
  A0_2._label = L6_2
  L16_2 = A0_2
  L15_2 = A0_2.on_label_changed
  L15_2(L16_2)
end

L4_1.add_label = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L4_2 = fonts
  L5_2 = L10_1
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.Height
  L6_2 = L4_2.Baseline
  L7_2 = A0_2.lbl
  L7_2 = L7_2.Size
  L7_2 = L7_2.w
  L8_2 = A0_2.lbl_bg
  L8_2 = L8_2.Image
  L9_2 = L8_2.OffsetL
  L10_2 = L8_2.OffsetR
  L11_2 = images
  L11_2 = L11_2.scenes
  L11_2 = L11_2.ui
  L12_2 = L11_1
  L11_2 = L11_2[L12_2]
  L12_2 = L11_2.Width
  L12_2 = L12_2 + 20
  L13_2 = L7_2 + L9_2
  L13_2 = L13_2 + L10_2
  L14_2 = L7_1
  L14_2 = 2 * L14_2
  L13_2 = L13_2 + L14_2
  if L12_2 > L13_2 then
    L13_2 = L9_2 + L10_2
    L14_2 = L7_1
    L14_2 = 2 * L14_2
    L13_2 = L13_2 + L14_2
    L7_2 = L12_2 - L13_2
  end
  L13_2 = -L7_2
  L13_2 = L13_2 / 2
  L13_2 = L13_2 - L9_2
  L14_2 = L7_1
  L13_2 = L13_2 - L14_2
  L14_2 = 0
  if A1_2 then
    L15_2 = A0_2.lbl_notification
    if not L15_2 then
      L15_2 = images
      L15_2 = L15_2.scenes
      L15_2 = L15_2.ui
      L15_2 = L15_2.buton_red
      L16_2 = Sandbox
      L16_2 = L16_2.Sprite
      L16_2 = L16_2()
      L16_2.Image = L15_2
      L17_2 = {}
      L18_2 = 0
      L19_2 = 0
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L16_2.Pos = L17_2
      A0_2.lbl_notification = L16_2
      L17_2 = A0_2._label
      L18_2 = L17_2
      L17_2 = L17_2.AddObject
      L19_2 = A0_2.lbl_notification
      L17_2(L18_2, L19_2)
    end
    L15_2 = A0_2.lbl_notification
    L15_2 = L15_2.Image
    L14_2 = L15_2.Width
    L15_2 = A0_2.lbl_notification
    L15_2.Visible = true
    L15_2 = A0_2.lbl_notification
    L15_2 = L15_2.Pos
    L16_2 = L7_2 / 2
    L17_2 = L7_1
    L17_2 = L17_2 / 2
    L16_2 = L16_2 + L17_2
    L15_2.x = L16_2
    L16_2 = A0_2.lbl_notification
    L16_2.Pos = L15_2
    L16_2 = A0_2.lbl_bg
    L16_2 = L16_2.Pos
    L17_2 = L14_2 / 2
    L17_2 = L13_2 - L17_2
    L16_2.x = L17_2
    L17_2 = A0_2.lbl_bg
    L17_2.Pos = L16_2
    L17_2 = A0_2.lbl_bg
    L17_2 = L17_2.Size
    L18_2 = L7_2 + L9_2
    L18_2 = L18_2 + L10_2
    L19_2 = L7_1
    L19_2 = 2 * L19_2
    L18_2 = L18_2 + L19_2
    L18_2 = L18_2 + L14_2
    L17_2.w = L18_2
    L18_2 = A0_2.lbl_bg
    L18_2.Size = L17_2
    L18_2 = A0_2.lbl
    L18_2 = L18_2.Pos
    L19_2 = -L14_2
    L19_2 = L19_2 / 2
    L18_2.x = L19_2
    L19_2 = A0_2.lbl
    L19_2.Pos = L18_2
  else
    L15_2 = A0_2.lbl_notification
    if L15_2 then
      L15_2 = A0_2.lbl_notification
      L15_2.Visible = false
    end
  end
  L15_2 = A0_2.action_notification
  if not L15_2 then
    L15_2 = images
    L15_2 = L15_2.icons
    L15_2 = L15_2.action_green_icon
    L16_2 = Sandbox
    L16_2 = L16_2.Sprite
    L16_2 = L16_2()
    L16_2.Image = L15_2
    L17_2 = {}
    L18_2 = 0
    L19_2 = 0
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L16_2.Pos = L17_2
    L17_2 = Sandbox
    L17_2 = L17_2.Container
    L17_2 = L17_2()
    L19_2 = L17_2
    L18_2 = L17_2.AddObject
    L20_2 = L16_2
    L18_2(L19_2, L20_2)
    L18_2 = fonts
    L18_2 = L18_2.main_12_ol
    L19_2 = Sandbox
    L19_2 = L19_2.TextDrawAttributes
    L19_2 = L19_2()
    L21_2 = L19_2
    L20_2 = L19_2.SetPassColor
    L22_2 = "Outline"
    L23_2 = Sandbox
    L23_2 = L23_2.Color
    L24_2 = 0
    L25_2 = 0
    L26_2 = 0
    L27_2 = 0.5
    L23_2, L24_2, L25_2, L26_2, L27_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
    L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
    L20_2 = L0_1.new
    L21_2 = {}
    L22_2 = Sandbox
    L22_2 = L22_2.TextBox
    L22_2 = L22_2()
    L21_2.Font = L18_2
    L21_2.DrawAttributes = L19_2
    L23_2 = Sandbox
    L23_2 = L23_2.FontAlign
    L23_2 = L23_2.ALIGN_CENTER
    L21_2.Align = L23_2
    L23_2 = {}
    L24_2 = L16_2.Image
    L24_2 = L24_2.Width
    L24_2 = L24_2 / 2
    L25_2 = L7_1
    L25_2 = L25_2 / 2
    L23_2[1] = L24_2
    L23_2[2] = L25_2
    L21_2.Pos = L23_2
    L21_2[1] = L22_2
    L20_2 = L20_2(L21_2)
    A0_2._lbl_action = L20_2
    L22_2 = L17_2
    L21_2 = L17_2.AddObject
    L23_2 = L20_2
    L21_2(L22_2, L23_2)
    A0_2.action_notification = L17_2
    L21_2 = A0_2._label
    L22_2 = L21_2
    L21_2 = L21_2.AddObject
    L23_2 = A0_2.action_notification
    L21_2(L22_2, L23_2)
    L21_2 = A0_2.action_notification
    L22_2 = {}
    L23_2 = L7_1
    L23_2 = -L23_2
    L23_2 = L23_2 / 2
    L24_2 = L7_2 / 2
    L23_2 = L23_2 - L24_2
    L24_2 = images
    L24_2 = L24_2.icons
    L24_2 = L24_2.action_green_icon
    L24_2 = L24_2.Width
    L23_2 = L23_2 - L24_2
    L24_2 = L14_2 / 2
    L23_2 = L23_2 - L24_2
    L24_2 = images
    L24_2 = L24_2.icons
    L24_2 = L24_2.action_green_icon
    L24_2 = L24_2.Height
    L24_2 = -L24_2
    L24_2 = L24_2 / 2
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L21_2.Translate = L22_2
    L21_2 = A0_2.action_notification
    L21_2.Visible = false
  end
  L16_2 = A0_2
  L15_2 = A0_2.on_label_changed
  L15_2(L16_2)
end

L4_1.set_notification = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.check_notification
  L3_2 = A0_2._def
  L3_2 = L3_2.id
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = A0_2.action_notification
    if L3_2 then
      L3_2 = L2_1.get_action_notification_text
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      L4_2 = A0_2._lbl_action
      L4_2.Text = L3_2
      L4_2 = A0_2.action_notification
      L4_2.Visible = true
  end
  elseif not L1_2 then
    L3_2 = A0_2.action_notification
    if L3_2 then
      L3_2 = A0_2.action_notification
      L3_2.Visible = false
    end
  end
end

L4_1.enable_action_notification = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = images
  L3_2 = L3_2.scenes
  L3_2 = L3_2.ui
  L4_2 = L11_1
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = L3_2.OffsetB
  L4_2.bottom_size = L5_2
  A0_2.lbl_sub_labels = L4_2
  L4_2 = A0_2.lbl_bg
  L4_2 = L4_2.Pos
  L4_2 = L4_2.y
  L5_2 = A0_2.lbl_bg
  L5_2 = L5_2.Size
  L5_2 = L5_2.h
  L4_2 = L4_2 + L5_2
  L5_2 = A0_2.lbl_sub_labels
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.SpriteBox
  L8_2 = L8_2()
  L7_2.Image = L3_2
  L9_2 = {}
  L10_2 = L3_2.Width
  L10_2 = -L10_2
  L10_2 = L10_2 / 2
  L11_2 = L4_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2.Pos = L9_2
  L9_2 = {}
  L10_2 = L3_2.Width
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2.Size = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.bg = L6_2
  L5_2 = A0_2._label
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2.lbl_sub_labels
  L7_2 = L7_2.bg
  L5_2(L6_2, L7_2)
  L5_2 = type
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  if L5_2 ~= "table" then
    L5_2 = {}
    L6_2 = A1_2
    L5_2[1] = L6_2
    A1_2 = L5_2
  end
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2._add_sublabel
    L12_2 = L9_2
    L13_2 = A2_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L4_1._create_sublabel = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  if not A2_2 then
    L3_2 = {}
    A2_2 = L3_2
  end
  if not A2_2 then
    L3_2 = {}
    A2_2 = L3_2
  end
  L3_2 = A0_2.lbl_sub_labels
  L3_2 = L3_2.bg
  L3_2 = L3_2.Size
  L3_2 = L3_2.w
  L4_2 = fonts
  L5_2 = A2_2.font_name
  if not L5_2 then
    L5_2 = L10_1
  end
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.Height
  L6_2 = A0_2.lbl_bg
  L6_2 = L6_2.Pos
  L6_2 = L6_2.y
  L7_2 = A0_2.lbl_bg
  L7_2 = L7_2.Size
  L7_2 = L7_2.h
  L6_2 = L6_2 + L7_2
  L7_2 = A0_2.subtitle_y_pos
  if not L7_2 then
    L7_2 = L6_2
  end
  L8_2 = Sandbox
  L8_2 = L8_2.TextDrawAttributes
  L8_2 = L8_2()
  L10_2 = L8_2
  L9_2 = L8_2.SetPassColor
  L11_2 = "Outline"
  L12_2 = Sandbox
  L12_2 = L12_2.Color
  L13_2 = 0
  L14_2 = 0
  L15_2 = 0
  L16_2 = 0.75
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L10_2 = L8_2
  L9_2 = L8_2.SetPassColor
  L11_2 = "Shadow"
  L12_2 = Sandbox
  L12_2 = L12_2.Color
  L13_2 = 0
  L14_2 = 0
  L15_2 = 0
  L16_2 = 0.75
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L9_2 = L0_1.new
  L10_2 = {}
  L11_2 = Sandbox
  L11_2 = L11_2.TextBox
  L11_2 = L11_2()
  L10_2.Font = L4_2
  L10_2.Text = A1_2
  L12_2 = Sandbox
  L12_2 = L12_2.FontAlign
  L12_2 = L12_2.ALIGN_CENTER
  L10_2.Align = L12_2
  L12_2 = {}
  L13_2 = 0
  L14_2 = L7_2
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L10_2.Pos = L12_2
  L10_2.Width = L3_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L9_2.DrawAttributes = L8_2
  L10_2 = assert
  L11_2 = images
  L11_2 = L11_2.scenes
  L11_2 = L11_2.ui
  L11_2 = L11_2.flag_01
  L10_2 = L10_2(L11_2)
  L11_2 = L10_2.OffsetL
  L12_2 = L10_2.OffsetR
  L13_2 = L9_2.Size
  L13_2 = L13_2.w
  L13_2 = L13_2 + L11_2
  L13_2 = L13_2 + L12_2
  L14_2 = L7_1
  L14_2 = 2 * L14_2
  L13_2 = L13_2 + L14_2
  L14_2 = Sandbox
  L14_2 = L14_2.Container
  L14_2 = L14_2()
  L16_2 = L14_2
  L15_2 = L14_2.AddObject
  L17_2 = L9_2
  L15_2(L16_2, L17_2)
  L15_2 = A0_2.lbl_sub_labels
  L15_2 = L15_2.bg
  L15_2 = L15_2.Size
  L16_2 = L15_2.w
  L16_2 = L16_2 / L13_2
  if L16_2 < 1 then
    L14_2.Scale = L16_2
    L17_2 = L9_2.Pos
    L18_2 = L17_2.y
    L19_2 = 1 - L16_2
    L19_2 = L5_2 * L19_2
    L18_2 = L18_2 + L19_2
    L17_2.y = L18_2
    L9_2.Pos = L17_2
  end
  L17_2 = A0_2._label
  L18_2 = L17_2
  L17_2 = L17_2.AddObject
  L19_2 = L14_2
  L17_2(L18_2, L19_2)
  L17_2 = table
  L17_2 = L17_2.insert
  L18_2 = A0_2.lbl_sub_labels
  L19_2 = L9_2
  L17_2(L18_2, L19_2)
  if not (L16_2 < 1) or not L16_2 then
    L16_2 = 1
  end
  L17_2 = L9_2.Pos
  L17_2 = L17_2.y
  L18_2 = L9_2.Size
  L18_2 = L18_2.h
  L17_2 = L17_2 + L18_2
  L17_2 = L17_2 * L16_2
  L18_2 = L9_1
  L17_2 = L17_2 + L18_2
  A0_2.subtitle_y_pos = L17_2
  L17_2 = math
  L17_2 = L17_2.max
  L18_2 = L7_2 - L6_2
  L19_2 = L9_2.Size
  L19_2 = L19_2.h
  L19_2 = L19_2 * L16_2
  L18_2 = L18_2 + L19_2
  L19_2 = L12_1
  L18_2 = L18_2 + L19_2
  L19_2 = A0_2.lbl_sub_labels
  L19_2 = L19_2.bottom_size
  L17_2 = L17_2(L18_2, L19_2)
  L15_2.h = L17_2
  L17_2 = A0_2.lbl_sub_labels
  L17_2 = L17_2.bg
  L17_2.Size = L15_2
end

L4_1._add_sublabel = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.lbl_sub_labels
  if L3_2 then
    L3_2 = A0_2.lbl_sub_labels
    L3_2 = L3_2.bg
    L3_2.Visible = true
    L3_2 = ipairs
    L4_2 = A0_2.lbl_sub_labels
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L7_2.Visible = true
    end
    L4_2 = A0_2
    L3_2 = A0_2._add_sublabel
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2._create_sublabel
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L4_1.add_sublabel = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.lbl_sub_labels
  if not L1_2 then
    return
  end
  L1_2 = A0_2.lbl_sub_labels
  L1_2 = L1_2.bg
  L1_2.Visible = false
  L1_2 = ipairs
  L2_2 = A0_2.lbl_sub_labels
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.Visible = false
  end
end

L4_1.hide_sublabels = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "string" then
    L2_2 = {}
    L3_2 = A1_2
    L2_2[1] = L3_2
    A1_2 = L2_2
  end
  L2_2 = A0_2.lbl_sub_labels
  if L2_2 then
    L2_2 = A0_2.lbl_sub_labels
    L2_2 = L2_2.bg
    L2_2.Visible = true
    L2_2 = ipairs
    L3_2 = A1_2
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = A0_2.lbl_sub_labels
      L7_2 = L7_2[L5_2]
      if L7_2 then
        L7_2.Text = L6_2
        L7_2.Visible = true
      else
        L9_2 = A0_2
        L8_2 = A0_2._add_sublabel
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
      end
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2._create_sublabel
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.set_sublabels = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetImage
  L4_2 = A0_2.map
  L4_2 = L4_2.images_prefix
  L5_2 = A1_2
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.Texture
    if L3_2 then
      L3_2 = L2_2.Texture
      L3_2.Filtered = true
    end
  end
  return L2_2
end

L4_1.load_image = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L3_1.play_skeleton_animation
  L4_2 = {}
  L5_2 = "/"
  L6_2 = A0_2.map
  L6_2 = L6_2.images_prefix
  L7_2 = A1_2
  L8_2 = ".nxa"
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2.skelet = L5_2
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = 1
  end
  L4_2.scale = L5_2
  L4_2.mix = 0
  L5_2 = A0_2._container
  L4_2.container = L5_2
  L5_2 = A0_2.map
  L5_2 = L5_2.thread
  L4_2.thread = L5_2
  L4_2.dnt_remove = true
  L6_2 = A0_2
  L5_2 = A0_2.get_start_animations
  L5_2 = L5_2(L6_2)
  L4_2.play = L5_2
  return L3_2(L4_2)
end

L4_1.load_animation = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = "Loop"
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = "Idle"
  ::lbl_10::
  L1_2[1] = L2_2
  return L1_2
end

L4_1.get_start_animations = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._sprite
  if L2_2 then
    L2_2 = A0_2._sprite
    L2_2.Alpha = A1_2
  end
  L2_2 = A0_2._skeleton
  if L2_2 then
    L2_2 = A0_2._skeleton
    L2_2 = L2_2.container
    L3_2 = L2_2
    L2_2 = L2_2.GetColorModificator
    L2_2 = L2_2(L3_2)
    L2_2.Alpha = A1_2
  end
end

L4_1.set_object_alpha = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._sprite
  if L2_2 then
    L2_2 = A0_2._sprite
    L2_2.Visible = A1_2
  end
  L2_2 = A0_2._skeleton
  if L2_2 then
    L2_2 = A0_2._skeleton
    L2_2 = L2_2.container
    L2_2.Visible = A1_2
  end
  L2_2 = A0_2._container_select
  L2_2.Visible = A1_2
end

L4_1.set_object_image_visible = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = A0_2._def
  L3_2 = L3_2.position
  L3_2 = L3_2.x
  L4_2 = A0_2._def
  L4_2 = L4_2.position
  L4_2 = L4_2.y
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.Translate = L2_2
end

L4_1.update_position = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.update_position
  L1_2(L2_2)
  L1_2 = A0_2._container
  L3_2 = A0_2
  L2_2 = A0_2.get_order
  L2_2 = L2_2(L3_2)
  L1_2.Order = L2_2
  L1_2 = A0_2._def
  L1_2 = L1_2.image
  if L1_2 then
    L1_2 = A0_2._def
    L1_2 = L1_2.image
    if L1_2 ~= "" then
      L1_2 = Sandbox
      L1_2 = L1_2.ColorizedSprite
      L1_2 = L1_2()
      A0_2._sprite = L1_2
      L2_2 = A0_2
      L1_2 = A0_2.load_image
      L3_2 = A0_2._def
      L3_2 = L3_2.image
      L1_2 = L1_2(L2_2, L3_2)
      A0_2._image = L1_2
      L1_2 = A0_2._sprite
      L2_2 = A0_2._image
      L1_2.Image = L2_2
      L2_2 = A0_2
      L1_2 = A0_2.add_img_object
      L1_2(L2_2)
    end
  end
  L1_2 = A0_2._def
  L1_2 = L1_2.animation
  if L1_2 then
    L1_2 = A0_2._def
    L1_2 = L1_2.animation
    if L1_2 ~= "" then
      L2_2 = A0_2
      L1_2 = A0_2.load_animation
      L3_2 = A0_2._def
      L3_2 = L3_2.animation
      L4_2 = A0_2._def
      L4_2 = L4_2.scale
      L1_2 = L1_2(L2_2, L3_2, L4_2)
      A0_2._skeleton = L1_2
      L1_2 = A0_2._skeleton
      if L1_2 then
        L1_2 = A0_2._skeleton
        L1_2 = L1_2.data
        if L1_2 then
          L1_2 = A0_2._skeleton
          L1_2 = L1_2.data
          L2_2 = L1_2
          L1_2 = L1_2.GetSlotImage
          L3_2 = "main"
          L1_2 = L1_2(L2_2, L3_2)
          A0_2._image = L1_2
        end
      end
    end
  end
  L1_2 = A0_2._def
  L1_2 = L1_2.mask
  if L1_2 then
    L1_2 = A0_2._def
    L1_2 = L1_2.mask
    if L1_2 ~= "" then
      L2_2 = A0_2
      L1_2 = A0_2.load_image
      L3_2 = A0_2._def
      L3_2 = L3_2.mask
      L1_2 = L1_2(L2_2, L3_2)
      A0_2._mask = L1_2
      L1_2 = A0_2._mask
      if L1_2 then
        L1_2 = A0_2._def
        L1_2 = L1_2.mask_offset
        if L1_2 then
          L1_2 = A0_2._mask
          L2_2 = {}
          L3_2 = A0_2._def
          L3_2 = L3_2.mask_offset
          L3_2 = L3_2.x
          L3_2 = -L3_2
          L4_2 = A0_2._def
          L4_2 = L4_2.mask_offset
          L4_2 = L4_2.y
          L4_2 = -L4_2
          L2_2[1] = L3_2
          L2_2[2] = L4_2
          L1_2.Hotspot = L2_2
        end
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.add_label
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_visual
  L1_2(L2_2)
end

L4_1.load_visual = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._sprite
  L1_2(L2_2, L3_2)
end

L4_1.add_img_object = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "unload_visual"
  L3_2 = A0_2._def
  L3_2 = L3_2.id
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._outline_builder
  if L1_2 then
    L1_2 = A0_2._outline_builder
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2._outline_builder = nil
  end
  L1_2 = A0_2._outline
  if L1_2 then
    A0_2._outline = nil
  end
  A0_2._outline_showed = false
  A0_2._selected = false
  L1_2 = A0_2._sprite
  if L1_2 then
    L1_2 = A0_2._sprite
    L2_2 = L1_2
    L1_2 = L1_2.RemoveFromScene
    L1_2(L2_2)
  end
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    A0_2._skeleton = nil
  end
  L1_2 = A0_2._image
  if L1_2 then
    A0_2._image = nil
  end
  L1_2 = A0_2._label
  if L1_2 then
    L1_2 = A0_2._label
    L2_2 = L1_2
    L1_2 = L1_2.RemoveFromScene
    L1_2(L2_2)
  end
  L1_2 = A0_2._container_select
  if L1_2 then
    L1_2 = A0_2._container_select
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
end

L4_1.unload_visual = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._def
  L1_2 = L1_2.scale
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = {}
  L3_2 = A0_2._def
  L3_2 = L3_2.position
  L3_2 = L3_2.x
  L4_2 = A0_2._image
  if not L4_2 then
    L4_2 = A0_2._mask
  end
  L4_2 = L4_2.Width
  L4_2 = L4_2 * 0.5
  L4_2 = L4_2 * L1_2
  L3_2 = L3_2 + L4_2
  L2_2.x = L3_2
  L3_2 = A0_2._def
  L3_2 = L3_2.position
  L3_2 = L3_2.y
  L4_2 = A0_2._image
  if not L4_2 then
    L4_2 = A0_2._mask
  end
  L4_2 = L4_2.Height
  L4_2 = L4_2 * 0.5
  L4_2 = L4_2 * L1_2
  L3_2 = L3_2 + L4_2
  L2_2.y = L3_2
  return L2_2
end

L4_1.get_center = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._def
  L1_2 = L1_2.scale
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = A0_2._image
  if not L2_2 then
    L2_2 = A0_2._mask
  end
  if L2_2 then
    L3_2 = {}
    L4_2 = A0_2._def
    L4_2 = L4_2.position
    L4_2 = L4_2.x
    L3_2.x = L4_2
    L4_2 = A0_2._def
    L4_2 = L4_2.position
    L4_2 = L4_2.y
    L3_2.y = L4_2
    L4_2 = L2_2.Width
    L4_2 = L4_2 * L1_2
    L3_2.width = L4_2
    L4_2 = L2_2.Height
    L4_2 = L4_2 * L1_2
    L3_2.height = L4_2
    return L3_2
  end
  L3_2 = A0_2._skeleton
  if L3_2 then
    L3_2 = A0_2._skeleton
    L4_2 = L3_2
    L3_2 = L3_2.calc_bounding_box
    L3_2 = L3_2(L4_2)
    L4_2 = {}
    L5_2 = L3_2.x
    L6_2 = A0_2._def
    L6_2 = L6_2.position
    L6_2 = L6_2.x
    L5_2 = L5_2 + L6_2
    L4_2.x = L5_2
    L5_2 = L3_2.y
    L6_2 = A0_2._def
    L6_2 = L6_2.position
    L6_2 = L6_2.y
    L5_2 = L5_2 + L6_2
    L4_2.y = L5_2
    L5_2 = L3_2.w
    L4_2.width = L5_2
    L5_2 = L3_2.h
    L4_2.height = L5_2
    return L4_2
  end
end

L4_1.get_rect = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_rect
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.building_rect_to_screen_rect
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L4_1.get_screen_rect = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.enable_action_notification
  L2_2(L3_2)
  L2_2 = A0_2.lbl
  if L2_2 then
    L2_2 = A0_2.lbl
    L4_2 = A0_2
    L3_2 = A0_2.get_name
    L5_2 = L1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.Text = L3_2
  end
  L2_2 = A0_2._lock_container
  if L2_2 then
    L2_2 = A0_2._lock_container
    L3_2 = not L1_2
    L2_2.Visible = L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_animation
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L4_1.update_visual = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._skeleton
  if L2_2 then
    L2_2 = A0_2._skeleton
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.AddAnimation
    if A1_2 then
      L4_2 = "Loop"
      if L4_2 then
        goto lbl_13
      end
    end
    L4_2 = "Idle"
    ::lbl_13::
    L5_2 = 0
    L2_2(L3_2, L4_2, L5_2)
  end
end

L4_1.update_animation = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = nx
  L1_2 = L1_2.MapObject
  if L1_2 then
    L1_2 = A0_2._container
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.get_rect
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L2_2 = A0_2.map
        L2_2 = L2_2.scale
        L3_2 = A0_2._container
        L4_2 = Sandbox
        L4_2 = L4_2.Rectf
        L5_2 = L1_2.x
        L5_2 = L5_2 * L2_2
        L6_2 = A0_2.map
        L6_2 = L6_2.bounds
        L6_2 = L6_2 * L2_2
        L5_2 = L5_2 - L6_2
        L6_2 = L1_2.y
        L6_2 = L6_2 * L2_2
        L7_2 = L1_2.width
        L7_2 = L7_2 * L2_2
        L8_2 = L1_2.height
        L8_2 = L8_2 * L2_2
        L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
        L3_2.rect = L4_2
      end
    end
  end
end

L4_1.update_crop_rect = L13_1

function L13_1(A0_2)
  local L1_2
end

L4_1.check_update_state = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2._container
  L2_2 = L2_2.Visible
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._image
  if not L2_2 then
    L2_2 = A0_2._mask
    if not L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = Sandbox
  L2_2 = L2_2.Vector2f
  L3_2 = A1_2.x
  L4_2 = A1_2.y
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.GlobalToLocal
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._label
  if L4_2 then
    L4_2 = A0_2._label
    L5_2 = L4_2
    L4_2 = L4_2.GlobalToLocal
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.lbl_bg
    L5_2 = L5_2.Pos
    L6_2 = A0_2.lbl_bg
    L6_2 = L6_2.Size
    L7_2 = L4_2.x
    L8_2 = L5_2.x
    if L7_2 >= L8_2 then
      L7_2 = L4_2.y
      L8_2 = L5_2.y
      if L7_2 >= L8_2 then
        L7_2 = L4_2.x
        L8_2 = L5_2.x
        L9_2 = L6_2.w
        L8_2 = L8_2 + L9_2
        if L7_2 < L8_2 then
          L7_2 = L4_2.y
          L8_2 = L5_2.y
          L9_2 = L6_2.h
          L8_2 = L8_2 + L9_2
          if L7_2 < L8_2 then
            L7_2 = true
            return L7_2
          end
        end
      end
    end
    L7_2 = A0_2.lbl_sub_labels
    if L7_2 then
      L7_2 = A0_2.lbl_sub_labels
      L7_2 = L7_2.bg
      L7_2 = L7_2.Pos
      L8_2 = A0_2.lbl_sub_labels
      L8_2 = L8_2.bg
      L8_2 = L8_2.Size
      L9_2 = L4_2.x
      L10_2 = L7_2.x
      if L9_2 >= L10_2 then
        L9_2 = L4_2.y
        L10_2 = L7_2.y
        if L9_2 >= L10_2 then
          L9_2 = L4_2.x
          L10_2 = L7_2.x
          L11_2 = L8_2.w
          L10_2 = L10_2 + L11_2
          if L9_2 < L10_2 then
            L9_2 = L4_2.y
            L10_2 = L7_2.y
            L11_2 = L8_2.h
            L10_2 = L10_2 + L11_2
            if L9_2 < L10_2 then
              L9_2 = true
              return L9_2
            end
          end
        end
      end
    end
  end
  L4_2 = false
  L5_2 = A0_2._mask
  if L5_2 then
    L5_2 = A0_2._mask
    L6_2 = L5_2
    L5_2 = L5_2.CheckBit
    L7_2 = L3_2.x
    L8_2 = L3_2.y
    L9_2 = application
    L9_2 = L9_2.resources
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L4_2 = L5_2
  else
    L5_2 = A0_2._skeleton
    if L5_2 then
      L5_2 = A0_2._image
      if L5_2 then
        L5_2 = A0_2._skeleton
        L5_2 = L5_2.container
        L6_2 = L5_2
        L5_2 = L5_2.GlobalToLocal
        L7_2 = L2_2
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = A0_2._def
        L6_2 = L6_2.full_touch
        if L6_2 then
          L6_2 = A0_2._skeleton
          L6_2 = L6_2.object
          L7_2 = L6_2
          L6_2 = L6_2.CheckHitLocal
          L8_2 = L5_2
          L9_2 = application
          L9_2 = L9_2.resources
          L6_2 = L6_2(L7_2, L8_2, L9_2)
          L4_2 = L6_2
        else
          L6_2 = A0_2._skeleton
          L6_2 = L6_2.object
          L7_2 = L6_2
          L6_2 = L6_2.CheckSlotHit
          L8_2 = "main"
          L9_2 = L5_2
          L10_2 = application
          L10_2 = L10_2.resources
          L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
          L4_2 = L6_2
        end
    end
    else
      L5_2 = A0_2._image
      if L5_2 then
        L5_2 = A0_2._image
        L6_2 = L5_2
        L5_2 = L5_2.CheckBit
        L7_2 = L3_2.x
        L8_2 = L3_2.y
        L9_2 = application
        L9_2 = L9_2.resources
        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
        L4_2 = L5_2
      end
    end
  end
  return L4_2
end

L4_1.check_touch = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._selected = A1_2
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.on_down
    L2_2(L3_2)
    L2_2 = A0_2._container
    L2_2.Order = 1000
  else
    L3_2 = A0_2
    L2_2 = A0_2.on_up
    L2_2(L3_2)
  end
end

L4_1.set_selected = L13_1
L13_1 = 0.2

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.set_hover
  L1_2(L2_2)
end

L4_1.on_down = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear_hover
  L1_2(L2_2)
end

L4_1.on_up = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._outline_showed
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.start_selection
  L1_2(L2_2)
  L1_2 = A0_2._container_select
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.ControllerAlpha
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.Alpha
  L3_2.Begin = L5_2
  L3_2.End = 1
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Processor
  L5_2 = L5_2()
  L6_2 = L13_1
  L4_2.Time = L6_2
  L4_2.Controller = L2_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = A0_2.map
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  A0_2._outline_showed = true
end

L4_1.set_hover = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._outline_showed
  if not L1_2 then
    return
  end
  L1_2 = A0_2._selected
  if L1_2 then
    return
  end
  L1_2 = A0_2._container_select
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.ControllerAlpha
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.Alpha
  L3_2.Begin = L5_2
  L3_2.End = 0
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Processor
  L5_2 = L5_2()
  L6_2 = L13_1
  L4_2.Time = L6_2
  L4_2.Controller = L2_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2._container
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.get_order
    L1_3 = L1_3(L2_3)
    L0_3.Order = L1_3
  end
  
  L3_2.OnEnd = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = A0_2.map
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  A0_2._outline_showed = false
end

L4_1.clear_hover = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = error
  L2_2 = "need override"
  L1_2(L2_2)
end

L4_1.on_click = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._outline
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.build_outline
    L1_2(L2_2)
  end
  L1_2 = A0_2._outline_builder
  if L1_2 then
    L1_2 = A0_2._outline_builder
    L2_2 = L1_2
    L1_2 = L1_2.start
    L1_2(L2_2)
  end
end

L4_1.start_selection = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2
  if A2_2 then
    A1_2.x = 0
    A1_2.y = 0
    L5_2 = A4_2.x
    L6_2 = A3_2.x
    L5_2 = L5_2 - L6_2
    L5_2 = L5_2 / A2_2
    A1_2.w = L5_2
    L5_2 = A4_2.y
    L6_2 = A3_2.y
    L5_2 = L5_2 - L6_2
    L5_2 = L5_2 / A2_2
    A1_2.h = L5_2
  end
end

L4_1.fix_selection_scale = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2._def
  L1_2 = L1_2.scale
  L2_2 = A0_2._image
  L3_2 = A0_2._def
  L3_2 = L3_2.ol_on_mask
  if L3_2 then
    L3_2 = assert
    L4_2 = A0_2._mask
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  if not L2_2 then
    return
  end
  L3_2 = L2_2.Width
  L4_2 = L5_1
  L4_2 = L4_2 * 2
  L3_2 = L3_2 + L4_2
  L4_2 = L2_2.Height
  L5_2 = L5_1
  L5_2 = L5_2 * 2
  L4_2 = L4_2 + L5_2
  L5_2 = A0_2._outline_offset
  L6_2 = A0_2._skeleton
  if L6_2 then
    L6_2 = L3_1.apply_skip_attribute
    L7_2 = A0_2._skeleton
    L7_2 = L7_2.data
    L6_2(L7_2)
    L6_2 = A0_2._skeleton
    L7_2 = L6_2
    L6_2 = L6_2.calc_bounding_box
    L6_2 = L6_2(L7_2)
    L7_2 = A0_2._skeleton
    L7_2 = L7_2.container
    L8_2 = L7_2
    L7_2 = L7_2.GetTransformModificator
    L7_2 = L7_2(L8_2)
    L8_2 = Sandbox
    L8_2 = L8_2.Vector2f
    L9_2 = L6_2.x
    L10_2 = L6_2.y
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L7_2
    L9_2 = L7_2.Transform
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = Sandbox
    L9_2 = L9_2.Vector2f
    L10_2 = L6_2.x
    L11_2 = L6_2.w
    L10_2 = L10_2 + L11_2
    L11_2 = L6_2.y
    L12_2 = L6_2.h
    L11_2 = L11_2 + L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L7_2
    L10_2 = L7_2.Transform
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = L8_2.x
    L6_2.x = L10_2
    L10_2 = L8_2.y
    L6_2.y = L10_2
    L10_2 = L9_2.x
    L11_2 = L8_2.x
    L10_2 = L10_2 - L11_2
    L6_2.w = L10_2
    L10_2 = L9_2.y
    L11_2 = L8_2.y
    L10_2 = L10_2 - L11_2
    L6_2.h = L10_2
    L11_2 = A0_2
    L10_2 = A0_2.fix_selection_scale
    L12_2 = L6_2
    L13_2 = L1_2
    L14_2 = L8_2
    L15_2 = L9_2
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = L6_2.w
    if 0 < L10_2 then
      L10_2 = L6_2.h
      if 0 < L10_2 then
        L10_2 = L6_2.w
        L11_2 = L5_1
        L11_2 = L11_2 * 2
        L3_2 = L10_2 + L11_2
        L10_2 = L6_2.h
        L11_2 = L5_1
        L11_2 = L11_2 * 2
        L4_2 = L10_2 + L11_2
        L10_2 = L5_1
        L11_2 = L6_2.x
        L10_2 = L10_2 - L11_2
        L5_2.x = L10_2
        L10_2 = L5_1
        L11_2 = L6_2.y
        L10_2 = L10_2 - L11_2
        L5_2.y = L10_2
      end
    end
  end
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.CreateRenderTarget
  L8_2 = L3_2
  L9_2 = L4_2
  L10_2 = 1
  L11_2 = true
  L12_2 = false
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.CreateRenderTarget
  L9_2 = L3_2
  L10_2 = L4_2
  L11_2 = 1
  L12_2 = true
  L13_2 = false
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if not L6_2 or not L7_2 then
    return
  end
  L8_2 = L6_2.Texture
  L8_2.Filtered = true
  L8_2 = L7_2.Texture
  L8_2.Filtered = true
  L8_2 = Sandbox
  L8_2 = L8_2.Image
  L9_2 = L6_2.Texture
  L10_2 = 0
  L11_2 = 0
  L12_2 = L3_2
  L13_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Image
  L10_2 = L7_2.Texture
  L11_2 = 0
  L12_2 = 0
  L13_2 = L3_2
  L14_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = 1.2
  L11_2 = math
  L11_2 = L11_2.floor
  L12_2 = L5_1
  L12_2 = L12_2 / L10_2
  L11_2 = L11_2(L12_2)
  L11_2 = L11_2 - 2
  L12_2 = A0_2._def
  L12_2 = L12_2.dynamic
  if L12_2 then
    L12_2 = {}
    L13_2 = A0_2._skeleton
    L12_2._skeleton = L13_2
    L12_2.passes = 0
    L12_2.time = 0
    
    function L13_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
      L2_3 = application
      L2_3 = L2_3.app
      L3_3 = L2_3
      L2_3 = L2_3.build_object_outline
      L4_3 = L6_2
      L5_3 = A0_3._skeleton
      L5_3 = L5_3.container
      L6_3 = L5_2
      L7_3 = L10_2
      L8_3 = true
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      L2_3 = application
      L2_3 = L2_3.app
      L3_3 = L2_3
      L2_3 = L2_3.build_outline
      L4_3 = L7_2
      L5_3 = Sandbox
      L5_3 = L5_3.Image
      L6_3 = L6_2.Texture
      L7_3 = 0
      L8_3 = 0
      L9_3 = L3_2
      L10_3 = L4_2
      L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      L6_3 = 0
      L7_3 = L10_2
      L8_3 = true
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      L2_3 = 1
      L3_3 = A0_3.passes
      L4_3 = 1
      for L5_3 = L2_3, L3_3, L4_3 do
        L6_3 = application
        L6_3 = L6_3.app
        L7_3 = L6_3
        L6_3 = L6_3.build_outline
        L8_3 = L6_2
        L9_3 = Sandbox
        L9_3 = L9_3.Image
        L10_3 = L7_2.Texture
        L11_3 = 0
        L12_3 = 0
        L13_3 = L3_2
        L14_3 = L4_2
        L9_3 = L9_3(L10_3, L11_3, L12_3, L13_3, L14_3)
        L10_3 = 0
        L11_3 = L10_2
        L12_3 = false
        L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
        L6_3 = L7_2
        L7_3 = L6_2
        L7_2 = L7_3
        L6_2 = L6_3
      end
      L2_3 = L7_2.Texture
      L9_2.Texture = L2_3
      L2_3 = A0_3.time
      L2_3 = L2_3 + A1_3
      A0_3.time = L2_3
      L2_3 = A0_3.time
      if 0.1 < L2_3 then
        L2_3 = A0_3.passes
        L3_3 = L11_2
        if L2_3 < L3_3 then
          L2_3 = A0_3.passes
          L2_3 = L2_3 + 1
          A0_3.passes = L2_3
          L2_3 = A0_3.time
          L2_3 = L2_3 + 0.1
          A0_3.time = L2_3
        end
      end
    end
    
    L12_2.update = L13_2
    
    function L13_2(A0_3)
      local L1_3
      A0_3.passes = 0
      A0_3.time = 0
    end
    
    L12_2.start = L13_2
    
    function L13_2(A0_3)
      local L1_3, L2_3
      L1_3 = L6_2
      L2_3 = L1_3
      L1_3 = L1_3.Discard
      L1_3(L2_3)
      L1_3 = L7_2
      L2_3 = L1_3
      L1_3 = L1_3.Discard
      L1_3(L2_3)
    end
    
    L12_2.discard = L13_2
    A0_2._outline_builder = L12_2
    L14_2 = L12_2
    L13_2 = L12_2.update
    L15_2 = 0
    L13_2(L14_2, L15_2)
  else
    L12_2 = Sandbox
    L12_2 = L12_2.Vector2f
    L13_2 = 0
    L14_2 = 0
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = A0_2._skeleton
    if L13_2 then
      L13_2 = application
      L13_2 = L13_2.app
      L14_2 = L13_2
      L13_2 = L13_2.build_object_outline
      L15_2 = L6_2
      L16_2 = A0_2._skeleton
      L16_2 = L16_2.container
      L17_2 = L5_2
      L18_2 = L10_2
      L19_2 = true
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    else
      L12_2 = L2_2.Hotspot
      L13_2 = Sandbox
      L13_2 = L13_2.Vector2f
      L14_2 = 0
      L15_2 = 0
      L13_2 = L13_2(L14_2, L15_2)
      L2_2.Hotspot = L13_2
      L13_2 = application
      L13_2 = L13_2.app
      L14_2 = L13_2
      L13_2 = L13_2.build_outline
      L15_2 = L6_2
      L16_2 = L2_2
      L17_2 = L5_1
      L18_2 = L10_2
      L19_2 = true
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      L2_2.Hotspot = L12_2
      L13_2 = L5_1
      L14_2 = L12_2.x
      L15_2 = L2_2.Width
      L14_2 = L14_2 * L15_2
      L15_2 = L2_2.TextureW
      L14_2 = L14_2 / L15_2
      L13_2 = L13_2 + L14_2
      L5_2.x = L13_2
      L13_2 = L5_1
      L14_2 = L12_2.y
      L15_2 = L2_2.Height
      L14_2 = L14_2 * L15_2
      L15_2 = L2_2.TextureH
      L14_2 = L14_2 / L15_2
      L13_2 = L13_2 + L14_2
      L5_2.y = L13_2
    end
    L13_2 = application
    L13_2 = L13_2.app
    L14_2 = L13_2
    L13_2 = L13_2.build_outline
    L15_2 = L7_2
    L16_2 = L8_2
    L17_2 = 0
    L18_2 = L10_2
    L19_2 = true
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L13_2 = application
    L13_2 = L13_2.thread
    L14_2 = L13_2
    L13_2 = L13_2.AddThread
    
    function L15_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L0_3 = 1
      L1_3 = L11_2
      L2_3 = 1
      for L3_3 = L0_3, L1_3, L2_3 do
        L4_3 = coroutine
        L4_3 = L4_3.yield
        L4_3()
        L4_3 = application
        L4_3 = L4_3.app
        L5_3 = L4_3
        L4_3 = L4_3.build_outline
        L6_3 = L6_2
        L7_3 = L9_2
        L8_3 = 0
        L9_3 = L10_2
        L10_3 = false
        L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
        L4_3 = L7_2
        L5_3 = L6_2
        L7_2 = L5_3
        L6_2 = L4_3
        L4_3 = L9_2
        L5_3 = L8_2
        L9_2 = L5_3
        L8_2 = L4_3
      end
      L0_3 = L6_2
      L1_3 = L0_3
      L0_3 = L0_3.Discard
      L0_3(L1_3)
      L0_3 = L7_2
      L1_3 = L0_3
      L0_3 = L0_3.Discard
      L0_3(L1_3)
    end
    
    L13_2(L14_2, L15_2)
  end
  L12_2 = A0_2._container_select
  L13_2 = L12_2
  L12_2 = L12_2.AddObject
  L14_2 = L0_1.new
  L15_2 = {}
  L16_2 = Sandbox
  L16_2 = L16_2.Sprite
  L16_2 = L16_2()
  L15_2.Image = L9_2
  L15_2[1] = L16_2
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2)
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  A0_2._outline = L9_2
  A0_2._outline_offset = L5_2
  L12_2 = A0_2._container_select
  L13_2 = L5_2 * -1
  L12_2.Translate = L13_2
end

L4_1.build_outline = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._outline_builder
  if L1_2 then
    L1_2 = A0_2._outline_builder
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2._outline_builder = nil
  end
  L1_2 = A0_2._outline
  if L1_2 then
    L1_2 = A0_2._outline
    L1_2.Texture = nil
    A0_2._outline = nil
  end
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    A0_2._skeleton = nil
    A0_2._image = nil
  end
  L1_2 = A0_2._image
  if L1_2 then
    L1_2 = A0_2._image
    L1_2.Texture = nil
    A0_2._image = nil
  end
  L1_2 = A0_2._container_select
  if L1_2 then
    L1_2 = A0_2._container_select
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._container_select = nil
  end
  A0_2._outline_showed = false
  L1_2 = A0_2._container
  if L1_2 then
    L1_2 = A0_2._container
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._container = nil
  end
  L1_2 = A0_2._labels_container
  if L1_2 then
    L1_2 = A0_2._labels_container
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._labels_container = nil
  end
end

L4_1.discard = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._outline_builder
  if L2_2 then
    L2_2 = A0_2._outline_showed
    if L2_2 then
      L2_2 = A0_2._outline_builder
      L3_2 = L2_2
      L2_2 = L2_2.update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L4_1.update = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._outline
  if L1_2 then
    L1_2 = A0_2._outline
    L2_2 = L1_2
    L1_2 = L1_2.Clone
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2.Hotspot
    L3_2 = A0_2._outline_offset
    L2_2 = L2_2 + L3_2
    L1_2.Hotspot = L2_2
    return L1_2
  end
end

L4_1.get_outline_image = L14_1
return L4_1
