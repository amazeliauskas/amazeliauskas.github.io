require "jekyll-cache-bust"
require "al_folio_core"

# The `?v=` tag of main.css is computed from the theme's Sass files only, so
# browsers keep a cached stylesheet after changes to this site's own styles.
# Include them in the tag.
module CacheBustSiteStyles
  private

  def directory_files_content
    site_styles = Dir[File.join("_sass", "**", "*.scss")].sort + [File.join("assets", "css", "main.scss")]
    super + site_styles.map { |file| File.read(file) }.join
  end
end

Jekyll::CacheBust::CacheDigester.prepend(CacheBustSiteStyles)
