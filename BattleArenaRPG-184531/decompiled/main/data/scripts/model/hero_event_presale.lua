local L0_153476, L2_153478 = require, "model.defs"
L0_153476 = L0_153476(L2_153478)
L2_153478 = {}

function L2_153478.get_presale_tier(A0_153479)
  local L1_153480, L2_153481, L3_153482
  L1_153480 = 1
  L2_153481 = A0_153479.tier
  if L2_153481 == 0 then
    return L1_153480
  else
    L1_153480 = A0_153479.tier
    L2_153481 = L0_153476.hero_event_presale
    L2_153481 = L2_153481.by_id_sorted
    L3_153482 = #L2_153481
    L3_153482 = L2_153481[L3_153482]
    L3_153482 = L3_153482.id
    if L1_153480 > L3_153482 then
      L1_153480 = L3_153482
    end
  end
  return L1_153480
end

function L2_153478.set_presale_tier(A0_153483, A1_153484)
  local L2_153485, L3_153486
  L2_153485 = L0_153476.hero_event_presale
  L2_153485 = L2_153485.by_id
  L2_153485 = L2_153485[A1_153484]
  if L2_153485 then
    L3_153486 = L2_153485.enable
    if L3_153486 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  A0_153483.tier = A1_153484
  A0_153483.purchases = 0
end

function L2_153478.can_buy(A0_153487)
  local L1_153488, L2_153489, L3_153490, L4_153491, L5_153492 = A0_153487:get_presale_tier(), A0_153487, nil, nil, nil
  L2_153489 = L0_153476.hero_event_presale
  L2_153489 = L2_153489.by_id
  L2_153489 = L2_153489[L1_153488]
  if not L2_153489 then
    L3_153490 = false
    return L3_153490
  end
  L3_153490 = L2_153489.purchases
  L4_153491 = A0_153487.purchases
  L5_153492 = L3_153490 > L4_153491
  return L5_153492
end

function L2_153478.is_used(A0_153493)
  local L1_153494
  L1_153494 = A0_153493.tier
  L1_153494 = L1_153494 ~= 0
  return L1_153494
end

function L2_153478.on_presale_purchase(A0_153495)
  A0_153495.purchases = A0_153495.purchases + 1
  if A0_153495.tier == 0 then
    A0_153495.tier = 1
  end
  local L2_153496 = A0_153495.set_presale_tier, A0_153495, A0_153495.tier
  L2_153496(A0_153495, A0_153495.tier + 1)
  local L3_153497 = A0_153495
end

return L2_153478
