local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.item_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.scene_manager"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.actions"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.season_battle.reward_item"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.season_battle.safe_item"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.season_battle.reward_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.season_battle.additional_features_popup"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = require
L17_1 = "ui.tab_page_base"
L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L16_1(L17_1)
L15_1 = L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
L16_1 = -50

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/season_battle/tab_rewards.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.tab_name = "rewards"
end

L15_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = A0_2.root
  L1_2 = L1_2(L2_2)
  A0_2.reward_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to_current
  L1_2(L2_2)
end

L15_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_hide = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.get_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  A0_2.items = L2_2
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.items
    L9_2 = L11_1
    L10_2 = A0_2
    L11_2 = L6_2
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle_safe
  L4_2 = L2_2
  L3_2 = L2_2.is_visible
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.items
    L5_2 = L12_1
    L6_2 = A0_2
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L15_1.fill_data = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.height
  L3_2 = A1_2.Height
  L2_2 = L2_2 / L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L3_2.Scale = L2_2
  L4_2 = 0
  L5_2 = A0_2.width
  L5_2 = L5_2 / L2_2
  L6_2 = A1_2.Width
  while L4_2 < L5_2 do
    L8_2 = L3_2
    L7_2 = L3_2.AddObject
    L9_2 = L0_1.new
    L10_2 = {}
    L11_2 = Sandbox
    L11_2 = L11_2.Sprite
    L11_2 = L11_2()
    L10_2.Image = A1_2
    L12_2 = {}
    L13_2 = L4_2
    L14_2 = 0
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L10_2.Pos = L12_2
    L10_2[1] = L11_2
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = L4_2 + L6_2
  end
  A0_2.object = L3_2
end

function L18_1(A0_2)
  local L1_2
  L1_2 = A0_2.pass_def
  if L1_2 then
    L1_2 = A0_2.pass_def
    L1_2 = L1_2.level
    L1_2 = L1_2.show_without_pass
    L1_2 = not L1_2
  end
  return L1_2
end

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2[A1_2]
  if L2_2 then
    L2_2 = L18_1
    L3_2 = A0_2[A1_2]
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_17
    end
  end
  L2_2 = A1_2 - 1
  L2_2 = A0_2[L2_2]
  if L2_2 then
    L2_2 = L18_1
    L3_2 = A1_2 - 1
    L3_2 = A0_2[L3_2]
    L2_2 = L2_2(L3_2)
  end
  ::lbl_17::
  return L2_2
end

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  if A0_2 then
    L1_2 = A0_2.pass_def
    if L1_2 then
      goto lbl_8
    end
  end
  L1_2 = nil
  do return L1_2 end
  ::lbl_8::
  L1_2 = images
  L1_2 = L1_2.season_battle
  L2_2 = A0_2.pass_def
  L2_2 = L2_2.level_name
  L3_2 = "_tile"
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2[L2_2]
  return L1_2
end

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = 1
  L5_2 = A1_2.height
  L6_2 = A2_2.Height
  L5_2 = L5_2 / L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  L6_2.Scale = L5_2
  L7_2 = 0
  L8_2 = A1_2.width
  L8_2 = L8_2 / L5_2
  L9_2 = A2_2.Width
  while L7_2 < L8_2 do
    L10_2 = A0_2[L4_2]
    if not L10_2 then
      break
    end
    L10_2 = L19_1
    L11_2 = A0_2
    L12_2 = L4_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L9_2 = A3_2.Width
      L11_2 = L6_2
      L10_2 = L6_2.AddObject
      L12_2 = L0_1.new
      L13_2 = {}
      L14_2 = Sandbox
      L14_2 = L14_2.Sprite
      L14_2 = L14_2()
      L13_2.Image = A3_2
      L15_2 = {}
      L16_2 = L7_2
      L17_2 = 0
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L13_2.Pos = L15_2
      L13_2[1] = L14_2
      L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L12_2(L13_2)
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L10_2 = L20_1
      L11_2 = L4_2 - 1
      L11_2 = A0_2[L11_2]
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L12_2 = L6_2
        L11_2 = L6_2.AddObject
        L13_2 = L0_1.new
        L14_2 = {}
        L15_2 = Sandbox
        L15_2 = L15_2.Sprite
        L15_2 = L15_2()
        L14_2.Image = L10_2
        L16_2 = {}
        L17_2 = L7_2 - 18
        L18_2 = 8
        L16_2[1] = L17_2
        L16_2[2] = L18_2
        L14_2.Pos = L16_2
        L14_2[1] = L15_2
        L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L13_2(L14_2)
        L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      end
    else
      L11_2 = L6_2
      L10_2 = L6_2.AddObject
      L12_2 = L0_1.new
      L13_2 = {}
      L14_2 = Sandbox
      L14_2 = L14_2.Sprite
      L14_2 = L14_2()
      L13_2.Image = A2_2
      L15_2 = {}
      L16_2 = L7_2
      L17_2 = 0
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L13_2.Pos = L15_2
      L13_2[1] = L14_2
      L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L12_2(L13_2)
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L9_2 = A2_2.Width
    end
    L7_2 = L7_2 + L9_2
    L4_2 = L4_2 + 1
  end
  A1_2.object = L6_2
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress_bounds"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = images
  L3_2 = L3_2.season_battle
  L3_2 = L3_2.progress_bounds
  L4_2 = images
  L4_2 = L4_2.season_battle
  L4_2 = L4_2.progress_bounds_short
  L5_2 = L3_2.Texture
  L5_2 = L5_2.Width
  L6_2 = L2_2.height
  L5_2 = L5_2 * L6_2
  L6_2 = L3_2.Height
  L5_2 = L5_2 / L6_2
  A0_2.section_width = L5_2
  L5_2 = L4_2.Texture
  L5_2 = L5_2.Width
  L6_2 = L2_2.height
  L5_2 = L5_2 * L6_2
  L6_2 = L4_2.Height
  L5_2 = L5_2 / L6_2
  A0_2.section_width_short = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "list"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.items
  L6_2 = #L6_2
  L6_2 = 0 < L6_2
  L5_2.visible = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.destroyAllChilds
  L6_2(L7_2)
  L6_2 = 0
  L7_2 = 0
  L8_2 = nil
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = A0_2.section_width
  L9_2 = L9_2(L10_2)
  L10_2 = math
  L10_2 = L10_2.fmod
  L11_2 = L9_2
  L12_2 = 2
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 ~= 0 then
    L9_2 = L9_2 + 1
  end
  L11_2 = ipairs
  L12_2 = A0_2.items
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    if A1_2 then
      L16_2 = L15_2.pass_def
      if L16_2 then
        L16_2 = L15_2.pass_def
        L16_2 = L16_2.level_name
        L8_2 = L16_2 == A1_2
      end
    end
    L17_2 = L15_2
    L16_2 = L15_2.create_widget
    L18_2 = L5_2
    L19_2 = L8_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = MyGUI
    L17_2 = L17_2.IntPoint
    L18_2 = A0_2.section_width
    L18_2 = L18_2 * L6_2
    L19_2 = A0_2.section_width_short
    L19_2 = L19_2 * L7_2
    L18_2 = L18_2 + L19_2
    L19_2 = 0
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.position = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L9_2
    L19_2 = L5_2.height
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.size = L17_2
    L16_2.visible = true
    L17_2 = L19_1
    L18_2 = A0_2.items
    L19_2 = L14_2 + 1
    L17_2 = L17_2(L18_2, L19_2)
    if L17_2 then
      L7_2 = L7_2 + 1
    else
      L6_2 = L6_2 + 1
    end
  end
