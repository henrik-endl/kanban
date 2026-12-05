require_relative "lib/kanban/version"

Gem::Specification.new do |spec|
  spec.name        = "kanban"
  spec.version     = Kanban::VERSION
  spec.authors     = [ "Henrik Endl" ]
  spec.email       = [ "henrik.endl@web.de" ]
  spec.summary     = "Kanban-Board als mountable Rails Engine"
  spec.description = "Boards, Spalten und Karten mit Drag & Drop und Kommentaren – auf Basis von Hotwire."
  spec.license     = "MIT"
  spec.required_ruby_version = ">= 3.2"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 8.0.2"
  spec.add_dependency "importmap-rails"
  spec.add_dependency "turbo-rails"
  spec.add_dependency "stimulus-rails"
  spec.add_dependency "positioning"
end
