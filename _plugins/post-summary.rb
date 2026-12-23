# Posts without a `description` get one generated from their opening sentence(s).
# It is used wherever the theme shows a description: home page, blog list, search and link previews.
module PostSummary
  MIN_LENGTH = 60 # keep adding sentences until the summary is at least this long
  MAX_LENGTH = 280
  ABBREVIATIONS = /\b(?:Dr|Prof|Mr|Mrs|Ms|St|vs|etc|e\.g|i\.e|et al|Phys|Rev|Lett|Fig|Eq|Ref|No)\.\z/

  module_function

  def from_markdown(markdown)
    paragraph = markdown.split(/\n\s*\n/).map { |block| plain_text(block) }.find { |text| text =~ /\p{L}/ }
    return if paragraph.nil?

    summary = +""
    sentences(paragraph).each do |sentence|
      summary << " " unless summary.empty?
      summary << sentence
      break if summary.length >= MIN_LENGTH
    end
    return summary if summary.length <= MAX_LENGTH

    "#{summary[0, MAX_LENGTH].sub(/\s+\S*\z/, "").sub(/[,;:]\z/, "")}…"
  end

  # Text of one Markdown block; empty for headings, images, Liquid tags, tables, quotes and code.
  def plain_text(block)
    text = block.strip
    return "" if text.match?(/\A(?:#|>|\||```|~~~|---|\*\*\*)/)

    text
      .gsub(/\{%.*?%\}|\{\{.*?\}\}|\{:.*?\}/m, "")
      .gsub(/<!--.*?-->|<[^>]+>/m, "")
      .gsub(/!\[[^\]]*\]\([^)]*\)|\[\^[^\]]+\]/, "")
      .gsub(/\[([^\]]+)\](?:\([^)]*\)|\[[^\]]*\])/, '\1')
      .gsub(/\*\*|__|`/, "")
      .gsub(/(?<!\w)[*_](\S(?:.*?\S)?)[*_](?!\w)/m, '\1')
      .gsub(/\s+/, " ")
      .strip
  end

  def sentences(text)
    text.split(/(?<=[.!?])\s+(?=[\p{Lu}\d"“(])/).each_with_object([]) do |part, list|
      if list.last&.match?(ABBREVIATIONS)
        list[-1] = "#{list.last} #{part}"
      else
        list << part
      end
    end
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  site.posts.docs.each do |post|
    next unless post.data["description"].to_s.strip.empty?

    summary = PostSummary.from_markdown(post.content.to_s)
    post.data["description"] = summary if summary
  end
end
