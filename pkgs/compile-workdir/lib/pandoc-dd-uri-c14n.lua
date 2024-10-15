local c14n = require 'dd.uri-c14n'

function Link (el)
  -- dd:urn:uuid:199a6ecc-f6fd-4158-8b91-0cdd5c07da00?rel=implement
  el.target = c14n.c14n(el.target)
  return el
end
