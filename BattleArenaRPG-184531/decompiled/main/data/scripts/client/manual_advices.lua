local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1, L85_1, L86_1, L87_1, L88_1, L89_1, L90_1, L91_1, L92_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.daily_gift_drop"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.name
  A0_2.name = L2_2
  L2_2 = A1_2.window
  A0_2.window = L2_2
  L2_2 = A1_2.scene
  A0_2.scene = L2_2
  L2_2 = A1_2.area
  A0_2.area = L2_2
  L2_2 = A1_2.window_arg
  if not L2_2 then
    L2_2 = A1_2.tab
  end
  A0_2.window_arg = L2_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.area
  L1_2 = not L1_2
  L2_2 = A0_2.area
  if L2_2 then
    L2_2 = L3_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.user
    L3_2 = L2_2
    L2_2 = L2_2.check_area_unlock
    L4_2 = A0_2.area
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
    A0_2.unlock_level = L4_2
    A0_2.state = L3_2
    L1_2 = L2_2
  end
  return L1_2
end

L7_1.is_enabled = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L7_1.is_available = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_enabled
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.scene
    if L1_2 then
      L1_2 = L4_1
      L2_2 = L1_2
      L1_2 = L1_2.present
      L3_2 = A0_2.scene
      L1_2(L2_2, L3_2)
    end
    L1_2 = A0_2.window
    if L1_2 then
      L1_2 = require
      L2_2 = A0_2.window
      L1_2 = L1_2(L2_2)
      L2_2 = A0_2.window_arg
      L1_2 = L1_2(L2_2)
      L2_2 = L1_2
      L1_2 = L1_2.show
      L1_2(L2_2)
    end
  else
    L1_2 = require
    L2_2 = "map.game_building"
    L1_2 = L1_2(L2_2)
    L1_2 = L1_2.show_restrict_mb
    L2_2 = A0_2.state
    L3_2 = A0_2.unlock_level
    L1_2(L2_2, L3_2)
  end
end

L7_1.execute = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.execute
  L1_2(L2_2)
end

L7_1.execute_no_active = L8_1
L8_1 = L0_1.class
L9_1 = L7_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.quests_daily
  L2_2 = L1_2
  L1_2 = L1_2.get_visible_quests
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = false
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_complete
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L8_1.is_available = L9_1
L9_1 = L0_1.class
L10_1 = L7_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.quests_lines
  L2_2 = L1_2
  L1_2 = L1_2.get_visible_quests
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.def
    L7_2 = L7_2.rewards
    L7_2 = L7_2[1]
    if L7_2 then
      L8_2 = L7_2.type
      if L8_2 then
        L8_2 = L7_2.type
        L9_2 = L1_1.reward_type
        L9_2 = L9_2.gems
        if L8_2 == L9_2 then
          L8_2 = true
          return L8_2
        end
      end
    end
  end
  L2_2 = false
  return L2_2
end

L9_1.is_available = L10_1
L10_1 = L0_1.class
L11_1 = L7_1
L10_1 = L10_1(L11_1)

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = A0_2.window
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.window_arg
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.fill_heroes_data
  L2_2(L3_2)
  L2_2 = L0_1.ifind
  L3_2 = L1_2.heroes_list
  
  function L4_2(A0_3)
    local L1_3
    L1_3 = A0_3.enchantment_available
    return L1_3
  end
  
  return L2_2(L3_2, L4_2)
end

L10_1.is_available = L11_1
L11_1 = L0_1.class
L12_1 = L7_1
L11_1 = L11_1(L12_1)

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.reward
  A0_2.reward_type = L2_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.type
  L3_2 = A0_2.reward_type
  if L2_2 == L3_2 then
    L2_2 = A1_2.type
    L3_2 = L1_1.reward_type
    L3_2 = L3_2.gems
    if L2_2 == L3_2 then
      L2_2 = true
      return L2_2
    else
      L2_2 = A1_2.type
      L3_2 = L1_1.reward_type
      L3_2 = L3_2.item
      if L2_2 == L3_2 then
        L2_2 = {}
        L3_2 = 371
        L4_2 = 372
        L5_2 = 373
        L6_2 = 374
        L7_2 = 384
        L2_2[1] = L3_2
        L2_2[2] = L4_2
        L2_2[3] = L5_2
        L2_2[4] = L6_2
        L2_2[5] = L7_2
        L3_2 = L0_1.ifind
        L4_2 = L2_2
        
        function L5_2(A0_3)
          local L1_3
          L1_3 = A1_2.id
          L1_3 = A0_3 == L1_3
          return L1_3
        end
        
        return L3_2(L4_2, L5_2)
      end
    end
  end
end

