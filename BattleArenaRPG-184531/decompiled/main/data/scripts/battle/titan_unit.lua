local L0_80196 = require, "utils.common"
local L0_80196, L1_80197 = L0_80196("utils.common"), "utils.common"
L1_80197 = require
local L1_80197, L2_80198 = L1_80197("battle.unit"), "battle.unit"
L2_80198 = require
local L2_80198, L3_80199 = L2_80198("battle.titan_bar"), "battle.titan_bar"
L3_80199 = require
local L3_80199, L4_80200 = L3_80199("client.utils"), "client.utils"
L4_80200 = require
L4_80200 = L4_80200("model.defs")
local L5_80201 = L0_80196.class, L1_80197
local L5_80201, L6_80202 = L5_80201(L1_80197), L1_80197

function L6_80202(A0_80203, A1_80204, A2_80205)
  local L4_80206 = L5_80201.baseclass._init, A0_80203, A1_80204
  local L5_80207 = A0_80203, A1_80204, A2_80205
  L4_80206(L5_80207, A1_80204, A2_80205)
  local L6_80208 = A1_80204
end

L5_80201._init = L6_80202

function L6_80202(A0_80209, A1_80210)
  local L2_80211 = L5_80201.baseclass.initialize, A0_80209
  local L3_80212 = A0_80209, A1_80210
  L2_80211(L3_80212, A1_80210)
  L2_80211 = A0_80209.skill_icon
  L2_80211 = L2_80211.frame
  L3_80212 = L3_80199.titan_rank_to_color
  local L3_80212, L4_80213 = L3_80212(A0_80209.model.rank), A0_80209.model.rank
  L2_80211.Color = L3_80212
end

L5_80201.initialize = L6_80202

function L6_80202(A0_80214, A1_80215, A2_80216)
  local L3_80217 = L5_80201.baseclass.show_skill, A0_80214
  local L4_80218 = A0_80214, A1_80215
  L3_80217(L4_80218, A1_80215, A2_80216)
  local L6_80220 = A1_80215
  L3_80217 = A0_80214.skill_icon
  L3_80217 = L3_80217.frame
  L4_80218 = L3_80199.titan_rank_to_color
  L6_80220 = A0_80214.model
  L6_80220 = L6_80220.rank
  L4_80218 = L4_80218(L6_80220)
  L3_80217.Color = L4_80218
end

L5_80201.show_skill = L6_80202

function L6_80202(A0_80221, A1_80222)
  local L2_80223, L5_80226 = L2_80198, A0_80221.model
  L5_80226 = L5_80226.is_player
  L5_80226 = L5_80226(L5_80226)
  local L2_80223, L4_80225 = L2_80223(L5_80226, A0_80221), A0_80221
  A0_80221.bars = L2_80223
  if A1_80222 then
    L2_80223 = A0_80221.bars
    L2_80223 = L2_80223._transform
    L2_80223.ScaleX = -1
  end
  L2_80223 = A0_80221.bars
  L5_80226 = L2_80223
  L2_80223 = L2_80223.update_pos
  L4_80225 = A0_80221.pos_transform
  L4_80225 = L4_80225.TranslateX
  local L6_80227, L7_80228 = A0_80221.pos_transform.TranslateX, A0_80221:get_hp_pos()
  L2_80223(L5_80226, L4_80225, L6_80227, L7_80228, A0_80221:get_hp_pos())
end

L5_80201.initialize_bars = L6_80202

function L6_80202(A0_80229, A1_80230)
  local L2_80231
  L2_80231 = L4_80200.titans_relics
  L2_80231 = L2_80231.by_id
  L2_80231 = L2_80231[A1_80230]
  return L2_80231
end

L5_80201.get_relic_def = L6_80202
return L5_80201
