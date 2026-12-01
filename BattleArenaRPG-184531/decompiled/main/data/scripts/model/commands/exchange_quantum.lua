local L0_131211, L8_131219 = require, "utils.common"
L0_131211 = L0_131211(L8_131219)
L8_131219 = require
local L8_131219, L2_131213 = L8_131219("model.commands.base"), "model.commands.base"
L2_131213 = require
local L2_131213, L3_131214 = L2_131213("model.defs"), "model.defs"
L3_131214 = require
local L3_131214, L4_131215 = L3_131214("model.hero"), "model.hero"
L4_131215 = require
local L4_131215, L5_131216 = L4_131215("model.constants"), "model.constants"
L5_131216 = require
L5_131216 = L5_131216("utils.unit_utils")
local L6_131217 = L0_131211.class, L8_131219
local L6_131217, L7_131218 = L6_131217(L8_131219), L8_131219
L7_131218 = {}
L7_131218.hero_id = {type = "number"}
L7_131218.item_id = {type = "number"}
L7_131218.item_amount = {type = "number"}
L6_131217.arguments_def = L7_131218

function L7_131218(A0_131220, A1_131221)
  local L3_131222 = L6_131217.baseclass._init, A0_131220, "exchange_quantum"
  local L4_131223 = A0_131220, "exchange_quantum", A1_131221
  L3_131222(L4_131223, "exchange_quantum", A1_131221)
  local L5_131224 = "exchange_quantum"
end

L6_131217._init = L7_131218

function L7_131218(A0_131225, A1_131226)
  local L2_131227, L3_131228, L4_131229, L5_131230
  L2_131227 = A1_131226.ds
  L2_131227 = L2_131227.inventory
  L3_131228 = A0_131225.args
  L3_131228 = L3_131228.hero_id
  L4_131229 = A0_131225.args
  L4_131229 = L4_131229.item_id
  L5_131230 = L2_131213.items
  L5_131230 = L5_131230.by_id
  L5_131230 = L5_131230[L4_131229]
  if not L5_131230 then
    local L6_131231 = A0_131225.throw, "item not exist"
    L6_131231("item not exist")
    local L7_131232 = "item not exist"
  end
  L6_131231 = A1_131226.model
  L6_131231 = L6_131231.heroes
  L6_131231 = L6_131231[L3_131228]
  L7_131232 = L3_131214.check_hero_exist
  L7_131232(A1_131226, L3_131228)
  L7_131232 = L2_131213.units
  L7_131232 = L7_131232.by_id
  L7_131232 = L7_131232[L3_131228]
  if not L0_131211.is_element_in_table(L7_131232.tags, L5_131230.tag) then
    A0_131225.throw("item cant be exchange, wrong tag")
  end
  if L5_131230.category == L4_131215.item_category_types.common_soul_stone then
    if L5_131216.is_premium(L3_131228) then
      A0_131225.throw("item cant be exchange, wrong hero type")
    end
  elseif L5_131230.category == L4_131215.item_category_types.legend_common_soul_stone then
    if not L5_131216.is_legend(L3_131228) then
      A0_131225.throw("item cant be exchange, wrong hero type")
    end
  else
    A0_131225.throw("item cant be exchange, wrong category")
  end
  local L8_131233 = L2_131227.get_items_count, L2_131227, L4_131229
  L8_131233 = L8_131233(L2_131227, L4_131229)
  local L9_131234 = math.min, A0_131225.args
  L9_131234 = L9_131234(A0_131225.args.item_amount, L8_131233)
  local L10_131235 = A0_131225.assert
  L10_131235 = L10_131235(L6_131231:get_stone_item_def(), "should not do anything as there is no soul stone in config for that hero")
  local L11_131236 = A0_131225.add_item, A0_131225, A1_131226
  L11_131236(A0_131225, A1_131226, {
    type = L4_131215.reward_type.item,
    id = L4_131229,
    amount = -L9_131234
  })
  L11_131236 = {}
  A0_131225.rewards = L11_131236
  L11_131236 = {}
  L11_131236.type = L4_131215.reward_type.item
  L11_131236.id = L10_131235.id
  L11_131236.amount = L9_131234
  local L15_131240 = A0_131225.add_item, A0_131225, A1_131226, L11_131236, {}
  L15_131240(A0_131225, A1_131226, L11_131236, {})
  local L16_131241 = A0_131225
  L15_131240 = table
  L15_131240 = L15_131240.insert
  L16_131241 = A0_131225.rewards
  L15_131240(L16_131241, L11_131236)
  local L14_131239 = L11_131236
end

L6_131217.execute_impl = L7_131218
return L6_131217
