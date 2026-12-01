local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "loader.protocol"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "loader.localization"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "loader.version"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "loader.async"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = application
L5_1 = L5_1.max_download_threads
if not L5_1 then
  L5_1 = 8
end
L6_1 = 10485760
L7_1 = "r2"
L4_1.speed_test_timeout = 15
L4_1.speed_test_gap = 1
L8_1 = "[remote]"
L9_1 = {}
L9_1.tables = "gamedata/tables.json"
L10_1 = "content_"
L11_1 = L7_1
L10_1 = L10_1 .. L11_1
L9_1[L10_1] = "content.json"
L9_1.de = "localization_de.json"
L9_1.en = "localization_en.json"
L9_1.es = "localization_es.json"
L9_1.fr = "localization_fr.json"
L9_1.it = "localization_it.json"
L9_1.ja = "localization_ja.json"
L9_1.ko = "localization_ko.json"
L9_1.ptbr = "localization_ptbr.json"
L9_1.ru = "localization_ru.json"
L9_1.zh = "localization_zh.json"
L9_1.tr = "localization_tr.json"
L10_1 = {}
L10_1.loader = true
L10_1.loader_resources = true
L10_1.packs = true

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = "stage"
  L3_2 = L2_1.is_alpha
  L3_2 = L3_2()
  if L3_2 then
    L2_2 = "alpha"
  else
    L3_2 = L2_1.is_prod
    L3_2 = L3_2()
    if L3_2 then
      L2_2 = "prod"
    end
  end
  L3_2 = A0_2.platform
  L4_2 = "_"
  L5_2 = L2_2
  L3_2 = L3_2 .. L4_2 .. L5_2
  L3_2 = A1_2[L3_2]
  if not L3_2 then
    L3_2 = A0_2.platform
    L3_2 = A1_2[L3_2]
    if not L3_2 then
      L3_2 = A1_2.other
    end
  end
  return L3_2
end

L4_1.get_platform = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = coroutine
  L1_2 = L1_2.yield
  L1_2()
  L1_2 = A0_2.process_idle
  if L1_2 then
    L1_2 = A0_2.process_idle
    L1_2()
  end
end

L4_1.do_idle = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.server
  A0_2.server = L2_2
  L2_2 = A1_2.remote_files
  A0_2.remote_files = L2_2
  L2_2 = assert
  L3_2 = A1_2.localization_files
  L4_2 = "localization error"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.localization_files = L2_2
  L2_2 = A1_2.configs_cdn
  A0_2.configs_cdn = L2_2
  L2_2 = A1_2.configs_cdn_list
  A0_2.configs_cdn_list = L2_2
  L2_2 = A1_2.configs_cdn_default
  A0_2.configs_cdn_default = L2_2
  L2_2 = A1_2.platform
  if not L2_2 then
    L2_2 = platform
    L2_2 = L2_2.os
  end
  A0_2.platform = L2_2
  L2_2 = A1_2.speed_test_timeout
  if L2_2 then
    L2_2 = A1_2.speed_test_timeout
    A0_2.speed_test_timeout = L2_2
  end
  L2_2 = A1_2.speed_test_gap
  if L2_2 then
    L2_2 = A1_2.speed_test_gap
    A0_2.speed_test_gap = L2_2
  end
end

L4_1.configure = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = string
  L3_2 = L3_2.match
  L4_2 = A1_2
  L5_2 = "^.+/([%w_.]+)$"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = string
  L4_2 = L4_2.gsub
  L5_2 = A0_2
  L6_2 = "{(%w+)}"
  L7_2 = {}
  L7_2.filename = L3_2
  L7_2.h = A2_2
  L8_2 = L7_1
  L7_2.rev = L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = L8_1
  L7_2 = A1_2
  L8_2 = "->"
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  return L4_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.configs_cdn
  if not L3_2 then
    L3_2 = A0_2.server
    L4_2 = A1_2
    L3_2 = L3_2 .. L4_2
    return L3_2
  end
  L3_2 = L11_1
  L4_2 = A0_2.configs_cdn
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L4_1.get_config_url = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = application
  L4_2 = L4_2.app
  L5_2 = L4_2
  L4_2 = L4_2.GetCacheFreeSpace
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1
  L5_2 = A1_2 + L5_2
  if L4_2 <= L5_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = L8_1
    L7_2 = "cache size error"
    L5_2(L6_2, L7_2)
    L5_2 = application
    L5_2 = L5_2.stat
    L6_2 = L5_2
    L5_2 = L5_2.send_event
    L7_2 = "app_start"
    L8_2 = {}
    L9_2 = A3_2 or L9_2
    if not A3_2 then
      L9_2 = "first"
    end
    L8_2.k1 = L9_2
    L9_2 = application
    L9_2 = L9_2.get_start_time
    L9_2 = L9_2()
    L8_2.count = L9_2
    L8_2.k2 = "free_space_error"
    L8_2.value = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A2_2
    L5_2 = A2_2.on_download_files_error
    L7_2 = "need_free_space"
    L5_2(L6_2, L7_2)
    L5_2 = application
    L5_2 = L5_2.app
    L5_2.ScreenKeepOn = false
    L5_2 = true
    return L5_2
  end
  L5_2 = false
  return L5_2
end

