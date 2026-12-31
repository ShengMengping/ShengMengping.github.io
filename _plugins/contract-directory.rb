# Use the new directory only for Contract. Chirpy handles all other archives.
Jekyll::Hooks.register :site, :pre_render do |site|
  archive = site.pages.find { |page| page.url == "/categories/contract/" }
  raise "Contract archive missing" unless archive

  archive.data["layout"] = "contract-directory"
end
