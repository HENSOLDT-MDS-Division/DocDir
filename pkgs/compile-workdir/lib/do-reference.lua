local c14n = require "dd.uri-c14n"

io.write("<reference>" .. c14n.encode_xml(c14n.c14n(io.read())) .. "</reference>")