L4_1.check_free_space = L12_1
L12_1 = 1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = L4_1
  L4_2 = L3_2
  L3_2 = L3_2.check_free_space
  L5_2 = 0
  L6_2 = A2_2
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.remote_files
  L3_2 = L3_2.speed
  if not L3_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = next
  L5_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2)
  if not L5_2 then
    L6_2 = true
    return L6_2
  end
  L6_2 = application
  L6_2 = L6_2.app
  L6_2.ScreenKeepOn = true
  L6_2 = A0_2.configs_cdn_default
  if L6_2 then
    L6_2 = A0_2.configs_cdn_default
    A0_2.configs_cdn = L6_2
  end
  L6_2 = A0_2.configs_cdn
  if L6_2 then
    L6_2 = A0_2.configs_cdn
    if L6_2 == "server" then
      A0_2.configs_cdn = nil
    end
  end
  L6_2 = log
  L6_2 = L6_2.info
  L7_2 = L8_1
  L8_2 = "start select_configs_cdn"
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.configs_cdn_list
  if L6_2 then
    L6_2 = {}
    L7_2 = ipairs
    L8_2 = A0_2.configs_cdn_list
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_1
      L13_2 = L11_2
      L14_2 = L4_2
      L15_2 = L5_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = log
      L13_2 = L13_2.info
      L14_2 = L8_1
      L15_2 = "start test cdn from"
      L16_2 = L12_2
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = application
      L13_2 = L13_2.resources
      L13_2 = L13_2.CachePath
      L14_2 = "/speed_test_"
      L15_2 = Sandbox
      L15_2 = L15_2.utils
      L15_2 = L15_2.MD5
      L16_2 = L12_2
      L15_2 = L15_2(L16_2)
      L16_2 = tostring
      L17_2 = L12_1
      L16_2 = L16_2(L17_2)
      L17_2 = ".dat"
      L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
      L14_2 = L12_1
      L14_2 = L14_2 + 1
      L12_1 = L14_2
      L14_2 = application
      L14_2 = L14_2.network
      L15_2 = L14_2
      L14_2 = L14_2.GETFile
      L16_2 = L12_2
      L17_2 = L13_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      if L14_2 then
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L6_2
        L17_2 = {}
        L17_2.url = L11_2
        L17_2.req = L14_2
        L17_2.file = L13_2
        L17_2.priority = L10_2
        L15_2(L16_2, L17_2)
      else
        L15_2 = log
        L15_2 = L15_2.error
        L16_2 = L8_1
        L17_2 = "failed start request:"
        L18_2 = L12_2
        L15_2(L16_2, L17_2, L18_2)
      end
    end
    L7_2 = os
    L7_2 = L7_2.timems
    L7_2 = L7_2()
    L8_2 = A0_2.speed_test_timeout
    L8_2 = L8_2 * 1000
    L8_2 = L7_2 + L8_2
    L9_2 = log
    L9_2 = L9_2.info
    L10_2 = L8_1
    L11_2 = "cnd_test begin:"
    L12_2 = L7_2
    L13_2 = "->"
    L14_2 = L8_2
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = 0
    L10_2 = {}
    while true do
      L11_2 = #L6_2
      if not (L9_2 < L11_2) then
        break
      end
      L11_2 = ipairs
      L12_2 = L6_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L15_2.req
        if L16_2 then
          L16_2 = L15_2.req
          L16_2 = L16_2.Completed
          if L16_2 then
            L16_2 = L15_2.req
            L16_2 = L16_2.Error
            if not L16_2 then
              L16_2 = L15_2.req
              L16_2 = L16_2.StatusCode
              if L16_2 == 200 then
                L16_2 = Sandbox
                L16_2 = L16_2.utils
                L16_2 = L16_2.MD5File
                L17_2 = L15_2.file
                L18_2 = application
                L18_2 = L18_2.resources
                L16_2 = L16_2(L17_2, L18_2)
                if not L16_2 then
                  L16_2 = "failed"
                end
                if L16_2 == L5_2 then
                  L17_2 = application
                  L17_2 = L17_2.stat
                  L18_2 = L17_2
                  L17_2 = L17_2.send_event
                  L19_2 = "app_start"
                  L20_2 = {}
                  L20_2.k1 = "cdn_stats"
                  L21_2 = Sandbox
                  L21_2 = L21_2.utils
                  L21_2 = L21_2.MD5
                  L22_2 = L15_2.url
                  L21_2 = L21_2(L22_2)
                  L20_2.k2 = L21_2
                  L20_2.k3 = "success"
                  L21_2 = math
                  L21_2 = L21_2.floor
                  L22_2 = os
                  L22_2 = L22_2.timems
                  L22_2 = L22_2()
                  L22_2 = L22_2 - L7_2
                  L21_2 = L21_2(L22_2)
                  L20_2.count = L21_2
                  L17_2(L18_2, L19_2, L20_2)
                  L17_2 = next
                  L18_2 = L10_2
                  L17_2 = L17_2(L18_2)
                  if not L17_2 then
                    L17_2 = os
                    L17_2 = L17_2.timems
                    L17_2 = L17_2()
                    L18_2 = A0_2.speed_test_gap
                    L18_2 = L18_2 * 1000
                    L8_2 = L17_2 + L18_2
                    L17_2 = log
                    L17_2 = L17_2.info
                    L18_2 = L8_1
                    L19_2 = "cnd_test set finish time:"
                    L20_2 = L8_2
                    L17_2(L18_2, L19_2, L20_2)
                  end
                  L17_2 = table
                  L17_2 = L17_2.insert
                  L18_2 = L10_2
                  L19_2 = L15_2
                  L17_2(L18_2, L19_2)
                  L15_2.req = nil
                  L9_2 = L9_2 + 1
                  L17_2 = log
                  L17_2 = L17_2.info
                  L18_2 = L8_1
                  L19_2 = "success response url:"
                  L20_2 = L15_2.url
                  L21_2 = L9_2
                  L17_2(L18_2, L19_2, L20_2, L21_2)
                  break
                else
                  L17_2 = log
                  L17_2 = L17_2.error
                  L18_2 = L8_1
                  L19_2 = "cnd_test invalid md5"
                  L20_2 = L16_2
                  L21_2 = L5_2
                  L17_2(L18_2, L19_2, L20_2, L21_2)
                end
            end
            else
              L16_2 = log
              L16_2 = L16_2.error
              L17_2 = L8_1
              L18_2 = "cnd_test failed:"
              L19_2 = L15_2.req
              L19_2 = L19_2.StatusCode
              L20_2 = L15_2.req
              L20_2 = L20_2.ErrorText
              L16_2(L17_2, L18_2, L19_2, L20_2)
            end
            L16_2 = application
            L16_2 = L16_2.stat
            L17_2 = L16_2
            L16_2 = L16_2.send_event
            L18_2 = "app_start"
            L19_2 = {}
            L19_2.k1 = "cdn_stats"
            L20_2 = Sandbox
            L20_2 = L20_2.utils
            L20_2 = L20_2.MD5
            L21_2 = L15_2.url
            L20_2 = L20_2(L21_2)
            L19_2.k2 = L20_2
            L19_2.k3 = "fail"
            L20_2 = math
            L20_2 = L20_2.floor
            L21_2 = os
            L21_2 = L21_2.timems
            L21_2 = L21_2()
            L21_2 = L21_2 - L7_2
            L20_2 = L20_2(L21_2)
            L19_2.count = L20_2
            L16_2(L17_2, L18_2, L19_2)
            L15_2.req = nil
            L9_2 = L9_2 + 1
          end
        end
      end
      L11_2 = os
      L11_2 = L11_2.timems
      L11_2 = L11_2()
      if L8_2 < L11_2 then
        L11_2 = next
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        if not L11_2 then
          L11_2 = application
          L11_2 = L11_2.stat
          L12_2 = L11_2
          L11_2 = L11_2.send_event
          L13_2 = "app_start"
          L14_2 = {}
          L15_2 = A1_2 or L15_2
          if not A1_2 then
            L15_2 = "first"
          end
          L14_2.k1 = L15_2
          L15_2 = application
          L15_2 = L15_2.get_start_time
          L15_2 = L15_2()
          L14_2.count = L15_2
          L14_2.k2 = "cdn_speed"
          L14_2.k3 = "timeout"
          L14_2.value = 0
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = log
          L11_2 = L11_2.error
          L12_2 = L8_1
          L13_2 = "select_configs_cdn timeout"
          L11_2(L12_2, L13_2)
        end
        break
      end
      L12_2 = A0_2
      L11_2 = A0_2.do_idle
      L11_2(L12_2)
    end
    L11_2 = next
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L11_2 = table
      L11_2 = L11_2.sort
      L12_2 = L10_2
      
      function L13_2(A0_3, A1_3)
        local L2_3, L3_3
        L2_3 = A0_3.priority
        L3_3 = A1_3.priority
        L2_3 = L2_3 < L3_3
        return L2_3
      end
      
      L11_2(L12_2, L13_2)
      L11_2 = L10_2[1]
      L11_2 = L11_2.url
      A0_2.configs_cdn = L11_2
    end
  end
  L6_2 = log
  L6_2 = L6_2.info
  L7_2 = L8_1
  L8_2 = "finished select_configs_cdn"
  L9_2 = A0_2.configs_cdn
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = application
  L6_2 = L6_2.app
  L6_2.ScreenKeepOn = false
  L6_2 = true
  return L6_2
