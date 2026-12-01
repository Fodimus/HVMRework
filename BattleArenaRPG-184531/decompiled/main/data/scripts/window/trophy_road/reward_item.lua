local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rewards_fill"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.anim.icon"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.def = A2_2
  L3_2 = A2_2.rating_target
  A0_2.rating_target = L3_2
  A0_2.window = A1_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.trophy_road_rewards
  L5_2 = L3_2
  L4_2 = L3_2.get
  L6_2 = A2_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.get_arena
  L5_2 = L5_2(L6_2)
  A0_2.arena = L5_2
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/trophy_road/reward_item.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L5_1.create_widget = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L4_2 = A2_2.def
  L4_2 = L4_2.reward_extra
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "normal_reward"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "big_reward"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L4_2
  L5_2.visible = L7_2
  L6_2.visible = L4_2
  L7_2 = L6_2 or L7_2
  if not L4_2 or not L6_2 then
    L7_2 = L5_2
  end
  L8_2 = L1_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.trophy_road_rewards
  L10_2 = L8_2
  L9_2 = L8_2.get
  L11_2 = A2_2.def
  L11_2 = L11_2.id
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.is_complete
  L10_2 = L10_2(L11_2)
  L11_2 = A2_2.arena
  L12_2 = A2_2.window
  L12_2 = L12_2.last_arena_completed
  if L12_2 then
    L12_2 = A2_2.window
    L12_2 = L12_2.last_arena_completed
  end
  L12_2 = L11_2 <= L12_2 or L12_2
  L14_2 = L7_2
  L13_2 = L7_2.findWidget
  L15_2 = "area"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = L9_2
  L14_2 = L9_2.can_be_taken
  L14_2 = L14_2(L15_2)
  L13_2.visible = L14_2
  L14_2 = L13_2.visible
  if L14_2 and L12_2 then
    L14_2 = A2_2.def
    L14_2 = L14_2.reward_extra
    if not L14_2 then
      if not A3_2 then
        L13_2.visible = false
      else
        L15_2 = A0_2
        L14_2 = A0_2.set_disappear_anim
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
    end
  end
  L15_2 = L7_2
  L14_2 = L7_2.findWidget
  L16_2 = "reward_bg"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L7_2
  L15_2 = L7_2.findWidget
  L17_2 = "reward_button"
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L7_2
  L16_2 = L7_2.findWidget
  L18_2 = "reward_container"
  L16_2 = L16_2(L17_2, L18_2)
  L18_2 = L7_2
  L17_2 = L7_2.findWidget
  L19_2 = "tick"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = not L10_2
  L14_2.visible = L18_2
  L15_2.visible = L10_2
  L19_2 = L9_2
  L18_2 = L9_2.is_taken
  L18_2 = L18_2(L19_2)
  L17_2.visible = L18_2
  L19_2 = A0_2
  L18_2 = A0_2.setup_pulse_anim
  L20_2 = L16_2
  L21_2 = L10_2
  L22_2 = A2_2
  L18_2(L19_2, L20_2, L21_2, L22_2)
  L19_2 = L7_2
  L18_2 = L7_2.findWidget
  L20_2 = "progress_label"
  L18_2 = L18_2(L19_2, L20_2)
  if L4_2 then
    L19_2 = "#efd955"
    if L19_2 then
      goto lbl_93
    end
  end
  L19_2 = "#ffffff"
  ::lbl_93::
  L20_2 = L19_2
  L21_2 = A2_2.def
  L21_2 = L21_2.rating_target
  L22_2 = "#ffffff"
  L23_2 = TRSTR
  L23_2 = L23_2.icon_sword
  L20_2 = L20_2 .. L21_2 .. L22_2 .. L23_2
  L18_2.caption = L20_2
  L21_2 = L16_2
  L20_2 = L16_2.destroyAllChilds
  L20_2(L21_2)
  L20_2 = L2_1.fill_trophy_road_reward
  L21_2 = L16_2
  L22_2 = A2_2.def
  L23_2 = {}
  L23_2.is_extra = L4_2
  L25_2 = L9_2
  L24_2 = L9_2.is_taken
  L24_2 = L24_2(L25_2)
  L23_2.completed = L24_2
  L20_2(L21_2, L22_2, L23_2)
  L21_2 = L7_2
  L20_2 = L7_2.findWidget
  L22_2 = "descr_label"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L1_1.instance
  L21_2 = L21_2.model
  L21_2 = L21_2.trophy_road_rewards
  L22_2 = L21_2
  L21_2 = L21_2.get_next_show
  L23_2 = A2_2.window
  L23_2 = L23_2.max_rating
  L21_2 = L21_2(L22_2, L23_2)
  if L21_2 then
    L22_2 = L21_2.id
    L23_2 = A2_2.def
    L23_2 = L23_2.id
  end
  L22_2 = L22_2 == L23_2 or L22_2
  L20_2.visible = L22_2
  L22_2 = nil
  if L4_2 then
    L23_2 = A2_2.window
    L23_2 = L23_2.last_arena_completed
    if L23_2 then
      L23_2 = L11_2 - 1
      L24_2 = A2_2.window
      L24_2 = L24_2.last_arena_completed
    end
    L23_2 = L23_2 <= L24_2 or L23_2
    if L23_2 then
      L24_2 = TRSTR
      L24_2 = L24_2.league
      L25_2 = " "
      L26_2 = L11_2
      L27_2 = "\n"
      L28_2 = TRSTR
      L28_2 = L28_2["trophy_road.extra_completed"]
      L24_2 = L24_2 .. L25_2 .. L26_2 .. L27_2 .. L28_2
      if L24_2 then
        goto lbl_167
        L22_2 = L24_2 or L22_2
      end
    end
    L24_2 = TRSTR
    L24_2 = L24_2.league
    L25_2 = " "
    L26_2 = L11_2
    L22_2 = L24_2 .. L25_2 .. L26_2
    ::lbl_167::
    L20_2.caption = L22_2
    L25_2 = L7_2
    L24_2 = L7_2.findWidget
    L26_2 = "arena_img"
    L24_2 = L24_2(L25_2, L26_2)
    L26_2 = L24_2
    L25_2 = L24_2.findWidget
    L27_2 = "arena_lb"
    L25_2 = L25_2(L26_2, L27_2)
    L25_2.caption = L11_2
  else
    L23_2 = TRSTR
    L22_2 = L23_2["trophy_road.next_reward"]
    L20_2.caption = L22_2
  end
