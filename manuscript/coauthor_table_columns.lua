-- Branch-only filter: remove the specified columns from embedded native tables.
-- No changes are made to source notebooks or to other manuscript versions.
local function normalise(s)
  return s:lower():gsub('%s+', ' '):match('^%s*(.-)%s*$')
end

local function trim_table(tbl)
  local n = #tbl.colspecs
  local drop = nil
  for _, row in ipairs(tbl.head.rows) do
    local c = 1
    for _, cell in ipairs(row.cells) do
      local title = normalise(pandoc.utils.stringify(cell.contents))
      if cell.col_span == 1 and (title == 'ci or note' or title == 'software') then
        drop = c
      end
      c = c + cell.col_span
    end
  end
  if not drop then return nil end
  -- These tables should be rectangular, with one cell per column. Refuse to
  -- corrupt a table if a notebook later changes to merged or ragged cells.
  local rowgroups = {tbl.head.rows, tbl.foot.rows}
  for _, body in ipairs(tbl.bodies) do
    rowgroups[#rowgroups + 1] = body.head
    rowgroups[#rowgroups + 1] = body.body
  end
  for _, rows in ipairs(rowgroups) do
    for _, row in ipairs(rows) do
      if #row.cells ~= n then
        io.stderr:write('coauthor_table_columns: skipping nonrectangular table\n')
        return nil
      end
      for _, cell in ipairs(row.cells) do
        if cell.col_span ~= 1 or cell.row_span ~= 1 then
          io.stderr:write('coauthor_table_columns: skipping merged-cell table\n')
          return nil
        end
      end
    end
  end
  for _, rows in ipairs(rowgroups) do
    for _, row in ipairs(rows) do row.cells:remove(drop) end
  end
  tbl.colspecs:remove(drop)
  for _, body in ipairs(tbl.bodies) do
    if drop <= body.row_head_columns then
      body.row_head_columns = body.row_head_columns - 1
    end
  end
  -- Re-normalise explicit column widths so the table can occupy its original width.
  local total = 0
  local all_explicit = true
  for _, spec in ipairs(tbl.colspecs) do
    if type(spec[2]) ~= 'number' or spec[2] <= 0 then all_explicit = false; break end
    total = total + spec[2]
  end
  if all_explicit and total > 0 then
    local specs = tbl.colspecs
    for i, spec in ipairs(specs) do specs[i] = {spec[1], spec[2] / total} end
    tbl.colspecs = specs
  end
  return tbl
end

return {{Table = trim_table}}
