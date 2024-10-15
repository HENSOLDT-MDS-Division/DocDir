local c14n = require "dd.uri-c14n"

for k,v in pairs(require "dkjson".decode(io.read("*all"))) do
  io.write("<relation>" .. c14n.encode_xml(c14n.c14n(v)) .. "</relation>")
end