L11_1.is_reward_match = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.get_gifts_list
  L4_2 = L1_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.current_gift_day
  L5_2 = L1_2
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L9_2 == L4_2 then
      L12_2 = A0_2
      L11_2 = A0_2.is_reward_match
      L13_2 = L10_2.gifts
      L13_2 = L13_2[1]
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        A0_2.last_reward = L9_2
        if L5_2 then
          L11_2 = true
          return L11_2
        end
      end
    end
  end
end

L11_1.is_available = L12_1
L12_1 = L0_1.class
L13_1 = L7_1
L12_1 = L12_1(L13_1)

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_joined
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  return L1_2
end

L12_1.is_available = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  L3_2 = L1_2
  L2_2 = L1_2.is_joined
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = require
    L3_2 = "window.guild.guild_modal"
    L2_2 = L2_2(L3_2)
    L3_2 = "guild"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
  else
    L2_2 = require
    L3_2 = "window.guild.guild_join_modal"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
  end
end

L12_1.execute_no_active = L13_1
L13_1 = L0_1.class
L14_1 = L7_1
L13_1 = L13_1(L14_1)

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_joined
  return L1_2(L2_2)
end

L13_1.is_available = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  L3_2 = L1_2
  L2_2 = L1_2.is_joined
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = require
    L3_2 = "window.guild.guild_modal"
    L2_2 = L2_2(L3_2)
    L3_2 = "guild"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
  else
    L2_2 = require
    L3_2 = "window.guild.guild_join_modal"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
  end
end

L13_1.execute_no_active = L14_1
L14_1 = L0_1.class
L15_1 = L7_1
L14_1 = L14_1(L15_1)

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "guild_expedition"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  L3_2 = L1_2
  L2_2 = L1_2.is_joined
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_valid
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = L1_2.model
      L2_2 = L2_2.expedition
      L3_2 = L2_2
      L2_2 = L2_2.is_active
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = true
        return L2_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L14_1.is_available = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  L3_2 = L1_2
  L2_2 = L1_2.is_joined
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = require
    L3_2 = "window.guild.guild_modal"
    L2_2 = L2_2(L3_2)
    L3_2 = "guild"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
  else
    L2_2 = require
    L3_2 = "window.guild.guild_join_modal"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
  end
end

L14_1.execute_no_active = L15_1
L15_1 = L0_1.class
L16_1 = L7_1
L15_1 = L15_1(L16_1)

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.quests_daily
  L3_2 = L2_2
  L2_2 = L2_2.get_visible_quests
  L4_2 = L1_2
  L5_2 = "inbox"
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    if L8_2 then
      L8_2 = L7_2.def
      L8_2 = L8_2.triggers
      L8_2 = L8_2[1]
      L8_2 = L8_2.type
      L9_2 = L1_1.quest_trigger_type
      L9_2 = L9_2.daily_time_after
      L8_2 = L8_2 == L9_2
    end
    if L8_2 then
      L9_2 = true
      return L9_2
    end
  end
end

L15_1.is_available = L16_1
L16_1 = L0_1.class
L17_1 = L7_1
L16_1 = L16_1(L17_1)

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_level_settings
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.is_last
  if L3_2 then
    L4_2 = L1_2
    L3_2 = L1_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = L1_2.model
    L4_2 = L4_2.user
    L5_2 = L4_2
    L4_2 = L4_2.get_energy_info
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2.purchase_cnt
    L6_2 = L4_2.purchase_max
    if L5_2 >= L6_2 then
      L5_2 = false
      return L5_2
    end
  end
  L3_2 = true
  return L3_2
end

L16_1.is_available = L17_1
L17_1 = L0_1.class
L18_1 = L7_1
L17_1 = L17_1(L18_1)

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.has_items_in_category
  L4_2 = L1_1.item_category_types
  L4_2 = L4_2.parts
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.has_items_in_category
    L4_2 = L1_1.item_category_types
    L4_2 = L4_2.synthetics
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      goto lbl_17
    end
  end
  L2_2 = "equip"
  ::lbl_17::
  if not L2_2 then
    L4_2 = L1_2
    L3_2 = L1_2.has_items_in_category
    L5_2 = L1_1.item_category_types
    L5_2 = L5_2.reel
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2 or L2_2
    if L3_2 then
      L2_2 = "scroll"
    end
  end
  if not L2_2 then
    L4_2 = L1_2
    L3_2 = L1_2.has_items_in_category
    L5_2 = L1_1.item_category_types
    L5_2 = L5_2.exp
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L4_2 = L1_2
      L3_2 = L1_2.has_items_in_category
      L5_2 = L1_1.item_category_types
      L5_2 = L5_2.garbage
      L3_2 = L3_2(L4_2, L5_2)
      if not L3_2 then
        L4_2 = L1_2
        L3_2 = L1_2.has_items_in_category
        L5_2 = L1_1.item_category_types
        L5_2 = L5_2.enchanting
        L3_2 = L3_2(L4_2, L5_2)
        if not L3_2 then
          goto lbl_47
          L2_2 = L3_2 or L2_2
        end
      end
    end
    L2_2 = "thing"
  end
  ::lbl_47::
  if not L2_2 then
    L4_2 = L1_2
    L3_2 = L1_2.has_items_in_category
    L5_2 = L1_1.item_category_types
    L5_2 = L5_2.fragment
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2 or L2_2
    if L3_2 then
      L2_2 = "fragment"
    end
  end
  return L2_2
