local micro = import("micro")
local util = import("micro/util")

local dutch = os.getenv("NOTES_TUI_LANG") == "nl"
local words_for = dutch
    and { line = " regel", lines = " regels", word = " woord", words = " woorden",
          at = "regel %d, kolom %d", changed = "Gewijzigd ", date = "02-01-2006 15:04" }
    or { line = " line", lines = " lines", word = " word", words = " words",
          at = "line %d, column %d", changed = "Changed ", date = "2006-01-02 15:04" }

-- Size of the note and cursor position.
local function counts(buf)
    local total = buf:LinesNum()
    local lines = total
    -- A final line break does not start a line of its own.
    if buf:Line(total - 1) == "" then lines = lines - 1 end
    local text = lines .. (lines == 1 and words_for.line or words_for.lines)
    if total <= 1000 then
        local words = 0
        for i = 0, total - 1 do
            for _ in string.gmatch(buf:Line(i), "%S+") do words = words + 1 end
        end
        text = text .. "  ·  " .. words .. (words == 1 and words_for.word or words_for.words)
    end
    local cursor = buf:GetActiveCursor()
    return text .. "  ·  " .. string.format(words_for.at, cursor.Y + 1, cursor.X + 1), text
end

local function changed(buf)
    return words_for.changed .. buf.ModTime:Format(words_for.date)
end

-- micro's status line is drawn as a rule under the text. The info goes on the line
-- below it, which micro also uses for messages and the search prompt.
-- A message stays until the cursor moves or the text changes.
local shown, message, place = "", nil, nil
local function hasMessage(bar, buf)
    if not (bar.HasMessage or bar.HasError) or bar.Msg == "" or bar.Msg == shown then
        message = nil
        return false
    end
    local cursor = buf:GetActiveCursor()
    local now = cursor.X .. ":" .. cursor.Y .. ":" .. buf:LinesNum()
    if bar.Msg ~= message then message, place = bar.Msg, now end
    return place == now
end

function rule(buf)
    local width = micro.CurPane():GetView().Width
    local bar = micro.InfoBar()
    if not bar.HasPrompt and not hasMessage(bar, buf) then
        local left, short = counts(buf)
        local right = changed(buf)
        local gap = width - util.CharacterCountInString(left) - util.CharacterCountInString(right)
        if gap < 2 then -- narrow window: the date matters more than the cursor position
            left = short
            gap = width - util.CharacterCountInString(left) - util.CharacterCountInString(right)
        end
        shown = left
        if gap > 1 then shown = left .. string.rep(" ", gap) .. right end
        bar:Message(shown)
    end
    return string.rep("─", width)
end

function init()
    micro.SetStatusInfoFn("initlua.rule")
end

-- Makes the scrollbar clickable and draggable. micro only draws it.
local dragging = false

local function scrollTo(bp, y)
    local view = bp:GetView()
    local height = view.Height - 1 -- the status line takes one
    local range = bp.Buf:LinesNum() - height
    if range <= 0 or height < 2 then return end
    local part = math.max(0, math.min(1, (y - view.Y) / (height - 1)))
    local delta = math.floor(part * range + 0.5) - view.StartLine.Line
    if delta > 0 then bp:ScrollDown(delta) elseif delta < 0 then bp:ScrollUp(-delta) end
    bp:ScrollAdjust()
end

function press(bp, event)
    local x, y = event:Position()
    local view = bp:GetView()
    if x >= view.X + view.Width - 1 and y < view.Y + view.Height - 1 and bp.Buf:LinesNum() >= view.Height then
        dragging = true
        scrollTo(bp, y)
        return true
    end
    dragging = false
    return bp:MousePress(event)
end

function drag(bp, event)
    if not dragging then return bp:MouseDrag(event) end
    local _, y = event:Position()
    scrollTo(bp, y)
    return true
end

function release(bp, event)
    if not dragging then return bp:MouseRelease(event) end
    dragging = false
    return true
end

-- Saving an unchanged note would move its date of change for nothing.
function save(bp)
    if bp.Buf:Modified() then return bp:Save() end
    return true
end
