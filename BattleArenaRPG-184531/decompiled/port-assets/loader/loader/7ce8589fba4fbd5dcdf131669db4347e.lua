local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = {}
L1_1 = string
L1_1 = L1_1.char
L2_1 = 194
L3_1 = 160
L1_1 = L1_1(L2_1, L3_1)
L0_1.nbsp = L1_1
L1_1 = string
L1_1 = L1_1.char
L2_1 = 13
L1_1 = L1_1(L2_1)
L0_1.crlf = L1_1
L0_1.value_scroll_start_length = "5"
TRSTR = L0_1
L0_1 = {}
L1_1 = {}
L2_1 = application
L2_1 = L2_1.is_china_build
if not L2_1 then
  L2_1 = "en"
  L3_1 = {}
  L3_1[""] = L2_1
  L3_1.en = "en"
  L3_1.ru = "ru"
  L3_1.fr = "fr"
  L3_1.de = "de"
  L3_1.it = "it"
  L3_1.pt = "ptbr"
  L3_1.es = "es"
  L3_1.tr = "tr"
  L3_1.EN_us = "en"
  L3_1.RU_ru = "ru"
  L3_1.ru_RU = "ru"
  L3_1.FR_fr = "fr"
  L3_1.fr_FR = "fr"
  L3_1.DE_de = "de"
  L3_1.de_DE = "de"
  L3_1.IT_it = "it"
  L3_1.it_IT = "it"
  L3_1.BR_pt = "ptbr"
  L3_1.pt_BR = "ptbr"
  L3_1.ES_es = "es"
  L3_1.es_ES = "es"
  L3_1.TR_tr = "tr"
  L3_1.tr_TR = "tr"
  L3_1["en-US"] = "en"
  L3_1["ru-RU"] = "ru"
  L3_1["fr-FR"] = "fr"
  L3_1["de-DE"] = "de"
  L3_1["it-IT"] = "it"
  L3_1["pt-BR"] = "ptbr"
  L3_1["es-ES"] = "es"
  L3_1["tr-TR"] = "tr"
  L4_1 = {}
  L5_1 = {}
  L6_1 = "^en%-"
  L7_1 = "en"
  L5_1[1] = L6_1
  L5_1[2] = L7_1
  L6_1 = {}
  L7_1 = "^ru%-"
  L8_1 = "ru"
  L6_1[1] = L7_1
  L6_1[2] = L8_1
  L7_1 = {}
  L8_1 = "^fr%-"
  L9_1 = "fr"
  L7_1[1] = L8_1
  L7_1[2] = L9_1
  L8_1 = {}
  L9_1 = "^de%-"
  L10_1 = "de"
  L8_1[1] = L9_1
  L8_1[2] = L10_1
  L9_1 = {}
  L10_1 = "^it%-"
  L11_1 = "it"
  L9_1[1] = L10_1
  L9_1[2] = L11_1
  L10_1 = {}
  L11_1 = "^pt%-"
  L12_1 = "ptbr"
  L10_1[1] = L11_1
  L10_1[2] = L12_1
  L11_1 = {}
  L12_1 = "^es%-"
  L13_1 = "es"
  L11_1[1] = L12_1
  L11_1[2] = L13_1
  L12_1 = {}
  L13_1 = "^tr%-"
  L14_1 = "tr"
  L12_1[1] = L13_1
  L12_1[2] = L14_1
  L4_1[1] = L5_1
  L4_1[2] = L6_1
  L4_1[3] = L7_1
  L4_1[4] = L8_1
  L4_1[5] = L9_1
  L4_1[6] = L10_1
  L4_1[7] = L11_1
  L4_1[8] = L12_1
  L5_1 = {}
  L6_1 = {}
  L6_1.loc = "auto"
  L6_1.icon = "any"
  L6_1.name = "AUTO"
  L7_1 = {}
  L7_1.loc = "en"
  L7_1.icon = "en"
  L7_1.name = "English"
  L8_1 = {}
  L8_1.loc = "ru"
  L8_1.icon = "ru"
  L8_1.name = "\208\160\209\131\209\129\209\129\208\186\208\184\208\185"
  L9_1 = {}
  L9_1.loc = "de"
  L9_1.icon = "de"
  L9_1.name = "Deutsch"
  L10_1 = {}
  L10_1.loc = "fr"
  L10_1.icon = "fr"
  L10_1.name = "Fran\195\167ais"
  L11_1 = {}
  L11_1.loc = "it"
  L11_1.icon = "it"
  L11_1.name = "Italiano"
  L12_1 = {}
  L12_1.loc = "ptbr"
  L12_1.icon = "ptbr"
  L12_1.name = "Portugu\195\170s"
  L13_1 = {}
  L13_1.loc = "es"
  L13_1.icon = "sp"
  L13_1.name = "Espa\195\177ol"
  L14_1 = {}
  L14_1.loc = "tr"
  L14_1.icon = "tr"
  L14_1.name = "T\195\188rk\195\167e"
  L5_1[1] = L6_1
  L5_1[2] = L7_1
  L5_1[3] = L8_1
  L5_1[4] = L9_1
  L5_1[5] = L10_1
  L5_1[6] = L11_1
  L5_1[7] = L12_1
  L5_1[8] = L13_1
  L5_1[9] = L14_1
  L1_1.supported_languages = L5_1
  L5_1 = Sandbox
  L5_1 = L5_1.SystemFont
  if L5_1 then
    L3_1.ja = "ja"
    L3_1.JA_ja = "ja"
    L3_1["ja-JA"] = "ja"
    L3_1.ja_JA = "ja"
    L3_1.ko = "ko"
    L3_1.KO_ko = "ko"
    L3_1["ko-KO"] = "ko"
    L3_1.ko_KO = "ko"
    L3_1.zh = "zh"
    L3_1.zh_HK = "zh"
    L3_1.CN_zh = "zh"
    L3_1.zh_CN = "zh"
    L3_1["zh-CN"] = "zh"
    L5_1 = table
    L5_1 = L5_1.insert
    L6_1 = L4_1
    L7_1 = {}
    L8_1 = "^ja%-"
    L9_1 = "ja"
    L7_1[1] = L8_1
    L7_1[2] = L9_1
    L5_1(L6_1, L7_1)
    L5_1 = table
    L5_1 = L5_1.insert
    L6_1 = L4_1
    L7_1 = {}
    L8_1 = "^ko%-"
    L9_1 = "ko"
    L7_1[1] = L8_1
    L7_1[2] = L9_1
    L5_1(L6_1, L7_1)
    L5_1 = table
    L5_1 = L5_1.insert
    L6_1 = L4_1
    L7_1 = {}
    L8_1 = "^zh%-"
    L9_1 = "zh"
    L7_1[1] = L8_1
    L7_1[2] = L9_1
    L5_1(L6_1, L7_1)
    L5_1 = table
    L5_1 = L5_1.insert
    L6_1 = L1_1.supported_languages
    L7_1 = {}
    L7_1.loc = "ja"
    L7_1.icon = "ja"
    L7_1.name = "\230\151\165\230\156\172\232\170\158"
    L5_1(L6_1, L7_1)
    L5_1 = table
    L5_1 = L5_1.insert
    L6_1 = L1_1.supported_languages
    L7_1 = {}
    L7_1.loc = "ko"
    L7_1.icon = "ko"
    L7_1.name = "\237\149\156\234\181\173\236\150\180, \236\161\176\236\132\160\235\167\144"
    L5_1(L6_1, L7_1)
    L5_1 = table
    L5_1 = L5_1.insert
    L6_1 = L1_1.supported_languages
    L7_1 = {}
    L7_1.loc = "zh"
    L7_1.icon = "zh"
    L7_1.name = "\228\184\173\230\150\135"
    L5_1(L6_1, L7_1)
  end
  
  function L5_1(...)
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L0_2 = application
    L0_2 = L0_2.app
    L0_2 = L0_2.SystemLanguage
    if not L0_2 then
      L0_2 = ""
    end
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = "[locale]"
    L3_2 = L0_2
    L1_2(L2_2, L3_2)
    L1_2 = L3_1[L0_2]
    if not L1_2 then
      L2_2 = ipairs
      L3_2 = L4_1
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = string
        L7_2 = L7_2.match
        L8_2 = L0_2
        L9_2 = L6_2[1]
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L1_2 = L6_2[2]
          break
        end
      end
    end
    L2_2 = L1_2 or L2_2
    if not L1_2 then
      L2_2 = L2_1
    end
    return L2_2
  end
  
  L1_1.get_auto_language = L5_1
  L5_1 = application
  L5_1 = L5_1.profile
  L5_1 = L5_1.language
  if not L5_1 then
    L5_1 = "auto"
  end
  L1_1.language = L5_1
  L5_1 = L1_1.language
  if L5_1 == "auto" then
    L5_1 = L1_1.get_auto_language
    L5_1 = L5_1()
    L1_1.language = L5_1
  end