end

L17_1.get_available_tab = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_available_tab
  L1_2 = L1_2(L2_2)
  A0_2.window_arg = L1_2
  return L1_2
end

L17_1.is_available = L18_1
L18_1 = L0_1.class
L19_1 = L7_1
L18_1 = L18_1(L19_1)

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = false
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "pve_boss"
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L6_2 = L4_2.def
  if L6_2 then
    L6_2 = L4_2.def
    L6_2 = L6_2.level
    L1_2 = L5_2 >= L6_2
    L6_2 = L4_2.def
    L6_2 = L6_2.level
    A0_2.unlock_level = L6_2
  end
  if L1_2 then
    L6_2 = L4_2.active
    if not L6_2 then
      L6_2 = {}
      L7_2 = L4_2.def
      L7_2 = L7_2.days
      L8_2 = ipairs
      L9_2 = L7_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        if L12_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L6_2
          L15_2 = TRSTR
          L16_2 = "time.dow."
          L17_2 = tostring
          L18_2 = L11_2
          L17_2 = L17_2(L18_2)
          L16_2 = L16_2 .. L17_2
          L15_2 = L15_2[L16_2]
          L13_2(L14_2, L15_2)
        end
      end
      L1_2 = false
      L8_2 = L0_1.format
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2["wiki.days_lock"]
      L11_2 = table
      L11_2 = L11_2.concat
      L12_2 = L6_2
      L13_2 = ", "
      L11_2 = L11_2(L12_2, L13_2)
      L9_2.days_list = L11_2
      L9_2[1] = L10_2
      L8_2 = L8_2(L9_2)
      A0_2.lock_text = L8_2
    end
  end
  return L1_2
end

L18_1.is_enabled = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "pve_boss"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L1_2.model
    L4_2 = L4_2.bosses
    L5_2 = L4_2
    L4_2 = L4_2.is_available
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = false
      return L4_2
    end
    L4_2 = L1_2.model
    L4_2 = L4_2.bosses
    L5_2 = L4_2
    L4_2 = L4_2.get_active
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L5_2 = false
      return L5_2
    end
    L5_2 = true
    return L5_2
  end
  L4_2 = false
  return L4_2
end

L18_1.is_available = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "pve_boss"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L1_2.model
    L4_2 = L4_2.bosses
    L5_2 = L4_2
    L4_2 = L4_2.is_available
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_20
    end
  end
  do return end
  ::lbl_20::
  L4_2 = L1_2.model
  L4_2 = L4_2.bosses
  L5_2 = L4_2
  L4_2 = L4_2.get_active
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = {}
  L6_2 = L4_2.def
  L6_2 = L6_2.id
  L5_2.id = L6_2
  L6_2 = L4_2.def
  L5_2.def = L6_2
  L6_2 = L4_2.def
  L6_2 = L6_2.name
  L5_2.name = L6_2
  L6_2 = L4_2.def
  L6_2 = L6_2.icon
  L5_2.icon = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.get_level
  L6_2 = L6_2(L7_2)
  L5_2.level = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.get_progress
  L6_2 = L6_2(L7_2)
  L5_2.progress = L6_2
  L6_2 = L3_2.end_at
  L5_2.stop_time = L6_2
  A0_2._boss_data = L5_2
  L5_2 = A0_2._boss_data
  L6_2 = A0_2._boss_data
  L8_2 = L4_2
  L7_2 = L4_2.get_level_progress
  L7_2, L8_2 = L7_2(L8_2)
  L6_2.max_try = L8_2
  L5_2.curr_try = L7_2
end

L18_1.get_boss = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_enabled
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L4_1
    L2_2 = L1_2
    L1_2 = L1_2.present
    L3_2 = A0_2.scene
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2.get_boss
    L1_2(L2_2)
    L1_2 = A0_2._boss_data
    if L1_2 then
      L1_2 = require
      L2_2 = A0_2.window
      L1_2 = L1_2(L2_2)
      L2_2 = A0_2._boss_data
      L1_2 = L1_2(L2_2)
      L2_2 = L1_2
      L1_2 = L1_2.show
      L1_2(L2_2)
    end
  end
end

