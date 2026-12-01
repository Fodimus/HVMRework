local L0_1, L1_1, L2_1
L0_1 = {}
L1_1 = "[geo_ip]"
L0_1._geo_ip_requests_count = 5

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1._geo_ip_result
  if L1_2 then
    L1_2 = A0_2
    L2_2 = L0_1._geo_ip_result
    L1_2(L2_2)
    return
  end
  L1_2 = L0_1._geo_ip_requests_count
  if L1_2 <= 0 then
    L1_2 = A0_2
    L1_2()
    return
  end
  L1_2 = L0_1._geo_ip_callbacks
  if L1_2 then
    L1_2 = table
    L1_2 = L1_2.insert
    L2_2 = L0_1._geo_ip_callbacks
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
    return
  end
  L1_2 = {}
  L2_2 = A0_2
  L1_2[1] = L2_2
  L0_1._geo_ip_callbacks = L1_2
  L1_2 = require
  L2_2 = "utils.async"
  L1_2 = L1_2(L2_2)
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    while true do
      L0_3 = L0_1._geo_ip_requests_count
      if not (0 < L0_3) then
        break
      end
      L0_3 = log
      L0_3 = L0_3.info
      L1_3 = L1_1
      L2_3 = "request country"
      L3_3 = L0_1._geo_ip_requests_count
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = application
      L0_3 = L0_3.network
      L1_3 = L0_3
      L0_3 = L0_3.SimpleGET
      L2_3 = "https://geoip.rbwtech.net"
      L0_3 = L0_3(L1_3, L2_3)
      if L0_3 then
        L1_3 = L1_2.wait_property
        L2_3 = L0_3
        L3_3 = "Completed"
        L4_3 = true
        L1_3(L2_3, L3_3, L4_3)
        L1_3 = L0_3.Error
        if L1_3 then
          L1_3 = log
          L1_3 = L1_3.info
          L2_3 = L1_1
          L3_3 = "country request network error"
          L4_3 = L0_3.ErrorText
          L1_3(L2_3, L3_3, L4_3)
        else
          L1_3 = log
          L1_3 = L1_3.info
          L2_3 = L1_1
          L3_3 = "country network response"
          L4_3 = L0_3.StatusCode
          L5_3 = L0_3.Data
          L1_3(L2_3, L3_3, L4_3, L5_3)
          L1_3 = L0_3.StatusCode
          if L1_3 == 200 then
            L1_3 = L0_3.Data
            if L1_3 then
              L1_3 = json
              L1_3 = L1_3.decode
              L2_3 = L0_3.Data
              L1_3 = L1_3(L2_3)
            end
            if L1_3 then
              L2_3 = type
              L3_3 = L1_3
              L2_3 = L2_3(L3_3)
              if L2_3 == "table" then
                L0_1._geo_ip_result = L1_3
                break
              end
            end
          end
        end
      else
        L1_3 = log
        L1_3 = L1_3.error
        L2_3 = L1_1
        L3_3 = "country request failed"
        L1_3(L2_3, L3_3)
      end
      L1_3 = L0_1._geo_ip_requests_count
      L1_3 = L1_3 - 1
      L0_1._geo_ip_requests_count = L1_3
    end
    L0_3 = ipairs
    L1_3 = L0_1._geo_ip_callbacks
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L5_3 = L4_3
      L6_3 = L0_1._geo_ip_result
      L5_3(L6_3)
    end
    L0_1._geo_ip_callbacks = nil
  end
  
  L2_2(L3_2, L4_2)
end

L0_1.request_geo_ip = L2_1
return L0_1
