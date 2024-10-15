local c14n = require "dd.uri-c14n"

local begin_tag = "<pre><code>"
local end_tag = "</code></pre>"

function EncodeAndWrite(line)
  io.write(c14n.encode_xml(line))
end

function WriteLine(line)
  local dd_start, dd_end = string.find(line, "dd:urn:[^ ]+")
  if dd_start ~= nil then
    EncodeAndWrite(string.sub(line, 1, dd_start - 1))
    io.write("<a data-dd-auto-label=\"true\" href=\"")
    EncodeAndWrite(c14n.c14n(string.sub(line, dd_start, dd_end)))
    io.write("\" />")
    WriteLine(string.sub(line, dd_end + 1, string.len(line)))
  else
    EncodeAndWrite(line)
  end
end

io.write(begin_tag)
for line in io.lines() do
    if line == "--" then
      io.write(end_tag)
      io.write(begin_tag)
    else
      WriteLine(line)
      io.write("\n")
    end
end
io.write(end_tag)
