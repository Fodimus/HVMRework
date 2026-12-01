local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = field
L1_1 = {}
L1_1.name = "id"
L1_1.type = "integer"
L1_1.iskey = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "price_gold"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "price_gems"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "price_spaceport_coins"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "price_arena_coins"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "price_expedition_coins"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "price_relic_coins"
L1_1.type = "number"
L1_1.default = 0
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "price_tournament_coins"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "price_dungeon_coins"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "price_elixir"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "sell_price"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "icon"
L1_1.type = "string"
L1_1.meta = "art.image"
L1_1.format = "gamedata/art/item_icon/{}.jpg"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "level"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "min_rank"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "quality"
L1_1.type = "integer"
L1_1.ismultikey = true
L1_1.meta = "item.quality"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "category"
L1_1.type = "enum"
L1_1.enum = "item_category_types"
L1_1.ismultikey = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "exp"
L1_1.type = "number"
L1_1.default = 0
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "enhance_value"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "currencies"
L1_1.type = "simplelist"
L1_1.elementtype = "enum"
L1_1.enum = "currency"
L0_1(L1_1)
L0_1 = require
L1_1 = "model.attribs"
L0_1 = L0_1(L1_1)
L1_1 = ipairs
L2_1 = L0_1.attrib_names
L1_1, L2_1, L3_1 = L1_1(L2_1)
for L4_1, L5_1 in L1_1, L2_1, L3_1 do
  L6_1 = field
  L7_1 = {}
  L8_1 = "INC_"
  L9_1 = L5_1
  L8_1 = L8_1 .. L9_1
  L7_1.name = L8_1
  L7_1.type = "number"
  L7_1.default = 0
  L6_1(L7_1)
end
L1_1 = ipairs
L2_1 = L0_1.attrib_names
L1_1, L2_1, L3_1 = L1_1(L2_1)
for L4_1, L5_1 in L1_1, L2_1, L3_1 do
  L6_1 = field
  L7_1 = {}
  L7_1.name = L5_1
  L7_1.type = "number"
  L7_1.default = 0
  L6_1(L7_1)
end
L1_1 = field
L2_1 = {}
L2_1.name = "tag"
L2_1.type = "string"
L2_1.default = nil
L1_1(L2_1)
