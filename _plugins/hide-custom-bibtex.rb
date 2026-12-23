module Jekyll
  module HideCustomBibtex
    def hideCustomBibtex(input)
	    keywords = @context.registers[:site].config['filtered_bibtex_keywords']

	    keywords.each do |keyword|
		    input = input.gsub(/^.*\b#{keyword}\b *= *\{.*$\n/, '')
	    end

      # Clean superscripts in author lists
      input = input.gsub(/^.*\bauthor\b *= *\{.*$\n/) { |line| line.gsub(/[*†‡§¶‖&^]/, '') }

      # Titles escape math braces so the page renders them; undo that in the copyable entry
      input = input.gsub(/\$\$(.*?)\$\$/) { "$#{Regexp.last_match(1).gsub('\{', '{').gsub('\}', '}').strip}$" }

      return input
    end
  end
end

Liquid::Template.register_filter(Jekyll::HideCustomBibtex)
