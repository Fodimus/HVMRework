local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.islands.islands_tower_modal"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L3_1
L6_1 = L6_1(L7_1)
L6_1.parent_visible = true
L6_1.name = "mine_upgrade_modal"

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/islands/mine_upgrade_window.layout"
  L2_2 = A1_2.mine
  L2_2 = L2_2.place_id
  A0_2.place_id = L2_2
  A0_2.enable = true
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_def
  L3_2 = L3_2(L4_2)
  A0_2.type_def = L3_2
  L4_2 = L3_2.type
  A0_2.type = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.get_level
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.levels
  L5_2 = L5_2[L4_2]
  A0_2.level_def = L5_2
  L5_2 = L3_2.levels
  L6_2 = L4_2 + 1
  L5_2 = L5_2[L6_2]
  A0_2.next_level_def = L5_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "mine_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = "mine_"
  L4_2 = A0_2.type
  L5_2 = ".nxa"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = L5_1.load_skeleton_animation
  L5_2 = {}
  L6_2 = "/images/scenes/islands/map/"
  L7_2 = L3_2
  L6_2 = L6_2 .. L7_2
  L5_2.skelet = L6_2
  L5_2.scale = 0.4
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2.controller
  L5_2(L6_2, L7_2)
  A0_2.skeleton = L4_2
  L5_2 = A0_2.skeleton
  L5_2 = L5_2.controller
  L6_2 = L5_2
  L5_2 = L5_2.StartAnimation
  L7_2 = "Idle"
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L6_2 = 32
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L4_2.transform
  L6_2.Translate = L5_2
  L7_2 = L1_2
  L6_2 = L1_2.AddObject
  L8_2 = L4_2.container
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.setup_up_anim
  L8_2 = L1_2
  L6_2(L7_2, L8_2)
  L2_2.object = L1_2
end

L6_1.setup_icon = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.load_skeleton_animation
  L3_2 = {}
  L3_2.skelet = "/images/animations/islands_upgrade.nxa"
  L3_2.scale = 0.4
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2.controller
  L3_2(L4_2, L5_2)
  A0_2.anim_skeleton = L2_2
  L3_2 = {}
  L4_2 = 36
  L5_2 = 18
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = L2_2.transform
  L4_2.Translate = L3_2
  L5_2 = A1_2
  L4_2 = A1_2.AddObject
  L6_2 = L2_2.container
  L4_2(L5_2, L6_2)
  L4_2 = L2_2.container
  L4_2.Visible = false
end

L6_1.setup_up_anim = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.next_level_def
  if L1_2 then
    L1_2 = math
    L1_2 = L1_2.ceil
    L2_2 = A0_2.next_level_def
    L2_2 = L2_2.rate
    L2_2 = L2_2 * 100
    L3_2 = A0_2.type_def
    L3_2 = L3_2.levels
    L3_2 = L3_2[1]
    L3_2 = L3_2.rate
    L2_2 = L2_2 / L3_2
    L1_2 = L1_2(L2_2)
    L2_2 = "%"
    L1_2 = L1_2 .. L2_2
    L2_2 = {}
    L3_2 = A0_2.next_level_def
    L3_2 = L3_2.level
    L2_2.level = L3_2
    L2_2.res = L1_2
    return L2_2
  else
    L1_2 = nil
    return L1_2
  end
end

L6_1.get_next_level_def = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.next_level_def
  if not L1_2 then
    L1_2 = L6_1.baseclass
    L1_2 = L1_2.check_upgade_enable
    L2_2 = A0_2
    L1_2(L2_2)
    return
  end
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.islands
  L3_2 = L2_2
  L2_2 = L2_2.get_level_def
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.next_level_def
  L3_2 = L3_2.level
  L4_2 = L2_2.mine_level
  if L3_2 > L4_2 then
    A0_2.enable = false
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["islands.mine_building.tower_require"]
    L6_2 = L2_2.level
    L6_2 = L6_2 + 1
    L4_2.level = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    A0_2.reason = L3_2
    return
  end
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.check_upgade_enable
  L4_2 = A0_2
  L3_2(L4_2)
end

