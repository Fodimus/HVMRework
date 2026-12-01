local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = 86400
L3_1 = 25567
L4_1 = 1900
L5_1 = 4
L6_1 = 1970
L7_1 = 7
L8_1 = 365

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = A0_2 / 3600
  L1_2 = L1_2(L2_2)
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L1_2 / 24
  L2_2 = L2_2(L3_2)
  if L2_2 < 0 then
    L2_2 = 0
  end
  return L2_2
end

L1_1.day_of_time = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = A0_2 / 3600
  L1_2 = L1_2(L2_2)
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L1_2 / 24
  L2_2 = L2_2(L3_2)
  return L2_2
end

L1_1.day_of_time_less = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2 + A1_2
  L3_2 = L3_2 / 3600
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L2_2 / 24
  L3_2 = L3_2(L4_2)
  if L3_2 < 0 then
    L3_2 = 0
  end
  return L3_2
end

L1_1.day_of_time_at = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.day_of_time
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 * 24
  L1_2 = L1_2 * 60
  L1_2 = L1_2 * 60
  return L1_2
end

L1_1.day_start_time = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.day_of_time
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L5_1
  L3_2 = L1_2 + L3_2
  L3_2 = L3_2 - 1
  L3_2 = L3_2 / 7
  L2_2 = L2_2(L3_2)
  return L2_2
end

L1_1.week_of_time = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.day_of_time
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.day_of_time
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 == L3_2
  return L2_2
end

L1_1.is_some_day = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.timestamp_to_time
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.hours
  L2_2 = L2_2 * 3600
  L3_2 = L1_2.minutes
  L3_2 = L3_2 * 60
  L2_2 = L2_2 + L3_2
  L3_2 = L1_2.seconds
  L2_2 = L2_2 + L3_2
  return L2_2
end

L1_1.secs_from_day_start = L9_1
L9_1 = {}
L10_1 = 0
L11_1 = 31
L12_1 = 60
L13_1 = 91
L14_1 = 121
L15_1 = 152
L16_1 = 182
L17_1 = 213
L18_1 = 244
L19_1 = 274
L20_1 = 305
L21_1 = 335
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L9_1[4] = L13_1
L9_1[5] = L14_1
L9_1[6] = L15_1
L9_1[7] = L16_1
L9_1[8] = L17_1
L9_1[9] = L18_1
L9_1[10] = L19_1
L9_1[11] = L20_1
L9_1[12] = L21_1
L10_1 = {}
L11_1 = 0
L12_1 = 31
L13_1 = 59
L14_1 = 90
L15_1 = 120
L16_1 = 151
L17_1 = 181
L18_1 = 212
L19_1 = 243
L20_1 = 273
L21_1 = 304
L22_1 = 334
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L10_1[4] = L14_1
L10_1[5] = L15_1
L10_1[6] = L16_1
L10_1[7] = L17_1
L10_1[8] = L18_1
L10_1[9] = L19_1
L10_1[10] = L20_1
L10_1[11] = L21_1
L10_1[12] = L22_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2 % 4
  if L1_2 ~= 0 or A0_2 == 0 then
    L1_2 = L10_1
    return L1_2
  else
    L1_2 = L9_1
    return L1_2
  end
end

L12_1 = {}
L13_1 = 31
L14_1 = 29
L15_1 = 31
L16_1 = 30
L17_1 = 31
L18_1 = 30
L19_1 = 31
L20_1 = 31
L21_1 = 30
L22_1 = 31
L23_1 = 30
L24_1 = 31
L12_1[1] = L13_1
L12_1[2] = L14_1
L12_1[3] = L15_1
L12_1[4] = L16_1
L12_1[5] = L17_1
L12_1[6] = L18_1
L12_1[7] = L19_1
L12_1[8] = L20_1
L12_1[9] = L21_1
L12_1[10] = L22_1
L12_1[11] = L23_1
L12_1[12] = L24_1
L13_1 = {}
L14_1 = 31
L15_1 = 28
L16_1 = 31
L17_1 = 30
L18_1 = 31
L19_1 = 30
L20_1 = 31
L21_1 = 31
L22_1 = 30
L23_1 = 31
L24_1 = 30
L25_1 = 31
L13_1[1] = L14_1
L13_1[2] = L15_1
L13_1[3] = L16_1
L13_1[4] = L17_1
L13_1[5] = L18_1
L13_1[6] = L19_1
L13_1[7] = L20_1
L13_1[8] = L21_1
L13_1[9] = L22_1
L13_1[10] = L23_1
L13_1[11] = L24_1
L13_1[12] = L25_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2 % 4
  if L1_2 ~= 0 or A0_2 == 0 then
    L1_2 = L13_1
    return L1_2
  else
    L1_2 = L12_1
    return L1_2
  end
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L14_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2[A1_2]
  return L2_2