end

L15_1.setup_ui = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = A0_2 * 10
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 / 10
  return L1_2
end

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = #A0_2
  end
  L3_2 = 0
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L8_2 <= L2_2 then
      L10_2 = L19_1
      L11_2 = A0_2
      L12_2 = L8_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L4_2 = L4_2 + 1
      else
        L3_2 = L3_2 + 1
      end
    else
      break
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle
  L2_2 = L2_2.state
  L2_2 = L2_2.progress
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.progress_target
    if L2_2 < L8_2 then
      if L6_2 == 1 then
        L8_2 = L22_1
        L9_2 = L7_2.progress_target
        L9_2 = L2_2 / L9_2
        L8_2 = L8_2(L9_2)
        L9_2 = A1_2.width
        L8_2 = L8_2 * L9_2
        return L8_2
      end
      L8_2 = L23_1
      L9_2 = A0_2
      L10_2 = L6_2 - 1
      L8_2, L9_2 = L8_2(L9_2, L10_2)
      L10_2 = A1_2.width
      L10_2 = L8_2 * L10_2
      L11_2 = A1_2.width_short
      L11_2 = L9_2 * L11_2
      L10_2 = L10_2 + L11_2
      L11_2 = A0_2[L6_2]
      if L11_2 then
        L11_2 = A0_2[L6_2]
        L11_2 = L11_2.progress_target
        if L11_2 then
          goto lbl_39
        end
      end
      L11_2 = L7_2.progress_target
      ::lbl_39::
      L12_2 = L6_2 - 1
      L12_2 = A0_2[L12_2]
      if L12_2 then
        L12_2 = L6_2 - 1
        L12_2 = A0_2[L12_2]
        L12_2 = L12_2.progress_target
        if L12_2 then
          goto lbl_49
        end
      end
      L12_2 = 0
      ::lbl_49::
      L13_2 = L2_2 - L12_2
      L14_2 = L11_2 - L12_2
      L13_2 = L13_2 / L14_2
      L14_2 = L19_1
      L15_2 = A0_2
      L16_2 = L6_2
      L14_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        L14_2 = A1_2.width_short
        if L14_2 then
          goto lbl_62
        end
      end
      L14_2 = A1_2.width
      ::lbl_62::
      L14_2 = L14_2 * L13_2
      L15_2 = L10_2 + L14_2
      return L15_2
    end
  end
  L3_2 = A1_2.all_size
  return L3_2
end

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_ui
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L15_1.update_full_content = L25_1

function L25_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = L3_1.instance
  L1_2 = L0_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_my_pass_level
  L1_2 = L1_2(L2_2)
  L2_2 = "progress_bounds_tail_"
  L3_2 = L1_2
  L2_2 = L2_2 .. L3_2
  L3_2 = images
  L3_2 = L3_2.season_battle
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L3_2 = images
    L3_2 = L3_2.season_battle
    L3_2 = L3_2.progress_bounds_tail
  end
  return L3_2
end

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.items
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle_safe
  L3_2 = L1_2
  L2_2 = L1_2.is_visible
  return L2_2(L3_2)
end

L15_1.safe_is_visible = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.current_week
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.season
  L2_2 = L2_2.first_week
  L2_2 = L2_2.reskin
  return L2_2
end

