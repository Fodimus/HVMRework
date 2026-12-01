local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.scene_manager"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.item_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.time"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = require
L14_1 = "ui.modal_base"
L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L13_1(L14_1)
L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
L12_1.name = "quantum_converter"
L13_1 = "quantum_converter"

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/quantum_converter/quantum_converter.layout"
  A0_2.action_name = "quantum_converter"
  A0_2.changes = 0
  A0_2.time = 1
  L1_2 = {}
  A0_2.delayed_containers = L1_2
  L1_2 = {}
  A0_2.attached_anim_containers = L1_2
end

L12_1._init = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.state
  if L2_2 == "convert" then
    L2_2 = L2_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.inventory
    L3_2 = L2_2
    L2_2 = L2_2.get_items_count
    L4_2 = A0_2.stone_id
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.changes
    L3_2 = L3_2 + 1
    L4_2 = L1_1.action_settings
    L4_2 = L4_2.quantum_converter_stone_count
    L3_2 = L3_2 * L4_2
    if L2_2 >= L3_2 then
      L4_2 = L1_1.action_settings
      L4_2 = L4_2.quantum_converter_stone_count_max
      if L3_2 <= L4_2 then
        L4_2 = true
        return L4_2
      else
        L4_2 = false
        L5_2 = "not_enough"
        return L4_2, L5_2
      end
    else
      L4_2 = false
      L5_2 = "max_limit"
      return L4_2, L5_2
    end
  end
  L2_2 = false
  L3_2 = "wrong_state"
  return L2_2, L3_2
end

L12_1.can_add_more_quantum = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  A0_2.action = L2_2
  L2_2 = L1_2.model
  L2_2 = L2_2.quantum_converter
  L3_2 = L2_2
  L2_2 = L2_2.get_actual_reward
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L1_2.model
    L3_2 = L3_2.quantum_converter
    L3_2 = L3_2.hero_info
    L3_2 = L3_2.hero_tag
  end
  A0_2.tag = L3_2
  if L2_2 then
    L3_2 = "take"
    if L3_2 then
      goto lbl_31
    end
  end
  L3_2 = "choose"
  ::lbl_31::
  L5_2 = A0_2
  L4_2 = A0_2.set_state
  L6_2 = L3_2
  L7_2 = {}
  L7_2.reopen = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L6_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/baloon_title.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.popup = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.update_network_state
  L4_2(L5_2)
end

L12_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_network_state
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L1_2(L2_2)
end

L12_1.on_show_modal = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_network_state
    L2_2(L3_2)
    L2_2 = A0_2.action
    L2_2 = L2_2.end_at
    L3_2 = L2_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 - L3_2
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "timer"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L11_1.timediff_tostring
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
    if L2_2 <= 0 then
      L4_2 = A0_2
      L3_2 = A0_2.close
      L3_2(L4_2)
    end
  end
end

L12_1.update = L14_1
L14_1 = -42
L15_1 = 226
L16_1 = 0.5
L17_1 = {}
L18_1 = {}
L18_1.skelet = "/images/animations/quantum_converter.nxa#left"
L18_1.slot = "Hero1"
L17_1.left = L18_1
L18_1 = {}
L18_1.skelet = "/images/animations/quantum_converter.nxa#right"
L18_1.slot = "Hero2"
L17_1.right = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.skeletons
  if L2_2 then
    L2_2 = A0_2.skeletons
    L2_2 = L2_2[A1_2]
    if L2_2 then
      L2_2 = A0_2.skeletons
      L2_2 = L2_2[A1_2]
      L2_2 = L2_2.object
      L3_2 = L2_2
      L2_2 = L2_2.RemoveAttachement
      L4_2 = L17_1[A1_2]
      L4_2 = L4_2.slot
      L2_2(L3_2, L4_2)
      L2_2 = A0_2.attached_anim_containers
      L2_2[A1_2] = nil
    end
  end
end

