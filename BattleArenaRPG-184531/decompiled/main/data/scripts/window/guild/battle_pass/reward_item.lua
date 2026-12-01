local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()
L7_1.widgetType = 1
L7_1.size = 70

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  A0_2._tab = A1_2
  L4_2 = A2_2.progress_target
  A0_2.progress_target = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.add_def
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = ipairs
  L4_2 = L1_1.guild_bp_reward_type
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A1_2[L7_2]
    if L8_2 then
      L9_2 = {}
      L10_2 = L8_2.id
      L9_2.id = L10_2
      L10_2 = L8_2.def
      L9_2.def = L10_2
      L10_2 = L8_2.model
      L9_2.model = L10_2
      A0_2[L7_2] = L9_2
      L10_2 = L8_2.def
      L10_2 = L10_2.personal_progress_target
      L9_2.personal_progress_target = L10_2
      L10_2 = L8_2.def
      L10_2 = L10_2.guild_progress_target
      L9_2.guild_progress_target = L10_2
      L10_2 = L8_2.def
      L10_2 = L10_2.pass_level
      L11_2 = A2_2.by_level
      L11_2 = L11_2[L10_2]
      L9_2.pass_def = L11_2
    end
  end
end

L7_1.add_def = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  A0_2.animated = A2_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/guild/battle_pass/reward_item.layout"
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.widget = L3_2
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "guild_reward"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "reward_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.widget
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "personal_reward"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "reward_container"
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.visible = false
  L5_2.visible = false
  L7_2 = L4_1.setup_button_click
  L8_2 = L4_2
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.show_reward_popup
    L2_3 = L4_2
    L3_3 = A0_2.guild
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L4_1.setup_button_click
  L8_2 = L6_2
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.show_reward_popup
    L2_3 = L6_2
    L3_3 = A0_2.personal
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L4_1.setup_button_click
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "button"
  L8_2 = L8_2(L9_2, L10_2)
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.on_guild_reward_clicked
    L2_3 = A0_2.widget
    L3_3 = A0_2.guild
    L4_3 = L3_2
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L4_1.setup_button_click
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "button"
  L8_2 = L8_2(L9_2, L10_2)
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.on_personal_reward_clicked
    L2_3 = A0_2.widget
    L3_3 = A0_2.personal
    L4_3 = L5_2
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  
  L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.add_animation
  L9_2 = L5_2
  L10_2 = L6_2
  L11_2 = A0_2.personal
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = A0_2
  L7_2 = A0_2.add_animation
  L9_2 = L3_2
  L10_2 = L4_2
  L11_2 = A0_2.guild
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = A0_2.widget
  return L7_2
end