end

L1_1.days_in_month = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  if 0 <= A0_2 then
    L1_2 = math
    L1_2 = L1_2.floor
    L2_2 = A0_2 / 4
    L1_2 = L1_2(L2_2)
    L2_2 = math
    L2_2 = L2_2.floor
    L3_2 = A0_2 / 100
    L2_2 = L2_2(L3_2)
    L1_2 = L1_2 - L2_2
    L2_2 = math
    L2_2 = L2_2.floor
    L3_2 = A0_2 / 400
    L2_2 = L2_2(L3_2)
    L1_2 = L1_2 + L2_2
    if L1_2 then
      goto lbl_25
    end
  end
  L1_2 = L15_1
  L2_2 = A0_2 + 1
  L2_2 = -L2_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 + 1
  L1_2 = -L1_2
  ::lbl_25::
  return L1_2
end

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = A0_2
  L3_2 = L3_1
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2 / 86400
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 + L4_2
  L2_2 = L2_2 % 86400
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2 / 3600
  L4_2 = L4_2(L5_2)
  L1_2.hours = L4_2
  L2_2 = L2_2 % 3600
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2 / 60
  L4_2 = L4_2(L5_2)
  L1_2.minutes = L4_2
  L4_2 = L2_2 % 60
  L1_2.seconds = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L8_1
  L5_2 = L3_2 / L5_2
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L4_2 - 1
  L6_2 = L6_2 / 4
  L5_2 = L5_2(L6_2)
  L6_2 = L8_1
  L6_2 = L6_2 * L4_2
  L5_2 = L5_2 + L6_2
  while L3_2 < L5_2 do
    L4_2 = L4_2 - 1
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = L4_2 - 1
    L7_2 = L7_2 / 4
    L6_2 = L6_2(L7_2)
    L7_2 = L8_1
    L7_2 = L7_2 * L4_2
    L5_2 = L6_2 + L7_2
  end
  L3_2 = L3_2 - L5_2
  L6_2 = L4_1
  L6_2 = L4_2 + L6_2
  L1_2.year = L6_2
  L6_2 = L11_1
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L7_2 = 12
  while true do
    L8_2 = L6_2[L7_2]
    if not (L3_2 < L8_2) then
      break
    end
    L7_2 = L7_2 - 1
  end
  L1_2.month = L7_2
  L8_2 = L3_2 + 1
  L1_2.day_of_year = L8_2
  L8_2 = L5_1
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = L1_2.year
  L11_2 = L6_1
  L10_2 = L10_2 - L11_2
  L11_2 = L7_1
  L10_2 = L10_2 % L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = math
  L10_2 = L10_2.floor
  L11_2 = L8_1
  L12_2 = L7_1
  L11_2 = L11_2 % L12_2
  L10_2 = L10_2(L11_2)
  L9_2 = L9_2 * L10_2
  L8_2 = L8_2 + L9_2
  L9_2 = L15_1
  L10_2 = L1_2.year
  L10_2 = L10_2 - 1
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 + L9_2
  L9_2 = L15_1
  L10_2 = L6_1
  L10_2 = L10_2 - 1
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 - L9_2
  L8_2 = L8_2 + L3_2
  if L8_2 < 0 then
    L9_2 = L7_1
    L8_2 = L8_2 + L9_2
  end
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = L8_2 + 6
  L11_2 = L7_1
  L10_2 = L10_2 % L11_2
  L9_2 = L9_2(L10_2)
  L8_2 = L9_2
  L9_2 = L8_2 + 1
  L1_2.day_of_week = L9_2
  L9_2 = L6_2[L7_2]
  L9_2 = L3_2 - L9_2
  L9_2 = L9_2 + 1
  L1_2.day_of_month = L9_2
  return L1_2
