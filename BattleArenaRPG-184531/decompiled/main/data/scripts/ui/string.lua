local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = string
  L1_2 = L1_2.gsub
  L2_2 = A0_2
  L3_2 = "#"
  L4_2 = "##"
  return L1_2(L2_2, L3_2, L4_2)
end

L1_1.escape_color = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ""
  if not A0_2 then
    return L1_2
  end
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2 = L2_2
  L2_2 = ""
  if A0_2 < 0 then
    L2_2 = "-"
    A0_2 = A0_2 * -1
  end
  L3_2 = tostring
  L4_2 = A0_2 % 1000
  L3_2 = L3_2(L4_2)
  L1_2 = L3_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2 / 1000
  L3_2 = L3_2(L4_2)
  A0_2 = L3_2
  if 0 < A0_2 then
    L3_2 = #L1_2
    if L3_2 == 1 then
      L3_2 = "00"
      L4_2 = L1_2
      L1_2 = L3_2 .. L4_2
    else
      L3_2 = #L1_2
      if L3_2 == 2 then
        L3_2 = "0"
        L4_2 = L1_2
        L1_2 = L3_2 .. L4_2
      end
    end
  end
  while 0 < A0_2 do
    L3_2 = tostring
    L4_2 = A0_2 % 1000
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L5_2 = TRSTR
    L5_2 = L5_2.nbsp
    L6_2 = L1_2
    L1_2 = L4_2 .. L5_2 .. L6_2
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = A0_2 / 1000
    L4_2 = L4_2(L5_2)
    A0_2 = L4_2
    if 0 < A0_2 then
      L4_2 = #L3_2
      if L4_2 == 1 then
        L4_2 = "00"
        L5_2 = L1_2
        L1_2 = L4_2 .. L5_2
      else
        L4_2 = #L3_2
        if L4_2 == 2 then
          L4_2 = "0"
          L5_2 = L1_2
          L1_2 = L4_2 .. L5_2
        end
      end
    end
  end
  L3_2 = L2_2
  L4_2 = L1_2
  L3_2 = L3_2 .. L4_2
  return L3_2
end

L1_1.int_to_string = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.int_to_string
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if 0 < A0_2 then
    L2_2 = "+"
    L3_2 = L1_2
    L2_2 = L2_2 .. L3_2
    return L2_2
  end
  return L1_2
end

L1_1.int_to_string_plus = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = math
  L1_2 = L1_2.modf
  L2_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2)
  if L2_2 == 0 then
    L3_2 = L1_1.int_to_string
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_17
    end
  end
  L3_2 = string
  L3_2 = L3_2.format
  L4_2 = "%0.2f"
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  ::lbl_17::
  return L3_2
end

L1_1.float_to_string = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if A0_2 == "" then
    L2_2 = error
    L3_2 = "delimiter matches empty string!"
    L2_2(L3_2)
  end
  L2_2 = {}
  L3_2 = 1
  L4_2 = nil
  L5_2 = nil
  while true do
    L7_2 = A1_2
    L6_2 = A1_2.find
    L8_2 = A0_2
    L9_2 = L3_2
    L10_2 = true
    L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2 = L7_2
    L4_2 = L6_2
    if L4_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L2_2
      L9_2 = A1_2
      L8_2 = A1_2.sub
      L10_2 = L3_2
      L11_2 = L4_2 - 1
      L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2, L10_2, L11_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      L3_2 = L5_2 + 1
    else
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L2_2
      L9_2 = A1_2
      L8_2 = A1_2.sub
      L10_2 = L3_2
      L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2, L10_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      break
    end
  end
  return L2_2
end