L7_1.create_widget = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.object
  if not L2_2 then
    L2_2 = images
    L2_2 = L2_2.guild_battle_pass
    L2_2 = L2_2.divider
    L3_2 = A0_2.height
    L4_2 = L2_2.Height
    L3_2 = L3_2 / L4_2
    L4_2 = Sandbox
    L4_2 = L4_2.Container
    L4_2 = L4_2()
    L6_2 = L4_2
    L5_2 = L4_2.AddObject
    L7_2 = L0_1.new
    L8_2 = {}
    L9_2 = Sandbox
    L9_2 = L9_2.Sprite
    L9_2 = L9_2()
    L8_2.Image = L2_2
    L10_2 = {}
    L11_2 = 0
    L12_2 = 0
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L8_2.Pos = L10_2
    L8_2[1] = L9_2
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L6_2 = L4_2
    L5_2 = L4_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L5_2.ScaleX = L3_2
    if A1_2 then
      L6_2 = -L3_2
      if L6_2 then
        goto lbl_37
      end
    end
    L6_2 = L3_2
    ::lbl_37::
    L5_2.ScaleY = L6_2
    A0_2.object = L4_2
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = A2_2.data
  L4_2 = L3_2.model
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "reward_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "tick"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "button"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.personal
  L8_2 = L8_2.pass_def
  L8_2 = L8_2.level
  L7_2.visible = false
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "label"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "icon"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "target"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L3_1.int_to_string
  L11_2 = A2_2.progress_target
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L11_2 = L4_2
  L10_2 = L4_2.is_complete
  L10_2 = L10_2(L11_2)
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "glow"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L3_2.def
  L12_2 = L12_2.type
  L13_2 = L1_1.guild_bp_reward_type
  L13_2 = L13_2.personal
  if L12_2 == L13_2 then
    L12_2 = images
    L12_2 = L12_2.guild_battle_pass
    L13_2 = L8_2
    L14_2 = "_glow"
    L13_2 = L13_2 .. L14_2
    L12_2 = L12_2[L13_2]
    if L12_2 then
      goto lbl_53
    end
  end
  L12_2 = images
  L12_2 = L12_2.guild_battle_pass
  L12_2 = L12_2.purple_glow
  ::lbl_53::
  L11_2.image = L12_2
  L11_2.visible = false
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "divider"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.visible = true
  L13_2 = L8_1
  L14_2 = L12_2
  L16_2 = L12_2
  L15_2 = L12_2.getUserString
  L17_2 = "mirror"
  L15_2 = L15_2(L16_2, L17_2)
  L15_2 = L15_2 == "true"
  L13_2(L14_2, L15_2)
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "corner"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A2_2.progress_target
  L15_2 = A2_2.progress
  if L14_2 <= L15_2 then
    L14_2 = tonumber
    L16_2 = L13_2
    L15_2 = L13_2.getUserString
    L17_2 = "multistate_1"
    L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L15_2(L16_2, L17_2)
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    if L14_2 then
      goto lbl_88
    end
  end
  L14_2 = tonumber
  L16_2 = L13_2
  L15_2 = L13_2.getUserString
  L17_2 = "multistate_2"
  L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L15_2(L16_2, L17_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  ::lbl_88::
  L13_2.multistate = L14_2
  if L10_2 then
    L6_2.visible = true
    L7_2.visible = false
  else
    L6_2.visible = false
    L14_2 = L2_1.instance
    L15_2 = A0_2._tab
    L16_2 = L15_2
    L15_2 = L15_2.get_personal_progress
    L15_2 = L15_2(L16_2)
    L16_2 = A0_2._tab
    L17_2 = L16_2
    L16_2 = L16_2.get_guild_progress
    L16_2 = L16_2(L17_2)
    L18_2 = L4_2
    L17_2 = L4_2.can_take
    L19_2 = L14_2
    L20_2 = L3_2.def
    L21_2 = L15_2
    L22_2 = L16_2
    L17_2, L18_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
    if L17_2 then
      L19_2 = L3_2.def
      L19_2 = L19_2.type
      L20_2 = L1_1.guild_bp_reward_type
      L20_2 = L20_2.guild
      L19_2 = L19_2 == L20_2
      L11_2.visible = L19_2
      L19_2 = L3_2.def
      L19_2 = L19_2.lock_for_take
      L19_2 = not L19_2
      L7_2.visible = L19_2
      L7_2.stateSelected = true
      L19_2 = TRSTR
      L19_2 = L19_2.GET
      L7_2.caption = L19_2
    elseif L18_2 == "need progress" then
      L7_2.visible = false
    elseif L18_2 == "need pass" then
      L7_2.visible = true
      L7_2.stateSelected = false
      L7_2.caption = ""
      L20_2 = L7_2
      L19_2 = L7_2.findWidget
      L21_2 = "label"
      L19_2 = L19_2(L20_2, L21_2)
      L19_2.visible = true
      L20_2 = L7_2
      L19_2 = L7_2.findWidget
      L21_2 = "icon"
      L19_2 = L19_2(L20_2, L21_2)
      L19_2.visible = true
      L20_2 = L7_2
      L19_2 = L7_2.findWidget
      L21_2 = "icon"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = images
      L20_2 = L20_2.guild_battle_pass
      L21_2 = L8_2
      L22_2 = "_pass"
      L21_2 = L21_2 .. L22_2
      L20_2 = L20_2[L21_2]
      L19_2.image = L20_2
      L19_2 = L3_2.def
      L19_2 = L19_2.type
      L20_2 = L1_1.guild_bp_reward_type
      L20_2 = L20_2.guild
      L20_2 = L4_2
      L19_2 = L4_2.check_personal_progress
      L21_2 = L3_2.def
      L22_2 = L15_2
      L19_2 = L19_2(L20_2, L21_2, L22_2)
      if L19_2 then
        L20_2 = L4_2
        L19_2 = L4_2.check_guild_progress
        L21_2 = L3_2.def
        L22_2 = L16_2
        L19_2 = L19_2 == L20_2 and L19_2
      end
      L11_2.visible = L19_2
    end
  end
  L15_2 = L5_2
  L14_2 = L5_2.destroyAllChilds
  L14_2(L15_2)
  L14_2 = L5_1.fill_guild_bp_reward
  L15_2 = L5_2
  L16_2 = L3_2.def
  L17_2 = {}
  L17_2.completed = L10_2
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = A2_2.data
  L14_2 = L14_2.def
  L14_2 = L14_2.need_anim
  if L14_2 then
    L15_2 = A1_2
    L14_2 = A1_2.findWidget
    L16_2 = "item_animation"
    L14_2 = L14_2(L15_2, L16_2)
    if L14_2 then
      L15_2 = not L10_2
      L14_2.visible = L15_2
    end
  end
end

L7_1.update_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.widget
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "area"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = L3_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L4_2 = A0_2.guild
  L5_2 = A0_2.personal
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "guild_reward"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "personal_reward"
  L7_2 = L7_2(L8_2, L9_2)
  if L4_2 then
    L6_2.visible = true
    L9_2 = A0_2
    L8_2 = A0_2.update_reward
    L10_2 = L6_2
    L11_2 = {}
    L11_2.data = L4_2
    L12_2 = L4_2.guild_progress_target
    L11_2.progress_target = L12_2
    L12_2 = A0_2._tab
    L13_2 = L12_2
    L12_2 = L12_2.get_guild_progress
    L12_2 = L12_2(L13_2)
    L11_2.progress = L12_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L6_2.visible = true
    L8_2 = 1
    L10_2 = L6_2
    L9_2 = L6_2.getChildCount
    L9_2 = L9_2(L10_2)
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L13_2 = L6_2
      L12_2 = L6_2.getChildAt
      L14_2 = L11_2 - 1
      L12_2 = L12_2(L13_2, L14_2)
      L12_2.visible = false
    end
    L9_2 = L6_2
    L8_2 = L6_2.findWidget
    L10_2 = "divider"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = true
    L9_2 = L8_1
    L10_2 = L8_2
    L12_2 = L8_2
    L11_2 = L8_2.getUserString
    L13_2 = "mirror"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2 = L11_2 == "true"
    L9_2(L10_2, L11_2)
  end
  if L5_2 then
    L8_2 = L5_2.model
    L7_2.visible = true
    L10_2 = A0_2
    L9_2 = A0_2.update_reward
    L11_2 = L7_2
    L12_2 = {}
    L12_2.data = L5_2
    L13_2 = L5_2.personal_progress_target
    L12_2.progress_target = L13_2
    L13_2 = A0_2._tab
    L14_2 = L13_2
    L13_2 = L13_2.get_personal_progress
    L13_2 = L13_2(L14_2)
    L12_2.progress = L13_2
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = L8_2
    L9_2 = L8_2.check_personal_progress
    L11_2 = L5_2.def
    L12_2 = A0_2._tab
    L13_2 = L12_2
    L12_2 = L12_2.get_personal_progress
    L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2)
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.check_guild_progress
      L11_2 = L5_2.def
      L12_2 = A0_2._tab
      L13_2 = L12_2
      L12_2 = L12_2.get_guild_progress
      L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2)
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    end
    L10_2 = L2_1.instance
    L10_2 = L10_2.model
    L10_2 = L10_2.guild_battle_pass
    L11_2 = L10_2
    L10_2 = L10_2.has_battle_pass
    L12_2 = L5_2.pass_def
    L12_2 = L12_2.level
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L8_2
    L11_2 = L8_2.is_complete
    L11_2 = L11_2(L12_2)
    L12_2 = "gold"
    L13_2 = L5_2.pass_def
    L13_2 = L13_2.level
    if L13_2 == "platinum" then
      L12_2 = "platinum"
    else
      L13_2 = L5_2.pass_def
      L13_2 = L13_2.level
      if L13_2 == "diamond" then
        L12_2 = "silver"
      end
    end
    if L11_2 then
      L13_2 = L12_2
      L14_2 = "_tooked"
      L12_2 = L13_2 .. L14_2
    elseif L9_2 then
    else
      L13_2 = L12_2
      L14_2 = "_inactive"
      L12_2 = L13_2 .. L14_2
    end
    L14_2 = A0_2
    L13_2 = A0_2.load_bg
    L15_2 = L7_2
    L16_2 = L12_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = A0_2.animated
    if L13_2 then
      L14_2 = A0_2
      L13_2 = A0_2.set_appear_anim
      L15_2 = L7_2
      L13_2(L14_2, L15_2)
      A0_2.animated = nil
    end
  end