L18_1.execute = L19_1
L19_1 = L0_1.class
L20_1 = L7_1
L19_1 = L19_1(L20_1)

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.instance
  L2_2 = pairs
  L3_2 = L5_1.campaign_map
  L3_2 = L3_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_2.model
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.check_chapter_unlock
    L9_2 = L6_2.id
    L10_2 = 1
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L9_2 = L1_2.model
      L9_2 = L9_2.stages
      L10_2 = L9_2
      L9_2 = L9_2.get_chapter_stars
      L11_2 = L6_2.id
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 < 3 then
        L10_2 = true
        return L10_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L19_1.is_available = L20_1
L20_1 = L0_1.class
L21_1 = L7_1
L20_1 = L20_1(L21_1)

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.id
  A0_2.id = L2_2
end

L20_1._init = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.id
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.exercises
  L3_2 = L3_2.by_id
  L4_2 = A0_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L1_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  L4_2 = L2_2 + L4_2
  L5_2 = L5_1.settings
  L5_2 = L5_2.day_reset
  if not L5_2 then
    L5_2 = 0
  end
  L4_2 = L4_2 - L5_2
  L5_2 = L6_1.timestamp_to_time
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.day_of_week
  L7_2 = L3_2.days
  L7_2 = L7_2[L6_2]
  L8_2 = L1_2.model
  L8_2 = L8_2.actions
  L9_2 = L8_2
  L8_2 = L8_2.get
  L10_2 = "active_hronoportal"
  L11_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L8_2.active
  if L9_2 then
    L7_2 = true
  end
  return L7_2
end

L20_1.is_available = L21_1
L21_1 = L0_1.class
L22_1 = L7_1
L21_1 = L21_1(L22_1)

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L5_2 = L3_2
  L4_2 = L3_2.is_chest_available_now
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end

L21_1.is_available = L22_1
L22_1 = L0_1.class
L23_1 = L7_1
L22_1 = L22_1(L23_1)

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gold
  L4_2 = L1_2.model
  L4_2 = L4_2.dock_chests
  L4_2 = L4_2[1]
  L5_2 = L4_2
  L4_2 = L4_2.get_price
  L6_2 = L2_2
  L7_2 = false
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2 >= L4_2
  return L5_2
end

L22_1.is_available = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L4_2 = "shop_"
  L5_2 = A0_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_items
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L6_2 = true
    return L6_2
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.get_def
    L11_2 = L11_2(L12_2)
    L11_2 = L11_2.category
    L12_2 = L1_1.item_category_types
    L12_2 = L12_2.parts
    if L11_2 ~= L12_2 then
      L12_2 = L1_1.item_category_types
      L12_2 = L12_2.fragment
      if L11_2 ~= L12_2 then
        L12_2 = L1_1.item_category_types
        L12_2 = L12_2.reel
        if L11_2 ~= L12_2 then
          L12_2 = L1_1.item_category_types
          L12_2 = L12_2.synthetics
          if L11_2 ~= L12_2 then
            goto lbl_45
          end
        end
      end
    end
    L13_2 = L10_2
    L12_2 = L10_2.is_out_of_stock
    L12_2 = L12_2(L13_2)
    if not L12_2 then
      L12_2 = true
      return L12_2
    end
    ::lbl_45::
  end
  L6_2 = false
  return L6_2
end

L24_1 = L0_1.class
L25_1 = L7_1
L24_1 = L24_1(L25_1)

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1
  L2_2 = "market"
  return L1_2(L2_2)
end

L24_1.is_available = L25_1
L25_1 = L0_1.class
L26_1 = L7_1
L25_1 = L25_1(L26_1)

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1
  L2_2 = "spaceport"
  return L1_2(L2_2)
end

L25_1.is_available = L26_1
L26_1 = L0_1.class
L27_1 = L7_1
L26_1 = L26_1(L27_1)

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1
  L2_2 = "arena"
  return L1_2(L2_2)
end

L26_1.is_available = L27_1
L27_1 = L0_1.class
L28_1 = L7_1
L27_1 = L27_1(L28_1)

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.spaceport
  L3_2 = L2_2
  L2_2 = L2_2.get_current_complexity
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.spaceport_complexity
  L3_2 = L3_2.hard
  L3_2 = L2_2 == L3_2
  return L3_2
end

L27_1.is_available = L28_1
L28_1 = L0_1.class
L29_1 = L7_1
L28_1 = L28_1(L29_1)

function L29_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L28_1.is_available = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "utils.update"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.redirect_to_update
  L1_2(L2_2)
end

L28_1.execute = L29_1
L29_1 = L0_1.class
L30_1 = L7_1
L29_1 = L29_1(L30_1)

