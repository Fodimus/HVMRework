local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.shared_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = require
L7_1 = "ui.anim.counter"
L6_1, L7_1, L8_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1, L8_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.x = 195
L8_1.y = 492
L8_1.scale = 0.8
L7_1[0] = L8_1
L8_1 = {}
L8_1.x = 250
L8_1.y = 492
L8_1.scale = 0.8
L7_1[1] = L8_1
L8_1 = {}
L8_1.x = 230
L8_1.y = 492
L8_1.scale = 0.8
L7_1[2] = L8_1
L8_1 = {}
L8_1.x = 225
L8_1.y = 492
L8_1.scale = 0.8
L7_1[3] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[4] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[5] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[6] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[7] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[8] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[9] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[10] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[11] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[12] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[13] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[14] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[15] = L8_1
L8_1 = {}
L8_1.x = 256
L8_1.y = 492
L8_1.scale = 0.8
L7_1[16] = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A1_2.id
  A0_2._league = L5_2
  L5_2 = A0_2._league
  L5_2 = L7_1[L5_2]
  L6_2 = {}
  L6_2.full_touch = true
  L7_2 = "leagues/arena_"
  L8_2 = A0_2._league
  L7_2 = L7_2 .. L8_2
  L6_2.animation = L7_2
  L7_2 = {}
  L8_2 = A3_2.x
  L9_2 = L5_2.x
  L10_2 = A3_2.scale
  L9_2 = L9_2 * L10_2
  L10_2 = L5_2.scale
  L9_2 = L9_2 * L10_2
  L8_2 = L8_2 - L9_2
  L7_2.x = L8_2
  L8_2 = A3_2.y
  L9_2 = L5_2.y
  L10_2 = A3_2.scale
  L9_2 = L9_2 * L10_2
  L10_2 = L5_2.scale
  L9_2 = L9_2 * L10_2
  L8_2 = L8_2 - L9_2
  L7_2.y = L8_2
  L6_2.position = L7_2
  L7_2 = {}
  L8_2 = L5_2.x
  L9_2 = A3_2.scale
  L8_2 = L8_2 * L9_2
  L9_2 = L5_2.scale
  L8_2 = L8_2 * L9_2
  L7_2.x = L8_2
  L8_2 = L5_2.y
  L9_2 = A3_2.scale
  L8_2 = L8_2 * L9_2
  L9_2 = L5_2.scale
  L8_2 = L8_2 * L9_2
  L7_2.y = L8_2
  L6_2.origin = L7_2
  L7_2 = A3_2.order
  L6_2.order = L7_2
  L6_2.dynamic = true
  A0_2._island_def = L6_2
  L6_2 = A3_2.scale
  L7_2 = L5_2.scale
  L6_2 = L6_2 * L7_2
  A0_2._scale = L6_2
  L6_2 = A0_2._league
  L6_2 = L6_2 == A4_2
  A0_2._is_main = L6_2
  L6_2 = A0_2._league
  L7_2 = A4_2 - 1
  if L6_2 == L7_2 then
    L6_2 = L2_1.pvp_arena_leagues
    L6_2 = L6_2.by_id_sorted
    L7_2 = A4_2 + 1
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2.rating_out
    A0_2._is_prev = L7_2
  end
  L6_2 = A0_2._league
  L7_2 = A4_2 + 1
  if L6_2 == L7_2 then
    L6_2 = L2_1.pvp_arena_leagues
    L6_2 = L6_2.by_id_sorted
    L7_2 = A4_2 + 2
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2.rating_in
    A0_2._is_next = L7_2
  end
  L6_2 = L6_1.baseclass
  L6_2 = L6_2._init
  L7_2 = A0_2
  L8_2 = A0_2._island_def
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A3_2.alpha
  A0_2.alpha = L6_2
end