end

L1_1.timestamp_to_time = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.month
  L1_2 = L1_2 - 1
  L2_2 = A0_2.year
  L3_2 = L4_1
  L2_2 = L2_2 - L3_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L2_2 - 1
  L4_2 = L4_2 / 4
  L3_2 = L3_2(L4_2)
  L4_2 = L11_1
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2 + 1
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 - 1
  L4_2 = 365 * L2_2
  L3_2 = L3_2 + L4_2
  L4_2 = A0_2.day_of_month
  L3_2 = L3_2 + L4_2
  L4_2 = L3_1
  L3_2 = L3_2 - L4_2
  L4_2 = A0_2.hours
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 * 3600
  L5_2 = A0_2.minutes
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 * 60
  L4_2 = L4_2 + L5_2
  L5_2 = A0_2.seconds
  if not L5_2 then
    L5_2 = 0
  end
  L4_2 = L4_2 + L5_2
  L5_2 = L3_2 * 86400
  L4_2 = L4_2 + L5_2
  return L4_2
end

L1_1.time_to_timestamp = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.year
  L2_2 = "-"
  L3_2 = A0_2.month
  L4_2 = "-"
  L5_2 = A0_2.day_of_month
  L6_2 = "T"
  L7_2 = A0_2.hours
  L8_2 = "-"
  L9_2 = A0_2.minutes
  L10_2 = "-"
  L11_2 = A0_2.seconds
  L12_2 = "Z"
  L1_2 = L1_2 .. L2_2 .. L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
  return L1_2
end

L1_1.object_to_iso = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not A0_2 then
    L2_2 = ""
    return L2_2
  end
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L2_1
  L3_2 = A0_2 / L3_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1
  L3_2 = L2_2 * L3_2
  L3_2 = A0_2 - L3_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L3_2 / 3600
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2 * 60
  L5_2 = L5_2 * 60
  L3_2 = L3_2 - L5_2
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L3_2 / 60
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2 * 60
  L3_2 = L3_2 - L6_2
  L6_2 = ""
  if L2_2 ~= 0 then
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["time.dd_hh"]
    L10_2 = string
    L10_2 = L10_2.format
    L11_2 = "%d"
    L12_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.dd = L10_2
    L10_2 = string
    L10_2 = L10_2.format
    L11_2 = "%02d"
    L12_2 = L4_2
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.hh = L10_2
    L8_2[1] = L9_2
    return L7_2(L8_2)
  elseif L4_2 ~= 0 then
    if L5_2 == 0 and A1_2 then
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["time.hh"]
      L10_2 = string
      L10_2 = L10_2.format
      L11_2 = "%d"
      L12_2 = L4_2
      L10_2 = L10_2(L11_2, L12_2)
      L8_2.hh = L10_2
      L8_2[1] = L9_2
      return L7_2(L8_2)
    end
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["time.hh_mm"]
    L10_2 = string
    L10_2 = L10_2.format
    L11_2 = "%d"
    L12_2 = L4_2
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.hh = L10_2
    L10_2 = string
    L10_2 = L10_2.format
    L11_2 = "%02d"
    L12_2 = L5_2
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.mm = L10_2
    L8_2[1] = L9_2
    return L7_2(L8_2)
  else
    if A1_2 and 0 < L5_2 then
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["time.mm"]
      L10_2 = string
      L10_2 = L10_2.format
      L11_2 = "%d"
      L12_2 = L5_2
      L10_2 = L10_2(L11_2, L12_2)
      L8_2.mm = L10_2
      L8_2[1] = L9_2
      return L7_2(L8_2)
    end
    if A1_2 and L5_2 == 0 then
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["time.ss"]
      L10_2 = string
      L10_2 = L10_2.format
      L11_2 = "%02d"
      L12_2 = L3_2
      L10_2 = L10_2(L11_2, L12_2)
      L8_2.ss = L10_2
      L8_2[1] = L9_2
      return L7_2(L8_2)
    end
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["time.mm_ss"]
    L10_2 = string
    L10_2 = L10_2.format
    L11_2 = "%d"
    L12_2 = L5_2
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.mm = L10_2
    L10_2 = string
    L10_2 = L10_2.format
    L11_2 = "%02d"
    L12_2 = L3_2
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.ss = L10_2
    L8_2[1] = L9_2
    return L7_2(L8_2)
  end