function L30_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L29_1.is_available = L30_1
L30_1 = L8_1
L31_1 = {}
L31_1.window = "window.quests.quests_modal"
L31_1.tab = "daily_events"
L31_1.name = "daily_events"
L30_1 = L30_1(L31_1)
L31_1 = L9_1
L32_1 = {}
L32_1.window = "window.quests.quests_modal"
L32_1.tab = "quests"
L32_1.name = "quests"
L31_1 = L31_1(L32_1)
L32_1 = L7_1
L33_1 = {}
L33_1.scene = "CampaignScene"
L33_1.name = "campaign"
L32_1 = L32_1(L33_1)
L33_1 = L19_1
L34_1 = {}
L34_1.scene = "CampaignScene"
L34_1.name = "campaign_chests"
L33_1 = L33_1(L34_1)
L34_1 = L18_1
L35_1 = {}
L35_1.scene = "CampaignScene"
L35_1.window = "window.campaign.boss_battle_start_modal"
L35_1.name = "campaign_boss"
L34_1 = L34_1(L35_1)
L35_1 = L7_1
L36_1 = {}
L36_1.window = "window.chest.chests_modal"
L36_1.name = "chests"
L35_1 = L35_1(L36_1)
L36_1 = L22_1
L37_1 = {}
L37_1.window = "window.chest.chests_modal"
L37_1.name = "chests_exp"
L36_1 = L36_1(L37_1)
L37_1 = L7_1
L38_1 = {}
L38_1.window = "window.vip.vip_shop_modal"
L38_1.name = "gems_buy"
L37_1 = L37_1(L38_1)
L38_1 = L7_1
L39_1 = {}
L39_1.window = "window.chest.coins_chests_modal"
L39_1.window_arg = "gold"
L39_1.name = "coins_chests"
L38_1 = L38_1(L39_1)
L39_1 = L10_1
L40_1 = {}
L40_1.window = "window.enchantment.choose_hero_modal"
L40_1.area = "enhance"
L40_1.name = "enchantment"
L39_1 = L39_1(L40_1)
L40_1 = L7_1
L41_1 = {}
L41_1.window = "window.shop.shop_market_modal"
L41_1.area = "market"
L41_1.name = "market"
L40_1 = L40_1(L41_1)
L41_1 = L24_1
L42_1 = {}
L42_1.window = "window.shop.shop_market_modal"
L42_1.area = "market"
L42_1.name = "market_item"
L41_1 = L41_1(L42_1)
L42_1 = L7_1
L43_1 = {}
L43_1.scene = "ArenaScene"
L43_1.area = "pvp"
L43_1.name = "arena"
L42_1 = L42_1(L43_1)
L43_1 = L21_1
L44_1 = {}
L44_1.scene = "ArenaScene"
L44_1.area = "pvp"
L44_1.name = "arena_chest"
L43_1 = L43_1(L44_1)
L44_1 = L7_1
L45_1 = {}
L45_1.scene = "ArenaScene"
L45_1.window = "window.shop.shop_currency_modal"
L45_1.area = "pvp"
L45_1.window_arg = "arena"
L45_1.name = "arena_market"
L44_1 = L44_1(L45_1)
L45_1 = L26_1
L46_1 = {}
L46_1.scene = "ArenaScene"
L46_1.window = "window.shop.shop_currency_modal"
L46_1.area = "pvp"
L46_1.window_arg = "arena"
L46_1.name = "arena_market_item"
L45_1 = L45_1(L46_1)
L46_1 = L7_1
L47_1 = {}
L47_1.scene = "SpaceportScene"
L47_1.area = "spaceport"
L47_1.name = "spaceport"
L46_1 = L46_1(L47_1)
L47_1 = L27_1
L48_1 = {}
L48_1.scene = "SpaceportScene"
L48_1.area = "spaceport"
L48_1.name = "spaceport_hard"
L47_1 = L47_1(L48_1)
L48_1 = L7_1
L49_1 = {}
L49_1.scene = "SpaceportScene"
L49_1.window = "window.shop.shop_currency_modal"
L49_1.area = "spaceport"
L49_1.window_arg = "spaceport"
L49_1.name = "spaceport_market"
L48_1 = L48_1(L49_1)
L49_1 = L25_1
L50_1 = {}
L50_1.scene = "SpaceportScene"
L50_1.window = "window.shop.shop_currency_modal"
L50_1.area = "spaceport"
L50_1.window_arg = "spaceport"
L50_1.name = "spaceport_market_item"
L49_1 = L49_1(L50_1)
L50_1 = L7_1
L51_1 = {}
L51_1.scene = "PortalMapSceneTrial"
L51_1.area = "island_resources"
L51_1.name = "trialport"
L50_1 = L50_1(L51_1)
L51_1 = L20_1
L52_1 = {}
L52_1.scene = "PortalMapSceneTime"
L52_1.area = "island_items"
L52_1.id = 20002
L52_1.name = "portal_time_gold"
L51_1 = L51_1(L52_1)
L52_1 = L20_1
L53_1 = {}
L53_1.scene = "PortalMapSceneTime"
L53_1.area = "island_items"
L53_1.id = 20001
L53_1.name = "portal_time_exp"
L52_1 = L52_1(L53_1)
L53_1 = L20_1
L54_1 = {}
L54_1.scene = "PortalMapSceneTime"
L54_1.area = "island_items"
L54_1.name = "portal_time"
L53_1 = L53_1(L54_1)
L54_1 = L11_1
L55_1 = {}
L55_1.window = "window.calendar_modal"
L56_1 = L1_1.reward_type
L56_1 = L56_1.gems
L55_1.reward = L56_1
L55_1.window_arg = "daily_rewards"
L55_1.name = "daily_reward_gems"
L54_1 = L54_1(L55_1)
L55_1 = L11_1
L56_1 = {}
L56_1.window = "window.calendar_modal"
L57_1 = L1_1.reward_type
L57_1 = L57_1.item
L56_1.reward = L57_1
L56_1.window_arg = "daily_rewards"
L56_1.name = "daily_reward_gold"
L55_1 = L55_1(L56_1)
L56_1 = L7_1
L57_1 = {}
L57_1.window = "window.relic.relic_modal"
L57_1.area = "relic"
L57_1.name = "relic_craft"
L56_1 = L56_1(L57_1)
L57_1 = L16_1
L58_1 = {}
L58_1.window = "alerts.buy_energy"
L59_1 = {}
L58_1.window_arg = L59_1
L58_1.name = "buy_energy"
L57_1 = L57_1(L58_1)
L58_1 = L12_1
L59_1 = {}
L59_1.window = "window.guild.guild_join_modal"
L59_1.area = "guild"
L59_1.name = "guild_join"
L58_1 = L58_1(L59_1)
L59_1 = L12_1
L60_1 = {}
L60_1.window = "window.guild.guild_join_modal"
L60_1.area = "guild"
L60_1.window_arg = "create"
L60_1.name = "guild_create"
L59_1 = L59_1(L60_1)
L60_1 = L13_1
L61_1 = {}
L61_1.window = "window.guild.guild_modal"
L61_1.tab = "guild"
L61_1.area = "guild"
L61_1.name = "guild"
L60_1 = L60_1(L61_1)
L61_1 = L13_1
L62_1 = {}
L62_1.window = "window.guild.guild_modal"
L62_1.tab = "chat"
L62_1.area = "guild"
L62_1.name = "guild_chat"
L61_1 = L61_1(L62_1)
L62_1 = L13_1
L63_1 = {}
L63_1.window = "window.guild.guild_modal"
L63_1.tab = "camp"
L63_1.area = "guild"
L63_1.name = "guild_camp"
L62_1 = L62_1(L63_1)
L63_1 = L13_1
L64_1 = {}
L64_1.window = "window.guild.guild_modal"
L64_1.tab = "events"
L64_1.area = "guild"
L64_1.name = "guild_events"
L63_1 = L63_1(L64_1)
L64_1 = L15_1
L65_1 = {}
L65_1.window = "window.mail.mail_modal"
L66_1 = {}
L66_1.tab = "mail"
L65_1.window_arg = L66_1
L65_1.name = "free_energy"
L64_1 = L64_1(L65_1)
L65_1 = L17_1
L66_1 = {}
L66_1.window = "window.inventory.modal"
L66_1.name = "inventory"
L65_1 = L65_1(L66_1)
L66_1 = L14_1
L67_1 = {}
L67_1.scene = "GuildExpeditionScene"
L67_1.area = "guild"
L67_1.name = "guild_expedition"
L66_1 = L66_1(L67_1)
L67_1 = L7_1
L68_1 = {}
L68_1.scene = "PortalMapSceneBosses"
L68_1.area = "island_guardian"
L68_1.name = "portal_bosses"
L67_1 = L67_1(L68_1)
L68_1 = L7_1
L69_1 = {}
L69_1.scene = "IslandsScene"
L69_1.area = "islands"
L69_1.name = "islands"
L68_1 = L68_1(L69_1)
L69_1 = L28_1
L70_1 = {}
L70_1.name = "update_build"
L69_1 = L69_1(L70_1)
L70_1 = L29_1
L71_1 = {}
L71_1.name = "update_server"
L70_1 = L70_1(L71_1)