L15_1.get_reskin = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = A0_2._lock_update
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.safe_is_visible
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = 90
    if L1_2 then
      goto lbl_15
    end
  end
  L1_2 = 0
  ::lbl_15::
  L2_2 = L23_1
  L3_2 = A0_2.items
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "list"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "well"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "grass"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "forest_around"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "forest_left"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "progress_bg"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "progress_line"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "progress_bounds"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "progress_bounds_tail"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L25_1
  L13_2 = L13_2()
  L12_2.image = L13_2
  L13_2 = L5_2.left
  L14_2 = L5_2.width
  L13_2 = L13_2 + L14_2
  L14_2 = MyGUI
  L14_2 = L14_2.IntPoint
  L15_2 = L16_1
  L15_2 = L13_2 + L15_2
  L16_2 = L11_2.top
  L14_2 = L14_2(L15_2, L16_2)
  L11_2.position = L14_2
  L14_2 = MyGUI
  L14_2 = L14_2.IntSize
  L15_2 = A0_2.section_width
  L15_2 = L15_2 * L2_2
  L16_2 = A0_2.section_width_short
  L16_2 = L16_2 * L3_2
  L15_2 = L15_2 + L16_2
  L16_2 = L11_2.height
  L14_2 = L14_2(L15_2, L16_2)
  L11_2.size = L14_2
  L14_2 = {}
  L14_2.long = L2_2
  L14_2.short = L3_2
  L15_2 = A0_2.section_width
  L14_2.width = L15_2
  L15_2 = A0_2.section_width_short
  L14_2.width_short = L15_2
  L15_2 = L11_2.width
  L14_2.all_size = L15_2
  L15_2 = L24_1
  L16_2 = A0_2.items
  L17_2 = L14_2
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = L11_2.left
  L18_2 = L9_2.top
  L16_2 = L16_2(L17_2, L18_2)
  L9_2.position = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L11_2.width
  L17_2 = L17_2 + 32
  L18_2 = L9_2.height
  L16_2 = L16_2(L17_2, L18_2)
  L9_2.size = L16_2
  L16_2 = L9_2.position
  L10_2.position = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L15_2 + 32
  L18_2 = L10_2.height
  L16_2 = L16_2(L17_2, L18_2)
  L10_2.size = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = L11_2.left
  L18_2 = L11_2.width
  L17_2 = L17_2 + L18_2
  L18_2 = L11_2.top
  L16_2 = L16_2(L17_2, L18_2)
  L12_2.position = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L12_2.left
  L18_2 = L12_2.width
  L17_2 = L17_2 + L18_2
  L17_2 = L17_2 + L1_2
  L18_2 = L6_2.height
  L16_2 = L16_2(L17_2, L18_2)
  L6_2.size = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = -28
  L18_2 = 0
  L16_2 = L16_2(L17_2, L18_2)
  L7_2.position = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L6_2.width
  L17_2 = L17_2 + 28
  L18_2 = L6_2.height
  L16_2 = L16_2(L17_2, L18_2)
  L7_2.size = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = A0_2.section_width
  L17_2 = L17_2 / 2
  L17_2 = L13_2 + L17_2
  L17_2 = L17_2 - 33
  L18_2 = L4_2.top
  L16_2 = L16_2(L17_2, L18_2)
  L4_2.position = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L11_2.width
  L18_2 = L4_2.height
  L16_2 = L16_2(L17_2, L18_2)
  L4_2.size = L16_2
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "area"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = A0_2.root
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "container"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = MyGUI
  L18_2 = L18_2.IntSize
  L19_2 = L6_2.width
  L20_2 = L17_2.height
  L18_2 = L18_2(L19_2, L20_2)
  L17_2.size = L18_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntSize
  L19_2 = L6_2.width
  L19_2 = L19_2 + 7
  L20_2 = L16_2.canvasSize
  L20_2 = L20_2.height
  L18_2 = L18_2(L19_2, L20_2)
  L16_2.canvasSize = L18_2
  L19_2 = A0_2
  L18_2 = A0_2.get_reskin
  L18_2 = L18_2(L19_2)
  L19_2 = images
  L19_2 = L19_2.season_battle
  L20_2 = "forest_left"
  L21_2 = L18_2
  L20_2 = L20_2 .. L21_2
  L19_2 = L19_2[L20_2]
  L8_2.image = L19_2
  L19_2 = L17_1
  L20_2 = L6_2
  L21_2 = images
  L21_2 = L21_2.season_battle
  L22_2 = "grass"
  L23_2 = L18_2
  L22_2 = L22_2 .. L23_2
  L21_2 = L21_2[L22_2]
  L19_2(L20_2, L21_2)
  L19_2 = L17_1
  L20_2 = L7_2
  L21_2 = images
  L21_2 = L21_2.season_battle
  L22_2 = "forest_around"
  L23_2 = L18_2
  L22_2 = L22_2 .. L23_2
  L21_2 = L21_2[L22_2]
  L19_2(L20_2, L21_2)
  L19_2 = L21_1
  L20_2 = A0_2.items
  L21_2 = L11_2
  L22_2 = images
  L22_2 = L22_2.season_battle
  L22_2 = L22_2.progress_bounds
  L23_2 = images
  L23_2 = L23_2.season_battle
  L23_2 = L23_2.progress_bounds_short
  L19_2(L20_2, L21_2, L22_2, L23_2)
  L19_2 = ipairs
  L20_2 = A0_2.items
  L19_2, L20_2, L21_2 = L19_2(L20_2)
  for L22_2, L23_2 in L19_2, L20_2, L21_2 do
    L25_2 = L23_2
    L24_2 = L23_2.update_widget
    L24_2(L25_2)
  end
  L19_2 = A0_2.root
  L20_2 = L19_2
  L19_2 = L19_2.findWidget
  L21_2 = "safe_panel"
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = L3_1.instance
  L20_2 = L20_2.model
  L20_2 = L20_2.season_battle_safe
  L21_2 = L20_2
  L20_2 = L20_2.is_visible
  L20_2 = L20_2(L21_2)
  if L20_2 then
    L21_2 = A0_2
    L20_2 = A0_2.create_safe_info
    L22_2 = L11_2.left
    L23_2 = L11_2.width
    L22_2 = L22_2 + L23_2
    L20_2(L21_2, L22_2)
  else
    L19_2.visible = false
  end
  L21_2 = L16_2
  L20_2 = L16_2.setProperty
  L22_2 = "ScrollBounds"
  L23_2 = "0"
  L20_2(L21_2, L22_2, L23_2)