L6_1.check_upgade_enable = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.level_def
  L1_2 = L1_2.level
  L2_2 = {}
  L3_2 = "level"
  L4_2 = "res"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "header"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["islands.mine_upgrade.header"]
  L7_2 = TRSTR
  L8_2 = "islands.mine_"
  L9_2 = A0_2.type
  L10_2 = ".name"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2 = L7_2[L8_2]
  L5_2.name = L7_2
  L5_2.level = L1_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = A0_2.level_def
  L4_2 = L4_2.rate
  L4_2 = L4_2 * 100
  L5_2 = A0_2.type_def
  L5_2 = L5_2.levels
  L5_2 = L5_2[1]
  L5_2 = L5_2.rate
  L4_2 = L4_2 / L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = "%"
  L3_2 = L3_2 .. L4_2
  L4_2 = {}
  L4_2.level = L1_2
  L4_2.res = L3_2
  L6_2 = A0_2
  L5_2 = A0_2.get_next_level_def
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_value
  L8_2 = L2_2
  L9_2 = L4_2
  L10_2 = L5_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L6_1.setup_info_panel = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = A0_2.place_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L6_1.get_model = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.enable
  if not L2_2 then
    L2_2 = A0_2.popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = A0_2.reason
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = A0_2.next_level_def
    if not L2_2 then
      return
    end
    L2_2 = ui_event_sound
    L3_2 = "snd_positive_aura_1"
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
      L0_3 = L2_1.upgrade_mine
      L1_3 = {}
      L2_3 = A0_2.place_id
      L1_3.place_id = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L1_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.execute
      L3_3 = L0_3
      L4_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3)
      if L1_3 then
        A0_2.upgrade = true
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.get_model
        L1_3 = L1_3(L2_3)
        L3_3 = L1_3
        L2_3 = L1_3.get_def
        L2_3 = L2_3(L3_3)
        L3_3 = L2_3.levels
        L5_3 = L1_3
        L4_3 = L1_3.get_level
        L4_3 = L4_3(L5_3)
        L3_3 = L3_3[L4_3]
        A0_2.level_def = L3_3
        L3_3 = L2_3.levels
        L5_3 = L1_3
        L4_3 = L1_3.get_level
        L4_3 = L4_3(L5_3)
        L4_3 = L4_3 + 1
        L3_3 = L3_3[L4_3]
        A0_2.next_level_def = L3_3
        L3_3 = ipairs
        L4_3 = L0_3.spent_resource
        L3_3, L4_3, L5_3 = L3_3(L4_3)
        for L6_3, L7_3 in L3_3, L4_3, L5_3 do
          L8_3 = application
          L8_3 = L8_3.stat
          L9_3 = L8_3
          L8_3 = L8_3.spent
          L10_3 = {}
          L11_3 = L4_1.currency
          L11_3 = L11_3._tostring
          L12_3 = L7_3.currency
          L11_3 = L11_3[L12_3]
          L10_3.currency = L11_3
          L11_3 = L7_3.amount
          L10_3.amount = L11_3
          L11_3 = {}
          L12_3 = "mine_upgrade"
          L13_3 = A0_2.type
          L11_3.k1 = L13_3
          L14_3 = L1_3
          L13_3 = L1_3.get_level
          L13_3 = L13_3(L14_3)
          L11_3.k2 = L13_3
          L13_3 = L1_1.instance
          L13_3 = L13_3.model
          L13_3 = L13_3.islands
          L14_3 = L13_3
          L13_3 = L13_3.get_level
          L13_3 = L13_3(L14_3)
          L11_3.k3 = L13_3
          L11_3[1] = L12_3
          L10_3.mechanics = L11_3
          L11_3 = L1_1.instance
          L11_3 = L11_3.model
          L11_3 = L11_3.user
          L11_3 = L11_3.resources
          L12_3 = L4_1.currency
          L12_3 = L12_3._tostring
          L13_3 = L7_3.currency
          L12_3 = L12_3[L13_3]
          L11_3 = L11_3[L12_3]
          L10_3.value = L11_3
          L8_3(L9_3, L10_3)
        end
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.setup_info_panel
        L3_3(L4_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.setup_price_panel
        L3_3(L4_3)
        L3_3 = A0_2.anim_skeleton
        if L3_3 then
          L3_3 = A0_2.anim_skeleton
          L3_3 = L3_3.container
          L3_3.Visible = true
          L3_3 = A0_2.anim_skeleton
          L3_3 = L3_3.controller
          L4_3 = L3_3
          L3_3 = L3_3.StartAnimation
          L5_3 = "Start"
          L6_3 = 1
          L3_3(L4_3, L5_3, L6_3)
        end
      end
    end
    
    L2_2(L3_2, L4_2)
  end
end

L6_1.on_upgrade_button_MouseButtonClick = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.level_def
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.islands.change_mine_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A0_2.type
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L6_2 = A0_2.place_id
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
end

L6_1.on_change_mine_button_MouseButtonClick = L7_1
return L6_1
