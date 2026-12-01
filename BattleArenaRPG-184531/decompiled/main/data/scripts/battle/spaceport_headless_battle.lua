local L0_79865, L4_79869 = require, "utils.common"
L0_79865 = L0_79865(L4_79869)
L4_79869 = require
local L4_79869, L2_79867 = L4_79869("client.context"), "client.context"
L2_79867 = require
local L2_79867, L3_79868 = L2_79867("model.battle.spaceport_battle"), "model.battle.spaceport_battle"
L3_79868 = L0_79865.class
local L5_79870 = require("battle.headless_battle")
L3_79868 = L3_79868(L5_79870, require("battle.headless_battle"))

function L5_79870(A0_79871, A1_79872)
  L3_79868.baseclass._init(A0_79871)
  local L3_79873 = L3_79868.baseclass._init
  A0_79871.mechanics = "spaceport"
  A0_79871.data = A1_79872
end

L3_79868._init = L5_79870

function L5_79870(A0_79874, A1_79875)
  local L2_79876
  L2_79876 = A0_79874.data
  local L3_79877 = L2_79867.create
  local L4_79878 = L2_79876.opponent_id, L1_79866.instance
  local L3_79877, L6_79879 = L3_79877(L4_79878, L1_79866.instance, A1_79875), L1_79866.instance
  return L3_79877
end

L3_79868.create_battle = L5_79870

function L5_79870(A0_79880)
  local L1_79881 = L1_79866.instance:server_time()
  local L2_79882 = A0_79880.create_battle, A0_79880, L1_79881
  L2_79882 = L2_79882(A0_79880, L1_79881)
  A0_79880.model = L2_79882
  local L3_79883, L4_79884 = A0_79880:get_units_data()
  L2_79882:init_left_camp(L3_79883)
  local L5_79885, L6_79886 = L2_79882.init_right_camp, L2_79882, L4_79884
  L5_79885(L6_79886, L4_79884)
  local L7_79887 = L4_79884
end

L3_79868.init_battle = L5_79870

function L5_79870(A0_79888, A1_79889)
  do return L1_79866.instance.model.spaceport_heroes[A1_79889]:dump() end
  local L3_79890 = L1_79866.instance.model.spaceport_heroes[A1_79889].dump
end

L3_79868.dump_unit = L5_79870

function L5_79870(A0_79891)
  L3_79868.baseclass.on_end(A0_79891)
  local L2_79892 = L3_79868.baseclass.on_end
end

L3_79868.on_end = L5_79870

function L5_79870(A0_79893)
  if A0_79893.model:is_win() then
    application.stat:send_event("battle_win", {
      A0_79893.mechanics,
      k1 = tostring(L1_79866.instance.model.user.spaceport.level),
      k2 = tostring(A0_79893.data.opponent_id),
      sub_type = A0_79893.model:get_stars(),
      count = A0_79893.model:get_player_alive_count()
    })
  else
    local L1_79894, L2_79895 = application.stat.send_event, application.stat, A0_79893.model
    local L3_79896 = A0_79893.model:get_result_status_for_stats(true), {L7_79900}
    local L5_79898 = {L7_79900}, A0_79893.mechanics, tostring
    L5_79898.k1 = tostring(L1_79866.instance.model.user.spaceport.level)
    L5_79898.k2 = tostring(A0_79893.data.opponent_id)
    local L7_79900 = A0_79893.mechanics, A0_79893.model:get_player_alive_count()
    L5_79898.count = A0_79893.model:get_player_alive_count()
    L1_79894(L2_79895, L3_79896, L5_79898)
  end
end

L3_79868.stat_end = L5_79870
return L3_79868
