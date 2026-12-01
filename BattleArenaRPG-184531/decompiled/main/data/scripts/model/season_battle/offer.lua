local L0_163410, L2_163412, L3_163413 = require, "model.defs", nil
L0_163410 = L0_163410(L2_163412)
L2_163412 = {}
L3_163413 = 86400

function L2_163412.is_started(A0_163414)
  local L1_163415, L2_163416
  L1_163415 = A0_163414.root
  local L1_163415, L3_163417, L5_163419, L6_163420, L7_163421 = L1_163415.season_battle, nil, nil, nil, nil
  L2_163416 = L1_163415.state
  L2_163416 = L2_163416.current_week_id
  if L2_163416 then
    L3_163417 = tonumber
    L5_163419 = L2_163416
    L3_163417 = L3_163417(L5_163419)
    if L3_163417 ~= 0 then
      goto lbl_14
    end
  end
  L3_163417 = false
  do return L3_163417 end
  ::lbl_14::
  L3_163417 = L0_163410.season_battle_weeks
  L3_163417 = L3_163417.by_id
  L3_163417 = L3_163417[L2_163416]
  if not L3_163417 then
    L5_163419 = false
    return L5_163419
  end
  L5_163419 = L3_163417.season
  L6_163420 = L5_163419.first_week
  if not L6_163420 then
    L7_163421 = false
    return L7_163421
  end
  L7_163421 = L6_163420.start_at
  return L7_163421 <= A0_163414.start_at and 0 < A0_163414.bonus
end

function L2_163412.is_active(A0_163422)
  local L1_163423, L2_163424 = A0_163422:is_started(), A0_163422
  if L1_163423 then
    L2_163424 = tonumber
    local L2_163424, L3_163425 = L2_163424(A0_163422.take_at), A0_163422.take_at
    L2_163424 = L2_163424 == 0
    return L2_163424
  end
  L2_163424 = false
  return L2_163424
end

function L2_163412.process_login(A0_163426, A1_163427)
  if not A0_163426:is_started() then
    A0_163426:check_hight_start(A1_163427)
    local L4_163428 = A0_163426.check_hight_start
  end
end

function L2_163412.check_low_start(A0_163429, A1_163430, A2_163431)
  local L3_163432, L4_163433, L5_163434, L6_163435, L7_163436
  L3_163432 = A2_163431.season
  L4_163433 = L3_163432.first_week
  if not L4_163433 then
    return
  end
  L5_163434 = L4_163433.start_at
  L6_163435 = A1_163430 - L5_163434
  L7_163436 = L0_163410.season_battle_settings
  L7_163436 = L7_163436.low_offer_from_start
  if L6_163435 >= L7_163436 then
    L7_163436 = L0_163410.season_battle_seasons
    L7_163436 = L7_163436.by_id
    L7_163436 = L7_163436[A2_163431.season_id + 1]
    if not L7_163436 or not L7_163436.first_week then
      return
    end
    if L7_163436.first_week.start_at - A1_163430 >= L0_163410.season_battle_settings.low_offer_to_end then
      local L8_163437 = math.floor, L2_163412
      L8_163437 = L8_163437(L6_163435 / L2_163412)
      local L10_163438 = A0_163429.start_low_offer, A0_163429, L8_163437
      local L11_163439 = A0_163429, L8_163437, A1_163430
      L10_163438(L11_163439, L8_163437, A1_163430)
      local L12_163440 = L8_163437
    end
  end
end

function L2_163412.check_hight_start(A0_163441, A1_163442)
  local L2_163443
  L2_163443 = A0_163441.root
  local L2_163443, L6_163447, L8_163449, L9_163450, L10_163451, L11_163452 = L2_163443.season_battle, nil, nil, nil, nil, nil
  L8_163449 = L2_163443
  L6_163447 = L2_163443.is_active
  L9_163450 = A1_163442
  L6_163447 = L6_163447(L8_163449, L9_163450)
  if L6_163447 then
    L6_163447 = L2_163443.state
    L6_163447 = L6_163447.progress
    L8_163449 = L0_163410.season_battle_settings
    L8_163449 = L8_163449.hight_offer_progress_limit
    if L6_163447 >= L8_163449 then
      return
    end
    L9_163450 = L2_163443
    L8_163449 = L2_163443.get_my_pass_level
    L8_163449 = L8_163449(L9_163450)
    if L8_163449 ~= "common" then
      return
    end
    L9_163450 = L2_163443.state
    L9_163450 = L9_163450.current_week_id
    if L9_163450 then
      L10_163451 = tonumber
      L11_163452 = L9_163450
      L10_163451 = L10_163451(L11_163452)
      if L10_163451 ~= 0 then
        goto lbl_30
      end
    end
    do return end
    ::lbl_30::
    L10_163451 = L0_163410.season_battle_weeks
    L10_163451 = L10_163451.by_id
    L10_163451 = L10_163451[L9_163450]
    L11_163452 = L10_163451.season
    if not L11_163452.first_week then
      return
    end
    if A1_163442 - L11_163452.first_week.start_at >= L0_163410.season_battle_settings.hight_offer_from_start then
      if not L0_163410.season_battle_seasons.by_id[L10_163451.season_id + 1] or not L0_163410.season_battle_seasons.by_id[L10_163451.season_id + 1].first_week then
        return
      end
      if L0_163410.season_battle_seasons.by_id[L10_163451.season_id + 1].first_week.start_at - A1_163442 >= L0_163410.season_battle_settings.hight_offer_to_end then
        local L12_163453 = L11_163452.first_week, L11_163452.first_week.start_at, A1_163442 - L11_163452.first_week.start_at, L0_163410.season_battle_seasons.by_id[L10_163451.season_id + 1], A0_163441.start_hight_offer, A0_163441, L6_163447
        local L14_163454 = L11_163452.first_week.start_at, A1_163442 - L11_163452.first_week.start_at, L0_163410.season_battle_seasons.by_id[L10_163451.season_id + 1], A0_163441.start_hight_offer, A0_163441, L6_163447, A1_163442
        local L15_163455 = A1_163442 - L11_163452.first_week.start_at, L0_163410.season_battle_seasons.by_id[L10_163451.season_id + 1], A0_163441:start_hight_offer(L6_163447, A1_163442)
      end
    end
  end
end

function L2_163412.start_low_offer(A0_163456, A1_163457, A2_163458)
  A0_163456.bonus = A1_163457 * L0_163410.season_battle_settings.low_offer_bonus
  A0_163456.start_at = A2_163458
end

function L2_163412.start_hight_offer(A0_163459, A1_163460, A2_163461)
  local L3_163462
  L3_163462 = L0_163410.season_battle_settings
  L3_163462 = L3_163462.hight_offer_bonus
  L3_163462 = L3_163462 - A1_163460
  local L4_163463 = math.ceil, L3_163462 / 10
  local L4_163463, L5_163464 = L4_163463(L3_163462 / 10), L3_163462 / 10
  L4_163463 = L4_163463 * 10
  A0_163459.bonus = L4_163463
  A0_163459.start_at = A2_163461
end

function L2_163412.reset(A0_163465)
  A0_163465:clear()
end

function L2_163412.get_bonus(A0_163466)
  return A0_163466.bonus
end

function L2_163412.get_start(A0_163467)
  return A0_163467.start_at
end

function L2_163412.on_purchase(A0_163468, A1_163469)
  A0_163468.take_at = A1_163469
end

return L2_163412