function L71_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L0_2 = L3_1.instance
  L0_2 = L0_2.model
  L0_2 = L0_2.user
  L0_2 = L0_2.team
  L0_2 = L0_2.level
  L1_2 = L5_1.settings
  L1_2 = L1_2.level_to_show_update_notfication
  if L0_2 >= L1_2 then
    L0_2 = L3_1.instance
    L0_2 = L0_2.server_env
    L1_2 = require
    L2_2 = "loader.protocol"
    L1_2 = L1_2(L2_2)
    L3_2 = L1_2
    L2_2 = L1_2.get_platform
    L2_2 = L2_2(L3_2)
    L3_2 = ""
    if L0_2 and L0_2 ~= "" then
      L4_2 = "_"
      L5_2 = L0_2
      L3_2 = L4_2 .. L5_2
    end
    L4_2 = ipairs
    L5_2 = {}
    L6_2 = L2_2
    L7_2 = L3_2
    L6_2 = L6_2 .. L7_2
    L7_2 = L2_2
    L8_2 = L2_2.os
    L9_2 = "other"
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L5_2[3] = L8_2
    L5_2[4] = L9_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L5_1.settings
      L10_2 = "build_version_"
      L11_2 = L8_2
      L10_2 = L10_2 .. L11_2
      L9_2 = L9_2[L10_2]
      if L9_2 and L9_2 ~= 0 then
        L10_2 = application
        L10_2 = L10_2.app
        L11_2 = L10_2
        L10_2 = L10_2.GetBuild
        L10_2 = L10_2(L11_2)
        L11_2 = L9_2 > L10_2
        return L11_2
      end
    end
    L4_2 = false
    return L4_2
  else
    L0_2 = false
    return L0_2
  end