end

L4_1.select_configs_cdn = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = application
  L1_2 = L1_2.content
  L3_2 = L1_2
  L2_2 = L1_2.GetDownloadedSize
  L2_2 = L2_2(L3_2)
  L3_2 = nx
  L3_2 = L3_2.ContentManager
  L3_2 = L3_2[3]
  L3_2 = L3_2.GetTotalDownloadedSize
  if L3_2 then
    L4_2 = L1_2
    L3_2 = L1_2.GetTotalDownloadedSize
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L4_2 = L1_2
  L3_2 = L1_2.GetTotalDownloadSize
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2 * 10
  L5_2 = L5_2 / L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.stat_progress
  if L4_2 > L5_2 then
    while true do
      L5_2 = A0_2.stat_progress
      if not (L4_2 > L5_2) then
        break
      end
      L5_2 = A0_2.stat_progress
      L5_2 = L5_2 + 1
      A0_2.stat_progress = L5_2
      L5_2 = application
      L5_2 = L5_2.stat
      L6_2 = L5_2
      L5_2 = L5_2.send_event
      L7_2 = "app_start"
      L8_2 = {}
      L9_2 = A0_2.seq
      if not L9_2 then
        L9_2 = "first"
      end
      L8_2.k1 = L9_2
      L9_2 = application
      L9_2 = L9_2.get_start_time
      L9_2 = L9_2()
      L8_2.count = L9_2
      L9_2 = "static_load_"
      L10_2 = tostring
      L11_2 = A0_2.stat_progress
      L11_2 = L11_2 * 10
      L10_2 = L10_2(L11_2)
      L9_2 = L9_2 .. L10_2
      L8_2.k2 = L9_2
      L8_2.value = L2_2
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L4_1.update_stat_progress = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A1_2 * 10
  L4_2 = L4_2 / A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.stat_bundle_progress
  if L3_2 > L4_2 then
    A0_2.stat_bundle_progress = L3_2
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "app_start"
    L7_2 = {}
    L8_2 = A0_2.seq
    if not L8_2 then
      L8_2 = "first"
    end
    L7_2.k1 = L8_2
    L8_2 = application
    L8_2 = L8_2.get_start_time
    L8_2 = L8_2()
    L7_2.count = L8_2
    L8_2 = "bundle_load_"
    L9_2 = tostring
    L10_2 = L3_2 * 10
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 .. L9_2
    L7_2.k2 = L8_2
    L7_2.value = A1_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L4_1.update_bundle_stat_progress = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = string
  L2_2 = L2_2.match
  L3_2 = A1_2
  L4_2 = "//(.-)/.*"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = A1_2
  end
  if L2_2 == "p.fxtools.gl" then
    L3_2 = string
    L3_2 = L3_2.match
    L4_2 = A1_2
    L5_2 = "cloudfront%-cdn"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L2_2 = "fxtools-direct"
  end
  else
    L3_2 = string
    L3_2 = L3_2.match
    L4_2 = L2_2
    L5_2 = "kxcdn%.com"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L2_2 = "kxcdn.com"
    else
      L3_2 = string
      L3_2 = L3_2.match
      L4_2 = L2_2
      L5_2 = "cloudfront%.net"
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L2_2 = "cloudfront.net"
      end
    end
  end
  return L2_2
end

