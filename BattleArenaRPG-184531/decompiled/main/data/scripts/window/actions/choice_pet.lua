local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.iap"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.vip.vip_shop_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.commands"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.time"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.rewards_fill"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.item_cell"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.season_battle.reward_popup"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.notification_popup"
L16_1 = L16_1(L17_1)
L17_1 = L1_1.class
L18_1 = L2_1
L17_1 = L17_1(L18_1)
L17_1.name = "choice_pet_wnd"
L17_1.parent_visible = true

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/choice_pet.layout"
  A0_2._time = 0
  A0_2.stone_id = A1_2
  L2_2 = {}
  A0_2._pets = L2_2
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_action
  L1_2 = L1_2(L2_2)
  if L1_2 then
    A0_2._idx = 1
    L1_2 = L3_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = L3_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.actions
    L2_2 = L2_2.choice_pet
    L3_2 = L2_2
    L2_2 = L2_2.get_reward_data
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2._pets = L2_2
    L2_2 = A0_2.stone_id
    if L2_2 then
      L2_2 = ipairs
      L3_2 = A0_2._pets
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = L6_2.stone_id
        L8_2 = A0_2.stone_id
        if L7_2 == L8_2 then
          A0_2._idx = L5_2
          break
        end
      end
    end
    L2_2 = L15_1
    L3_2 = A0_2.root
    L4_2 = "choice_pet"
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.popup = L2_2
    L2_2 = L16_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/baloon_title.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.item_popup = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.setup_dots
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.setup_current_pet
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_data
    L2_2(L3_2)
  end
end

L17_1.on_show = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 < L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.check_action
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = A0_2.lock_close
      if not L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.close
        L2_2(L3_2)
      end
    end
  end
end

L17_1.update = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.choice_pet
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.end_at
  if L3_2 then
    L3_2 = L2_2.end_at
    L3_2 = L2_2.end_at
    L3_2 = L1_2 < L3_2 and L3_2
  end
  if L3_2 and 0 < L3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "timer"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L12_1.timediff_tostring
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
    L4_2 = true
    return L4_2
  else
    L4_2 = false
    return L4_2
  end
end

L17_1.check_action = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._pets
  L2_2 = A0_2._idx
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = L0_1
    L3_2 = L2_2
    L2_2 = L2_2.get_pet_with_stone
    L4_2 = L1_2.stone_id
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = {}
    L3_2.pet_def = L2_2
    L4_2 = L1_2.benefit
    L3_2.benefit = L4_2
    L4_2 = L1_2.stone_id
    L3_2.stone_id = L4_2
    L4_2 = L1_2.stone_amount
    L3_2.stone_amount = L4_2
    L4_2 = L1_2.fragment_amount
    L3_2.fragment_amount = L4_2
    L4_2 = L0_1.donate
    L4_2 = L4_2.by_id
    L5_2 = L1_2.donate_id
    L4_2 = L4_2[L5_2]
    L3_2.donate_def = L4_2
    L4_2 = L1_2.gems_amount
    L3_2.gems_amount = L4_2
    A0_2.data = L3_2
  end
end

L17_1.setup_current_pet = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_pet
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_rewards
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_dots
  L1_2(L2_2)
end