L12_1.unload_hero = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2.skeletons
  if L4_2 then
    L4_2 = A0_2.skeletons
    L4_2 = L4_2[A1_2]
    if L4_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L5_2 = A0_2
  L4_2 = A0_2.unload_hero
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.ds
  L4_2 = L4_2.heroes
  L4_2 = L4_2[A2_2]
  L5_2 = L1_1
  L6_2 = L5_2
  L5_2 = L5_2.get_unit_skelet
  L7_2 = A2_2
  L8_2 = L2_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L4_2.active_skin
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L7_1.load_shared_spine_skeleton
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.create_object_and_controller
  L7_2(L8_2)
  L7_2 = L6_2.controller
  L8_2 = L7_2
  L7_2 = L7_2.StartAnimation
  L9_2 = "Idle"
  L10_2 = 0
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = Sandbox
  L7_2 = L7_2.TransformModificator
  L7_2 = L7_2()
  L8_2 = L1_1
  L9_2 = L8_2
  L8_2 = L8_2.get_animations_info
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2.scale
  L10_2 = A0_2
  L9_2 = A0_2.get_hero_scale
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 * L9_2
  L7_2.Scale = L8_2
  L8_2 = L6_2.object
  L9_2 = L8_2
  L8_2 = L8_2.SetTransformModificator
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = L10_1.create_delayed_container
  L9_2 = {}
  L10_2 = {}
  L11_2 = 0
  L12_2 = -100
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.pos = L10_2
  L9_2.scale = 1.5
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.AddObject
  L11_2 = L6_2.object
  L9_2(L10_2, L11_2)
  if A3_2 then
    L10_2 = L8_2
    L9_2 = L8_2.GetColorModificator
    L9_2 = L9_2(L10_2)
    L10_2 = Sandbox
    L10_2 = L10_2.Color
    L11_2 = 0.5
    L12_2 = 0.5
    L13_2 = 0.5
    L14_2 = 1
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L9_2.Color = L10_2
  end
  L9_2 = A0_2._delay_loaded
  if L9_2 then
    L9_2 = A0_2.attached_anim_containers
    L9_2[A1_2] = L8_2
  else
    L9_2 = A0_2.skeletons
    L9_2 = L9_2[A1_2]
    L9_2 = L9_2.object
    L10_2 = L9_2
    L9_2 = L9_2.SetAttachement
    L11_2 = L17_1[A1_2]
    L11_2 = L11_2.slot
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L9_2 = A0_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L6_2.controller
  L9_2(L10_2, L11_2)
end

