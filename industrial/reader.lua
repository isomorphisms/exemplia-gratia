-- Run Pandoc from the directory containing this file.
-- pandoc -f gfm -t html5 -s --lua-filter=reader.lua --template=reader.html README.md returns.md -o Industrial-topology.html
-- Pass -M revision=COMMIT to pin the two repository links in the exported copy.
local revision = 'industrial-topology'

local function link_to_section(link)
  local path, fragment = link.target:match('^([^#]*)(.*)$')
  local base = 'https://github.com/isomorphisms/exemplia-gratia/blob/' .. revision .. '/'
  if path == 'README.md' or path == 'returns.md' then
    if fragment == '' then
      fragment = path == 'README.md' and '#can-a-belt-walk-uphill' or '#when-does-the-mark-come-back'
    end
    link.target = fragment
  elseif path == '../README.md' then
    link.target = base .. 'README.md'
  elseif path == 'uses.tsv' then
    link.target = base .. 'industrial/uses.tsv'
  end
  return link
end

local function embed_drawing(image)
  if image.src ~= 'entry.svg' and image.src ~= 'trade-line.svg' then return end
  local file = assert(io.open(image.src, 'rb'))
  local drawing = file:read('*a')
  file:close()
  -- Retain each drawing's local identifiers for patterns, clips and titles.
  image.src = 'data:image/svg+xml,' .. drawing:gsub('([^%w%-%.%_~])', function(c)
    return string.format('%%%02X', string.byte(c))
  end)
  return image
end

return {
  {Meta = function(meta)
    if meta.revision then revision = pandoc.utils.stringify(meta.revision) end
    meta.title = 'Can a belt walk uphill?'
    return meta
  end},
  {Link = link_to_section, Image = embed_drawing}
}
