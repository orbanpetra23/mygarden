module ApplicationHelper
  def next_direction(column)
    if column == sort_column && sort_direction == "asc"
      "desc"
    else
      "asc"
    end
  end

  def sort_icon(column)
    if column == sort_column
      if sort_direction == "asc"
        "↑"
      else
        "↓"
      end
    else
      "↕"
    end
  end
end
