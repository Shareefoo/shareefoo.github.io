#!/usr/bin/env ruby
#
# Show the `blog_heading` from a page's front matter above the post list.
# The theme's home layout ignores page content, so it is added after rendering.

require "cgi"

Jekyll::Hooks.register :pages, :post_render do |page|
  heading = page.data["blog_heading"]
  next unless heading && page.output

  marker = '<div id="post-list"'
  html = %(<h1 id="blog-heading" class="mb-4 px-xl-1">#{CGI.escapeHTML(heading)}</h1>)

  if page.output.include?(marker)
    page.output = page.output.sub(marker) { html + marker }
  else
    Jekyll.logger.warn "Blog heading:", "post list not found in #{page.url}"
  end
end
