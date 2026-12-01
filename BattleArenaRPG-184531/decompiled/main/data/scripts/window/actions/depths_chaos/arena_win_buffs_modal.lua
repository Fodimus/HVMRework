local L0_198814 = require, "utils.common"
local L0_198814, L1_198815 = L0_198814("utils.common"), "utils.common"
L1_198815 = require
local L1_198815, L2_198816 = L1_198815("ui.modal_base"), "ui.modal_base"
L2_198816 = require
local L2_198816, L3_198817 = L2_198816("client.context"), "client.context"
L3_198817 = require
local L3_198817, L4_198818 = L3_198817("ui.utils"), "ui.utils"
L4_198818 = require
L4_198818 = L4_198818("window.actions.depths_chaos.choose_buffs_modal")
local L5_198819 = L0_198814.class, L1_198815
local L5_198819, L6_198820 = L5_198819(L1_198815), L1_198815
L5_198819.name = "depths_chaos.battlle_arena_buffs_wnd"

function L6_198820(A0_198821, A1_198822, A2_198823)
  local L4_198824 = L5_198819.baseclass._init, A0_198821, A1_198822
  L4_198824(A0_198821, A1_198822)
  local L5_198825 = A0_198821
  A0_198821._point_id = A1_198822
  A0_198821._buff_reward = A2_198823
  A0_198821.layout = "ui/actions/depths_chaos/arena_buff_window.layout"
end

L5_198819._init = L6_198820

function L6_198820(A0_198826)
  local L1_198827 = L5_198819.baseclass.on_show, A0_198826
  L1_198827(A0_198826)
  L1_198827 = L2_198816.instance
  local L2_198828 = L1_198827.depths_chaos:get_action_info()
  A0_198826._action_info = L2_198828
  L2_198828 = L1_198827.model
  L2_198828 = L2_198828.depths_chaos_map
  A0_198826._point = L2_198828[A0_198826._point_id]
  A0_198826._point_data = A0_198826._point:dump()
  L4_198818.load_header(A0_198826)
  A0_198826:fill_buff()
  local L3_198829, L4_198830 = A0_198826.fill_buff, A0_198826
end

L5_198819.on_show = L6_198820

function L6_198820(A0_198831)
  L5_198819.baseclass.on_show_modal(A0_198831)
  A0_198831:fill_buff()
  local L2_198832 = A0_198831.fill_buff
end

L5_198819.on_show_modal = L6_198820

function L6_198820(A0_198833)
  local L1_198834 = A0_198833.root.findWidget, A0_198833.root, "buff_1"
  L1_198834 = L1_198834(A0_198833.root, "buff_1")
  local L2_198835, L3_198836 = L1_198834.findWidget, L1_198834, "cell"
  L2_198835 = L2_198835(L3_198836, "cell")
  if not L2_198835 then
    return
  end
  L3_198836 = L4_198818.fill_buff_layout
  local L4_198837 = L1_198834, A0_198833._buff_reward
  local L5_198838 = A0_198833._buff_reward.id, A0_198833._point_data
  local L6_198839 = A0_198833._point_data.quality, A0_198833._buff_reward
  L3_198836(L4_198837, L5_198838, L6_198839, A0_198833._buff_reward.quality)
  local L7_198840 = A0_198833._buff_reward.quality
end

L5_198819.fill_buff = L6_198820

function L6_198820(A0_198841, A1_198842)
  A0_198841:drop_rewards(A1_198842)
  local L4_198843 = A0_198841.drop_rewards
  L4_198843 = A0_198841.close
  L4_198843(A0_198841)
end

L5_198819.on_choose_MouseButtonClick = L6_198820

function L6_198820(A0_198844, A1_198845)
  local L2_198846 = A0_198844.root.findWidget, A0_198844.root, "buff_1"
  L2_198846 = L2_198846(A0_198844.root, "buff_1")
  local L3_198847, L4_198848 = L2_198846.findWidget, L2_198846, "cell"
  L3_198847 = L3_198847(L4_198848, "cell")
  if L3_198847 then
    L3_198847.visible = true
    L4_198848 = L3_198817.drop_rewards_widget
    local L5_198849 = L3_198847, nil
    L4_198848(L5_198849, nil)
    local L6_198850
  end
end

L5_198819.drop_rewards = L6_198820
return L5_198819
