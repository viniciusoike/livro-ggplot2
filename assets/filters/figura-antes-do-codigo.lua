-- Inside a tabset, put each figure before the code that draws it. The figure
-- then stays in the same place when the reader changes tabs. A cell with more
-- than one figure keeps its order, so each figure stays with its own code.

local function has_image(block)
  local found = false
  block:walk({ Image = function() found = true end })
  return found
end

local function figure_first(cell)
  if not cell.classes:includes("cell") then
    return nil
  end
  local figures, others = pandoc.Blocks({}), pandoc.Blocks({})
  for _, block in ipairs(cell.content) do
    local is_figure = block.t == "Div"
      and block.classes:includes("cell-output-display")
      and has_image(block)
    if is_figure then
      figures:insert(block)
    else
      others:insert(block)
    end
  end
  if #figures ~= 1 then
    return nil
  end
  figures:extend(others)
  cell.content = figures
  return cell
end

function Div(div)
  if div.classes:includes("panel-tabset") then
    return div:walk({ Div = figure_first })
  end
end