end

L15_1.update_content = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "safe_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = A1_2 + 22
  L5_2 = L2_2.top
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "safe_lbl"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.season_battle_safe
  L6_2 = L5_2
  L5_2 = L5_2.is_active
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = L4_2.model
    L5_2 = L5_2.season_battle_safe
    L6_2 = L5_2
    L5_2 = L5_2.get_loot
    L5_2 = L5_2(L6_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["season_battle.battle_pass_safe.active"]
    L9_2 = L7_1.int_to_string
    L10_2 = L5_2
    L9_2 = L9_2(L10_2)
    L7_2.count = L9_2
    L9_2 = L1_1.season_battle_settings
    L9_2 = L9_2.battle_pass_safe_coef
    L7_2.stone_count = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L3_2.caption = L6_2
  else
    L5_2 = L4_2.model
    L5_2 = L5_2.season_battle_safe
    L6_2 = L5_2
    L5_2 = L5_2.get_progress_target
    L5_2 = L5_2(L6_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["season_battle.battle_pass_safe.no_active"]
    L9_2 = L7_1.int_to_string
    L10_2 = L5_2
    L9_2 = L9_2(L10_2)
    L7_2.progress_count = L9_2
    L9_2 = L1_1.season_battle_settings
    L9_2 = L9_2.battle_pass_safe_coef
    L7_2.stone_count = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L3_2.caption = L6_2
  end
end

L15_1.create_safe_info = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.ifind
    L8_2 = A0_2.items
    
    function L9_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L1_3 = true
      L2_3 = pairs
      L3_3 = A0_2.window
      L3_3 = L3_3.season_levels_def
      L3_3 = L3_3.by_level
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = L6_2[L5_3]
        if L7_3 then
          L7_3 = L6_2[L5_3]
          L7_3 = L7_3.def
          L7_3 = L7_3.level
          L7_3 = L7_3.donate_id
          if L7_3 then
            if L1_3 then
              L7_3 = A0_3.pass_id
              L8_3 = L6_2[L5_3]
              L8_3 = L8_3.id
              L1_3 = L7_3 == L8_3
            end
          elseif L1_3 then
            L7_3 = A0_3.common_id
            L8_3 = L6_2[L5_3]
            L8_3 = L8_3.id
            L1_3 = L7_3 == L8_3
          end
        end
      end
      return L1_3
    end
    
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.items
      L10_2 = L11_1
      L11_2 = A0_2
      L12_2 = L6_2
      L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
end

L15_1.update_data = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_rewards
  L2_2 = L1_2
  L1_2 = L1_2.has_available
  return L1_2(L2_2)
end

L15_1.get_need_notification = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.reward_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = {}
  L7_2.show_status = true
  L8_2 = L3_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.season_rewards
  L9_2 = A2_2.id
  L8_2 = L8_2[L9_2]
  L8_2 = L8_2.taken_at
  L8_2 = 0 < L8_2
  L7_2.is_taken = L8_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L15_1.show_reward_popup = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.additional_features_popup
  if not L3_2 then
    L3_2 = L14_1
    L4_2 = A0_2.root
    L3_2 = L3_2(L4_2)
    A0_2.additional_features_popup = L3_2
  end
  L3_2 = A0_2.additional_features_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = {}
  L7_2.show_status = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L15_1.show_safe_popup = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_rewards
  L2_2 = L1_2
  L1_2 = L1_2.get_list
  return L1_2(L2_2)
end

L15_1.get_rewards = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.level
  L3_2 = L3_2.donate_id
  if L3_2 then
    L4_2 = A2_2
    L3_2 = A2_2.findWidget
    L5_2 = "pass_reward"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_13
    end
  end
  L4_2 = A2_2
  L3_2 = A2_2.findWidget
  L5_2 = "reward"
  L3_2 = L3_2(L4_2, L5_2)
  ::lbl_13::
  return L3_2
end

L15_1.get_reward_container = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  A0_2._lock_update = true
  L3_2 = ui_event_sound
  L4_2 = "tap_gui"
  L3_2(L4_2)
  L3_2 = L5_1.take_season_reward
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.reward_id = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_reward_container
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "reward_container"
  L5_2 = L5_2(L6_2, L7_2)
  if L3_2 then
    L6_2 = L3_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute_drop
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = A1_2.reward_type
      L8_2 = L2_1.extra_reward_type
      L8_2 = L8_2.perk
      if L7_2 == L8_2 then
        L7_2 = L3_1.instance
        L7_2 = L7_2.model
        L7_2 = L7_2.season_battle
        L8_2 = L7_2
        L7_2 = L7_2.find_perk_level_from_reward
        L9_2 = A1_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = L1_1.perks
        L8_2 = L8_2.by_id
        L9_2 = A1_2.reward_id
        L8_2 = L8_2[L9_2]
        L9_2 = L3_1.instance
        L9_2 = L9_2.model
        L9_2 = L9_2.season_battle
        L10_2 = L9_2
        L9_2 = L9_2.current_week
        L9_2 = L9_2(L10_2)
        L10_2 = L8_2.name
        if L10_2 == "bank_capacity" then
          L10_2 = {}
          L11_2 = "battle_pass"
          L12_2 = L9_2.season_id
          L10_2.k1 = L12_2
          L12_2 = A1_2.progress_target
          L10_2.k2 = L12_2
          L10_2.sub_type = L7_2
          L12_2 = L6_1.get_stat_battle_pass_level
          L12_2 = L12_2()
          L10_2.value = L12_2
          L10_2.count = 1
          L10_2[1] = L11_2
          L11_2 = application
          L11_2 = L11_2.stat
          L12_2 = L11_2
          L11_2 = L11_2.send_event
          L13_2 = "bank_upgrade"
          L14_2 = L10_2
          L11_2(L12_2, L13_2, L14_2)
        else
          L10_2 = {}
          L11_2 = "battle_pass"
          L12_2 = L9_2.season_id
          L10_2.k1 = L12_2
          L12_2 = A1_2.progress_target
          L10_2.k2 = L12_2
          L10_2.type = "perk"
          L10_2.sub_type = L7_2
          L12_2 = L8_2.name
          L10_2.item = L12_2
          L12_2 = L6_1.get_stat_battle_pass_level
          L12_2 = L12_2()
          L10_2.n1 = L12_2
          L10_2.count = 1
          L10_2[1] = L11_2
          L11_2 = application
          L11_2 = L11_2.stat
          L12_2 = L11_2
          L11_2 = L11_2.send_event
          L13_2 = "gain"
          L14_2 = L10_2
          L11_2(L12_2, L13_2, L14_2)
        end
        L10_2 = A0_2.window
        L11_2 = L10_2
        L10_2 = L10_2.drop_perk
        L13_2 = L5_2
        L12_2 = L5_2.getChildAt
        L14_2 = 0
        L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
        L10_2(L11_2, L12_2, L13_2, L14_2)
      else
        L7_2 = A1_2.reward_type
        L8_2 = L2_1.extra_reward_type
        L8_2 = L8_2.battle_pass_unlock
        if L7_2 == L8_2 then
          L7_2 = A0_2.window
          L8_2 = L7_2
          L7_2 = L7_2.drop_battle_pass_unlock
          L10_2 = L5_2
          L9_2 = L5_2.getChildAt
          L11_2 = 0
          L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L9_2(L10_2, L11_2)
          L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
          L8_2 = A0_2
          L7_2 = A0_2.update_full_content
          L9_2 = A1_2.reward_tag
          L7_2(L8_2, L9_2)
          L7_2 = L3_1.instance
          L7_2 = L7_2.model
          L7_2 = L7_2.season_battle
          L8_2 = L7_2
          L7_2 = L7_2.current_week
          L7_2 = L7_2(L8_2)
          L8_2 = {}
          L9_2 = "battle_pass"
          L10_2 = L7_2.season_id
          L8_2.k1 = L10_2
          L10_2 = A1_2.progress_target
          L8_2.k2 = L10_2
          L8_2.type = "battle_pass_unlock"
          L10_2 = A1_2.reward_tag
          L8_2.sub_type = L10_2
          L10_2 = L6_1.get_stat_battle_pass_level
          L10_2 = L10_2()
          L8_2.n1 = L10_2
          L8_2[1] = L9_2
          L9_2 = application
          L9_2 = L9_2.stat
          L10_2 = L9_2
          L9_2 = L9_2.send_event
          L11_2 = "gain"
          L12_2 = L8_2
          L9_2(L10_2, L11_2, L12_2)
        else
          L7_2 = A1_2.reward_type
          L8_2 = L2_1.reward_type
          L8_2 = L8_2.relic
          if L7_2 == L8_2 then
            L7_2 = L3_1.instance
            L7_2 = L7_2.model
            L7_2 = L7_2.season_battle
            L8_2 = L7_2
            L7_2 = L7_2.current_week
            L7_2 = L7_2(L8_2)
            L8_2 = {}
            L9_2 = "battle_pass"
            L10_2 = L7_2.season_id
            L8_2.k1 = L10_2
            L10_2 = A1_2.progress_target
            L8_2.k2 = L10_2
            L8_2.type = "relic"
            L10_2 = A1_2.reward_id
            L8_2.item = L10_2
            L10_2 = L6_1.get_stat_battle_pass_level
            L10_2 = L10_2()
            L8_2.n1 = L10_2
            L8_2[1] = L9_2
            L9_2 = application
            L9_2 = L9_2.stat
            L10_2 = L9_2
            L9_2 = L9_2.send_event
            L11_2 = "gain"
            L12_2 = L8_2
            L9_2(L10_2, L11_2, L12_2)
          else
            L7_2 = A1_2.reward_type
            L8_2 = L2_1.extra_reward_type
            L8_2 = L8_2.skin_chest
            if L7_2 == L8_2 then
              L7_2 = A1_2.reward_tag
              if L7_2 ~= "" then
                L8_2 = A0_2
                L7_2 = A0_2.take_chest_reward
                L9_2 = L5_2
                L10_2 = A1_2
                L11_2 = L3_2
                L12_2 = L6_2
                L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
                L7_2 = L6_1.stat_rewards
                L8_2 = L3_2.rewards
                L9_2 = {}
                L10_2 = {}
                L10_2.mechanics = "battle_pass"
                L7_2(L8_2, L9_2, L10_2)
            end
            else
              L7_2 = L3_1.instance
              L7_2 = L7_2.model
              L7_2 = L7_2.season_battle
              L8_2 = L7_2
              L7_2 = L7_2.current_week
              L7_2 = L7_2(L8_2)
              L8_2 = {}
              L9_2 = "battle_pass"
              L10_2 = L7_2.season_id
              L8_2.k1 = L10_2
              L10_2 = A1_2.progress_target
              L8_2.k2 = L10_2
              L10_2 = L6_1.get_stat_battle_pass_level
              L10_2 = L10_2()
              L8_2.n1 = L10_2
              L8_2[1] = L9_2
              L9_2 = A1_2.reward_type
              L10_2 = L2_1.extra_reward_type
              L10_2 = L10_2.pair_chest
              if L9_2 == L10_2 then
                L9_2 = application
                L9_2 = L9_2.stat
                L10_2 = L9_2
                L9_2 = L9_2.send_event
                L11_2 = "gain"
                L12_2 = L0_1.merge
                L13_2 = L8_2
                L14_2 = {}
                L14_2.count = 1
                L14_2.value = 1
                L14_2.type = "pair_chest"
                L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
                L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
              end
              L9_2 = L6_1.stat_rewards
              L10_2 = L3_2.rewards
              L11_2 = L8_2
              L12_2 = {}
              L12_2.mechanics = "battle_pass"
              L9_2(L10_2, L11_2, L12_2)
            end
          end
        end
      end
      L7_2 = L3_2.drop_rune_rnd
      if L7_2 then
        L7_2 = L3_2.drop_rune_rnd
        L7_2 = #L7_2
        if 0 < L7_2 then
          L7_2 = require
          L8_2 = "window.rune.random_rune_modal"
          L7_2 = L7_2(L8_2)
          L8_2 = L7_2
          L9_2 = L3_2.drop_rune_rnd
          L10_2 = L6_2
          L8_2 = L8_2(L9_2, L10_2)
          L10_2 = L8_2
          L9_2 = L8_2.show
          L9_2(L10_2)
        end
      end
      L8_2 = L5_2
      L7_2 = L5_2.isTypeOf
      L9_2 = "AnimatedWidget"
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = L5_2.Thread
        L8_2 = L7_2
        L7_2 = L7_2.Clear
        L7_2(L8_2)
        L8_2 = L5_2
        L7_2 = L5_2.findWidget
        L9_2 = "item_animation"
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L7_2.visible = false
        end
      end
      L7_2 = L8_1.drop_rewards
      L8_2 = L5_2
      L9_2 = L6_2
      L10_2 = A0_2.window
      L7_2(L8_2, L9_2, L10_2)
      L8_2 = L6_2
      L7_2 = L6_2.free
      L7_2(L8_2)
    end
  end
  A0_2._lock_update = false
  L7_2 = A0_2
  L6_2 = A0_2.update_content
  L6_2(L7_2)
end

L15_1.take_reward = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = {}
  L6_2 = A1_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = A2_2.reward_extra
  if L7_2 then
    L7_2 = 0.5
    if L7_2 then
      goto lbl_15
    end
  end
  L7_2 = 0.3
  ::lbl_15::
  L6_2.scale = L7_2
  L6_2.chest_pos = L5_2
  L7_2 = A2_2.reward_tag
  L6_2.type = L7_2
  L6_2.resource_name = ""
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.pvp_arena
  L7_2 = L7_2.league
  L6_2.league = L7_2
  L7_2 = A3_2.chests
  L7_2 = L7_2[1]
  L7_2 = L7_2.rewards
  L8_2 = require
  L9_2 = "window.season_battle.battle_pass_chest_opening_modal"
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2
  L10_2 = L6_2
  L11_2 = {}
  L12_2 = L7_2
  L11_2[1] = L12_2
  L12_2 = A4_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.show
  L10_2(L11_2)
end

L15_1.take_chest_reward = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L5_1.season_buy_progress
  L4_2 = {}
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  if L3_2 then
    L5_2 = L3_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.execute_drop
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = {}
      L7_2 = "battle_pass"
      L6_2.k1 = "instant_reward"
      L8_2 = L6_1.get_stat_battle_pass_level
      L8_2 = L8_2()
      L6_2.n1 = L8_2
      L6_2[1] = L7_2
      L7_2 = application
      L7_2 = L7_2.stat
      L8_2 = L7_2
      L7_2 = L7_2.spent
      L9_2 = {}
      L9_2.currency = "gems"
      L10_2 = L4_2.model
      L10_2 = L10_2.season_battle
      L11_2 = L10_2
      L10_2 = L10_2.get_progress_price
      L10_2 = L10_2(L11_2)
      L9_2.amount = L10_2
      L9_2.mechanics = L6_2
      L10_2 = L3_1.instance
      L10_2 = L10_2.model
      L10_2 = L10_2.user
      L10_2 = L10_2.resources
      L10_2 = L10_2.gems
      L9_2.value = L10_2
      L7_2(L8_2, L9_2)
      L8_2 = A0_2
      L7_2 = A0_2.update_content
      L7_2(L8_2)
      L7_2 = A0_2.window
      L7_2 = L7_2.progress_label
      L8_2 = L7_2
      L7_2 = L7_2.update_value
      L7_2(L8_2)
    end
  end
end

L15_1.purchase_reward_progress = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L1_2 = L1_2.state
  L1_2 = L1_2.progress
  L2_2 = ipairs
  L3_2 = A0_2.items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_common
    L7_2 = L7_2(L8_2)
    L9_2 = L6_2
    L8_2 = L6_2.get_pass
    L8_2 = L8_2(L9_2)
    L9_2 = L6_2.progress_target
    if L1_2 < L9_2 then
      return L6_2
    else
      if L7_2 then
        L9_2 = L7_2.taken_at
        if L9_2 == 0 then
          return L6_2
      end
      elseif L8_2 then
        L9_2 = L8_2.taken_at
        if L9_2 == 0 then
          L9_2 = L3_1.instance
          L9_2 = L9_2.model
          L9_2 = L9_2.season_rewards
          L10_2 = L9_2
          L9_2 = L9_2.can_take
          L11_2 = L6_2.pass_def
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            return L6_2
          else
          end
        end
      end
    end
  end
  L2_2 = A0_2.items
  L3_2 = A0_2.items
  L3_2 = #L3_2
  L2_2 = L2_2[L3_2]
  return L2_2
end

L15_1.find_current_reward = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.find_current_reward
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "area"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.left
  L5_2 = L1_2.widget
  L5_2 = L5_2.left
  L4_2 = L4_2 + L5_2
  L5_2 = L2_2.width
  L6_2 = L1_2.widget
  L6_2 = L6_2.width
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 / 2
  L4_2 = L4_2 - L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 0
  L8_2 = math
  L8_2 = L8_2.min
  L9_2 = L2_2.canvasSize
  L9_2 = L9_2.width
  L10_2 = L2_2.width
  L9_2 = L9_2 - L10_2
  L10_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = -L6_2
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.scrollPos = L5_2
end

L15_1.scroll_to_current = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.season_battle
  L3_2 = L3_2.state
  L3_2 = L3_2.progress
  L4_2 = A2_2.progress_target
  if L3_2 >= L4_2 then
    L4_2 = A0_2
    L3_2 = A0_2.take_reward
    L5_2 = A2_2
    L6_2 = A1_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L15_1.on_reward_clicked = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.season_battle
  L5_2 = L4_2
  L4_2 = L4_2.has_battle_pass
  L6_2 = A2_2.level_name
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L3_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.season_battle
    L4_2 = L4_2.state
    L4_2 = L4_2.progress
    L5_2 = A2_2.progress_target
    if L4_2 >= L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.take_reward
      L6_2 = A2_2
      L7_2 = A1_2
      L4_2(L5_2, L6_2, L7_2)
    end
  else
    L4_2 = {}
    L5_2 = A2_2.level_name
    L4_2.reward_tag = L5_2
    L5_2 = A0_2.window
    L5_2 = L5_2.season_levels_def
    L5_2 = L5_2.by_level
    L6_2 = A2_2.level_name
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.id
    L6_2 = A0_2.window
    L6_2 = L6_2.season_levels_def
    L6_2 = L6_2.by_id
    L7_2 = L5_2 - 1
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.level
    if not L6_2 then
      L6_2 = "common"
    end
    L4_2.level_name = L6_2
    L4_2.progress_target = 0
    L8_2 = A0_2
    L7_2 = A0_2.show_reward_wnd
    L9_2 = L4_2
    L7_2(L8_2, L9_2)
  end
end

L15_1.on_pass_reward_clicked = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.season_battle
  L5_2 = L4_2
  L4_2 = L4_2.has_battle_pass
  L6_2 = "golden"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L3_2.model
    L4_2 = L4_2.season_battle
    L5_2 = L4_2
    L4_2 = L4_2.get_progress_price
    L4_2 = L4_2(L5_2)
    L5_2 = L3_2.ds
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L5_2 = L5_2.gems
    if L4_2 > L5_2 then
      L6_2 = L10_1.need_more_gems
      L7_2 = {}
      L7_2.text_format = "season_reward.not_enough_gems"
      L7_2.cost = L4_2
      L8_2 = TRSTR
      L8_2 = L8_2.icon_gems
      L7_2.resource = L8_2
      
      function L8_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = L3_2.model
        L0_3 = L0_3.user
        L0_3 = L0_3.resources
        L0_3 = L0_3.gems
        L5_2 = L0_3
        L0_3 = L5_2
        L1_3 = L4_2
        if L0_3 >= L1_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.purchase_reward_progress
          L2_3 = A2_2
          L3_3 = A1_2
          L0_3(L1_3, L2_3, L3_3)
        end
      end
      
      L7_2.wait_callback = L8_2
      L6_2(L7_2)
    else
      L7_2 = A0_2
      L6_2 = A0_2.purchase_reward_progress
      L8_2 = A2_2
      L9_2 = A1_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

L15_1.on_progress_purchase_clicked = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.season_battle.rewards_list_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L1_2.accepted
    if L0_3 then
      L0_3 = A0_2.window
      L1_3 = L0_3
      L0_3 = L0_3.purchase_battle_pass
      L0_3(L1_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.on_open_list_MouseButtonClick = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_reward_wnd
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L15_1.show_reward_wnd = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.items
  L1_2 = #L1_2
  L2_2 = 1
  L3_2 = -1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.items
    L5_2 = L5_2[L4_2]
    L6_2 = L5_2.pass_def
    if L6_2 then
      L6_2 = L5_2.pass_def
      L6_2 = L6_2.name
      if L6_2 == "battle_pass_safe" then
        return L5_2
      end
    end
  end
  L1_2 = nil
  return L1_2
end

L15_1.get_safe_item = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.scrol_to_safe
  L1_2(L2_2)
end

L15_1.last_pass_reward_anim = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._animate_scroll_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._animate_scroll_thread
    L1_2(L2_2, L3_2)
    A0_2._animate_scroll_thread = nil
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_safe_item
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "area"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.left
  L5_2 = L1_2.widget
  L5_2 = L5_2.left
  L4_2 = L4_2 + L5_2
  L5_2 = L2_2.width
  L6_2 = L1_2.widget
  L6_2 = L6_2.width
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 / 2
  L4_2 = L4_2 - L5_2
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = 0
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = L2_2.canvasSize
  L8_2 = L8_2.width
  L9_2 = L2_2.width
  L8_2 = L8_2 - L9_2
  L9_2 = L4_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2, L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L6_2 = 0
  L6_2 = 800
  L7_2 = 3000
  L8_2 = 1
  L9_2 = 1000
  L10_2 = math
  L10_2 = L10_2.abs
  L11_2 = L2_2.scroll
  L11_2 = L5_2 - L11_2
  L10_2 = L10_2(L11_2)
  L11_2 = Sandbox
  L11_2 = L11_2.LuaThread
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = math
    L0_3 = L0_3.abs
    L1_3 = L5_2
    L2_3 = L2_2.scroll
    L1_3 = L1_3 - L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = math
    L1_3 = L1_3.abs
    L2_3 = L5_2
    L3_3 = L2_2.scroll
    L2_3 = L2_3 - L3_3
    L1_3 = L1_3(L2_3)
    L2_3 = L8_2
    L1_3 = L1_3 / L2_3
    L2_3 = math
    L2_3 = L2_3.min
    L3_3 = L6_2
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = L9_2
    L4_3 = L10_2
    L4_3 = L4_3 / 2
    L5_3 = L2_2.itemSize
    L4_3 = L4_3 + L5_3
    while true do
      L5_3 = L2_2.itemSize
      L5_3 = L5_3 * 0.5
      if not (L0_3 > L5_3) then
        break
      end
      L5_3 = coroutine
      L5_3 = L5_3.yield
      L5_3 = L5_3()
      L6_3 = L2_2.scroll
      L7_3 = L2_2.scroll
      L8_3 = L5_2
      if L7_3 > L8_3 then
        L7_3 = L2_2.scroll
        L8_3 = L5_3 * L2_3
        L6_3 = L7_3 - L8_3
      else
        L7_3 = L2_2.scroll
        L8_3 = L5_2
        if L7_3 < L8_3 then
          L7_3 = L2_2.scroll
          L8_3 = L5_3 * L2_3
          L6_3 = L7_3 + L8_3
        end
      end
      L7_3 = L5_2
      L8_3 = L2_2.scroll
      L7_3 = L7_3 - L8_3
      L8_3 = L5_2
      L8_3 = L8_3 - L6_3
      L7_3 = L7_3 * L8_3
      if 0 <= L7_3 then
        L2_2.scroll = L6_3
      else
        L7_3 = L5_2
        L2_2.scroll = L7_3
      end
      L7_3 = math
      L7_3 = L7_3.abs
      L8_3 = L5_2
      L9_3 = L2_2.scroll
      L8_3 = L8_3 - L9_3
      L7_3 = L7_3(L8_3)
      L0_3 = L7_3
      L7_3 = L7_2
      if L2_3 == L7_3 and 0 < L3_3 then
        L3_3 = 0
        L7_3 = L10_2
        L7_3 = L7_3 - L0_3
        L8_3 = L2_2.itemSize
        L4_3 = L7_3 + L8_3
      end
      if L0_3 < L4_3 and 0 <= L3_3 then
        L7_3 = L9_2
        L3_3 = -L7_3
      end
      L7_3 = L2_2.itemSize
      if L0_3 < L7_3 then
        L7_3 = math
        L7_3 = L7_3.min
        L8_3 = L2_3
        L9_3 = L7_2
        L9_3 = L9_3 * L0_3
        L10_3 = L2_2.itemSize
        L9_3 = L9_3 / L10_3
        L7_3 = L7_3(L8_3, L9_3)
        L2_3 = L7_3
      else
        L7_3 = math
        L7_3 = L7_3.max
        L8_3 = math
        L8_3 = L8_3.min
        L9_3 = L3_3 * L5_3
        L9_3 = L2_3 + L9_3
        L10_3 = L7_2
        L8_3 = L8_3(L9_3, L10_3)
        L9_3 = L2_2.itemSize
        L7_3 = L7_3(L8_3, L9_3)
        L2_3 = L7_3
      end
    end
  end
  
  L11_2 = L11_2(L12_2)
  A0_2._animate_scroll_thread = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.add_thread
  L13_2 = A0_2._animate_scroll_thread
  L11_2(L12_2, L13_2)
end

L15_1.scrol_to_safe = L26_1

function L26_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = ...
  return L1_2(L2_2, L3_2)
end

L15_1.add_thread = L26_1
return L15_1