else
  L2_1 = {}
  L3_1 = {}
  L3_1.loc = "zh"
  L3_1.icon = "zh"
  L3_1.name = "\228\184\173\230\150\135"
  L2_1[1] = L3_1
  L1_1.supported_languages = L2_1
  L1_1.language = "zh"
end
L2_1 = {}
localization = L2_1
L2_1 = require
L3_1 = "loader.texts"
L2_1 = L2_1(L3_1)
L3_1 = pairs
L4_1 = L2_1
L3_1, L4_1, L5_1 = L3_1(L4_1)
for L6_1, L7_1 in L3_1, L4_1, L5_1 do
  L8_1 = L1_1.language
  L8_1 = L7_1[L8_1]
  if L8_1 then
    L8_1 = TRSTR
    L9_1 = L1_1.language
    L9_1 = L7_1[L9_1]
    L8_1[L6_1] = L9_1
  else
    L8_1 = default_language
    L8_1 = L7_1[L8_1]
    if L8_1 then
      L8_1 = TRSTR
      L9_1 = default_language
      L9_1 = L7_1[L9_1]
      L8_1[L6_1] = L9_1
    end
  end
end
L3_1 = Application
L3_1 = L3_1[3]
L3_1 = L3_1.LoadLocalization
if L3_1 then
  L3_1 = log
  L3_1 = L3_1.info
  L4_1 = "use native localization interface"
  L3_1(L4_1)
  
  function L3_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = application
    L2_2 = L2_2.app
    L3_2 = L2_2
    L2_2 = L2_2.GetLocalizedString
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L2_2 = tostring
      L3_2 = A1_2
      L2_2 = L2_2(L3_2)
    end
    return L2_2
  end
  
  L0_1.__index = L3_1
  
  function L3_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = application
    L2_2 = L2_2.app
    L3_2 = L2_2
    L2_2 = L2_2.GetLocalizedString
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2 ~= nil
    return L2_2
  end
  
  L1_1.has_key = L3_1
  L3_1 = setmetatable
  L4_1 = TRSTR
  L5_1 = L0_1
  L3_1(L4_1, L5_1)
  
  function L3_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = application
    L0_2 = L0_2.app
    L1_2 = L0_2
    L0_2 = L0_2.LoadLocalization
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "localization_%s.json"
    L4_2 = L1_1.language
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
    L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2)
    return L0_2
  end
  
  L1_1.load = L3_1