L1_1.split = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.offset
  if not L2_2 then
    L2_2 = 0
  end
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "base"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "text"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.findSkinWidget
  L7_2 = "underline"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.text
  L4_2.caption = L6_2
  L6_2 = A1_2.font
  if L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.setProperty
    L8_2 = "FontName"
    L9_2 = A1_2.font
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = A1_2.colour
  if L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.setProperty
    L8_2 = "TextColour"
    L9_2 = A1_2.colour
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.colour
    L3_2.colour = L6_2
  end
  L6_2 = A1_2.shadow
  if L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.setProperty
    L8_2 = "TextShadowColour"
    L9_2 = A1_2.shadow
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = A1_2.outline
  if L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.setProperty
    L8_2 = "TextOutlineColour"
    L9_2 = A1_2.outline
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = L4_2.textSize
  L6_2 = L6_2.width
  L7_2 = L4_2.textSize
  L7_2 = L7_2.height
  L8_2 = 0
  L9_2 = 0
  L10_2 = A1_2.align
  if L10_2 ~= "Center" then
    L10_2 = A1_2.align
    if L10_2 ~= "HCenter" then
      goto lbl_63
    end
  end
  L10_2 = A0_2.size
  L10_2 = L10_2.width
  L10_2 = L10_2 - L6_2
  L8_2 = L10_2 / 2
  goto lbl_69
  ::lbl_63::
  L10_2 = A1_2.align
  if L10_2 == "Right" then
    L10_2 = A0_2.size
    L10_2 = L10_2.width
    L8_2 = L10_2 - L6_2
  end
  ::lbl_69::
  L10_2 = A1_2.align
  if L10_2 ~= "Center" then
    L10_2 = A1_2.align
    if L10_2 ~= "VCenter" then
      goto lbl_80
    end
  end
  L10_2 = A0_2.size
  L10_2 = L10_2.height
  L10_2 = L10_2 - L7_2
  L9_2 = L10_2 / 2
  goto lbl_86
  ::lbl_80::
  L10_2 = A1_2.align
  if L10_2 == "Bottom" then
    L10_2 = A0_2.size
    L10_2 = L10_2.height
    L9_2 = L10_2 - L7_2
  end
  ::lbl_86::
  L10_2 = L4_2.position
  L11_2 = {}
  L12_2 = L8_2
  L13_2 = L9_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L4_2.position = L11_2
  L11_2 = {}
  L12_2 = L6_2
  L13_2 = L7_2 + 4
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L4_2.size = L11_2
  L11_2 = {}
  L12_2 = L2_2
  L13_2 = L7_2 + 2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L5_2.position = L11_2
  L11_2 = {}
  L12_2 = L2_2 * 2
  L12_2 = L6_2 - L12_2
  L13_2 = L5_2.size
  L13_2 = L13_2.height
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L5_2.size = L11_2
end

L1_1.format_underline_text_button = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = A0_2
  L4_2 = "([^\r\n]+)[\r\n]*"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L1_2
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L2_2 = {}
  L3_2 = 1
  L4_2 = 5
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L2_2
    L9_2 = table
    L9_2 = L9_2.remove
    L10_2 = L1_2
    L11_2 = 1
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = L2_2
  L5_2 = "\n"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = next
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L3_2
    L5_2 = " "
    L6_2 = table
    L6_2 = L6_2.concat
    L7_2 = L1_2
    L8_2 = " "
    L6_2 = L6_2(L7_2, L8_2)
    L3_2 = L4_2 .. L5_2 .. L6_2
  end
  return L3_2
end

L1_1.normalize_chat_message = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2 % 100
  L3_2 = A0_2 % 10
  L4_2 = 3
  if L2_2 < 11 or 20 < L2_2 then
    if L3_2 == 1 then
      L4_2 = 1
    elseif 2 <= L3_2 and L3_2 <= 4 then
      L4_2 = 2
    else
      L4_2 = 3
    end
  end
  L5_2 = #A1_2
  if L4_2 <= L5_2 then
    L5_2 = A1_2[L4_2]
    if L5_2 then
      goto lbl_26
    end
  end
  L5_2 = A1_2[1]
  ::lbl_26::
  return L5_2