L4_1.get_cdn_url_for_stat = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = L4_1
  L4_2 = L3_2
  L3_2 = L3_2.check_free_space
  L5_2 = 0
  L6_2 = A2_2
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = application
  L3_2 = L3_2.app
  L4_2 = L3_2
  L3_2 = L3_2.CallExtension
  L5_2 = "load_compressed_data_bundle"
  L6_2 = "battle_canvas"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[remote]"
    L6_2 = "no compressed data bundle download id"
    L4_2(L5_2, L6_2)
    L4_2 = true
    return L4_2
  end
  A0_2.stat_bundle_progress = 0
  L4_2 = false
  L5_2 = false
  L6_2 = nil
  L7_2 = nil
  while not L5_2 do
    L8_2 = application
    L8_2 = L8_2.app
    L9_2 = L8_2
    L8_2 = L8_2.CallExtension
    L10_2 = "get_compressed_data_bundle_progress"
    L11_2 = L3_2
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    if L9_2 then
      L10_2 = log
      L10_2 = L10_2.info
      L11_2 = "[remote]"
      L12_2 = "compressed data bundle get progress err"
      L13_2 = L9_2
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = false
      return L10_2
    end
    L10_2 = json
    L10_2 = L10_2.decode
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L8_2 = L10_2
    if L8_2 then
      L10_2 = L8_2.status
      if L10_2 == "error" then
        L10_2 = log
        L10_2 = L10_2.info
        L11_2 = "[remote]"
        L12_2 = "compressed data bundle loading err"
        L13_2 = L8_2.status
        L10_2(L11_2, L12_2, L13_2)
        L10_2 = false
        return L10_2
      else
        L10_2 = L8_2.status
        if L10_2 == "done" then
          L5_2 = true
        else
          L10_2 = L8_2.status
          if L10_2 == "download_data" then
            L4_2 = true
          end
        end
      end
      L10_2 = tonumber
      L11_2 = L8_2.loaded
      L10_2 = L10_2(L11_2)
      L11_2 = tonumber
      L12_2 = L8_2.total
      L11_2 = L11_2(L12_2)
      L7_2 = L11_2
      L6_2 = L10_2
      if L4_2 and L6_2 and L7_2 then
        L10_2 = A2_2.stage_count
        if not L10_2 then
          L11_2 = A2_2
          L10_2 = A2_2.set_stage_count
          L12_2 = 2
          L10_2(L11_2, L12_2)
        end
        L11_2 = A2_2
        L10_2 = A2_2.update_size
        L12_2 = L6_2
        L13_2 = L7_2
        L10_2(L11_2, L12_2, L13_2)
        L11_2 = A0_2
        L10_2 = A0_2.update_bundle_stat_progress
        L12_2 = L6_2
        L13_2 = L7_2
        L10_2(L11_2, L12_2, L13_2)
      end
    end
    L11_2 = A0_2
    L10_2 = A0_2.do_idle
    L10_2(L11_2)
  end
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = "[remote]"
  L10_2 = "compressed data bundle loaded"
  L8_2(L9_2, L10_2)
  L8_2 = application
  L8_2 = L8_2.stat
  L9_2 = L8_2
  L8_2 = L8_2.send_event
  L10_2 = "app_start"
  L11_2 = {}
  L12_2 = A0_2.seq
  if not L12_2 then
    L12_2 = "first"
  end
  L11_2.k1 = L12_2
  L12_2 = application
  L12_2 = L12_2.get_start_time
  L12_2 = L12_2()
  L11_2.count = L12_2
  L11_2.k2 = "bundle_load_complete"
  L11_2.value = L7_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = "battle_canvas_loader_"
  L9_2 = application
  L9_2 = L9_2.canvas_network
  if not L9_2 then
    L9_2 = ""
  end
  L10_2 = ".data"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L10_2 = A0_2
  L9_2 = A0_2.get_canvas_bundles_load_metrics
  L11_2 = {}
  L12_2 = L8_2
  L13_2 = L3_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L9_2, L10_2 = L9_2(L10_2, L11_2)
  L11_2 = application
  L11_2 = L11_2.stat
  L12_2 = L11_2
  L11_2 = L11_2.send_event
  L13_2 = "app_start"
  L14_2 = {}
  L14_2.mechanics = "cdn"
  L14_2.k1 = "canvas"
  L16_2 = A0_2
  L15_2 = A0_2.get_cdn_url_for_stat
  L17_2 = application
  L17_2 = L17_2.app
  L18_2 = L17_2
  L17_2 = L17_2.GetCanvasEnv
  L19_2 = "cdn_url"
  L17_2, L18_2, L19_2 = L17_2(L18_2, L19_2)
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
  L14_2.k2 = L15_2
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L9_2
  L15_2 = L15_2(L16_2)
  L14_2.count = L15_2
  L14_2.value = L10_2
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = application
  L11_2 = L11_2.app
  L12_2 = L11_2
  L11_2 = L11_2.ReloadLocalManifest
  L11_2(L12_2)
  L12_2 = A2_2
  L11_2 = A2_2.next_stage
  L11_2(L12_2)
  L11_2 = true
  return L11_2
end

