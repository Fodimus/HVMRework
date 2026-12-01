local L0_129232 = require, "utils.common"
local L0_129232, L1_129233 = L0_129232("utils.common"), "utils.common"
L1_129233 = require
local L1_129233, L2_129234 = L1_129233("model.commands.base"), "model.commands.base"
L2_129234 = require
local L2_129234, L3_129235 = L2_129234("model.defs"), "model.defs"
L3_129235 = require
L3_129235 = L3_129235("model.constants")
local L4_129236 = L0_129232.class, L1_129233
local L4_129236, L5_129237 = L4_129236(L1_129233), L1_129233

function L5_129237(A0_129238, A1_129239)
  local L3_129240 = L4_129236.baseclass._init, A0_129238, "collection_complete_action"
  local L4_129241 = A0_129238, "collection_complete_action", A1_129239
  L3_129240(L4_129241, "collection_complete_action", A1_129239)
  local L5_129242 = "collection_complete_action"
end

L4_129236._init = L5_129237
L5_129237 = {}
L4_129236.arguments_def = L5_129237

function L5_129237(A0_129243, A1_129244)
  local L2_129245
  L2_129245 = A1_129244.ds
  L2_129245 = L2_129245.collection
  L2_129245 = L2_129245.state
  L2_129245 = L2_129245.season
  if L2_129245 == 0 then
    local L3_129246 = A0_129243.throw, "user season absent"
    L3_129246("user season absent")
  end
  L3_129246 = L2_129234.collection_seasons
  L3_129246 = L3_129246.by_id
  L3_129246 = L3_129246[L2_129245]
  if not L3_129246 or L3_129246.to > A1_129244.exec_time then
    A0_129243.throw("season absent or not completed")
  end
  local L4_129247 = A1_129244.ds.collection:get_cards_compensation()
  if 0 < L4_129247 then
  end
  A1_129244.ds.collection.state.season = 0
  A1_129244.ds.collection.state.progress = 0
  A1_129244.ds.collection.state.unique_rewards = 0
  A1_129244.ds.collection.state.next_free_cards_at = 0
  A1_129244.ds.inventory:clean_collection()
  A1_129244.data_storage:remove_key("collection_rewards")
  local L5_129248, L6_129249 = A1_129244.data_storage.remove_key, A1_129244.data_storage, "collection_trophy_rewards"
  L5_129248(L6_129249, "collection_trophy_rewards")
  local L7_129250 = "collection_trophy_rewards"
end

L4_129236.execute_impl = L5_129237
return L4_129236