L17_1.update_data = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.data
  if not L1_2 then
    return
  end
  L1_2 = A0_2.data
  L1_2 = L1_2.benefit
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "x_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = "x"
  L4_2 = L1_2
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "benefit"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["newbie_offer.benefit"]
  L6_2 = L1_2 * 100
  L4_2.count = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L5_1.get_pet_name
  L4_2 = A0_2.data
  L4_2 = L4_2.pet_def
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.load_back_animation
  L2_2(L3_2)
  L2_2 = A0_2.back_skeleton
  if L2_2 then
    L2_2 = A0_2.back_skeleton
    L2_2 = L2_2.object
    L3_2 = L2_2
    L2_2 = L2_2.RemoveAttachement
    L4_2 = "Hero1"
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.hero_skeleton
    if L2_2 then
      L2_2 = A0_2.hero_skeleton
      L2_2 = L2_2.controller
      if L2_2 then
        L2_2 = A0_2.hero_skeleton
        L3_2 = L2_2
        L2_2 = L2_2.stop_last_sound
        L2_2(L3_2)
        L2_2 = A0_2.hero_skeleton
        L2_2 = L2_2.controller
        L3_2 = L2_2
        L2_2 = L2_2.Clear
        L2_2(L3_2)
        L2_2 = A0_2.hero_skeleton
        L2_2.controller = nil
      end
    end
    L2_2 = L4_1.load_skeleton_animation
    L3_2 = {}
    L4_2 = A0_2.data
    L4_2 = L4_2.pet_def
    L4_2 = L4_2.skelet
    L3_2.skelet = L4_2
    L4_2 = L0_1
    L5_2 = L4_2
    L4_2 = L4_2.get_animations_info
    L6_2 = A0_2.data
    L6_2 = L6_2.pet_def
    L6_2 = L6_2.skelet
    L4_2 = L4_2(L5_2, L6_2)
    L4_2 = L4_2.scale
    L4_2 = L4_2 * 3.5
    L3_2.scale = L4_2
    L3_2.shared = true
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = L2_2.controller
    L3_2(L4_2, L5_2)
    A0_2.hero_skeleton = L2_2
    L3_2 = L2_2.controller
    L4_2 = L3_2
    L3_2 = L3_2.StartAnimation
    L5_2 = "Idle"
    L6_2 = 0
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = L6_1.create_delayed_container
    L4_2 = {}
    L5_2 = {}
    L6_2 = 0
    L7_2 = -130
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.pos = L5_2
    L4_2.scale = 2
    L3_2 = L3_2(L4_2)
    L5_2 = L3_2
    L4_2 = L3_2.AddObject
    L6_2 = L2_2.container
    L4_2(L5_2, L6_2)
    L4_2 = A0_2._delay_loaded
    if L4_2 then
      A0_2.attached_unit = L3_2
    else
      L4_2 = A0_2.back_skeleton
      L4_2 = L4_2.object
      L5_2 = L4_2
      L4_2 = L4_2.SetAttachement
      L6_2 = "Hero1"
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "tap_hero"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonClick
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_pet_click
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_skills
  L2_2(L3_2)
end

L17_1.update_pet = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = assert
  L3_2 = L0_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.data
  L4_2 = L4_2.pet_def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.groups
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = #L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = {}
    L7_2.idx = L6_2
    L8_2 = L2_2[L6_2]
    L8_2 = L8_2.skill_id
    L7_2.id = L8_2
    L8_2 = L2_2[L6_2]
    L7_2.group = L8_2
    L8_2 = L2_2[L6_2]
    L8_2 = L8_2.icon
    L7_2.icon = L8_2
    L8_2 = L0_1.skills
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L7_2.def = L8_2
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L1_2
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
  end
  L3_2 = L6_1.setup_skill_panel
  L4_2 = L1_2
  L5_2 = {}
  L5_2.anim_off = true
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = A0_2.show_skill_popup
    if L2_3 then
      L2_3 = TRSTR
      L3_3 = "skill."
      L4_3 = A1_3.id
      L5_3 = ".name"
      L3_3 = L3_3 .. L4_3 .. L5_3
      L2_3 = L2_3[L3_3]
      L3_3 = TRSTR
      L4_3 = "skill."
      L5_3 = A1_3.id
      L6_3 = ".descr"
      L4_3 = L4_3 .. L5_3 .. L6_3
      L3_3 = L3_3[L4_3]
      L4_3 = "\n"
      L5_3 = TRSTR
      L5_3 = L5_3["pet.skill_popup.parameter"]
      L6_3 = " "
      L7_3 = TRSTR
      L8_3 = "ATTR_"
      L9_3 = A1_3.def
      L9_3 = L9_3.plus_attr
      L8_3 = L8_3 .. L9_3
      L7_3 = L7_3[L8_3]
      L3_3 = L3_3 .. L4_3 .. L5_3 .. L6_3 .. L7_3
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.show_skill_popup
      L6_3 = A0_3
      L7_3 = L2_3
      L8_3 = L3_3
      L4_3(L5_3, L6_3, L7_3, L8_3)
    end
  end
  
  L5_2.show_popup = L6_2
  L3_2(L4_2, L5_2)
end

