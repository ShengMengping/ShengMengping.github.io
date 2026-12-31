# The Contract tab owns the archive URL so home and Categories share a single index.
Jekyll::Hooks.register :site, :pre_render do |site|
  directory = site.collections["tabs"].docs.find { |tab| tab.data["layout"] == "contract-directory" }
  next unless directory

  site.pages.delete_if { |page| page.url == directory.url }
end
