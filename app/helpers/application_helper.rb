module ApplicationHelper
  def time_ago_in_words(time)
    distance_of_time_in_words(time, Time.current)
  end
end