else
  L3_1 = log
  L3_1 = L3_1.info
  L4_1 = "use lua localization interface"
  L3_1(L4_1)
  L3_1 = pairs
  L4_1 = Application
  L4_1 = L4_1[3]
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = log
    L8_1 = L8_1.info
    L9_1 = L6_1
    L10_1 = L7_1
    L8_1(L9_1, L10_1)
  end
  
  function L3_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = localization
    L2_2 = L2_2[A1_2]
    if not L2_2 then
      L2_2 = tostring
      L3_2 = A1_2
      L2_2 = L2_2(L3_2)
    end
    return L2_2
  end
  
  L0_1.__index = L3_1
  L3_1 = setmetatable
  L4_1 = TRSTR
  L5_1 = L0_1
  L3_1(L4_1, L5_1)
  
  function L3_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = json
    L0_2 = L0_2.load
    L1_2 = string
    L1_2 = L1_2.format
    L2_2 = "localization_%s.json"
    L3_2 = L1_1.language
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = application
    L2_2 = L2_2.resources
    L0_2 = L0_2(L1_2, L2_2)
    L1_2 = L0_2 or L1_2
    if L0_2 then
      L1_2 = L0_2.l10n
    end
    localization = L1_2
    L1_2 = localization
    if not L1_2 then
      L1_2 = log
      L1_2 = L1_2.error
      L2_2 = "Failed loading localization"
      L1_2(L2_2)
      L1_2 = {}
      localization = L1_2
      L1_2 = false
      return L1_2
    end
    
    function L1_2(A0_3, A1_3)
      local L2_3
      L2_3 = localization
      L2_3 = L2_3[A1_3]
      L2_3 = L2_3 ~= nil
      return L2_3
    end
    
    L1_1.has_key = L1_2
    L1_2 = true
    return L1_2
  end
  
  L1_1.load = L3_1
end
return L1_1