L6_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L1_2 = L1_2.container
    L2_2 = L1_2
    L1_2 = L1_2.GetTransformModificator
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2._scale
    L1_2.Scale = L2_2
  end
  L1_2 = A0_2._league
  L2_2 = A0_2.map
  L2_2 = L2_2._league
  if L1_2 == L2_2 then
    L1_2 = A0_2._skeleton
    L1_2 = L1_2.controller
    L2_2 = L1_2
    L1_2 = L1_2.StartAnimation
    L3_2 = "Loop"
    L4_2 = 0
    L1_2(L2_2, L3_2, L4_2)
  else
    L1_2 = A0_2._skeleton
    L1_2 = L1_2.controller
    L2_2 = L1_2
    L1_2 = L1_2.StartAnimation
    L3_2 = "Disabled"
    L4_2 = 0
    L1_2(L2_2, L3_2, L4_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.set_object_alpha
  L3_2 = A0_2.alpha
  L1_2(L2_2, L3_2)
end

L6_1.load_visual = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.get_label_metrics
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._league
  L3_2 = A0_2.map
  L3_2 = L3_2._league
  if L2_2 == L3_2 then
    L1_2.scale = 2.5
    L1_2.voffset = -50
  else
    L2_2 = A0_2._league
    L3_2 = A0_2.map
    L3_2 = L3_2._league
    L3_2 = L3_2 - 1
    if L2_2 ~= L3_2 then
      L2_2 = A0_2._league
      L3_2 = A0_2.map
      L3_2 = L3_2._league
      L3_2 = L3_2 + 1
      if L2_2 ~= L3_2 then
        goto lbl_28
      end
    end
    L1_2.voffset = -15
    L1_2.scale = 2
    goto lbl_29
    ::lbl_28::
    L1_2.scale = 1.5
  end
  ::lbl_29::
  return L1_2
end

L6_1.get_label_metrics = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = TRSTR
  L3_2 = "pvp_arena.league."
  L4_2 = A0_2._league
  L5_2 = ".name"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  return L2_2
end

L6_1.get_name = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L6_1.is_unlocked = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.on_click
  L3_2 = A0_2._league
  L1_2(L2_2, L3_2)
end

L6_1.on_click = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._counter
  if L1_2 then
    L1_2 = A0_2._counter
    return L1_2
  end
  L1_2 = L5_1
  L2_2 = {}
  L3_2 = A0_2.map
  L2_2.window = L3_2
  L2_2.object = A0_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = L4_1.int_to_string
    L2_3 = A0_3
    return L1_3(L2_3)
  end
  
  L2_2.format = L3_2
  L1_2 = L1_2(L2_2)
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = A0_3.object
    L2_3 = L2_3.lbl_sub_labels
    if not L2_3 then
      L2_3 = {}
      L2_3.font_name = "ng_main_14"
      L3_3 = 10
      L4_3 = "aaaaa"
      L5_3 = L0_1.format
      L6_3 = {}
      L7_3 = TRSTR
      L7_3 = L7_3["building.arena.suffix_format1"]
      L6_3.points = A1_3
      L6_3[1] = L7_3
      L5_3 = L5_3(L6_3)
      L6_3 = string
      L6_3 = L6_3.len
      L7_3 = L5_3
      L6_3 = L6_3(L7_3)
      if L3_3 > L6_3 then
        L5_3 = L4_3
      end
      L6_3 = A0_3.object
      L7_3 = L6_3
      L6_3 = L6_3.add_sublabel
      L8_3 = {}
      L6_3(L7_3, L8_3)
      L6_3 = A0_3.object
      L7_3 = L6_3
      L6_3 = L6_3.add_sublabel
      L8_3 = L5_3
      L9_3 = L2_3
      L6_3(L7_3, L8_3, L9_3)
      L6_3 = A0_3.object
      L7_3 = L6_3
      L6_3 = L6_3.add_sublabel
      L8_3 = L4_3
      L6_3(L7_3, L8_3)
    end
    L2_3 = {}
    L3_3 = L0_1.format
    L4_3 = {}
    L5_3 = TRSTR
    L5_3 = L5_3["building.arena.suffix_format1"]
    L4_3.points = A1_3
    L4_3[1] = L5_3
    L3_3 = L3_3(L4_3)
    L4_3 = L0_1.format
    L5_3 = {}
    L6_3 = TRSTR
    L6_3 = L6_3["building.arena.suffix_format2"]
    L7_3 = A0_3.object
    L7_3 = L7_3._league
    L5_3.level = L7_3
    L5_3[1] = L6_3
    L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L4_3(L5_3)
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    L2_3[3] = L5_3
    L2_3[4] = L6_3
    L2_3[5] = L7_3
    L2_3[6] = L8_3
    L2_3[7] = L9_3
    L3_3 = A0_3.object
    L4_3 = L3_3
    L3_3 = L3_3.set_sublabels
    L5_3 = L2_3
    L3_3(L4_3, L5_3)
  end
  
  L1_2.set_caption = L2_2
  A0_2._counter = L1_2
  return L1_2
end

L6_1.get_label_counter = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L5_2 = A0_2
  L4_2 = A0_2.get_label_counter
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.set_value
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.set_target
  L7_2 = L3_2.rating
  L5_2(L6_2, L7_2)
end

L6_1.animate_rating = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if 0 <= A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.set_sublabels
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["building.arena.suffix_format1"]
    L5_2.points = A1_2
    L5_2[1] = L6_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2, L6_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.set_sublabels
    L4_2 = TRSTR
    L4_2 = L4_2["building.arena.train_suffix_1"]
    L2_2(L3_2, L4_2)
  end
end

L6_1._setup_rating_label = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._is_main
  if L1_2 then
    L1_2 = L3_1.instance
    L2_2 = L1_2.model
    L2_2 = L2_2.user
    L2_2 = L2_2.pvp_arena
    L3_2 = A0_2._league
    if 0 < L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.get_label_counter
      L3_2 = L3_2(L4_2)
      L5_2 = L3_2
      L4_2 = L3_2.set_value
      L6_2 = L2_2.rating
      L4_2(L5_2, L6_2)
    else
      L4_2 = A0_2
      L3_2 = A0_2.set_sublabels
      L5_2 = L0_1.format
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2["pvp_arena.training_wins"]
      L8_2 = L2_2.training_progress
      if not L8_2 then
        L8_2 = 0
      end
      L6_2.wins = L8_2
      L8_2 = L2_1.pvp_arena_bots
      L8_2 = L8_2.by_id_sorted
      L8_2 = #L8_2
      L6_2.count = L8_2
      L6_2[1] = L7_2
      L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
    end
  else
    L1_2 = A0_2._is_next
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2._setup_rating_label
      L3_2 = A0_2._is_next
      L1_2(L2_2, L3_2)
    else
      L1_2 = A0_2._is_prev
      if L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2._setup_rating_label
        L3_2 = A0_2._is_prev
        L1_2(L2_2, L3_2)
      end
    end
  end
end

L6_1.update_visual = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._league
  L2_2 = A0_2.map
  L2_2 = L2_2._league
  if L1_2 == L2_2 then
    L1_2 = 1.2
    L2_2 = {}
    L2_2.x = 200
    L2_2.y = 240
    return L1_2, L2_2
  else
    L1_2 = A0_2._league
    L2_2 = A0_2.map
    L2_2 = L2_2._league
    L2_2 = L2_2 - 1
    if L1_2 ~= L2_2 then
      L1_2 = A0_2._league
      L2_2 = A0_2.map
      L2_2 = L2_2._league
      L2_2 = L2_2 + 1
      if L1_2 ~= L2_2 then
        goto lbl_30
      end
    end
    L1_2 = 1
    L2_2 = {}
    L2_2.x = 100
    L2_2.y = 110
    do return L1_2, L2_2 end
    goto lbl_35
    ::lbl_30::
    L1_2 = 0.8
    L2_2 = {}
    L2_2.x = 50
    L2_2.y = 55
    return L1_2, L2_2
  end
  ::lbl_35::
end

L6_1.get_delayed_container_params = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._scale
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = {}
  L2_2.x = 0
  L2_2.y = 0
  L3_2 = 600
  L4_2 = 600
  L5_2 = A0_2._league
  L6_2 = A0_2.map
  L6_2 = L6_2._league
  if L5_2 == L6_2 then
    L1_2 = L1_2 * 0.5
    L5_2 = {}
    L5_2.x = 200
    L5_2.y = -20
    L2_2 = L5_2
  else
    L5_2 = A0_2._league
    L6_2 = A0_2.map
    L6_2 = L6_2._league
    L6_2 = L6_2 - 1
    if L5_2 ~= L6_2 then
      L5_2 = A0_2._league
      L6_2 = A0_2.map
      L6_2 = L6_2._league
      L6_2 = L6_2 + 1
      if L5_2 ~= L6_2 then
        goto lbl_42
      end
    end
    L1_2 = L1_2 * 0.5
    L5_2 = {}
    L5_2.x = 60
    L5_2.y = 50
    L2_2 = L5_2
    L5_2 = 600
    L4_2 = 800
    L3_2 = L5_2
    goto lbl_50
    ::lbl_42::
    L1_2 = L1_2 * 0.5
    L5_2 = {}
    L5_2.x = 30
    L5_2.y = 24
    L2_2 = L5_2
    L5_2 = 800
    L4_2 = 1000
    L3_2 = L5_2
  end
  ::lbl_50::
  L5_2 = {}
  L6_2 = A0_2._def
  L6_2 = L6_2.position
  L6_2 = L6_2.x
  L6_2 = L6_2 * L1_2
  L7_2 = L2_2.x
  L6_2 = L6_2 - L7_2
  L5_2.x = L6_2
  L6_2 = A0_2._def
  L6_2 = L6_2.position
  L6_2 = L6_2.y
  L6_2 = L6_2 * L1_2
  L7_2 = L2_2.y
  L6_2 = L6_2 - L7_2
  L5_2.y = L6_2
  L6_2 = L3_2 * L1_2
  L5_2.width = L6_2
  L6_2 = L4_2 * L1_2
  L5_2.height = L6_2
  return L5_2
end

L6_1.get_delay_rect = L8_1

function L8_1(A0_2)
  local L1_2
end

L6_1.update_crop_rect = L8_1
return L6_1
