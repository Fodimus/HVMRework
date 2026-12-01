local L0_148288, L2_148290 = require, "model.defs"
L0_148288 = L0_148288(L2_148290)
L2_148290 = {}

function L2_148290.get_presale_tier(A0_148291)
  local L1_148292, L2_148293, L3_148294
  L1_148292 = 1
  L2_148293 = A0_148291.tier
  if L2_148293 == 0 then
    return L1_148292
  else
    L1_148292 = A0_148291.tier
    L2_148293 = L0_148288.festive_event_presale
    L2_148293 = L2_148293.by_id_sorted
    L3_148294 = #L2_148293
    L3_148294 = L2_148293[L3_148294]
    L3_148294 = L3_148294.id
    if L1_148292 > L3_148294 then
      L1_148292 = L3_148294
    end
  end
  return L1_148292
end

function L2_148290.set_presale_tier(A0_148295, A1_148296)
  local L2_148297, L3_148298
  L2_148297 = L0_148288.festive_event_presale
  L2_148297 = L2_148297.by_id
  L2_148297 = L2_148297[A1_148296]
  if L2_148297 then
    L3_148298 = L2_148297.enable
    if L3_148298 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  A0_148295.tier = A1_148296
  A0_148295.purchases = 0
  A0_148295.free = 0
end

function L2_148290.can_buy(A0_148299)
  local L1_148300, L2_148301, L3_148302, L4_148303, L5_148304, L6_148305 = A0_148299:get_presale_tier(), A0_148299, nil, nil, nil, nil
  L2_148301 = L0_148288.festive_event_presale
  L2_148301 = L2_148301.by_id
  L2_148301 = L2_148301[L1_148300]
  if not L2_148301 then
    L3_148302 = false
    return L3_148302
  end
  L3_148302 = L2_148301.purchases
  L4_148303 = A0_148299.purchases
  L5_148304 = A0_148299.free
  L6_148305 = L3_148302 > L4_148303 and L4_148303 == L5_148304
  return L6_148305
end

function L2_148290.can_take_free(A0_148306)
  local L1_148307, L2_148308, L3_148309, L4_148310, L5_148311 = A0_148306:get_presale_tier(), A0_148306, nil, nil, nil
  L2_148308 = L0_148288.festive_event_presale
  L2_148308 = L2_148308.by_id
  L2_148308 = L2_148308[L1_148307]
  if not L2_148308 then
    L3_148309 = false
    return L3_148309
  end
  L3_148309 = A0_148306.purchases
  L4_148310 = A0_148306.free
  L5_148311 = L3_148309 > L4_148310
  return L5_148311
end

function L2_148290.is_used(A0_148312)
  local L1_148313
  L1_148313 = A0_148312.tier
  L1_148313 = L1_148313 ~= 0
  return L1_148313
end

function L2_148290.on_presale_purchase(A0_148314)
  A0_148314.purchases = A0_148314.purchases + 1
end

function L2_148290.on_take_free(A0_148315)
  local L1_148316, L2_148317, L3_148318, L4_148319 = A0_148315:get_presale_tier(), A0_148315, nil, nil
  L2_148317 = L0_148288.festive_event_presale
  L2_148317 = L2_148317.by_id
  L2_148317 = L2_148317[L1_148316]
  L3_148318 = L2_148317.purchases
  L4_148319 = A0_148315.purchases
  A0_148315.free = A0_148315.free + 1
  if L3_148318 <= L4_148319 then
    local L5_148320, L6_148321 = A0_148315.set_presale_tier, A0_148315, L1_148316 + 1
    L5_148320(L6_148321, L1_148316 + 1)
    local L7_148322 = L1_148316 + 1
    repeat
      do break end -- pseudo-goto
      A0_148315.tier = L1_148316
    until true
  end
end

return L2_148290
