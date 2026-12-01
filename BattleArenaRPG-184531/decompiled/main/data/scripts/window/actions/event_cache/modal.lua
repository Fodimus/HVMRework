local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.actions.vip_cache.modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.vip.vip_shop_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L2_1
L10_1 = L10_1(L11_1)
L10_1.name = "event_cache_modal"

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/event_cache_window.layout"
  A0_2.action_name = "event_cache"
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  A0_2.action_model = L2_2
  L2_2 = A0_2.action_model
  L3_2 = L2_2
  L2_2 = L2_2.get_data
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.action
  L3_2 = L3_2.active
  if not L3_2 or not L2_2 then
    return
  end
  L3_2 = L2_2.rewards
  L3_2 = L3_2.by_n
  A0_2._load_rewards = L3_2
  L3_2 = L2_2.rewards
  L3_2 = L3_2.by_n_sorted
  A0_2._rewards = L3_2
  L3_2 = L2_2.donate
  A0_2._donate = L3_2
  L3_2 = L2_2.slots
  A0_2.slots_count = L3_2
  L3_2 = true
  return L3_2
end

L10_1.fill_action_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_action_data
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.load_from_profile
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "title"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "event_cache.title_"
  L5_2 = A0_2.postfix
  if not L5_2 then
    L5_2 = A0_2.action
    L5_2 = L5_2.def
    L5_2 = L5_2.postfix
  end
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_bg
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L2_2 = L2_2(L3_2)
  if L2_2 == false then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.create_rewards
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_buy_bnt
  L2_2(L3_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.skin
  if not L2_2 then
    L2_2 = A0_2.action
    L2_2 = L2_2.def
    L2_2 = L2_2.skin
  end
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/actions/event_cache_back_"
  L6_2 = L2_2
  L7_2 = ".nxi"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.image = L3_2
  L3_2 = L8_1.load_skeleton_animation
  L4_2 = {}
  L5_2 = "/images/animations/event_cache_"
  L6_2 = L2_2
  L7_2 = ".nxa"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2.skelet = L5_2
  L4_2.shared = true
  L4_2.scale = 0.5
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "anim_scene_w"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L9_1.create_delayed_container
  L6_2 = {}
  L7_2 = {}
  L8_2 = 169
  L9_2 = 119
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L6_2.scale = 0.75
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = L3_2.controller
  L6_2(L7_2, L8_2)
  A0_2.skeleton = L3_2
  L6_2 = A0_2.skeleton
  L6_2 = L6_2.controller
  L7_2 = L6_2
  L6_2 = L6_2.StartAnimation
  L8_2 = "Idle"
  L9_2 = true
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2
  L6_2 = L5_2.AddObject
  L8_2 = L3_2.container
  L6_2(L7_2, L8_2)
  L4_2.object = L5_2
end

L10_1.setup_bg = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = 23
  L4_2 = 108
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = {}
  L4_2 = 140
  L5_2 = 44
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = 257
  L6_2 = 108
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  return L1_2
end

L10_1.get_rewards_pos = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = require
    L1_3 = "window.actions.event_cache.list"
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2._rewards
    L2_3 = A0_2.action_name
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = A0_2.choosen
      L2_3 = A1_2
      L3_3 = L0_3.accepted
      L1_3[L2_3] = L3_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.save_in_profile
      L3_3 = A1_2
      L4_3 = L0_3.accepted
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_reward
      L3_3 = A1_2
      L1_3(L2_3, L3_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_buy_bnt
      L1_3(L2_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L10_1.on_reward_cell_click = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._donate
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_buy_bnt
  L2_2(L3_2)
  L2_2 = A1_2.stateSelected
  if not L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.widgets
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = A0_2.choosen
      L7_2 = L7_2[L5_2]
      if not L7_2 then
        L7_2 = L3_1.instance
        L7_2 = L7_2.advisor
        L8_2 = L7_2
        L7_2 = L7_2.show_advise
        L9_2 = L6_2.absoluteRect
        L7_2(L8_2, L9_2)
        return
      end
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      A0_2._lock_close = true
      L0_3 = L7_1.show
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["guild.applying_command"]
      L1_3.text = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = {}
      L2_3 = ipairs
      L3_3 = A0_2.choosen
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = {}
        L8_3 = L6_3.n
        L7_3.n = L8_3
        L8_3 = L6_3.reward_type
        L9_3 = L1_1.reward_type
        L9_3 = L9_3.item
        if L8_3 == L9_3 then
          L8_3 = L6_3.reward_id
          L7_3.i = L8_3
        end
        L8_3 = table
        L8_3 = L8_3.insert
        L9_3 = L1_3
        L10_3 = L7_3
        L8_3(L9_3, L10_3)
      end
      L2_3 = {}
      L2_3.rewards = L1_3
      L3_3 = L3_1.instance
      L4_3 = L3_3
      L3_3 = L3_3.exec_sync_command
      L5_3 = L4_1.event_cache_rewards_set
      L6_3 = L2_3
      L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L5_3(L6_3)
      L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
      L6_3 = L0_3
      L5_3 = L0_3.close
      L5_3(L6_3)
      if L3_3 and L4_3 then
        L5_3 = L5_1.purchas_item_select
        L6_3 = A0_2._donate
        L7_3 = A0_2
        L8_3 = A0_2.root
        L9_3 = L8_3
        L8_3 = L8_3.findWidget
        L10_3 = "container"
        L8_3 = L8_3(L9_3, L10_3)
        L9_3 = true
        L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
        if L5_3 then
          L5_3 = A0_2
          L6_3 = L5_3
          L5_3 = L5_3.clear_profile
          L5_3(L6_3)
          A0_2._need_close = true
        end
      end
      A0_2._lock_close = false
    end
    
    L2_2(L3_2, L4_2)
  end
end

L10_1.on_buy_bnt_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.get_user_profile_data
  L6_2 = A0_2.action_name
  L7_2 = "_choose"
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L0_1.removeif
  L6_2 = L4_2
  
  function L7_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.idx
    L2_3 = A1_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = {}
  L7_2.idx = A1_2
  L8_2 = A2_2.n
  L7_2.n = L8_2
  L8_2 = A2_2.reward_id
  L7_2.id = L8_2
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.set_user_profile_data
  L7_2 = A0_2.action_name
  L8_2 = "_choose"
  L7_2 = L7_2 .. L8_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L10_1.save_in_profile = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = A0_2.action_name
  L5_2 = "_view"
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A0_2.action
  L3_2 = L3_2.def
  L3_2 = L3_2.id
  if L2_2 ~= L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.clear_profile
    L3_2(L4_2)
  end
  L4_2 = L1_2
  L3_2 = L1_2.set_user_profile_data
  L5_2 = A0_2.action_name
  L6_2 = "_view"
  L5_2 = L5_2 .. L6_2
  L6_2 = A0_2.action
  L6_2 = L6_2.def
  L6_2 = L6_2.id
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_user_profile_data
  L5_2 = A0_2.action_name
  L6_2 = "_choose"
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = true
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2._load_rewards
    L11_2 = L9_2.n
    L10_2 = L10_2[L11_2]
    if not L10_2 then
      L4_2 = false
      break
    end
    L11_2 = {}
    L12_2 = L10_2.id
    L11_2.reward_id = L12_2
    L12_2 = L10_2.amount
    L11_2.reward_amount = L12_2
    L12_2 = L10_2.type
    L11_2.reward_type = L12_2
    L12_2 = L10_2.tag
    L11_2.reward_tag = L12_2
    L12_2 = L10_2.n
    L11_2.n = L12_2
    L12_2 = L10_2.tag
    if L12_2 ~= "legend" then
      L12_2 = L10_2.tag
      if L12_2 ~= "pet" then
        L12_2 = L10_2.tag
        if L12_2 ~= "common_soul_stone" then
          L12_2 = L10_2.tag
          if L12_2 ~= "titan_soul_stone" then
            L12_2 = L10_2.tag
            if L12_2 ~= "legend_titan_soul_stone" then
              goto lbl_83
            end
          end
        end
      end
    end
    L12_2 = L9_2.id
    L11_2.reward_id = L12_2
    L12_2 = L1_1.reward_type
    L12_2 = L12_2.item
    L11_2.reward_type = L12_2
    L12_2 = L6_1.items
    L12_2 = L12_2.by_id
    L13_2 = L9_2.id
    L12_2 = L12_2[L13_2]
    if not L12_2 then
      L4_2 = false
    end
    ::lbl_83::
    L12_2 = A0_2.choosen
    L13_2 = L9_2.idx
    L12_2[L13_2] = L11_2
  end
  if not L4_2 then
    L5_2 = {}
    A0_2.choosen = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.clear_profile
    L5_2(L6_2)
  end
end

L10_1.load_from_profile = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = A0_2.action_name
  L4_2 = "_choose"
  L3_2 = L3_2 .. L4_2
  L4_2 = {}
  L1_2(L2_2, L3_2, L4_2)
end

L10_1.clear_profile = L11_1
return L10_1