end

L1_1.get_plural_form = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  res = A0_2
  L2_2 = pairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = "%${form_"
    L8_2 = L5_2
    L9_2 = "%[(.-)%]}"
    L7_2 = L7_2 .. L8_2 .. L9_2
    p = L7_2
    L7_2 = L1_1.trim_all
    L8_2 = string
    L8_2 = L8_2.match
    L9_2 = res
    L10_2 = p
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2, L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    f = L7_2
    L7_2 = f
    if L7_2 ~= nil then
      L7_2 = L1_1.split
      L8_2 = ","
      L9_2 = f
      L7_2 = L7_2(L8_2, L9_2)
      t = L7_2
      L7_2 = L1_1.get_plural_form
      L8_2 = tonumber
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      L9_2 = t
      L7_2 = L7_2(L8_2, L9_2)
      r = L7_2
      L7_2 = string
      L7_2 = L7_2.gsub
      L8_2 = res
      L9_2 = p
      L10_2 = r
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      res = L7_2
    end
    L7_2 = string
    L7_2 = L7_2.gsub
    L8_2 = res
    L9_2 = "%${"
    L10_2 = L5_2
    L11_2 = "}"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    res = L7_2
  end
  L2_2 = res
  return L2_2
end

L1_1.get_plural_with_number = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  if not A0_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = string
  L1_2 = L1_2.gsub
  L2_2 = A0_2
  L3_2 = "%s"
  L4_2 = ""
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  return L1_2
end

L1_1.trim_all = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  if not A0_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = string
  L1_2 = L1_2.gsub
  L2_2 = A0_2
  L3_2 = "^%s*(.-)%s*$"
  L4_2 = "%1"
  return L1_2(L2_2, L3_2, L4_2)
end

L1_1.trim = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = string
  L1_2 = L1_2.gsub
  L2_2 = A0_2
  L3_2 = "[\r\n]+"
  L4_2 = " "
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  return L1_2
end

L1_1.normalize_name = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = math
  L1_2 = L1_2.modf
  L2_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2)
  if L2_2 == 0 then
    L3_2 = L1_1.int_to_string
    L4_2 = A0_2
    return L3_2(L4_2)
  end
  L3_2 = L1_1.int_to_string
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.modf
  L5_2 = L2_2 * 10
  L4_2, L5_2 = L4_2(L5_2)
  if 0.1 < L5_2 then
    L6_2 = math
    L6_2 = L6_2.modf
    L7_2 = L5_2 * 10
    L6_2, L7_2 = L6_2(L7_2)
    L8_2 = L3_2
    L9_2 = "."
    L10_2 = L4_2
    L11_2 = L6_2
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
    return L8_2
  else
    L6_2 = L3_2
    L7_2 = "."
    L8_2 = L4_2
    L6_2 = L6_2 .. L7_2 .. L8_2
    return L6_2
  end
end

L1_1.float_to_string2 = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A0_2 == nil then
    L1_2 = ""
    return L1_2
  end
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "number" then
    L1_2 = tostring
    L2_2 = A0_2
    return L1_2(L2_2)
  end
  L1_2 = math
  L1_2 = L1_2.modf
  L2_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2)
  if L2_2 == 0 then
    L3_2 = L1_1.int_to_string
    L4_2 = A0_2
    return L3_2(L4_2)
  end
  L3_2 = tostring
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = string
  L4_2 = L4_2.match
  L5_2 = L3_2
  L6_2 = "^([%-]?)(%d+)%.(%d+)$"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  if L4_2 and L5_2 and L6_2 then
    L7_2 = L4_2
    L8_2 = L1_1.int_to_string
    L9_2 = tonumber
    L10_2 = L5_2
    L9_2, L10_2 = L9_2(L10_2)
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = "."
    L10_2 = L6_2
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    return L7_2
  end
  return L3_2
end

L1_1.number_to_string = L2_1
return L1_1
