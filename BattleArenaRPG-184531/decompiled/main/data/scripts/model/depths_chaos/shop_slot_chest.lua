require("utils.common").class((require("model.depths_chaos.shop_slot_item"))).get_def = function(_ARG_0_)
  do
    if _ARG_0_:get_shop():get_slots_def().by_type[_ARG_0_.slot_type] then
      return _ARG_0_:get_shop():get_slots_def().by_type[_ARG_0_.slot_type].variants.by_id[_ARG_0_.variant_id]
    end
  end
end
return (require("utils.common").class((require("model.depths_chaos.shop_slot_item"))))