end

function L72_1()
  local L0_2, L1_2
  L0_2 = L3_1.instance
  L1_2 = L0_2
  L0_2 = L0_2.check_server_update
  L0_2 = L0_2(L1_2)
  if L0_2 then
    L0_2 = true
    return L0_2
  else
    L0_2 = false
    return L0_2
  end
end

L73_1 = {}
L74_1 = {}
L74_1.type = "server_is_update"
L75_1 = {}
L76_1 = {}
L76_1.action = L70_1
L76_1.no_bnt = true
L75_1[1] = L76_1
L74_1.advices = L75_1
L74_1.need_show_check = L72_1
L75_1 = {}
L75_1.type = "update_available"
L76_1 = {}
L77_1 = {}
L77_1.action = L69_1
L78_1 = TRSTR
L78_1 = L78_1.build_update
L77_1.btn_text = L78_1
L76_1[1] = L77_1
L75_1.advices = L76_1
L75_1.need_show_check = L71_1
L76_1 = {}
L76_1.type = "gold"
L77_1 = {}
L78_1 = {}
L78_1.action = L30_1
L79_1 = {}
L79_1.action = L32_1
L80_1 = {}
L80_1.action = L34_1
L81_1 = {}
L81_1.action = L51_1
L82_1 = {}
L82_1.action = L67_1
L83_1 = {}
L83_1.action = L46_1
L84_1 = {}
L84_1.action = L68_1
L85_1 = {}
L85_1.action = L62_1
L86_1 = {}
L86_1.action = L38_1
L87_1 = {}
L87_1.action = L65_1
L88_1 = {}
L88_1.action = L43_1
L89_1 = {}
L89_1.action = L55_1
L77_1[1] = L78_1
L77_1[2] = L79_1
L77_1[3] = L80_1
L77_1[4] = L81_1
L77_1[5] = L82_1
L77_1[6] = L83_1
L77_1[7] = L84_1
L77_1[8] = L85_1
L77_1[9] = L86_1
L77_1[10] = L87_1
L77_1[11] = L88_1
L77_1[12] = L89_1
L76_1.advices = L77_1
L77_1 = {}
L77_1.type = "gems"
L78_1 = {}
L79_1 = {}
L79_1.action = L30_1
L80_1 = {}
L80_1.action = L31_1
L81_1 = {}
L81_1.action = L33_1
L82_1 = {}
L82_1.action = L42_1
L83_1 = {}
L83_1.action = L37_1
L84_1 = {}
L84_1.action = L54_1
L85_1 = {}
L85_1.action = L46_1
L86_1 = {}
L86_1.action = L34_1
L87_1 = {}
L87_1.action = L66_1
L78_1[1] = L79_1
L78_1[2] = L80_1
L78_1[3] = L81_1
L78_1[4] = L82_1
L78_1[5] = L83_1
L78_1[6] = L84_1
L78_1[7] = L85_1
L78_1[8] = L86_1
L78_1[9] = L87_1
L77_1.advices = L78_1
L78_1 = {}
L78_1.type = "team_exp"
L79_1 = {}
L80_1 = {}
L80_1.action = L30_1
L81_1 = {}
L81_1.action = L32_1
L82_1 = {}
L82_1.action = L53_1
L83_1 = {}
L83_1.action = L67_1
L84_1 = {}
L84_1.action = L50_1
L85_1 = {}
L85_1.action = L46_1
L86_1 = {}
L86_1.action = L42_1
L87_1 = {}
L87_1.action = L34_1
L88_1 = {}
L88_1.action = L66_1
L79_1[1] = L80_1
L79_1[2] = L81_1
L79_1[3] = L82_1
L79_1[4] = L83_1
L79_1[5] = L84_1
L79_1[6] = L85_1
L79_1[7] = L86_1
L79_1[8] = L87_1
L79_1[9] = L88_1
L78_1.advices = L79_1
L79_1 = {}
L79_1.type = "soul"
L80_1 = {}
L81_1 = {}
L81_1.action = L30_1
L82_1 = {}
L82_1.action = L33_1
L83_1 = {}
L83_1.action = L46_1
L84_1 = {}
L84_1.action = L35_1
L85_1 = {}
L85_1.action = L42_1
L86_1 = {}
L86_1.action = L37_1
L87_1 = {}
L87_1.action = L61_1
L88_1 = {}
L88_1.action = L40_1
L89_1 = {}
L89_1.action = L48_1
L90_1 = {}
L90_1.action = L44_1
L80_1[1] = L81_1
L80_1[2] = L82_1
L80_1[3] = L83_1
L80_1[4] = L84_1
L80_1[5] = L85_1
L80_1[6] = L86_1
L80_1[7] = L87_1
L80_1[8] = L88_1
L80_1[9] = L89_1
L80_1[10] = L90_1
L79_1.advices = L80_1
L80_1 = {}
L80_1.type = "hero_exp"
L81_1 = {}
L82_1 = {}
L82_1.action = L52_1
L83_1 = {}
L83_1.action = L67_1
L84_1 = {}
L84_1.action = L40_1
L85_1 = {}
L85_1.action = L32_1
L86_1 = {}
L86_1.action = L36_1
L81_1[1] = L82_1
L81_1[2] = L83_1
L81_1[3] = L84_1
L81_1[4] = L85_1
L81_1[5] = L86_1
L80_1.advices = L81_1
L81_1 = {}
L81_1.type = "equip"
L82_1 = {}
L83_1 = {}
L83_1.action = L30_1
L84_1 = {}
L84_1.action = L32_1
L85_1 = {}
L85_1.action = L67_1
L86_1 = {}
L86_1.action = L50_1
L87_1 = {}
L87_1.action = L46_1
L88_1 = {}
L88_1.action = L41_1
L89_1 = {}
L89_1.action = L49_1
L90_1 = {}
L90_1.action = L45_1
L91_1 = {}
L91_1.action = L35_1
L92_1 = {}
L92_1.action = L39_1
L82_1[1] = L83_1
L82_1[2] = L84_1
L82_1[3] = L85_1
L82_1[4] = L86_1
L82_1[5] = L87_1
L82_1[6] = L88_1
L82_1[7] = L89_1
L82_1[8] = L90_1
L82_1[9] = L91_1
L82_1[10] = L92_1
L81_1.advices = L82_1
L82_1 = {}
L82_1.type = "relic"
L83_1 = {}
L84_1 = {}
L84_1.action = L30_1
L85_1 = {}
L86_1 = TRSTR
L86_1 = L86_1["wiki.relic.advices.campaign_chests_boss"]
L85_1.text = L86_1
L85_1.action = L34_1
L86_1 = {}
L86_1.action = L47_1
L87_1 = {}
L87_1.action = L68_1
L88_1 = {}
L88_1.action = L42_1
L89_1 = {}
L89_1.action = L56_1
L90_1 = {}
L90_1.action = L38_1
L83_1[1] = L84_1
L83_1[2] = L85_1
L83_1[3] = L86_1
L83_1[4] = L87_1
L83_1[5] = L88_1
L83_1[6] = L89_1
L83_1[7] = L90_1
L82_1.advices = L83_1
L83_1 = {}
L83_1.type = "energy"
L84_1 = {}
L85_1 = {}
L85_1.action = L64_1
L86_1 = {}
L86_1.action = L57_1
L84_1[1] = L85_1
L84_1[2] = L86_1
L83_1.advices = L84_1
L84_1 = {}
L84_1.type = "guild"
L85_1 = {}
L86_1 = {}
L86_1.action = L58_1
L87_1 = {}
L87_1.action = L59_1
L88_1 = {}
L88_1.action = L61_1
L89_1 = {}
L90_1 = TRSTR
L90_1 = L90_1["wiki.guild.advices.guild_chat_soul"]
L89_1.text = L90_1
L89_1.action = L61_1
L90_1 = {}
L90_1.action = L62_1
L91_1 = {}
L91_1.action = L66_1
L92_1 = {}
L92_1.action = L63_1
L85_1[1] = L86_1
L85_1[2] = L87_1
L85_1[3] = L88_1
L85_1[4] = L89_1
L85_1[5] = L90_1
L85_1[6] = L91_1
L85_1[7] = L92_1
L84_1.advices = L85_1
L73_1[1] = L74_1
L73_1[2] = L75_1
L73_1[3] = L76_1
L73_1[4] = L77_1
L73_1[5] = L78_1
L73_1[6] = L79_1
L73_1[7] = L80_1
L73_1[8] = L81_1
L73_1[9] = L82_1
L73_1[10] = L83_1
L73_1[11] = L84_1
L73_1.update_available_check = L71_1
L73_1.server_is_update_check = L72_1
return L73_1
