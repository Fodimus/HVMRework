local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.actions.depths_chaos.choose_buffs_modal"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "depths_chaos.battlle_buffs_wnd"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  A0_2._point_id = A1_2
  A0_2._reward_data = A2_2
  A0_2.layout = "ui/actions/depths_chaos/select_buff_window.layout"
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_action_info
  L2_2 = L2_2(L3_2)
  A0_2._action_info = L2_2
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_map
  L3_2 = A0_2._point_id
  L3_2 = L2_2[L3_2]
  A0_2._point = L3_2
  L3_2 = A0_2._point
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  A0_2._point_data = L3_2
  L3_2 = A0_2._point
  L3_2 = L3_2.battle_result_room
  L4_2 = A0_2._point
  L5_2 = L4_2
  L4_2 = L4_2.dump_current_room
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.room_data = L4_2
  L6_2 = A0_2
  L5_2 = A0_2.setup_window
  L5_2(L6_2)
end

L5_1.on_show = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L5_1.on_show_modal = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_buffs
  L1_2, L2_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L1_2[1]
    if L3_2 then
      goto lbl_10
    end
  end
  A0_2._skip_content = true
  do return end
  ::lbl_10::
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_ui
  L3_2(L4_2)
end

L5_1.setup_window = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = ipairs
  L2_2 = A0_2.battle_buffs_info
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "buff_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.fill_buff
      L9_2 = L6_2
      L10_2 = L5_2
      L11_2 = L4_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  end
end

L5_1.setup_ui = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L3_1.setup_button_click
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "choose"
  L4_2 = L4_2(L5_2, L6_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.do_choose_buff
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "cell"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L4_1.fill_buff_layout
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A0_2._point_data
  L7_2 = L7_2.quality
  L8_2 = A0_2._reward_data
  L8_2 = L8_2.quality
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.fill_buff = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = {}
  L3_2.id = A2_2
  L4_2 = A0_2._reward_data
  L4_2 = L4_2.quality
  L3_2.quality = L4_2
  A0_2.accepted_buff = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.drop_rewards
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L5_1.do_choose_buff = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.action_is_active
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L5_1.check_active = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_map
  L2_2 = L2_2.state
  L2_2 = L2_2.generate_seed
  L3_2 = A0_2._point_id
  L3_2 = 100500 * L3_2
  L3_2 = L2_2 + L3_2
  L4_2 = A0_2._reward_data
  L4_2 = L4_2.num
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 + 123
  L4_2 = L1_2.model
  L4_2 = L4_2.depths_chaos_battle_buffs
  L5_2 = L4_2
  L4_2 = L4_2.get_random_buffs_list
  L6_2 = L3_2
  L7_2 = 3
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  return L4_2
end

L5_1.fill_battle_buffs = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_buffs
  L1_2 = L1_2(L2_2)
  A0_2.battle_buffs_info = L1_2
end

L5_1.fill_data = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.actions.depths_chaos.inventory_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = "buffs"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L5_1.on_inventory_MouseButtonClick = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "cell"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.visible = true
    L3_2 = L3_1.drop_rewards_widget
    L4_2 = L2_2
    L5_2 = nil
    L3_2(L4_2, L5_2)
  end
end

L5_1.drop_rewards = L6_1
return L5_1
