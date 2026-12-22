-- Run Pandoc from the directory containing this file.
-- pandoc -f gfm -t html5 -s --lua-filter=reader.lua --template=reader.html threads.md README.md returns.md -o Industrial-mechanics.html
-- Pass -M revision=COMMIT to pin the repository links in the exported copy.
local revision = 'industrial-mechanics'
local headings = {
  ['threads.md'] = '#why-both-ends-of-a-turnbuckle-go-in',
  ['README.md'] = '#can-a-belt-walk-uphill',
  ['returns.md'] = '#when-does-the-mark-come-back'
}
local drawings = {
  ['turnbuckle.svg'] = true, ['entry.svg'] = true, ['contact.svg'] = true,
  ['trade-line.svg'] = true, ['projection.svg'] = true, ['marks.svg'] = true
}

local function link_to_section(link)
  local path, fragment = link.target:match('^([^#]*)(.*)$')
  local base = 'https://github.com/isomorphisms/exemplia-gratia/blob/' .. revision .. '/'
  if headings[path] then
    link.target = fragment == '' and headings[path] or fragment
  elseif path == '../README.md' then
    link.target = base .. 'README.md'
  elseif path == 'uses.tsv' then
    link.target = base .. 'industrial/uses.tsv'
  end
  return link
end

local function embed_drawing(image)
  if not drawings[image.src] then return end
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
    meta.title = 'Industrial mechanics'
    return meta
  end},
  {Link = link_to_section, Image = embed_drawing}
}
