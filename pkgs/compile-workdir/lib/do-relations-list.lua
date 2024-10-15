local c14n = require "dd.uri-c14n"

for line in io.lines() do
  if line ~= "" then
    io.write("<relation>" .. c14n.encode_xml(c14n.c14n(line)) .. "</relation>")
  end
end