end

L1_1.timediff_tostring = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2 / 3600
  L2_2 = L2_2(L3_2)
  A0_2 = A0_2 % 3600
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2 / 60
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2 % 60
  L4_2 = L4_2(L5_2)
  if L2_2 ~= 0 then
    if L3_2 == 0 and A1_2 then
      L5_2 = L0_1.format
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2["time.hh"]
      L8_2 = string
      L8_2 = L8_2.format
      L9_2 = "%d"
      L10_2 = L2_2
      L8_2 = L8_2(L9_2, L10_2)
      L6_2.hh = L8_2
      L6_2[1] = L7_2
      return L5_2(L6_2)
    end
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["time.hh_mm"]
    L8_2 = string
    L8_2 = L8_2.format
    L9_2 = "%d"
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.hh = L8_2
    L8_2 = string
    L8_2 = L8_2.format
    L9_2 = "%02d"
    L10_2 = L3_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.mm = L8_2
    L6_2[1] = L7_2
    return L5_2(L6_2)
  else
    if A1_2 and 0 < L3_2 then
      L5_2 = L0_1.format
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2["time.mm"]
      L8_2 = string
      L8_2 = L8_2.format
      L9_2 = "%d"
      L10_2 = L3_2
      L8_2 = L8_2(L9_2, L10_2)
      L6_2.mm = L8_2
      L6_2[1] = L7_2
      return L5_2(L6_2)
    end
    if A1_2 and L3_2 == 0 then
      L5_2 = L0_1.format
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2["time.ss"]
      L8_2 = string
      L8_2 = L8_2.format
      L9_2 = "%02d"
      L10_2 = L4_2
      L8_2 = L8_2(L9_2, L10_2)
      L6_2.ss = L8_2
      L6_2[1] = L7_2
      return L5_2(L6_2)
    end
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["time.mm_ss"]
    L8_2 = string
    L8_2 = L8_2.format
    L9_2 = "%d"
    L10_2 = L3_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.mm = L8_2
    L8_2 = string
    L8_2 = L8_2.format
    L9_2 = "%02d"
    L10_2 = L4_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.ss = L8_2
    L6_2[1] = L7_2
    return L5_2(L6_2)
  end
end