L17_1.fill_skills = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.back_skeleton
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "anim_scene_w"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L6_1.create_delayed_container
    L3_2 = {}
    L4_2 = {}
    L5_2 = 100
    L6_2 = -130
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.pos = L4_2
    L3_2.scale = 1
    L2_2 = L2_2(L3_2)
    L4_2 = L2_2
    L3_2 = L2_2.GetTransformModificator
    L3_2 = L3_2(L4_2)
    L4_2 = Sandbox
    L4_2 = L4_2.Vector2f
    L5_2 = -40
    L6_2 = 200
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.Translate = L4_2
    L4_2 = L4_1.load_skeleton_animation
    L5_2 = {}
    L5_2.skelet = "/images/animations/quantum_converter.nxa#left"
    L5_2.scale = 0.43
    L6_2 = A0_2.thread
    L5_2.thread = L6_2
    L5_2.shared = true
    L4_2 = L4_2(L5_2)
    A0_2.back_skeleton = L4_2
    L6_2 = L2_2
    L5_2 = L2_2.AddObject
    L7_2 = L4_2.container
    L5_2(L6_2, L7_2)
    L1_2.object = L2_2
    L6_2 = A0_2
    L5_2 = A0_2.wait_load_animations
    L7_2 = L2_2
    L5_2(L6_2, L7_2)
  end
  L1_2 = A0_2.back_skeleton
  L2_2 = L1_2
  L1_2 = L1_2.play_loop
  L3_2 = "2"
  L1_2(L2_2, L3_2)
end

L17_1.load_back_animation = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.data
  if L1_2 then
    L1_2 = A0_2.hero_skeleton
    if L1_2 then
      L1_2 = A0_2.hero_skeleton
      L1_2 = L1_2.controller
      if L1_2 then
        L1_2 = A0_2.data
        L1_2 = L1_2.pet_def
        L2_2 = L1_2.tap_preview_anim
        if L2_2 == "" then
          L2_2 = "atk"
          if L2_2 then
            goto lbl_20
          end
        end
        L2_2 = L1_2.tap_preview_anim
        ::lbl_20::
        L3_2 = A0_2.hero_skeleton
        L3_2 = L3_2.controller
        L4_2 = L3_2
        L3_2 = L3_2.StartAnimation
        L5_2 = L2_2
        L6_2 = 1
        L3_2(L4_2, L5_2, L6_2)
        L3_2 = A0_2.hero_skeleton
        L3_2 = L3_2.controller
        L4_2 = L3_2
        L3_2 = L3_2.AddAnimation
        L5_2 = "Idle"
        L6_2 = 0
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

