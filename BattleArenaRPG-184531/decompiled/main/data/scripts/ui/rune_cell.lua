local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "client.utils"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = "#969696"

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  L4_2 = {}
  L5_2 = type
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  if L5_2 == "table" then
    L4_2 = A1_2
  else
    L4_2.id = A1_2
  end
  L5_2 = nil
  L6_2 = L1_1.titans_runes
  L6_2 = L6_2.by_id
  L7_2 = L4_2.id
  L6_2 = L6_2[L7_2]
  if L6_2 then
    L5_2 = true
  end
  L6_2 = L4_2.def
  if not L6_2 then
    L6_2 = L1_1.runes
    L6_2 = L6_2.by_id
    L7_2 = L4_2.id
    L6_2 = L6_2[L7_2]
    if not L6_2 then
      L6_2 = L1_1.titans_runes
      L6_2 = L6_2.by_id
      L7_2 = L4_2.id
      L6_2 = L6_2[L7_2]
    end
  end
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "not found def for rune"
    L9_2 = L4_2.id
    L10_2 = type
    L11_2 = L4_2.id
    L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.findSkinWidget
  L9_2 = "icon"
  L7_2 = L7_2(L8_2, L9_2)
  if L5_2 then
    L8_2 = L0_1.get_rune_icon
    L9_2 = L6_2.icon
    L10_2 = "titans_runes"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.image = L8_2
  else
    L8_2 = L0_1.get_rune_icon
    L9_2 = L6_2.icon
    L8_2 = L8_2(L9_2)
    L7_2.image = L8_2
  end
  L8_2 = L3_2.disabled
  if L8_2 then
    L8_2 = L4_1
    L7_2.colour = L8_2
  else
    L7_2.colour = "#ffffff"
  end
  L8_2 = L3_2.disabled
  if L8_2 then
    L8_2 = L4_1
    if L8_2 then
      goto lbl_74
    end
  end
  L8_2 = "#ffffff"
  ::lbl_74::
  L10_2 = A0_2
  L9_2 = A0_2.findSkinWidget
  L11_2 = "level_slot"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L11_2 = A0_2
    L10_2 = A0_2.findSkinWidget
    L12_2 = "level_icon"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L3_2.disabled
    if L11_2 then
      L11_2 = L4_1
      if L11_2 then
        goto lbl_89
      end
    end
    L11_2 = "#ffffff"
    ::lbl_89::
    L9_2.colour = L11_2
    if L10_2 then
      L11_2 = L4_2.level
      if L11_2 then
        L9_2.visible = true
        L11_2 = ""
        L12_2 = L3_2.max_level
        if L12_2 then
          L12_2 = nil
          if L5_2 then
            L13_2 = L1_1.titans_runes_rank_up
            L13_2 = L13_2.by_id
            L14_2 = L6_2.quality
            L13_2 = L13_2[L14_2]
            L12_2 = L13_2.max_level
          else
            L13_2 = L1_1.runes_rank_up
            L13_2 = L13_2.by_id
            L14_2 = L6_2.quality
            L13_2 = L13_2[L14_2]
            L12_2 = L13_2.max_level
          end
          L13_2 = "/"
          L14_2 = L12_2
          L11_2 = L13_2 .. L14_2
        end
        L12_2 = L8_2
        L13_2 = tostring
        L14_2 = L4_2.level
        L13_2 = L13_2(L14_2)
        L14_2 = L11_2
        L12_2 = L12_2 .. L13_2 .. L14_2
        L10_2.caption = L12_2
    end
    else
      L9_2.visible = false
    end
  end
  if L5_2 then
    L11_2 = A0_2
    L10_2 = A0_2.setUserString
    L12_2 = "drop_to"
    L13_2 = "titans_items"
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L3_2.selected
    if L10_2 then
      L10_2 = L3_1.titans_set_selected
      L11_2 = A0_2
      L12_2 = L6_2
      L10_2(L11_2, L12_2)
    end
  else
    L11_2 = A0_2
    L10_2 = A0_2.setUserString
    L12_2 = "drop_to"
    L13_2 = "items"
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L3_2.selected
    if L10_2 then
      L10_2 = L3_1.set_selected
      L11_2 = A0_2
      L12_2 = L6_2
      L10_2(L11_2, L12_2)
    end
  end
  L11_2 = A0_2
  L10_2 = A0_2.findSkinWidget
  L12_2 = "x_value"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L11_2 = L4_2.amount
    if L11_2 then
      L11_2 = L4_2.amount
      if 1 < L11_2 then
        L11_2 = L8_2
        L12_2 = "x"
        L13_2 = L4_2.amount
        L11_2 = L11_2 .. L12_2 .. L13_2
        L10_2.caption = L11_2
    end
    else
      L11_2 = L4_2.always_show_amount
      if L11_2 then
        L11_2 = L8_2
        L12_2 = "x"
        L13_2 = L4_2.amount
        if not L13_2 then
          L13_2 = 1
        end
        L11_2 = L11_2 .. L12_2 .. L13_2
        L10_2.caption = L11_2
      else
        L10_2.caption = ""
      end
    end
  end
end

L3_1.fill_layout = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "normal_selection"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 and A1_2 then
    L3_2 = "nx_rune_mask_"
    L4_2 = A1_2.type
    L3_2 = L3_2 .. L4_2
    L5_2 = L2_2
    L4_2 = L2_2.changeWidgetSkin
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L5_2 = L2_2
    L4_2 = L2_2.setProperty
    L6_2 = "Colour"
    L7_2 = "#00eadc"
    L4_2(L5_2, L6_2, L7_2)
  end
end

L3_1.set_selected = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "normal_selection"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 and A1_2 then
    L3_2 = "nx_titans_rune_mask_"
    L4_2 = A1_2.type
    L3_2 = L3_2 .. L4_2
    L5_2 = L2_2
    L4_2 = L2_2.changeWidgetSkin
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L5_2 = L2_2
    L4_2 = L2_2.setProperty
    L6_2 = "Colour"
    L7_2 = "#00eadc"
    L4_2(L5_2, L6_2, L7_2)
  end
end

L3_1.titans_set_selected = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.get_rune_icon
  L5_2 = "empty_"
  L6_2 = A1_2
  L5_2 = L5_2 .. L6_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "level_slot"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
  end
end

L3_1.empty_slot = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A2_2 or nil
  if not A2_2 then
    L4_2 = {}
  end
  L6_2 = A0_2
  L5_2 = A0_2.findSkinWidget
  L7_2 = "icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.get_rune_icon
  L7_2 = "rnd_rune_"
  L8_2 = A1_2.quality
  L7_2 = L7_2 .. L8_2
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L6_2 = L4_2.disabled
  if L6_2 then
    L6_2 = L4_1
    L5_2.colour = L6_2
  else
    L5_2.colour = "#ffffff"
  end
  L7_2 = A0_2
  L6_2 = A0_2.findSkinWidget
  L8_2 = "level_slot"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2.visible = false
  end
  L8_2 = A0_2
  L7_2 = A0_2.findSkinWidget
  L9_2 = "x_value"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A1_2.amount
    if L8_2 then
      L8_2 = "x"
      L9_2 = L2_1.int_to_string
      L10_2 = A1_2.amount
      L9_2 = L9_2(L10_2)
      L8_2 = L8_2 .. L9_2
      L7_2.caption = L8_2
    end
  end
end

L3_1.fill_rnd_rune = L5_1
return L3_1