end

L5_1.update_widget = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.Clear
  L4_2(L5_2)
  if A2_2 then
    L4_2 = A1_2.Transform
    L4_2.Scale = 1
    L4_2 = A3_2.window
    L4_2 = L4_2.reward_icon_anims
    L5_2 = A3_2.def
    L5_2 = L5_2.id
    L6_2 = L4_1.pulse_widget
    L7_2 = A1_2
    L8_2 = nil
    L9_2 = 1.1
    L10_2 = 1.6
    L11_2 = nil
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2[L5_2] = L6_2
  else
    L4_2 = A3_2.window
    L4_2 = L4_2.reward_icon_anims
    L5_2 = A3_2.def
    L5_2 = L5_2.id
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L4_2 = A3_2.window
      L4_2 = L4_2.reward_icon_anims
      L5_2 = A3_2.def
      L5_2 = L5_2.id
      L4_2 = L4_2[L5_2]
      L5_2 = L4_2
      L4_2 = L4_2.Stop
      L4_2(L5_2)
      L4_2 = A3_2.window
      L4_2 = L4_2.reward_icon_anims
      L5_2 = A3_2.def
      L5_2 = L5_2.id
      L4_2[L5_2] = nil
    end
  end
end

L5_1.setup_pulse_anim = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.build_sequency
  L3_2 = {}
  L3_2.processor = nil
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerAlpha
  L8_2 = A1_2.Color
  L7_2 = L7_2(L8_2)
  L8_2 = A1_2.Color
  L8_2 = L8_2.Alpha
  L6_2.Begin = L8_2
  L6_2.End = 0.01
  L6_2[1] = L7_2
  L5_2[1] = L6_2
  L4_2.time = 1
  
  function L6_2()
    local L0_3, L1_3
    A1_2.visible = false
  end
  
  L4_2.on_end = L6_2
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

L5_1.set_disappear_anim = L6_1
return L5_1