L12_1.load_hero = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.skeletons
  if not L2_2 then
    L2_2 = {}
    A0_2.skeletons = L2_2
    L2_2 = pairs
    L3_2 = L17_1
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L10_1.create_delayed_container
      L8_2 = {}
      L9_2 = {}
      L10_2 = 130
      L11_2 = -140
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L8_2.pos = L9_2
      L8_2.scale = 1
      L7_2 = L7_2(L8_2)
      L9_2 = L7_2
      L8_2 = L7_2.GetTransformModificator
      L8_2 = L8_2(L9_2)
      L9_2 = Sandbox
      L9_2 = L9_2.Vector2f
      L10_2 = L14_1
      L11_2 = L15_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.Translate = L9_2
      L9_2 = L7_1.load_skeleton_animation
      L10_2 = {}
      L11_2 = L6_2.skelet
      L10_2.skelet = L11_2
      L11_2 = L16_1
      L10_2.scale = L11_2
      L11_2 = A0_2.thread
      L10_2.thread = L11_2
      L10_2.shared = true
      L9_2 = L9_2(L10_2)
      L10_2 = A0_2.skeletons
      L10_2[L5_2] = L9_2
      L11_2 = L7_2
      L10_2 = L7_2.AddObject
      L12_2 = L9_2.container
      L10_2(L11_2, L12_2)
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = L5_2
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.object = L7_2
      L11_2 = A0_2
      L10_2 = A0_2.wait_load_animations
      L12_2 = L7_2
      L10_2(L11_2, L12_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_animation_state
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L12_1.load_animation_state = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._delay_loaded
  if L2_2 then
    A0_2.old_flags = A1_2
  end
  L2_2 = A0_2.state
  if L2_2 == "convert" then
    L2_2 = A0_2.skeletons
    L2_2 = L2_2.left
    L3_2 = L2_2
    L2_2 = L2_2.play_loop
    L4_2 = "2"
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.skeletons
    L2_2 = L2_2.right
    L3_2 = L2_2
    L2_2 = L2_2.play_loop
    L4_2 = "2"
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.state
    if L2_2 == "choose" then
      L2_2 = A0_2.skeletons
      L2_2 = L2_2.left
      L3_2 = L2_2
      L2_2 = L2_2.play_loop
      L4_2 = "1"
      L2_2(L3_2, L4_2)
      L2_2 = A0_2.skeletons
      L2_2 = L2_2.right
      L3_2 = L2_2
      L2_2 = L2_2.play_loop
      L4_2 = "1"
      L2_2(L3_2, L4_2)
    else
      L2_2 = A0_2.state
      if L2_2 == "take" then
        L2_2 = A1_2.reroll
        if L2_2 then
          L2_2 = A0_2.skeletons
          L2_2 = L2_2.right
          L3_2 = L2_2
          L2_2 = L2_2.play
          L4_2 = "3"
          
          function L5_2()
            local L0_3, L1_3, L2_3
            L0_3 = A0_2.skeletons
            L0_3 = L0_3.right
            L1_3 = L0_3
            L0_3 = L0_3.play_loop
            L2_3 = "4"
            L0_3(L1_3, L2_3)
          end
          
          L2_2(L3_2, L4_2, L5_2)
        else
          L2_2 = A1_2.reopen
          if L2_2 then
            L2_2 = A0_2.skeletons
            L2_2 = L2_2.left
            L3_2 = L2_2
            L2_2 = L2_2.play_loop
            L4_2 = "4"
            L2_2(L3_2, L4_2)
            L2_2 = A0_2.skeletons
            L2_2 = L2_2.right
            L3_2 = L2_2
            L2_2 = L2_2.play_loop
            L4_2 = "4"
            L2_2(L3_2, L4_2)
          else
            L2_2 = A0_2.skeletons
            L2_2 = L2_2.right
            L3_2 = L2_2
            L2_2 = L2_2.play
            L4_2 = "3"
            
            function L5_2()
              local L0_3, L1_3, L2_3
              L0_3 = A0_2.skeletons
              L0_3 = L0_3.right
              L1_3 = L0_3
              L0_3 = L0_3.play_loop
              L2_3 = "4"
              L0_3(L1_3, L2_3)
            end
            
            L2_2(L3_2, L4_2, L5_2)
            L2_2 = A0_2.skeletons
            L2_2 = L2_2.left
            L3_2 = L2_2
            L2_2 = L2_2.play
            L4_2 = "3"
            
            function L5_2()
              local L0_3, L1_3, L2_3
              L0_3 = A0_2.skeletons
              L0_3 = L0_3.left
              L1_3 = L0_3
              L0_3 = L0_3.play_loop
              L2_3 = "4"
              L0_3(L1_3, L2_3)
            end
            
            L2_2(L3_2, L4_2, L5_2)
          end
        end
      end
    end
  end
end

L12_1.update_animation_state = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "right"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.createWidget
  L5_2 = "ItemWidget"
  L6_2 = "nx_item_79x69"
  L7_2 = MyGUI
  L7_2 = L7_2.IntCoord
  L8_2 = L2_2.width
  L8_2 = L8_2 / 2
  L8_2 = L8_2 - 40
  L9_2 = L2_2.height
  L9_2 = L9_2 / 2
  L9_2 = L9_2 - 35
  L10_2 = 80
  L11_2 = 70
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = MyGUI
  L8_2 = L8_2.Align
  L8_2 = L8_2()
  L9_2 = ""
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = L3_2
  L4_2 = L3_2.setUserString
  L6_2 = "drop_to"
  L7_2 = "heroes"
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L9_1.fill_layout
  L5_2 = L3_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = L10_1.drop_widget
  L5_2 = L3_2
  L6_2 = L8_1.current_scene
  L4_2(L5_2, L6_2)
end

L12_1.animate_reward = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = 2
  return L1_2
end

L12_1.get_hero_scale = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "resource_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = tostring
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.converter_stone
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L12_1.update_choose_modal = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "prev"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.changes
  L2_2 = 1 < L2_2
  L1_2.stateSelected = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "next"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.can_add_more_quantum
  L2_2 = L2_2(L3_2)
  L1_2.stateSelected = L2_2
  L1_2 = L1_1.action_settings
  L1_2 = L1_2.quantum_converter_stone_count
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.quantum_converter_stone_out
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.converter_stone
  L4_2 = A0_2.changes
  L5_2 = L1_1.action_settings
  L5_2 = L5_2.quantum_converter_stone_price
  L4_2 = L4_2 * L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "convert_btn"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["quantum_converter.convert.btn"]
  L9_2 = A0_2.changes
  L9_2 = L1_2 * L9_2
  L7_2.count_quantum = L9_2
  if L3_2 >= L4_2 then
    L9_2 = "#ffffff"
    if L9_2 then
      goto lbl_48
    end
  end
  L9_2 = "#ff2400"
  ::lbl_48::
  L7_2.colour = L9_2
  L7_2.count_stone = L4_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "resource_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = tostring
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "stone_lbl_l"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = "- "
  L7_2 = A0_2.changes
  L7_2 = L1_2 * L7_2
  L6_2 = L6_2 .. L7_2
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "stone_lbl_r"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = "+ "
  L7_2 = A0_2.changes
  L7_2 = L2_2 * L7_2
  L6_2 = L6_2 .. L7_2
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "tag_l"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = images
  L6_2 = L6_2.icons
  L6_2 = L6_2.tags
  L7_2 = A0_2.tag
  L6_2 = L6_2[L7_2]
  L5_2.image = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "tag_r"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = images
  L6_2 = L6_2.icons
  L6_2 = L6_2.tags
  L7_2 = A0_2.tag
  L6_2 = L6_2[L7_2]
  L5_2.image = L6_2
end

L12_1.update_convert_modal = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = {}
  end
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.quantum_converter
  L4_2 = L3_2.hero_info
  L4_2 = L4_2.changes
  L6_2 = L3_2
  L5_2 = L3_2.get_actual_reward
  L5_2, L6_2 = L5_2(L6_2)
  L7_2 = L1_1.action_settings
  L7_2 = L7_2.quantum_converter_stone_count
  L8_2 = L1_1.action_settings
  L8_2 = L8_2.quantum_converter_stone_out
  L9_2 = L2_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.converter_stone
  L10_2 = math
  L10_2 = L10_2.min
  L11_2 = L3_2.state
  L11_2 = L11_2.replace_count
  L11_2 = L11_2 + 1
  L12_2 = L1_1.quantum_converter_prices
  L12_2 = L12_2.by_level
  L12_2 = #L12_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L1_1.quantum_converter_prices
  L11_2 = L11_2.by_level
  L11_2 = L11_2[L10_2]
  L11_2 = L11_2.gems
  L11_2 = L4_2 * L11_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "resource_label"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = tostring
  L14_2 = L9_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "stone_lbl_l"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = "- "
  L14_2 = L7_2 * L4_2
  L13_2 = L13_2 .. L14_2
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "stone_lbl_r"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = "+ "
  L14_2 = L8_2 * L4_2
  L13_2 = L13_2 .. L14_2
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "tag_l"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = images
  L13_2 = L13_2.icons
  L13_2 = L13_2.tags
  L14_2 = L3_2.hero_info
  L14_2 = L14_2.hero_tag
  L13_2 = L13_2[L14_2]
  L12_2.image = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "tag_r"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = images
  L13_2 = L13_2.icons
  L13_2 = L13_2.tags
  L14_2 = L3_2.hero_info
  L14_2 = L14_2.hero_tag
  L13_2 = L13_2[L14_2]
  L12_2.image = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "reroll_btn"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["quantum_converter.take.reroll_btn"]
  L16_2 = L2_1.instance
  L16_2 = L16_2.model
  L16_2 = L16_2.user
  L16_2 = L16_2.resources
  L16_2 = L16_2.gems
  if L11_2 <= L16_2 then
    L16_2 = "#ffffff"
    if L16_2 then
      goto lbl_99
    end
  end
  L16_2 = "#ff2400"
  ::lbl_99::
  L14_2.colour = L16_2
  L14_2.count = L11_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "caption"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["quantum_converter.take.caption"]
  L16_2 = L3_1.get_hero_name
  L17_2 = L5_2
  L16_2 = L16_2(L17_2)
  L14_2.hero_name = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = L2_2.reroll
  if not L12_2 then
    L13_2 = A0_2
    L12_2 = A0_2.load_hero
    L14_2 = "left"
    L15_2 = L3_2.hero_info
    L15_2 = L15_2.hero_id
    L16_2 = true
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
  L13_2 = A0_2
  L12_2 = A0_2.load_hero
  L14_2 = "right"
  L15_2 = L5_2
  L12_2(L13_2, L14_2, L15_2)
end

L12_1.update_take_modal = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  A0_2.state = A1_2
  L5_2 = A0_2
  L4_2 = A0_2.load_animation_state
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.state
  L4_2 = L4_2 ~= "choose"
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "stone_text_l"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "stone_text_r"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "tag_l"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "tag_r"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "cancel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.state
  L6_2 = L6_2 == "convert"
  L5_2.visible = L6_2
  if A1_2 == "convert" then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "caption"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["quantum_converter.convert.caption"]
    L9_2 = L3_1.get_hero_name
    L10_2 = A0_2.hero_id
    L9_2 = L9_2(L10_2)
    L7_2.hero_name = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "choose_btn"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "convert"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "take"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L6_2 = A0_2
    L5_2 = A0_2.load_hero
    L7_2 = "left"
    L8_2 = A0_2.hero_id
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A0_2
    L5_2 = A0_2.unload_hero
    L7_2 = "right"
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.update_convert_modal
    L5_2(L6_2)
  elseif A1_2 == "choose" then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "caption"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["quantum_converter.choose.caption"]
    L5_2.caption = L6_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "choose_btn"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "convert"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "take"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L6_2 = A0_2
    L5_2 = A0_2.unload_hero
    L7_2 = "left"
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.unload_hero
    L7_2 = "right"
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.update_choose_modal
    L5_2(L6_2)
  elseif A1_2 == "take" then
    L5_2 = ui_event_sound
    L6_2 = "snd_karma_ability_2"
    L5_2(L6_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "choose_btn"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "convert"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "take"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L6_2 = A0_2
    L5_2 = A0_2.update_take_modal
    L7_2 = L3_2
    L5_2(L6_2, L7_2)
  end
end

L12_1.set_state = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.choose_hero
  L1_2(L2_2)
end

L12_1.on_choose_btn_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.state
  if L2_2 ~= "choose" then
    L2_2 = A0_2.state
    if L2_2 ~= "convert" then
      goto lbl_9
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.choose_hero
  L2_2(L3_2)
  ::lbl_9::
end

L12_1.on_left_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "window.offers_shop.offers_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = "converter_pack"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L12_1.on_add_currency_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "window.offers_shop.offers_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = "converter_pack"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L12_1.on_resource_panel_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.state
  if L2_2 == "convert" then
    L2_2 = require
    L3_2 = "window.actions.quantum_converter.quantum_converter_info"
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.hero_id
    L4_2 = A0_2.tag
    L5_2 = A0_2.changes
    L6_2 = L1_1.action_settings
    L6_2 = L6_2.quantum_converter_stone_out
    L5_2 = L5_2 * L6_2
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  else
    L2_2 = A0_2.state
    if L2_2 == "take" then
      L2_2 = L2_1.instance
      L2_2 = L2_2.model
      L2_2 = L2_2.quantum_converter
      L3_2 = require
      L4_2 = "window.actions.quantum_converter.quantum_converter_info"
      L3_2 = L3_2(L4_2)
      L4_2 = L2_2.hero_info
      L4_2 = L4_2.hero_id
      L5_2 = L2_2.hero_info
      L5_2 = L5_2.hero_tag
      L6_2 = L2_2.hero_info
      L6_2 = L6_2.changes
      L7_2 = L1_1.action_settings
      L7_2 = L7_2.quantum_converter_stone_out
      L6_2 = L6_2 * L7_2
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L5_2 = L3_2
      L4_2 = L3_2.show
      L4_2(L5_2)
    end
  end
end

L12_1.on_right_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  if L1_2 == "convert" then
    L2_2 = A0_2
    L1_2 = A0_2.reset
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.set_state
    L3_2 = "choose"
    L1_2(L2_2, L3_2)
  end
end

L12_1.on_cancel_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = require
    L1_3 = "window.actions.quantum_converter.quantum_converter_heroes"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = L0_3.selected_id
      A0_2.hero_id = L1_3
      L1_3 = L2_1.instance
      L1_3 = L1_3.model
      L1_3 = L1_3.heroes
      L2_3 = A0_2.hero_id
      L1_3 = L1_3[L2_3]
      L3_3 = L1_3
      L2_3 = L1_3.get_stone_item_def
      L2_3 = L2_3(L3_3)
      L2_3 = L2_3.id
      A0_2.stone_id = L2_3
      A0_2.changes = 1
      L2_3 = L0_3.active_filter
      L2_3 = L2_3.tag
      A0_2.tag = L2_3
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.set_state
      L4_3 = "convert"
      L2_3(L3_3, L4_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L12_1.choose_hero = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.can_add_more_quantum
  L2_2, L3_2 = L2_2(L3_2)
  if L2_2 then
    L4_2 = A0_2.changes
    L4_2 = L4_2 + 1
    A0_2.changes = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.update_window
    L4_2(L5_2)
  elseif L3_2 == "not_enough" then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["quantum_converter.popup.quantum_limit"]
    L10_2 = L1_1.action_settings
    L10_2 = L10_2.quantum_converter_stone_count_max
    L8_2.count = L10_2
    L8_2[1] = L9_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  elseif L3_2 == "max_limit" then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["quantum_converter.popup.quantum_max"]
    L10_2 = L1_1.action_settings
    L10_2 = L10_2.quantum_converter_stone_count
    L8_2.count = L10_2
    L8_2[1] = L9_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end
end

L12_1.on_next_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "prev"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.changes
    if L2_2 < 1 then
      L2_2 = log
      L2_2 = L2_2.error
      L3_2 = "["
      L4_2 = A0_2.name
      L5_2 = "] error try to reduce changes, changes now = "
      L3_2 = L3_2 .. L4_2 .. L5_2
      L4_2 = A0_2.changes
      L2_2(L3_2, L4_2)
    end
    L2_2 = math
    L2_2 = L2_2.max
    L3_2 = A0_2.changes
    L3_2 = L3_2 - 1
    L4_2 = 1
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.changes = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_window
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["quantum_converter.popup.quantum_min"]
    L8_2 = L1_1.action_settings
    L8_2 = L8_2.quantum_converter_stone_count
    L6_2.count = L8_2
    L6_2[1] = L7_2
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  end
end

L12_1.on_prev_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.is_online
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["network.error.offline"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.converter_stone
  L3_2 = A0_2.changes
  L4_2 = L1_1.action_settings
  L4_2 = L4_2.quantum_converter_stone_price
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2.changes
  if L4_2 < 0 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "["
    L6_2 = A0_2.name
    L7_2 = "] failed generate, amount = "
    L5_2 = L5_2 .. L6_2 .. L7_2
    L6_2 = A0_2.changes
    L4_2(L5_2, L6_2)
  end
  if L2_2 >= L3_2 then
    L4_2 = L4_1.quantum_converter_generate
    L5_2 = {}
    L6_2 = A0_2.hero_id
    L5_2.hero_id = L6_2
    L6_2 = A0_2.tag
    L5_2.tag = L6_2
    L6_2 = A0_2.changes
    L5_2.changes = L6_2
    L4_2 = L4_2(L5_2)
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.execute
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = application
      L5_2 = L5_2.stat
      L6_2 = L5_2
      L5_2 = L5_2.spent
      L7_2 = {}
      L8_2 = L13_1
      L7_2.mechanics = L8_2
      L7_2.currency = "converter_stone"
      L7_2.amount = L3_2
      L8_2 = L2_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.user
      L8_2 = L8_2.resources
      L8_2 = L8_2.converter_stone
      L7_2.value = L8_2
      L5_2(L6_2, L7_2)
      L5_2 = application
      L5_2 = L5_2.stat
      L6_2 = L5_2
      L5_2 = L5_2.spent
      L7_2 = {}
      L8_2 = L13_1
      L7_2.mechanics = L8_2
      L7_2.currency = "items"
      L7_2.currency_sub_type = "soul_stone"
      L8_2 = A0_2.stone_id
      L7_2.item_id = L8_2
      L8_2 = A0_2.changes
      L9_2 = L1_1.action_settings
      L9_2 = L9_2.quantum_converter_stone_count
      L8_2 = L8_2 * L9_2
      L7_2.amount = L8_2
      L5_2(L6_2, L7_2)
      L5_2 = L2_1.instance
      L6_2 = L5_2
      L5_2 = L5_2.force_commit
      L7_2 = false
      L5_2(L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.set_state
      L7_2 = "take"
      L5_2(L6_2, L7_2)
    end
  else
    L4_2 = L5_1.need_more_converter_stone
    L5_2 = {}
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["actions.need_more_converter_stone"]
    L7_2.count = L3_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.text = L6_2
    L4_2(L5_2)
  end
end

L12_1.on_convert_btn_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.quantum_converter
  L3_2 = L1_2
  L2_2 = L1_2.get_actual_reward
  L2_2, L3_2 = L2_2(L3_2)
  if L3_2 < 0 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "["
    L6_2 = A0_2.name
    L7_2 = "] failed take, amount = "
    L5_2 = L5_2 .. L6_2 .. L7_2
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  if L2_2 then
    L4_2 = L4_1.quantum_converter_take
    L5_2 = {}
    L4_2 = L4_2(L5_2)
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.execute
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = L3_1.stat_rewards
      L6_2 = L4_2.rewards
      L7_2 = L13_1
      L5_2(L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.animate_reward
      L7_2 = L1_1.units
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L2_2]
      L7_2 = L7_2.soul_stone_id
      L5_2(L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.reset
      L5_2(L6_2)
      L6_2 = A0_2
      L5_2 = A0_2.set_state
      L7_2 = "choose"
      L5_2(L6_2, L7_2)
    end
  end
end

L12_1.on_take_btn_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.is_online
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["network.error.offline"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.quantum_converter
  L4_2 = L2_2
  L3_2 = L2_2.get_actual_reward
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = math
    L3_2 = L3_2.min
    L4_2 = L2_2.state
    L4_2 = L4_2.replace_count
    L4_2 = L4_2 + 1
    L5_2 = L1_1.quantum_converter_prices
    L5_2 = L5_2.by_level
    L5_2 = #L5_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_2.hero_info
    L4_2 = L4_2.changes
    L5_2 = L1_1.quantum_converter_prices
    L5_2 = L5_2.by_level
    L5_2 = L5_2[L3_2]
    L5_2 = L5_2.gems
    L4_2 = L4_2 * L5_2
    if L4_2 < 0 then
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "["
      L7_2 = A0_2.name
      L8_2 = "] failed replace, amount = "
      L6_2 = L6_2 .. L7_2 .. L8_2
      L7_2 = L2_2.hero_info
      L7_2 = L7_2.changes
      L5_2(L6_2, L7_2)
    end
    L5_2 = L2_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L5_2 = L5_2.gems
    if L4_2 <= L5_2 then
      L5_2 = L4_1.quantum_converter_replace
      L6_2 = {}
      L5_2 = L5_2(L6_2)
      L6_2 = L2_1.instance
      L7_2 = L6_2
      L6_2 = L6_2.execute
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L6_2 = {}
        L7_2 = L13_1
        L6_2.mechanics = L7_2
        L6_2.k1 = "rollback"
        L7_2 = application
        L7_2 = L7_2.stat
        L8_2 = L7_2
        L7_2 = L7_2.spent
        L9_2 = {}
        L9_2.mechanics = L6_2
        L9_2.currency = "gems"
        L9_2.amount = L4_2
        L10_2 = L2_1.instance
        L10_2 = L10_2.model
        L10_2 = L10_2.user
        L10_2 = L10_2.resources
        L10_2 = L10_2.gems
        L9_2.value = L10_2
        L7_2(L8_2, L9_2)
        L7_2 = L2_1.instance
        L8_2 = L7_2
        L7_2 = L7_2.force_commit
        L9_2 = false
        L7_2(L8_2, L9_2)
        L8_2 = A0_2
        L7_2 = A0_2.set_state
        L9_2 = "take"
        L10_2 = {}
        L10_2.reroll = true
        L7_2(L8_2, L9_2, L10_2)
      end
    else
      L5_2 = L5_1.need_more_gems
      L6_2 = {}
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["quantum_converter.alert.caption"]
      L8_2.count = L4_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L6_2.text = L7_2
      L5_2(L6_2)
    end
  end
end

L12_1.on_reroll_btn_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L6_2 = "heroes_info.filter_tag_"
  L7_2 = A0_2.tag
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.on_tag_l_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L6_2 = "heroes_info.filter_tag_"
  L7_2 = A0_2.tag
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.on_tag_r_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.state
  if L2_2 == "convert" then
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["quantum_converter.popup.spent"]
    L8_2 = L1_1.action_settings
    L8_2 = L8_2.quantum_converter_stone_count
    L9_2 = A0_2.changes
    L8_2 = L8_2 * L9_2
    L6_2.count = L8_2
    L8_2 = L3_1.get_hero_name
    L9_2 = A0_2.hero_id
    L8_2 = L8_2(L9_2)
    L6_2.hero_name = L8_2
    L6_2[1] = L7_2
    L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  end
end

L12_1.on_stone_text_l_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.state
  if L2_2 == "convert" then
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["quantum_converter.popup.take"]
    L8_2 = L1_1.action_settings
    L8_2 = L8_2.quantum_converter_stone_out
    L9_2 = A0_2.changes
    L8_2 = L8_2 * L9_2
    L6_2.count = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L6_2 = " "
    L7_2 = TRSTR
    L8_2 = "icon_"
    L9_2 = A0_2.tag
    L8_2 = L8_2 .. L9_2
    L7_2 = L7_2[L8_2]
    L5_2 = L5_2 .. L6_2 .. L7_2
    L2_2(L3_2, L4_2, L5_2)
  end
end

L12_1.on_stone_text_r_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  if L1_2 == "take" then
    L2_2 = A0_2
    L1_2 = A0_2.update_take_modal
    L1_2(L2_2)
  else
    L1_2 = A0_2.state
    if L1_2 == "convert" then
      L2_2 = A0_2
      L1_2 = A0_2.update_convert_modal
      L1_2(L2_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2.update_choose_modal
      L1_2(L2_2)
    end
  end
end

L12_1.update_window = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.popup
  if L3_2 then
    L3_2 = A0_2.popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L12_1.show_popup = L18_1

function L18_1(A0_2)
  local L1_2
  A0_2.changes = 0
  A0_2.hero_id = nil
  A0_2.stone_id = nil
  A0_2.tag = ""
end

L12_1.reset = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = application
  L1_2 = L1_2.is_online
  if L1_2 then
    L1_2 = application
    L2_2 = L1_2
    L1_2 = L1_2.is_online
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = false
      return L1_2
    end
  end
  L1_2 = true
  return L1_2
end

L12_1.check_online = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.check_online
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.is_online
  if L2_2 then
    L2_2 = A0_2.is_online
    if L2_2 == L1_2 then
      return
    end
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "["
  L4_2 = A0_2.name
  L5_2 = "] change network state: "
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  A0_2.is_online = L1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "convert_btn"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = L1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reroll_btn"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = L1_2
end

L12_1.update_network_state = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = nx
  L2_2 = L2_2.DelayedContainer
  if L2_2 then
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A0_2.delayed_containers
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._loaded_animations
    if not L2_2 then
      A0_2._delay_loaded = true
      L2_2 = Sandbox
      L2_2 = L2_2.LuaThread
      
      function L3_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L0_3 = L0_1.pause
        L1_3 = 0.2
        L0_3(L1_3)
        L0_3 = ipairs
        L1_3 = A0_2.delayed_containers
        L0_3, L1_3, L2_3 = L0_3(L1_3)
        for L3_3, L4_3 in L0_3, L1_3, L2_3 do
          while true do
            L6_3 = L4_3
            L5_3 = L4_3.IsBusy
            L5_3 = L5_3(L6_3)
            if not L5_3 then
              break
            end
            L5_3 = L0_1.pause
            L6_3 = 0.2
            L5_3(L6_3)
          end
        end
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_loaded_complete
        L0_3(L1_3)
        A0_2._delay_loaded = nil
        A0_2._loaded_animations = nil
      end
      
      L2_2 = L2_2(L3_2)
      A0_2._loaded_animations = L2_2
      L2_2 = A0_2.thread
      L3_2 = L2_2
      L2_2 = L2_2.AddThread
      L4_2 = A0_2._loaded_animations
      L2_2(L3_2, L4_2)
    end
  end
end

L12_1.wait_load_animations = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  A0_2.delayed_containers = L1_2
  L1_2 = A0_2.old_flags
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_animation_state
    L3_2 = A0_2.old_flags
    L1_2(L2_2, L3_2)
  end
  L1_2 = pairs
  L2_2 = A0_2.attached_anim_containers
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.skeletons
    L6_2 = L6_2[L4_2]
    L6_2 = L6_2.object
    L7_2 = L6_2
    L6_2 = L6_2.SetAttachement
    L8_2 = L17_1[L4_2]
    L8_2 = L8_2.slot
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
  end
  L1_2 = {}
  A0_2.attached_anim_containers = L1_2
end

L12_1.on_loaded_complete = L18_1
return L12_1