L4_1.load_compressed_data_bundle = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = application
    L8_2 = L8_2.app
    L9_2 = L8_2
    L8_2 = L8_2.CallExtension
    L10_2 = "get_compressed_data_bundle_progress"
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L9_2 = json
      L9_2 = L9_2.decode
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if L9_2 then
        goto lbl_22
        L8_2 = L9_2 or L8_2
      end
    end
    L9_2 = {}
    L8_2 = L9_2
    ::lbl_22::
    L9_2 = L8_2.finish_load_at
    if L9_2 then
      L9_2 = L8_2.start_load_at
      if L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L2_2
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.start_load_at
    L3_3 = A1_3.start_load_at
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = nil
  L4_2 = 0
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L3_2 then
      L11_2 = L10_2.start_load_at
      if not (L3_2 < L11_2) then
        goto lbl_58
      end
    end
    L11_2 = L10_2.finish_load_at
    L11_2 = L4_2 + L11_2
    L12_2 = L10_2.start_load_at
    L4_2 = L11_2 - L12_2
    L3_2 = L10_2.finish_load_at
    goto lbl_65
    ::lbl_58::
    L11_2 = L10_2.finish_load_at
    if L3_2 < L11_2 then
      L11_2 = L10_2.finish_load_at
      L11_2 = L4_2 + L11_2
      L4_2 = L11_2 - L3_2
      L3_2 = L10_2.finish_load_at
    end
    ::lbl_65::
    L11_2 = L10_2.loaded
    if not L11_2 then
      L11_2 = 0
    end
    L5_2 = L5_2 + L11_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L4_1.get_canvas_bundles_load_metrics = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2
  L4_2 = A0_2
  L3_2 = A0_2.load_compressed_data_bundle
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  A0_2.seq = A1_2
  L3_2 = application
  L3_2 = L3_2.app
  L4_2 = L3_2
  L3_2 = L3_2.GetCacheFreeSpace
  L3_2 = L3_2(L4_2)
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = L8_1
  L6_2 = "free_space:"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = "download"
  L5_2 = "register"
  L6_2 = {}
  L7_2 = "bg"
  L8_2 = application
  L8_2 = L8_2.background_ext
  if not L8_2 then
    L8_2 = ".jpg"
  end
  L7_2 = L7_2 .. L8_2
  L6_2[L7_2] = L4_2
  L7_2 = nx
  L7_2 = L7_2.background
  if L7_2 then
    L6_2["map.bg.bgp"] = L4_2
  else
    L6_2["map.bg.jpg"] = L4_2
    L6_2["map.bg.nxi"] = L4_2
  end
  L7_2 = application
  L7_2 = L7_2.stream_music
  if not L7_2 then
    L7_2 = application
    L7_2 = L7_2.use_ogg_music
    if L7_2 then
      L6_2["music.ogg"] = L4_2
    else
      L6_2["music.mp3"] = L4_2
    end
  else
    L6_2["music.ogg"] = L5_2
    L6_2["music.mp3"] = L5_2
  end
  L7_2 = L4_1
  L8_2 = L7_2
  L7_2 = L7_2.check_free_space
  L9_2 = 0
  L10_2 = A2_2
  L11_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  if L7_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = application
  L7_2 = L7_2.app
  L7_2.ScreenKeepOn = true
  L7_2 = application
  L7_2 = L7_2.support_bin_configs
  if L7_2 then
    L7_2 = false
    L8_2 = pairs
    L9_2 = A0_2.remote_files
    if not L9_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = next
      L14_2 = L12_2
      L13_2, L14_2 = L13_2(L14_2)
      if L13_2 and L14_2 and L11_2 == "bin_tables" then
        L7_2 = true
        break
      end
    end
    if L7_2 then
      L8_2 = log
      L8_2 = L8_2.info
      L9_2 = L8_1
      L10_2 = "use bin configs"
      L8_2(L9_2, L10_2)
      L8_2 = application
      L8_2.use_bin_configs = L7_2
      L9_1.tables = nil
      L9_1.bin_tables = "gamedata/bin_tables.bin"
    end
  end
  L7_2 = application
  L7_2 = L7_2.remote
  L8_2 = L7_2
  L7_2 = L7_2.SetEncoding
  L9_2 = L0_1.version
  L9_2 = L9_2 == "g"
  L7_2(L8_2, L9_2)
  L7_2 = nil
  L8_2 = nil
  L9_2 = os
  L9_2 = L9_2.timems
  L9_2 = L9_2()
  L10_2 = A0_2.configs_cdn
  if L10_2 then
    L10_2 = log
    L10_2 = L10_2.info
    L11_2 = L8_1
    L12_2 = "configs_cdn: "
    L13_2 = A0_2.configs_cdn
    L10_2(L11_2, L12_2, L13_2)
  end
  L10_2 = pairs
  L11_2 = A0_2.remote_files
  if not L11_2 then
    L11_2 = {}
  end
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = next
    L16_2 = L14_2
    L15_2, L16_2 = L15_2(L16_2)
    if L15_2 and L16_2 then
      L17_2 = L9_1[L13_2]
      if not L17_2 then
        L18_2 = log
        L18_2 = L18_2.info
        L19_2 = L8_1
        L20_2 = "unknown remote file"
        L21_2 = L13_2
        L18_2(L19_2, L20_2, L21_2)
      else
        L19_2 = A0_2
        L18_2 = A0_2.get_config_url
        L20_2 = L15_2
        L21_2 = L16_2
        L18_2 = L18_2(L19_2, L20_2, L21_2)
        L19_2 = application
        L19_2 = L19_2.remote
        L20_2 = L19_2
        L19_2 = L19_2.SetRemoteHash
        L21_2 = L17_2
        L22_2 = L18_2
        L23_2 = L16_2
        L19_2(L20_2, L21_2, L22_2, L23_2)
        L19_2 = "content_"
        L20_2 = L7_1
        L19_2 = L19_2 .. L20_2
        if L13_2 == L19_2 then
          L7_2 = L16_2
        end
        L8_2 = L18_2
        L20_2 = A0_2
        L19_2 = A0_2.do_idle
        L19_2(L20_2)
      end
    end
  end
  L10_2 = L4_1
  L11_2 = L10_2
  L10_2 = L10_2.check_free_space
  L12_2 = 0
  L13_2 = A2_2
  L14_2 = A1_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  if L10_2 then
    L10_2 = false
    return L10_2
  end
  L10_2 = L4_1
  L11_2 = L10_2
  L10_2 = L10_2.load_localization
  L12_2 = L1_1.language
  L10_2(L11_2, L12_2)
  L10_2 = L4_1
  L11_2 = L10_2
  L10_2 = L10_2.check_free_space
  L12_2 = 0
  L13_2 = A2_2
  L14_2 = A1_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  if L10_2 then
    L10_2 = false
    return L10_2
  end
  while true do
    L10_2 = application
    L10_2 = L10_2.remote
    L11_2 = L10_2
    L10_2 = L10_2.Complete
    L10_2 = L10_2(L11_2)
    if L10_2 then
      break
    end
    L10_2 = application
    L10_2 = L10_2.configs_loading_progress
    if L10_2 then
      L11_2 = A2_2
      L10_2 = A2_2.update_size
      L12_2 = application
      L12_2 = L12_2.remote
      L13_2 = L12_2
      L12_2 = L12_2.GetDownloadedSize
      L12_2 = L12_2(L13_2)
      L13_2 = application
      L13_2 = L13_2.remote
      L14_2 = L13_2
      L13_2 = L13_2.GetTotalDownloadSize
      L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2 = L13_2(L14_2)
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2)
    end
    L11_2 = A0_2
    L10_2 = A0_2.do_idle
    L10_2(L11_2)
  end
  L10_2 = application
  L10_2 = L10_2.remote
  L11_2 = L10_2
  L10_2 = L10_2.IsError
  L10_2 = L10_2(L11_2)
  if L10_2 then
    L10_2 = log
    L10_2 = L10_2.error
    L11_2 = L8_1
    L12_2 = "configs loading error"
    L10_2(L11_2, L12_2)
    L10_2 = application
    L10_2 = L10_2.stat
    L11_2 = L10_2
    L10_2 = L10_2.send_event
    L12_2 = "app_start"
    L13_2 = {}
    L14_2 = A1_2 or L14_2
    if not A1_2 then
      L14_2 = "first"
    end
    L13_2.k1 = L14_2
    L14_2 = application
    L14_2 = L14_2.get_start_time
    L14_2 = L14_2()
    L13_2.count = L14_2
    L13_2.k2 = "config_error"
    L15_2 = A0_2
    L14_2 = A0_2.get_cdn_url_for_stat
    L16_2 = L8_2
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.k3 = L14_2
    L13_2.value = 0
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = A2_2
    L10_2 = A2_2.on_download_files_error
    L10_2(L11_2)
    L10_2 = application
    L10_2 = L10_2.app
    L10_2.ScreenKeepOn = false
    L10_2 = false
    return L10_2
  end
  L10_2 = application
  L10_2 = L10_2.stat
  L11_2 = L10_2
  L10_2 = L10_2.send_event
  L12_2 = "app_start"
  L13_2 = {}
  L14_2 = A1_2 or L14_2
  if not A1_2 then
    L14_2 = "first"
  end
  L13_2.k1 = L14_2
  L14_2 = application
  L14_2 = L14_2.get_start_time
  L14_2 = L14_2()
  L13_2.count = L14_2
  L13_2.k2 = "config_ready"
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = application
  L10_2 = L10_2.stat
  L11_2 = L10_2
  L10_2 = L10_2.send_event
  L12_2 = "app_start"
  L13_2 = {}
  L13_2.mechanics = "cdn"
  L13_2.k1 = "config"
  L15_2 = A0_2
  L14_2 = A0_2.get_cdn_url_for_stat
  L16_2 = L8_2
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.k2 = L14_2
  L14_2 = math
  L14_2 = L14_2.floor
  L15_2 = os
  L15_2 = L15_2.timems
  L15_2 = L15_2()
  L15_2 = L15_2 - L9_2
  L14_2 = L14_2(L15_2)
  L13_2.count = L14_2
  L14_2 = application
  L14_2 = L14_2.remote
  L15_2 = L14_2
  L14_2 = L14_2.GetTotalDownloadedSize
  L14_2 = L14_2(L15_2)
  L13_2.value = L14_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = A2_2
  L10_2 = A2_2.configs_complete
  L10_2(L11_2)
  L10_2 = json
  L10_2 = L10_2.load
  L11_2 = "content.json"
  L12_2 = application
  L12_2 = L12_2.resources
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L11_2 = log
    L11_2 = L11_2.error
    L12_2 = L8_1
    L13_2 = "failed loading content.json"
    L11_2(L12_2, L13_2)
    L11_2 = application
    L11_2 = L11_2.app
    L11_2.ScreenKeepOn = false
    L11_2 = false
    return L11_2
  end
  L11_2 = L10_2.config
  if not L11_2 then
    L11_2 = log
    L11_2 = L11_2.error
    L12_2 = L8_1
    L13_2 = "not found config"
    L11_2(L12_2, L13_2)
    L11_2 = application
    L11_2 = L11_2.app
    L11_2.ScreenKeepOn = false
    L11_2 = false
    return L11_2
  end
  L11_2 = application
  L11_2 = L11_2.profile
  L11_2.content_hash = L7_2
  L11_2 = L10_2.config
  L10_2.config = nil
  L12_2 = application
  L12_2 = L12_2.content
  L13_2 = log
  L13_2 = L13_2.info
  L14_2 = L8_1
  L15_2 = "content config url:"
  L16_2 = L11_2.cdn
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = log
  L13_2 = L13_2.info
  L14_2 = L8_1
  L15_2 = "content config version:"
  L16_2 = L7_1
  L17_2 = "."
  L18_2 = L11_2.version
  L16_2 = L16_2 .. L17_2 .. L18_2
  L13_2(L14_2, L15_2, L16_2)
  L14_2 = A0_2
  L13_2 = A0_2.get_platform
  L15_2 = L11_2.platforms
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = tonumber
  L15_2 = L13_2.min_host_version
  L14_2 = L14_2(L15_2)
  if not L14_2 then
    L14_2 = -1
  end
  L15_2 = log
  L15_2 = L15_2.info
  L16_2 = L8_1
  L17_2 = "content min host version:"
  L18_2 = L14_2
  L15_2(L16_2, L17_2, L18_2)
  A0_2.content_platform_config = L13_2
  L15_2 = application
  L15_2 = L15_2.app
  L16_2 = L15_2
  L15_2 = L15_2.GetBuild
  L15_2 = L15_2(L16_2)
  if L14_2 > L15_2 then
    L15_2 = application
    L15_2 = L15_2.app
    L15_2.ScreenKeepOn = false
    L16_2 = A2_2
    L15_2 = A2_2.version_too_old
    L17_2 = L13_2.update_url
    L15_2(L16_2, L17_2)
    L15_2 = false
    return L15_2
  end
  L16_2 = L12_2
  L15_2 = L12_2.SetDownloadThreads
  L17_2 = L5_1
  L15_2(L16_2, L17_2)
  L15_2 = L11_2.cdn
  L16_2 = L11_2.cdn_default
  if L16_2 then
    L15_2 = L11_2.cdn_default
    L16_2 = log
    L16_2 = L16_2.info
    L17_2 = L8_1
    L18_2 = "default content CND:"
    L19_2 = L15_2
    L16_2(L17_2, L18_2, L19_2)
  end
  L16_2 = L11_2.cdn_list
  if L16_2 then
    L16_2 = A0_2.configs_cdn
    if L16_2 then
      L16_2 = string
      L16_2 = L16_2.match
      L17_2 = A0_2.configs_cdn
      L18_2 = "https?://([^/]+)/"
      L16_2 = L16_2(L17_2, L18_2)
      if L16_2 then
        L17_2 = ipairs
        L18_2 = L11_2.cdn_list
        L17_2, L18_2, L19_2 = L17_2(L18_2)
        for L20_2, L21_2 in L17_2, L18_2, L19_2 do
          L22_2 = string
          L22_2 = L22_2.match
          L23_2 = L21_2
          L24_2 = "https?://([^/]+)/"
          L22_2 = L22_2(L23_2, L24_2)
          if L22_2 and L22_2 == L16_2 then
            L15_2 = L21_2
            L23_2 = log
            L23_2 = L23_2.info
            L24_2 = L8_1
            L25_2 = "selected content CDN:"
            L26_2 = L15_2
            L23_2(L24_2, L25_2, L26_2)
            break
          end
        end
      end
    end
  end
  L16_2 = log
  L16_2 = L16_2.info
  L17_2 = L8_1
  L18_2 = "set content CDN:"
  L19_2 = L15_2
  L16_2(L17_2, L18_2, L19_2)
  L17_2 = L12_2
  L16_2 = L12_2.SetCDNURL
  L18_2 = L15_2
  L16_2(L17_2, L18_2)
  A0_2.stat_progress = 0
  L16_2 = os
  L16_2 = L16_2.timems
  L16_2 = L16_2()
  L17_2 = 0
  L18_2 = 0
  L19_2 = false
  L20_2 = {}
  L21_2 = 0
  L22_2 = pairs
  L23_2 = L10_2
  L22_2, L23_2, L24_2 = L22_2(L23_2)
  for L25_2, L26_2 in L22_2, L23_2, L24_2 do
    L27_2 = log
    L27_2 = L27_2.info
    L28_2 = L8_1
    L29_2 = "process group"
    L30_2 = L25_2
    L27_2(L28_2, L29_2, L30_2)
    L27_2 = L10_1[L25_2]
    if not L27_2 then
      L27_2 = pairs
      L28_2 = L26_2
      L27_2, L28_2, L29_2 = L27_2(L28_2)
      for L30_2, L31_2 in L27_2, L28_2, L29_2 do
        L32_2 = L31_2.v
        L32_2 = L31_2.v
        L32_2 = not L32_2 or L32_2
        if not L32_2 then
          L33_2 = L31_2.v
          L33_2 = L20_2[L33_2]
          if not L33_2 then
            L33_2 = log
            L33_2 = L33_2.info
            L34_2 = L8_1
            L35_2 = "skip variant"
            L36_2 = L31_2.v
            L33_2(L34_2, L35_2, L36_2)
            L33_2 = L31_2.v
            L20_2[L33_2] = true
          end
        end
        if L32_2 and L32_2 == L5_2 then
          L34_2 = L12_2
          L33_2 = L12_2.RegisterRemoteFile
          L35_2 = L30_2
          L36_2 = L31_2.h
          L37_2 = L31_2.s
          L33_2(L34_2, L35_2, L36_2, L37_2)
          L32_2 = false
        end
        if L32_2 then
          L33_2 = L31_2.d
          if L33_2 then
            L33_2 = L31_2.d
            if 1 <= L33_2 then
              L33_2 = application
              L33_2 = L33_2.register_delayed
              if L33_2 then
                L33_2 = application
                L33_2 = L33_2.register_delayed
                L34_2 = L30_2
                L35_2 = L31_2
                L33_2 = L33_2(L34_2, L35_2)
                if L33_2 then
                  L32_2 = false
                  L33_2 = L31_2.s
                  L21_2 = L21_2 + L33_2
                end
              end
            end
          end
        end
        if L32_2 then
          L34_2 = L12_2
          L33_2 = L12_2.RegisterRemoteFile
          L35_2 = L30_2
          L36_2 = L31_2.h
          L37_2 = L31_2.s
          L33_2 = L33_2(L34_2, L35_2, L36_2, L37_2)
          L32_2 = L33_2
        end
        if L32_2 then
          if L25_2 == "packs" then
            L19_2 = true
          end
          L33_2 = log
          L33_2 = L33_2.info
          L34_2 = L8_1
          L35_2 = "download"
          L36_2 = L30_2
          L33_2(L34_2, L35_2, L36_2)
          L17_2 = L17_2 + 1
          L34_2 = L12_2
          L33_2 = L12_2.DownloadFile
          L35_2 = L30_2
          L33_2(L34_2, L35_2)
          L18_2 = L18_2 + 1
          L33_2 = L5_1
          L33_2 = L33_2 * 2
          if L18_2 > L33_2 then
            L18_2 = 0
            L34_2 = A0_2
            L33_2 = A0_2.do_idle
            L33_2(L34_2)
          end
        end
        L33_2 = precached_content
        if L33_2 then
          L33_2 = precached_content
          L33_2 = L33_2[L30_2]
          if L33_2 then
            L33_2 = precached_content
            L33_2 = L33_2[L30_2]
            L34_2 = L31_2.h
            if L33_2 ~= L34_2 then
              L33_2 = log
              L33_2 = L33_2.info
              L34_2 = L8_1
              L35_2 = "found change for precached"
              L36_2 = L30_2
              L37_2 = precached_content
              L37_2 = L37_2[L30_2]
              L38_2 = L31_2.h
              L33_2(L34_2, L35_2, L36_2, L37_2, L38_2)
              L19_2 = true
            end
          end
        end
      end
    end
    L28_2 = A0_2
    L27_2 = A0_2.do_idle
    L27_2(L28_2)
  end
  L22_2 = L4_1
  L23_2 = L22_2
  L22_2 = L22_2.check_free_space
  L25_2 = L12_2
  L24_2 = L12_2.GetTotalDownloadSize
  L24_2 = L24_2(L25_2)
  L24_2 = L24_2 + L21_2
  L25_2 = A2_2
  L26_2 = A1_2
  L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
  if L22_2 then
    L22_2 = false
    return L22_2
  end
  while true do
    L23_2 = L12_2
    L22_2 = L12_2.Complete
    L22_2 = L22_2(L23_2)
    if L22_2 then
      break
    end
    L23_2 = A0_2
    L22_2 = A0_2.update_stat_progress
    L22_2(L23_2)
    L23_2 = A2_2
    L22_2 = A2_2.update_size
    L25_2 = L12_2
    L24_2 = L12_2.GetDownloadedSize
    L24_2 = L24_2(L25_2)
    L26_2 = L12_2
    L25_2 = L12_2.GetTotalDownloadSize
    L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2 = L25_2(L26_2)
    L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2)
    L23_2 = A2_2
    L22_2 = A2_2.update_download_stat
    L25_2 = L12_2
    L24_2 = L12_2.GetDownloadedSize
    L24_2 = L24_2(L25_2)
    L25_2 = L17_2 or L25_2
    if not L17_2 then
      L25_2 = 0
    end
    L22_2(L23_2, L24_2, L25_2)
    L23_2 = A0_2
    L22_2 = A0_2.do_idle
    L22_2(L23_2)
  end
  L23_2 = A0_2
  L22_2 = A0_2.update_stat_progress
  L22_2(L23_2)
  L23_2 = A2_2
  L22_2 = A2_2.update_download_stat
  L25_2 = L12_2
  L24_2 = L12_2.GetDownloadedSize
  L24_2 = L24_2(L25_2)
  L25_2 = L17_2 or L25_2
  if not L17_2 then
    L25_2 = 0
  end
  L22_2(L23_2, L24_2, L25_2)
  L23_2 = L12_2
  L22_2 = L12_2.HasErrors
  L22_2 = L22_2(L23_2)
  if not L22_2 then
    L22_2 = os
    L22_2 = L22_2.timems
    L22_2 = L22_2()
    L22_2 = L22_2 - L16_2
    L22_2 = L22_2 / 1000
    L24_2 = L12_2
    L23_2 = L12_2.GetTotalDownloadSize
    L23_2 = L23_2(L24_2)
    if 0 < L22_2 and L17_2 ~= 0 then
      L24_2 = log
      L24_2 = L24_2.info
      L25_2 = L8_1
      L26_2 = "average download speed"
      L27_2 = L23_2 / 1048576
      L27_2 = L27_2 / L22_2
      L24_2(L25_2, L26_2, L27_2)
      L24_2 = log
      L24_2 = L24_2.info
      L25_2 = L8_1
      L26_2 = "average download files"
      L27_2 = L17_2 / L22_2
      L24_2(L25_2, L26_2, L27_2)
    else
      L24_2 = log
      L24_2 = L24_2.info
      L25_2 = L8_1
      L26_2 = "check update time"
      L27_2 = L22_2
      L24_2(L25_2, L26_2, L27_2)
    end
    L24_2 = application
    L24_2 = L24_2.stat
    L25_2 = L24_2
    L24_2 = L24_2.send_event
    L26_2 = "app_start"
    L27_2 = {}
    L27_2.mechanics = "cdn"
    L27_2.k1 = "content"
    L29_2 = A0_2
    L28_2 = A0_2.get_cdn_url_for_stat
    L30_2 = L15_2
    L28_2 = L28_2(L29_2, L30_2)
    L27_2.k2 = L28_2
    L28_2 = math
    L28_2 = L28_2.floor
    L29_2 = os
    L29_2 = L29_2.timems
    L29_2 = L29_2()
    L29_2 = L29_2 - L16_2
    L28_2 = L28_2(L29_2)
    L27_2.count = L28_2
    L29_2 = L12_2
    L28_2 = L12_2.GetTotalDownloadedSize
    L28_2 = L28_2(L29_2)
    L27_2.value = L28_2
    L24_2(L25_2, L26_2, L27_2)
    if L19_2 then
      L24_2 = application
      L24_2 = L24_2.app
      L24_2.ScreenKeepOn = false
      L24_2 = log
      L24_2 = L24_2.info
      L25_2 = L8_1
      L26_2 = "restart for update packs"
      L24_2(L25_2, L26_2)
      L24_2 = application
      L24_2 = L24_2.app
      L25_2 = L24_2
      L24_2 = L24_2.Restart
      L24_2(L25_2)
      L24_2 = coroutine
      L24_2 = L24_2.yield
      L24_2()
      L24_2 = true
      return L24_2
    end
    L24_2 = application
    L24_2 = L24_2.profile
    L25_2 = tonumber
    L26_2 = L11_2.version
    L25_2 = L25_2(L26_2)
    if not L25_2 then
      L25_2 = -1
    end
    L24_2.content_version = L25_2
    L24_2 = application
    L24_2 = L24_2.stat
    L25_2 = L24_2
    L24_2 = L24_2.update_version
    L24_2(L25_2)
  else
    L22_2 = log
    L22_2 = L22_2.info
    L23_2 = L8_1
    L24_2 = "download error"
    L22_2(L23_2, L24_2)
    L22_2 = application
    L22_2 = L22_2.stat
    L23_2 = L22_2
    L22_2 = L22_2.send_event
    L24_2 = "app_start"
    L25_2 = {}
    L26_2 = A1_2 or L26_2
    if not A1_2 then
      L26_2 = "first"
    end
    L25_2.k1 = L26_2
    L26_2 = application
    L26_2 = L26_2.get_start_time
    L26_2 = L26_2()
    L25_2.count = L26_2
    L25_2.k2 = "static_error"
    L27_2 = A0_2
    L26_2 = A0_2.get_cdn_url_for_stat
    L28_2 = L15_2
    L26_2 = L26_2(L27_2, L28_2)
    L25_2.k3 = L26_2
    L27_2 = L12_2
    L26_2 = L12_2.GetDownloadedSize
    L26_2 = L26_2(L27_2)
    L25_2.value = L26_2
    L22_2(L23_2, L24_2, L25_2)
    L23_2 = A2_2
    L22_2 = A2_2.on_download_files_error
    L22_2(L23_2)
    L23_2 = L12_2
    L22_2 = L12_2.ResetErrors
    L22_2(L23_2)
    L22_2 = application
    L22_2 = L22_2.app
    L22_2.ScreenKeepOn = false
    L22_2 = false
    return L22_2
  end
  L22_2 = log
  L22_2 = L22_2.info
  L23_2 = L8_1
  L24_2 = "start decode sounds"
  L22_2(L23_2, L24_2)
  L22_2 = require
  L23_2 = "loader.decode_sounds"
  L22_2 = L22_2(L23_2)
  L23_2 = pairs
  L24_2 = L22_2
  L23_2, L24_2, L25_2 = L23_2(L24_2)
  for L26_2, L27_2 in L23_2, L24_2, L25_2 do
    A0_2[L26_2] = L27_2
  end
  L24_2 = A0_2
  L23_2 = A0_2.decode_sounds
  L25_2 = A2_2
  L26_2 = A1_2
  L23_2 = L23_2(L24_2, L25_2, L26_2)
  if not L23_2 then
    L23_2 = application
    L23_2 = L23_2.app
    L23_2.ScreenKeepOn = false
    L23_2 = false
    return L23_2
  end
  L23_2 = log
  L23_2 = L23_2.info
  L24_2 = L8_1
  L25_2 = "finished decode sounds"
  L23_2(L24_2, L25_2)
  L24_2 = L12_2
  L23_2 = L12_2.SetDownloadThreads
  L25_2 = application
  L25_2 = L25_2.delayed_download_max_threads
  if not L25_2 then
    L25_2 = 1
  end
  L23_2(L24_2, L25_2)
  L23_2 = application
  L23_2 = L23_2.app
  L23_2.ScreenKeepOn = false
  L23_2 = true
  return L23_2
end

L4_1.load_remote_files = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = assert
  L3_2 = A0_2.localization_files
  L3_2 = L3_2[A1_2]
  L4_2 = "missing locale"
  L5_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.url
  L4_2 = L2_2.md5
  if L3_2 and L4_2 then
    L5_2 = L9_1[A1_2]
    if not L5_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = L8_1
      L8_2 = "unknown locale"
      L9_2 = A1_2
      L6_2(L7_2, L8_2, L9_2)
    else
      L7_2 = A0_2
      L6_2 = A0_2.get_config_url
      L8_2 = L3_2
      L9_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = application
      L7_2 = L7_2.remote
      L8_2 = L7_2
      L7_2 = L7_2.SetRemoteHash
      L9_2 = L5_2
      L10_2 = L6_2
      L11_2 = L4_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  end
end

L4_1.load_localization = L13_1
return L4_1
