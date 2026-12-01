field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "icon",
  type = "string",
  meta = "art.image",
  format = "gamedata/art/item_icon/{}.jpg"
})
field({
  name = "name",
  type = "string",
  ismultikey = true
})
field({
  name = "tags",
  type = "simplelist",
  elementtype = "string"
})
field({name = "arg0attrib", type = "string"})
field({
  name = "buff_id",
  type = "key",
  link = "buff",
  table = "buffs",
  key = "id",
  optional = true
})
field({
  name = "script_args",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "skill_id",
  type = "key",
  link = "skill",
  table = "skills",
  key = "id",
  optional = true
})