L17_1.on_pet_click = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.data
  if not L1_2 then
    return
  end
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.choice_pet
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "vip_points"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["vip_shop.base_gems_format"]
  L6_2 = A0_2.data
  L6_2 = L6_2.donate_def
  L6_2 = L6_2.vip_points
  if not L6_2 then
    L6_2 = A0_2.data
    L6_2 = L6_2.donate_def
    L6_2 = L6_2.gems
  end
  L4_2.points = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "buy"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = L7_1
  L4_2 = L3_2
  L3_2 = L3_2.get_localized_price
  L5_2 = A0_2.data
  L5_2 = L5_2.donate_def
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.caption = L3_2
  L3_2 = {}
  L4_2 = A0_2.data
  L4_2 = L4_2.pet_def
  L4_2 = L4_2.tags
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 ~= "doctor" then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = A0_2.tags_popup
  if not L5_2 then
    L5_2 = L16_1
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/common/baloon_title.layout"
    L9_2 = ""
    L10_2 = A0_2.root
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L6_2[1]
    L5_2 = L5_2(L6_2)
    A0_2.tags_popup = L5_2
  end
  L5_2 = L6_1.setup_tags_panel
  L6_2 = L3_2
  L5_2(L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "stone_reward"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.destroyAllChilds
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.setUserString
  L8_2 = "drop_to"
  L9_2 = "items"
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2
  L6_2 = L5_2.setUserString
  L8_2 = "dnt_destroy"
  L9_2 = "true"
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/items/soul_stone_reward.layout"
  L9_2 = ""
  L10_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L7_2 = L14_1.fill_layout
  L8_2 = L6_2
  L9_2 = {}
  L10_2 = A0_2.data
  L10_2 = L10_2.stone_id
  L9_2.id = L10_2
  L10_2 = L11_1.reward_type
  L10_2 = L10_2.item
  L9_2.type = L10_2
  L10_2 = A0_2.data
  L10_2 = L10_2.stone_amount
  L9_2.amount = L10_2
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.eventMouseButtonPressed
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = {}
    L1_3.color = "#ffffff"
    L2_3 = TRSTR
    L2_3 = L2_3.pet_soul_stone
    L1_3.title = L2_3
    L2_3 = TRSTR
    L2_3 = L2_3["pets.soul_stone.evolution.info"]
    L1_3.description = L2_3
    L2_3 = A0_2.popup
    L3_3 = L2_3
    L2_3 = L2_3.update_info
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_2.popup
    L2_3 = L2_3.root
    L3_3 = L2_3
    L2_3 = L2_3.show_on_widget
    L4_3 = A0_3
    L2_3(L3_3, L4_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "fragment_reward"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.destroyAllChilds
  L8_2(L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.setUserString
  L10_2 = "create_fireworks"
  L11_2 = L11_1.reward_type
  L11_2 = L11_2._tostring
  L12_2 = L11_1.extra_reward_type
  L12_2 = L12_2.pet_fragments
  L11_2 = L11_2[L12_2]
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L7_2
  L8_2 = L7_2.setUserString
  L10_2 = "item_amount"
  L11_2 = A0_2.data
  L11_2 = L11_2.fragment_amount
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L7_2
  L8_2 = L7_2.setUserString
  L10_2 = "dnt_destroy"
  L11_2 = "true"
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L13_1.fill_assignments_reward
  L9_2 = L7_2
  L10_2 = {}
  L11_2 = L11_1.extra_reward_type
  L11_2 = L11_2.pet_fragments
  L10_2.type = L11_2
  L11_2 = A0_2.data
  L11_2 = L11_2.fragment_amount
  L10_2.amount = L11_2
  L11_2 = {}
  L11_2.skin = "nx_item_51x46"
  L11_2.scale = 1.7
  L11_2.x = 0
  L11_2.y = 0
  L12_2 = A0_2.item_popup
  L11_2.popup = L12_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "gems_reward"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L3_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.get_vip_bonus_gems
  L11_2 = A0_2.data
  L11_2 = L11_2.gems_amount
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L8_2
  L10_2 = L8_2.destroyAllChilds
  L10_2(L11_2)
  L11_2 = L8_2
  L10_2 = L8_2.setUserString
  L12_2 = "create_fireworks"
  L13_2 = L11_1.reward_type
  L13_2 = L13_2._tostring
  L14_2 = L11_1.reward_type
  L14_2 = L14_2.gems
  L13_2 = L13_2[L14_2]
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L8_2
  L10_2 = L8_2.setUserString
  L12_2 = "item_amount"
  L13_2 = L9_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L8_2
  L10_2 = L8_2.setUserString
  L12_2 = "dnt_destroy"
  L13_2 = "true"
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = L13_1.fill_assignments_reward
  L11_2 = L8_2
  L12_2 = {}
  L13_2 = L11_1.reward_type
  L13_2 = L13_2.gems
  L12_2.type = L13_2
  L12_2.amount = L9_2
  L13_2 = {}
  L13_2.skin = "nx_item_51x46"
  L13_2.scale = 1.7
  L13_2.x = 0
  L13_2.y = 0
  L14_2 = A0_2.item_popup
  L13_2.popup = L14_2
  L10_2(L11_2, L12_2, L13_2)
end

L17_1.update_rewards = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  A0_2._pointers = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pointer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = 18
  L4_2 = 1
  L5_2 = A0_2._pets
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = L1_2
    L8_2 = L1_2.createWidget
    L10_2 = "MultistateWidget"
    L11_2 = "nx_hero_select_pointers"
    L12_2 = MyGUI
    L12_2 = L12_2.IntCoord
    L13_2 = L7_2 - 1
    L13_2 = L13_2 * L3_2
    L13_2 = L2_2 + L13_2
    L14_2 = 0
    L15_2 = 8
    L16_2 = 8
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = MyGUI
    L13_2 = L13_2.Align
    L14_2 = "Center"
    L13_2 = L13_2(L14_2)
    L14_2 = ""
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = A0_2._pointers
    L9_2[L7_2] = L8_2
  end
  L4_2 = A0_2._pets
  L4_2 = #L4_2
  L4_2 = L3_2 * L4_2
  L4_2 = L4_2 - 10
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L4_2
  L7_2 = L1_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L1_2.size = L5_2
  L5_2 = 480 - L4_2
  L5_2 = L5_2 / 2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2
  L8_2 = L1_2.top
  L6_2 = L6_2(L7_2, L8_2)
  L1_2.position = L6_2
end

L17_1.setup_dots = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = 1
  L2_2 = A0_2._pets
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2._pointers
    L5_2 = L5_2[L4_2]
    L6_2 = A0_2._idx
    if L4_2 == L6_2 then
      L6_2 = 0
      if L6_2 then
        goto lbl_15
      end
    end
    L6_2 = 1
    ::lbl_15::
    L5_2.multistate = L6_2
  end
end

L17_1.update_dots = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.data
  if not L1_2 then
    return
  end
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.choice_pet
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    A0_2.lock_close = true
    L0_3 = L9_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2.data
    L1_3 = L1_3.stone_id
    L2_3 = {}
    L3_3 = L1_2.donate_def
    L3_3 = L3_3.id
    L2_3.donate_id = L3_3
    L2_3.stone_id = L1_3
    L3_3 = L3_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.exec_sync_command
    L5_3 = L10_1.choice_pet_set
    L6_3 = L2_3
    L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L5_3(L6_3)
    L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
    L6_3 = L0_3
    L5_3 = L0_3.close
    L5_3(L6_3)
    if L3_3 and L4_3 then
      L5_3 = L8_1.purchas_item_select
      L6_3 = L1_2.donate_def
      L7_3 = A0_2
      L8_3 = A0_2.root
      L9_3 = L8_3
      L8_3 = L8_3.findWidget
      L10_3 = "buy"
      L8_3 = L8_3(L9_3, L10_3)
      L9_3 = true
      L5_3(L6_3, L7_3, L8_3, L9_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.update_data
      L5_3(L6_3)
    end
    A0_2.lock_close = false
  end
  
  L5_2(L6_2, L7_2)
end

L17_1.on_buy_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L6_1.drop_widget
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "stone_reward"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  L4_2 = L6_1.drop_rewards
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "fragment_reward"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = L6_1.drop_rewards
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "gems_reward"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L17_1.drop_rewards = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 - 1
  if L1_2 <= 0 then
    L2_2 = A0_2._pets
    L1_2 = #L2_2
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_current_pet
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L17_1.on_prev_button_MouseButtonClick = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 + 1
  L2_2 = A0_2._pets
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_current_pet
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L17_1.on_nex_button_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L17_1.on_close_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.skill_popup
  if not L4_2 then
    L4_2 = L16_1
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/common/notification_popup2.layout"
    L8_2 = ""
    L9_2 = A0_2.root
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L6_2 = {}
    L6_2.resizable = true
    L4_2 = L4_2(L5_2, L6_2)
    A0_2.skill_popup = L4_2
  end
  L4_2 = A0_2.skill_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L7_2 = {}
  L7_2.name = A2_2
  L7_2.description = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L17_1.show_skill_popup = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = nx
  L2_2 = L2_2.DelayedContainer
  if L2_2 then
    A0_2._delay_loaded = true
    L2_2 = A0_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.AddThread
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = L1_1.pause
      L1_3 = 0.2
      L0_3(L1_3)
      while true do
        L0_3 = A1_2
        L1_3 = L0_3
        L0_3 = L0_3.IsBusy
        L0_3 = L0_3(L1_3)
        if not L0_3 then
          break
        end
        L0_3 = L1_1.pause
        L1_3 = 0.2
        L0_3(L1_3)
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_loaded_complete
      L0_3(L1_3)
      A0_2._delay_loaded = nil
    end
    
    L2_2(L3_2, L4_2)
  end
end

L17_1.wait_load_animations = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.back_skeleton
  L2_2 = L1_2
  L1_2 = L1_2.play_loop
  L3_2 = "2"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.attached_unit
  if L1_2 then
    L1_2 = A0_2.back_skeleton
    L1_2 = L1_2.object
    L2_2 = L1_2
    L1_2 = L1_2.SetAttachement
    L3_2 = "Hero1"
    L4_2 = A0_2.attached_unit
    L1_2(L2_2, L3_2, L4_2)
  end
  A0_2.attached_unit = nil
end

L17_1.on_loaded_complete = L18_1
return L17_1
