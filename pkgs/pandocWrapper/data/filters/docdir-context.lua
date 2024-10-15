-- This filter is a minimal set of translations to produce tex output similar
-- to docdir-export-pdf.
--

local lastHeading = 0

function Header(el)
  local ret = {}
  if lastHeading >= el.level then
    for _=lastHeading,el.level,-1 do
      table.insert(ret, pandoc.RawInline('context', '\\stopstructurelevel'))
    end
  end
  table.insert(ret, pandoc.RawInline('context', '\\startstructurelevel['..'title={'))
  table.insert(ret, el.content)
  table.insert(ret, pandoc.RawInline('context', '}]'))
  lastHeading = el.level
  return ret
end

function Table(el)
  local ret = {}
  if (#el.caption.long > 0) then
    local caption = el.caption.long[1].content:clone()
    table.insert(el.caption.long[1].content, 1, pandoc.RawInline('context', '{\\bf \\labeltext{dd_table} \\rawcountervalue[tblC]:} '))
    table.insert(ret, pandoc.RawInline('context', '\\incrementcounter[tblC]'))
    table.insert(ret, pandoc.RawInline('context', '\\writetolist[tbl]{}{{\\labeltext{dd_table} \\rawcountervalue[tblC]:} '))
    table.insert(ret, caption)
    table.insert(ret, pandoc.RawInline('context', '}'))
    table.insert(ret, pandoc.RawInline('context', '\\ddResetFloatCaptionCounter'))
  end
  table.insert(ret, el)
  return ret
end

function Image(el)
  local ret = pandoc.List{}
  if (#el.caption > 0) then
    local caption = el.caption:clone()
    ret:insert(pandoc.RawInline('context', '\\placefigure{'))
    ret:insert(pandoc.RawInline('context', '\\writetolist[fig]{}{{\\labeltext{dd_figure} \\rawcountervalue[figure]:} '))
    ret:extend(caption)
    ret:insert(pandoc.RawInline('context', '}'))
    ret:extend(caption)
    ret:insert(pandoc.RawInline('context', '}'))
  end
  table.insert(ret, el)
  return ret
end

function Para(el)
  el.content:insert(pandoc.RawInline('context', '\\blank[halfline]'))
  return el
end

function CodeBlock(el)
  return {el, pandoc.RawInline('context', '~ \\blank[-3mm]')}
end

-- DefinitionList produces a \startdescription which is not defined in case of docdir
function DefinitionList(el)
  local buffer = pandoc.List{}
  for _,item in pairs(el.content) do
    -- term
    buffer:insert(pandoc.Strong(item[1]))
    buffer:insert(pandoc.RawInline('context', '\\blank[small,samepage]'))
    buffer:insert(pandoc.RawInline('context', '\\startnarrower[left]'))
    -- data
    for _,v in pairs(item[2]) do
      buffer:extend(v)
    end
    buffer:insert(pandoc.RawInline('context', '\\stopnarrower'))
  end
  return buffer
end
