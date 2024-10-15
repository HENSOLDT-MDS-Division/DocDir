function Link (el)
  -- dd:urn:uuid:37bc93ba-44d6-4e70-b790-1d329f90807f?rel=implement
  if #el.content == 0 and el.target ~= "" then
    el.attributes['data-dd-auto-label'] = 'true';
  end
  return el
end
