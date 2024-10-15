--- Function equivalent to dirname in POSIX systems
--@param str the path string
local function dirname(str)
	if str:match(".-/.-") then
		local name = string.gsub(str, "(.*/)(.*)", "%1")
		return name
	else
		return ''
	end
end

function CodeBlock(el)
  if el.attr.attributes.include then
    -- dd:urn:uuid:ed646975-2cd4-489f-b978-3398a760862b?rel=implement
    -- Get the path of the input file to lookup files included via CodeBlock.
    -- Only relative files to input are supported, otherwise undefined behaviour.
    local file = io.open(dirname(PANDOC_STATE.input_files[1]) .. el.attr.attributes.include, "rb")
    el.text = el.text .. file:read("*all")
    file:close()
    el.attr.attributes.include = nil
  end
  return el
end
