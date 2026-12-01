local L0_97398, L5_97403, L6_97404, L7_97405, L8_97406, L9_97407, L10_97408, L11_97409, L12_97410, L13_97411, L14_97412, L15_97413, L19_97417, L20_97418, L21_97419, L22_97420, L23_97421 = require, "utils.common", nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
L0_97398 = L0_97398(L5_97403)
L5_97403 = require
L6_97404 = "utils.time"
L5_97403 = L5_97403(L6_97404)
L6_97404 = require
L7_97405 = "client.social"
L6_97404 = L6_97404(L7_97405)
L7_97405 = require
L8_97406 = "client.canvas_notifications"
L7_97405 = L7_97405(L8_97406)
L8_97406 = 3600
L9_97407 = L8_97406 * 24
L10_97408 = 22 * L8_97406
L11_97409 = 9 * L8_97406
L12_97410 = 3
L13_97411 = 6
L14_97412 = 11
L15_97413 = {
  L19_97417,
  L20_97418,
  L21_97419
}
L19_97417 = L8_97406
L20_97418 = 3 * L8_97406
L21_97419 = 7 * L8_97406
L19_97417 = {
  L20_97418,
  L21_97419,
  L22_97420
}
L20_97418 = 2 * L8_97406
L21_97419 = 6 * L8_97406
L22_97420 = 12 * L8_97406
L20_97418 = {
  L21_97419,
  L22_97420,
  L23_97421,
  28 * L9_97407,
  35 * L9_97407
}
L21_97419 = 7 * L9_97407
L22_97420 = 14 * L9_97407
L23_97421 = 21 * L9_97407
L21_97419 = nil
L22_97420 = 600
L23_97421 = L0_97398.class
L23_97421 = L23_97421(L7_97405)

function L23_97421.schedule_notifications(A0_97490, A1_97491, A2_97492, A3_97493)
  local L4_97494, L5_97495, L6_97496
  L4_97494 = A1_97491 and A1_97491.model
  if not L4_97494 then
    return
  end
  L5_97495 = {}
  L6_97496 = L4_97494.user
  L6_97496 = L6_97496.stats
  L6_97496 = L6_97496.tz
  L6_97496 = L6_97496 or 0
  if L19_97417(A1_97491, A2_97492) then
    L21_97419(L5_97495, "web_notification_newbie_", L20_97418(L8_97406, #L11_97409), L11_97409, A2_97492, L6_97496, A3_97493)
  else
    L21_97419(L5_97495, "web_notification_normal_", L20_97418(L9_97407, #L12_97410), L12_97410, A2_97492, L6_97496, A3_97493)
  end
  local L9_97499 = L21_97419, L5_97495, "web_notification_absent_", L20_97418
  local L10_97500 = L5_97495, "web_notification_absent_", L20_97418(L10_97408, #L13_97411), L13_97411
  local L11_97501 = "web_notification_absent_", L20_97418(L10_97408, #L13_97411), L13_97411, A2_97492
  local L12_97502 = L20_97418(L10_97408, #L13_97411), L13_97411, A2_97492, L6_97496
  local L13_97503 = L13_97411, A2_97492, L6_97496, A3_97493
  L9_97499(L10_97500, L11_97501, L12_97502, L13_97503, A2_97492, L6_97496, A3_97493)
  local L14_97504 = A2_97492
  L9_97499 = L22_97420
  L10_97500 = L5_97495
  return L9_97499(L10_97500)
end

function L23_97421.schedule(A0_97505, A1_97506, A2_97507, A3_97508)
  if not L2_97400.pushes_enabled() then
    return
  end
  local L4_97509, L5_97510 = A0_97505.schedule_notifications, A0_97505, A1_97506
  local L7_97512 = A1_97506, A2_97507, A3_97508
  local L4_97509, L8_97513 = L4_97509(L5_97510, L7_97512, A2_97507, A3_97508), A2_97507
  if L4_97509 then
    L5_97510 = #L4_97509
    if L5_97510 ~= 0 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L5_97510 = L2_97400.schedule_notifications
  L7_97512 = L4_97509
  L5_97510(L7_97512)
end

function L23_97421.cancel_all(A0_97514, A1_97515)
  L2_97400.cancel_notifications()
end

function L23_97421.process(A0_97516, A1_97517, A2_97518)
  if not A1_97517 then
    return
  end
  if L14_97412 == nil then
    log.info("[web_notify]", "register pushes")
    L2_97400.register_push()
    L14_97412 = A2_97518 + 30
    return
  end
  if A2_97518 > L14_97412 then
    log.info("[web_notify]", "schedule pushes")
    L14_97412 = A2_97518 + L15_97413
    local L3_97519, L4_97520 = A0_97516.schedule, A0_97516, A1_97517
    local L5_97521 = A1_97517, A2_97518
    local L6_97522 = A2_97518, L15_97413
    L3_97519(L4_97520, L5_97521, L6_97522, L15_97413)
    local L7_97523 = L15_97413
  end
end

return L23_97421
