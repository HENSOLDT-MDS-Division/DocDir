local M = {}

local url = require "net.url"

local encode_xml_pattern = {
  [ "\"" ] = "&quot;",
  [ "&" ] = "&amp;",
  [ "'" ] = "&apos;",
  [ "<" ] = "&lt;",
  [ ">" ] = "&gt;",
}

function M.encode_xml(str)
  str, _ = str:gsub("[\"&'<>]", encode_xml_pattern)
  return str
end

function M.c14n(str)
  str = str:gsub("^dd[:/]", "docdir:///")
  local u = url.parse(str)
  if u.scheme == "docdir" then
    u.host = ""
    if not u.path:match("/[^/]+/(.+)") then
      u.path = u.path .. "/fragment"
    end
    str = u:normalize():build()
  end
  return str
end

return M