L1_1.timediff_to_hms_string = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = L2_1
  L2_2 = A0_2 / L2_2
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1
  L2_2 = L1_2 * L2_2
  L2_2 = A0_2 - L2_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L2_2 / 3600
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 * 60
  L4_2 = L4_2 * 60
  L2_2 = L2_2 - L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2 / 60
  L4_2 = L4_2(L5_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["time.timeofday_hh_mm"]
  L8_2 = string
  L8_2 = L8_2.format
  L9_2 = "%d"
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.hh = L8_2
  L8_2 = string
  L8_2 = L8_2.format
  L9_2 = "%02d"
  L10_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.mm = L8_2
  L6_2[1] = L7_2
  return L5_2(L6_2)
end

L1_1.timeofday_tostring = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "table" then
    L1_2 = L1_1.timestamp_to_time
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2 = L1_2
  end
  L1_2 = A0_2.hours
  if L1_2 == 0 then
    L1_2 = A0_2.minutes
    if L1_2 == 0 then
      L1_2 = L1_1.format_date
      L2_2 = A0_2
      return L1_2(L2_2)
    end
  end
  L1_2 = A0_2.seconds
  if L1_2 == 0 then
    L1_2 = string
    L1_2 = L1_2.format
    L2_2 = "%d.%d.%d %02d:%02d"
    L3_2 = A0_2.year
    L4_2 = A0_2.month
    L5_2 = A0_2.day_of_month
    L6_2 = A0_2.hours
    L7_2 = A0_2.minutes
    return L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end
  L1_2 = string
  L1_2 = L1_2.format
  L2_2 = "%d.%d.%d %02d:%02d:%02d"
  L3_2 = A0_2.year
  L4_2 = A0_2.month
  L5_2 = A0_2.day_of_month
  L6_2 = A0_2.hours
  L7_2 = A0_2.minutes
  L8_2 = A0_2.seconds
  return L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
end

L1_1.format_date_time = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "table" then
    L1_2 = L1_1.timestamp_to_time
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2 = L1_2
  end
  L1_2 = string
  L1_2 = L1_2.format
  L2_2 = "%d.%d.%d"
  L3_2 = A0_2.year
  L4_2 = A0_2.month
  L5_2 = A0_2.day_of_month
  return L1_2(L2_2, L3_2, L4_2, L5_2)
end

L1_1.format_date = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = A0_2 / 60
  L1_2 = L1_2(L2_2)
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2 % 60
  L2_2 = L2_2(L3_2)
  L3_2 = string
  L3_2 = L3_2.format
  L4_2 = "%02d:%02d"
  L5_2 = L1_2
  L6_2 = L2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L1_1.format_time = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2 = A0_2 % 86400
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = A0_2 / 3600
  L1_2 = L1_2(L2_2)
  A0_2 = A0_2 % 3600
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2 / 60
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2 % 60
  L3_2 = L3_2(L4_2)
  L4_2 = string
  L4_2 = L4_2.format
  L5_2 = "%02d:%02d:%02d"
  L6_2 = L1_2
  L7_2 = L2_2
  L8_2 = L3_2
  return L4_2(L5_2, L6_2, L7_2, L8_2)
end

L1_1.format_full_time = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.match
  L3_2 = "^(%d%d%d%d)%-?(%d?%d?)%-?(%d?%d?)T"
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  if L2_2 == "" then
    L2_2 = 1
  end
  if L3_2 == "" then
    L3_2 = 1
  end
  L4_2 = L1_2
  L5_2 = L2_2
  L6_2 = L3_2
  return L4_2, L5_2, L6_2
end

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.match
  L3_2 = "T(%d%d):?(%d?%d?):?(%d?%d?)"
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  if L2_2 == "" then
    L2_2 = 0
  end
  if L3_2 == "" then
    L3_2 = 0
  end
  L4_2 = L1_2
  L5_2 = L2_2
  L6_2 = L3_2
  return L4_2, L5_2, L6_2
end

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.sub
  L3_2 = -1
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 == "Z" then
    L1_2 = 0
    L2_2 = 0
    return L1_2, L2_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.match
  L3_2 = "([-+])(%d%d):?(%d?%d?)$"
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  L4_2 = L1_2 or L4_2
  if not L1_2 then
    L4_2 = "+"
  end
  L5_2 = L2_2 or L5_2
  if not L2_2 then
    L5_2 = "00"
  end
  if not L3_2 then
    L3_2 = "00"
  end
  L2_2 = L5_2
  L1_2 = L4_2
  L4_2 = tonumber
  L5_2 = L1_2
  L6_2 = L2_2
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = tonumber
  L6_2 = L1_2
  L7_2 = L3_2
  L6_2 = L6_2 .. L7_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  return L4_2, L5_2, L6_2, L7_2
end

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L16_1
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  L4_2 = L17_1
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  L7_2 = L18_1
  L8_2 = A0_2
  L7_2, L8_2 = L7_2(L8_2)
  L9_2 = {}
  L9_2.year = L1_2
  L9_2.month = L2_2
  L9_2.day_of_month = L3_2
  L10_2 = L4_2 + L7_2
  L9_2.hours = L10_2
  L10_2 = L5_2 + L8_2
  L9_2.minutes = L10_2
  L9_2.seconds = L6_2
  return L9_2
end

L1_1.parse_date_time = L19_1
return L1_1
