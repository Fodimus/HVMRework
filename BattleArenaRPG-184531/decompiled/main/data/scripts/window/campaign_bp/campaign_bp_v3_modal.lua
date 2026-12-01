local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L4_1 = "window.campaign_bp.campaign_bp_v2_modal"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.vip.vip_shop_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.random"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L3_1
L8_1 = L8_1(L9_1)
L8_1.name = "campaign_bp_modal_v3"
L8_1.skip_checker_present = true

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/campaign_bp/campaign_bp_window_v3.layout"
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.campaign_battle_pass
  A0_2.model = L2_2
  A0_2._idx = 1
  L2_2 = {}
  A0_2.purchased_stone_id = L2_2
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.have_pass
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.info
    L2_2 = L2_2.saved_stone_id
    if 0 < L2_2 then
      L2_2 = table
      L2_2 = L2_2.insert
      L3_2 = A0_2.purchased_stone_id
      L4_2 = A0_2.model
      L4_2 = L4_2.info
      L4_2 = L4_2.saved_stone_id
      L2_2(L3_2, L4_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.mix_rewards
  L2_2(L3_2)
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.update_state
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.have_pass
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "nex_button"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "prev_button"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "pointer_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L1_2.visible = false
    L2_2.visible = false
    L3_2.visible = false
  end
end

L8_1.update_state = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.dump_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  L2_2 = L1_2[L2_2]
  A0_2.pass_reward = L2_2
  L2_2 = A0_2.hero_defs_mix
  L3_2 = A0_2._idx
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.soul_stone_id
  A0_2.stone_id = L2_2
end

L8_1.fill_pass_reward_donate = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.have_pass
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.model
    L3_2 = L2_2
    L2_2 = L2_2.get_donate_id
    L2_2 = L2_2(L3_2)
    L3_2 = L4_1.donate
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    if not L3_2 then
      return
    end
    L5_2 = A0_2
    L4_2 = A0_2.start_thread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
      A0_2.lock_close = true
      L0_3 = L7_1.show
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["guild.applying_command"]
      L1_3.text = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = {}
      L2_3 = A0_2.hero_defs_mix
      L3_3 = A0_2._idx
      L2_3 = L2_3[L3_3]
      L2_3 = L2_3.soul_stone_id
      L1_3.saved_stone_id = L2_3
      L2_3 = L1_1.instance
      L3_3 = L2_3
      L2_3 = L2_3.exec_sync_command
      L4_3 = L2_1.campaign_bp_rewards_set
      L5_3 = L1_3
      L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L4_3(L5_3)
      L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      L5_3 = L0_3
      L4_3 = L0_3.close
      L4_3(L5_3)
      if L2_3 and L3_3 then
        L4_3 = L5_1.purchas_item_select
        L5_3 = L3_2
        L6_3 = A0_2
        L7_3 = A0_2.root
        L8_3 = L7_3
        L7_3 = L7_3.findWidget
        L9_3 = "pass_reward"
        L7_3 = L7_3(L8_3, L9_3)
        L8_3 = true
        L4_3(L5_3, L6_3, L7_3, L8_3)
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.update_state
        L4_3(L5_3)
      end
      A0_2.lock_close = false
    end
    
    L4_2(L5_2, L6_2)
  else
    L2_2 = A0_2.info_popup
    if L2_2 then
      L2_2 = A0_2.info_popup
      L3_2 = L2_2
      L2_2 = L2_2.show_on_widget
      L4_2 = A1_2
      L5_2 = TRSTR
      L5_2 = L5_2["action.event_sale.bought.popup"]
      L2_2(L3_2, L4_2, L5_2)
    end
  end
end

L8_1.on_activate_MouseButtonClick = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 - 1
  if L1_2 <= 0 then
    L2_2 = A0_2.hero_defs_mix
    L1_2 = #L2_2
  end
  A0_2._idx = L1_2
  A0_2.lock_close = nil
  L3_2 = A0_2
  L2_2 = A0_2.fill_pass_reward
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
end

L8_1.on_prev_button_MouseButtonClick = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 + 1
  L2_2 = A0_2.hero_defs_mix
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  A0_2._idx = L1_2
  A0_2.lock_close = nil
  L3_2 = A0_2
  L2_2 = A0_2.fill_pass_reward
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
end

L8_1.on_nex_button_MouseButtonClick = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._pointers
  if not L1_2 then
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
    L5_2 = A0_2.hero_defs_mix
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
      L9_2 = A0_2._idx
      if L7_2 == L9_2 then
        L9_2 = 0
        if L9_2 then
          goto lbl_42
        end
      end
      L9_2 = 1
      ::lbl_42::
      L8_2.multistate = L9_2
      L9_2 = A0_2._pointers
      L9_2[L7_2] = L8_2
    end
    L4_2 = A0_2.hero_defs_mix
    L4_2 = #L4_2
    L4_2 = L3_2 * L4_2
    L4_2 = L4_2 - 10
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = L4_2
    L7_2 = L1_2.height
    L5_2 = L5_2(L6_2, L7_2)
    L1_2.size = L5_2
    L5_2 = 350
    L6_2 = L4_2 / 2
    L6_2 = L5_2 - L6_2
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L6_2
    L9_2 = L1_2.top
    L7_2 = L7_2(L8_2, L9_2)
    L1_2.position = L7_2
  else
    L1_2 = 1
    L2_2 = A0_2.hero_defs_mix
    L2_2 = #L2_2
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = A0_2._pointers
      L5_2 = L5_2[L4_2]
      L6_2 = A0_2._idx
      if L4_2 == L6_2 then
        L6_2 = 0
        if L6_2 then
          goto lbl_80
        end
      end
      L6_2 = 1
      ::lbl_80::
      L5_2.multistate = L6_2
    end
  end
end

L8_1.set_pointer = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L6_1
  L2_2 = A0_2.model
  L2_2 = L2_2.info
  L2_2 = L2_2.seed
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = {}
  A0_2.hero_defs_mix = L3_2
  L3_2 = {}
  L4_2 = next
  L5_2 = A0_2.purchased_stone_id
  L4_2 = L4_2(L5_2)
  if L4_2 ~= nil then
    L3_2 = A0_2.purchased_stone_id
  else
    L4_2 = L4_1.settings
    L3_2 = L4_2.campaign_bp_v3_items_id
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = L4_1
    L12_2 = L11_2
    L11_2 = L11_2.get_hero_with_stone
    L13_2 = L8_2
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L4_2 = #L2_2
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = L1_2
    L9_2 = L1_2.random
    L11_2 = 1
    L12_2 = #L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.hero_defs_mix
    L12_2 = L2_2[L9_2]
    L10_2(L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.remove
    L11_2 = L2_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
end

L8_1.mix_rewards = L9_1
return L8_1
