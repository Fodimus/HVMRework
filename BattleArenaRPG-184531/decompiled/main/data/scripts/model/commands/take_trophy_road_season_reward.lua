local L0_138832, L5_138837 = require, "utils.common"
L0_138832 = L0_138832(L5_138837)
L5_138837 = require
local L5_138837, L2_138834 = L5_138837("model.commands.base"), "model.commands.base"
L2_138834 = require
L2_138834 = L2_138834("model.defs")
local L3_138835 = L0_138832.class, L5_138837
local L3_138835, L4_138836 = L3_138835(L5_138837), L5_138837
L4_138836 = {}
L4_138836.season_id = {type = "number"}
L3_138835.arguments_def = L4_138836

function L4_138836(A0_138838, A1_138839)
  local L3_138840 = L3_138835.baseclass._init, A0_138838, "take_trophy_road_season_reward"
  local L4_138841 = A0_138838, "take_trophy_road_season_reward", A1_138839
  L3_138840(L4_138841, "take_trophy_road_season_reward", A1_138839)
  local L5_138842 = "take_trophy_road_season_reward"
end

L3_138835._init = L4_138836

function L4_138836(A0_138843, A1_138844)
  local L2_138845
  L2_138845 = A1_138844.ds
  L2_138845 = L2_138845.trophy_road
  local L3_138846 = L2_138845:get_reward_season_id()
  if not L3_138846 then
    log.error("not found reward_season_id")
    return
  end
  if L3_138846 and L3_138846 ~= A0_138843.args.season_id then
    local L4_138847 = log.error, " error reward_season_id "
    L4_138847(" error reward_season_id ")
    return
  end
  L4_138847 = L2_138834.trophy_road_seasons
  L4_138847 = L4_138847.by_id
  L4_138847 = L4_138847[L3_138846]
  if not L4_138847 then
    local L5_138848 = log.error, "not found season"
    L5_138848("not found season")
    return
  end
  L5_138848 = L4_138847.timeless
  if not L5_138848 then
    L5_138848 = L2_138834.trophy_road_seasons
    L5_138848 = L5_138848.by_id
    L5_138848 = L5_138848[L3_138846 + 1]
    if not L5_138848 or L5_138848.from > A1_138844.exec_time then
      log.error("season not finished")
      return
    end
    if L4_138847.from > A1_138844.exec_time then
      log.error("season has not yet started")
      return
    end
  end
  L5_138848 = L4_138847.chest_id
  if L5_138848 then
    local L8_138851 = A1_138844.ds.pair_chests[L5_138848]
    if not A1_138844.ds.pair_chests[L5_138848]:is_available_to_get_now(A1_138844.exec_time) then
    end
    local L9_138852, L10_138853 = A1_138844.ds.pair_chests[L5_138848]:is_available_to_get_now(A1_138844.exec_time)
    local L11_138854 = L8_138851.on_chest_got
    local L12_138855, L13_138856 = L8_138851, A1_138844.exec_time
    L11_138854(L12_138855, L13_138856, L8_138851:is_play_along())
    A0_138843.force_checker = "chest_select"
  end
  L9_138852 = L2_138845
  L8_138851 = L2_138845.reset_reward_season_id
  L8_138851(L9_138852)
end

L3_138835.execute_impl = L4_138836
return L3_138835
