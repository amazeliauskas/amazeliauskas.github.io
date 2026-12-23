# The theme's related_posts include uses `| limit: n`, which Liquid does not
# define and silently ignores. Provide it so `related_blog_posts.max_related` works.
module LimitFilter
  def limit(input, count)
    count.nil? ? input : input.first(count.to_i)
  end
end

Liquid::Template.register_filter(LimitFilter)
