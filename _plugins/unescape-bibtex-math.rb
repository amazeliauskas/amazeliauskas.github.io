require "al_folio_core"

# Titles in papers.bib escape math braces ($$\sqrt\{s\}$$) so the page renders
# them; undo that in the BibTeX entry offered for copying.
module UnescapeBibtexMath
  def hideCustomBibtex(input)
    super(input.to_s.gsub(/\$\$(.*?)\$\$/) { "$#{Regexp.last_match(1).gsub('\{', '{').gsub('\}', '}').strip}$" })
  end
end

AlFolioCore::Filters::HideCustomBibtex.prepend(UnescapeBibtexMath)
