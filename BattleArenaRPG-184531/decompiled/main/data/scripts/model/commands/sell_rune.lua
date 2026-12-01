local L0_134682, L7_134689 = require, "utils.common"
L0_134682 = L0_134682(L7_134689)
L7_134689 = require
local L7_134689, L2_134684 = L7_134689("model.commands.base"), "model.commands.base"
L2_134684 = require
local L2_134684, L3_134685 = L2_134684("model.defs"), "model.defs"
L3_134685 = require
local L3_134685, L4_134686 = L3_134685("model.constants"), "model.constants"
L4_134686 = require
L4_134686 = L4_134686("utils.rune_utils")
local L5_134687 = L0_134682.class, L7_134689
local L5_134687, L6_134688 = L5_134687(L7_134689), L7_134689
L6_134688 = {}
L6_134688.id = {type = "int"}
L6_134688.level = {type = "int"}
L6_134688.count = {type = "int"}
L5_134687.arguments_def = L6_134688

function L6_134688(A0_134690, A1_134691)
  local L3_134692 = L5_134687.baseclass._init, A0_134690, "sell_rune"
  local L4_134693 = A0_134690, "sell_rune", A1_134691
  L3_134692(L4_134693, "sell_rune", A1_134691)
  local L5_134694 = "sell_rune"
end

L5_134687._init = L6_134688

function L6_134688(A0_134695, A1_134696)
  A0_134695.skip_available = {}
  if L2_134684.runes.by_id[A0_134695.args.id] then
    A0_134695:execute_impl_hero_rune(A1_134696)
  elseif L2_134684.titans_runes.by_id[A0_134695.args.id] then
    local L2_134697, L3_134698 = A0_134695.execute_impl_titan_rune, A0_134695, A1_134696
    L2_134697(L3_134698, A1_134696)
    local L4_134699 = A1_134696
  end
end

L5_134687.execute_impl = L6_134688

function L6_134688(A0_134700, A1_134701)
  local L2_134702, L3_134703, L4_134704, L5_134705, L6_134706
  L2_134702 = A1_134701.ds
  L2_134702 = L2_134702.inventory
  L3_134703 = A0_134700.args
  L3_134703 = L3_134703.id
  L4_134704 = A0_134700.args
  L4_134704 = L4_134704.level
  L5_134705 = A0_134700.args
  L5_134705 = L5_134705.count
  L6_134706 = L2_134684.runes
  L6_134706 = L6_134706.by_id
  L6_134706 = L6_134706[L3_134703]
  if not L6_134706 then
    A0_134700.throw("rune_def: not find")
  end
  local L7_134707 = L2_134702.get_rune_count, L2_134702, L3_134703
  L7_134707 = L7_134707(L2_134702, L3_134703, L4_134704)
  if L5_134705 > L7_134707 then
    local L8_134708 = A0_134700.throw, "rune: have not"
    L8_134708("rune: have not")
  end
  L8_134708 = L6_134706.quality
  local L9_134709 = L2_134684.get_spark_id, L2_134684, L8_134708
  L9_134709 = L9_134709(L2_134684, L8_134708)
  local L10_134710 = L2_134702.subtract_rune, L2_134702, L3_134703
  L10_134710(L2_134702, L3_134703, L4_134704, L5_134705)
  L10_134710 = L4_134686.calc_spark_refund
  local L11_134711 = L4_134704, L9_134709
  L10_134710 = L10_134710(L11_134711, L9_134709)
  L11_134711 = {}
  L11_134711.type = L3_134685.reward_type.item
  L11_134711.id = L9_134709
  L11_134711.amount = L5_134705 * L10_134710
  A0_134700.rewards = {L11_134711}
  local L15_134715 = A0_134700.add_item, A0_134700, A1_134701, L11_134711, A0_134700
  L15_134715(A0_134700, A1_134701, L11_134711, A0_134700)
  local L16_134716 = A0_134700
  L15_134715 = L2_134702.fill_rune_name
  L16_134716 = L3_134703
  local L15_134715, L14_134714 = L15_134715(L16_134716, L4_134704), L4_134704
  L16_134716 = A0_134700.skip_available
  L16_134716[L15_134715] = true
end

L5_134687.execute_impl_hero_rune = L6_134688

function L6_134688(A0_134717, A1_134718)
  local L2_134719, L3_134720, L4_134721, L5_134722, L6_134723
  L2_134719 = {}
  A0_134717.skip_available = L2_134719
  L2_134719 = A1_134718.ds
  L2_134719 = L2_134719.inventory
  L3_134720 = A0_134717.args
  L3_134720 = L3_134720.id
  L4_134721 = A0_134717.args
  L4_134721 = L4_134721.level
  L5_134722 = A0_134717.args
  L5_134722 = L5_134722.count
  L6_134723 = L2_134684.titans_runes
  L6_134723 = L6_134723.by_id
  L6_134723 = L6_134723[L3_134720]
  if not L6_134723 then
    A0_134717.throw("rune_def: not find")
  end
  local L7_134724 = L2_134719.get_titans_rune_count, L2_134719, L3_134720
  L7_134724 = L7_134724(L2_134719, L3_134720, L4_134721)
  if L5_134722 > L7_134724 then
    local L8_134725 = A0_134717.throw, "titans_rune: have not"
    L8_134725("titans_rune: have not")
  end
  L8_134725 = L6_134723.quality
  local L9_134726 = L2_134684.get_titans_rune_spark_id, L2_134684, L8_134725
  L9_134726 = L9_134726(L2_134684, L8_134725)
  local L10_134727 = L2_134719.subtract_titans_rune, L2_134719, L3_134720
  L10_134727(L2_134719, L3_134720, L4_134721, L5_134722)
  L10_134727 = L4_134686.calc_titans_spark_refund
  local L11_134728 = L4_134721, L9_134726
  L10_134727 = L10_134727(L11_134728, L9_134726)
  L11_134728 = {}
  L11_134728.type = L3_134685.reward_type.item
  L11_134728.id = L9_134726
  L11_134728.amount = L5_134722 * L10_134727
  A0_134717.rewards = {L11_134728}
  local L15_134732 = A0_134717.add_item, A0_134717, A1_134718, L11_134728, A0_134717
  L15_134732(A0_134717, A1_134718, L11_134728, A0_134717)
  local L16_134733 = A0_134717
  L15_134732 = L2_134719.fill_rune_name
  L16_134733 = L3_134720
  local L15_134732, L14_134731 = L15_134732(L16_134733, L4_134721), L4_134721
  L16_134733 = A0_134717.skip_available
  L16_134733[L15_134732] = true
end

L5_134687.execute_impl_titan_rune = L6_134688
return L5_134687