end

L7_1.update_widget = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  if A3_2 then
    L4_2 = A3_2.def
    L4_2 = L4_2.need_anim
    if L4_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  if A1_2 then
    L5_2 = A2_2
    L4_2 = A2_2.isTypeOf
    L6_2 = "AnimatedWidget"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      goto lbl_16
    end
  end
  do return end
  ::lbl_16::
  L4_2 = L4_1.create_legend_animation
  L5_2 = A1_2
  L6_2 = A2_2.Thread
  L7_2 = {}
  L7_2.scale = 0.6
  L4_2(L5_2, L6_2, L7_2)
end

L7_1.add_animation = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L6_1.build_sequency
  L3_2 = {}
  L3_2.processor = nil
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerAlpha
  L8_2 = A1_2.Color
  L7_2 = L7_2(L8_2)
  L6_2.Begin = 0.05
  L6_2.End = 1
  L6_2[1] = L7_2
  L5_2[1] = L6_2
  L4_2.time = 1.5
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  return L2_2
end

L7_1.set_appear_anim = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2._bg_anim
  if not L3_2 then
    L3_2 = L4_1.create_delayed_container
    L4_2 = {}
    L5_2 = {}
    L6_2 = 0
    L7_2 = -50
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.pos = L5_2
    L3_2 = L3_2(L4_2)
    L5_2 = L3_2
    L4_2 = L3_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "bg_scene"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = Sandbox
    L6_2 = L6_2.Vector2f
    L7_2 = -4
    L8_2 = -4
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.Translate = L6_2
    L6_2 = L6_1.load_skeleton_animation
    L7_2 = {}
    L7_2.scale = 0.5
    L7_2.skelet = "/images/animations/guild_bp_glow.nxa"
    L6_2 = L6_2(L7_2)
    L8_2 = L3_2
    L7_2 = L3_2.AddObject
    L9_2 = L6_2.container
    L7_2(L8_2, L9_2)
    L7_2 = A0_2._tab
    L7_2 = L7_2.window
    L7_2 = L7_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.AddThread
    L9_2 = L6_2.controller
    L7_2(L8_2, L9_2)
    A0_2._bg_anim = L6_2
    L5_2.object = L3_2
  end
  L3_2 = A0_2._bg_anim
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = A2_2
  L6_2 = 0
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.load_bg = L9_1
return L7_1
