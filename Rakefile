require "bundler/setup"

APP_RAKEFILE = File.expand_path("test/dummy/Rakefile", __dir__)
load "rails/tasks/engine.rake"

require "bundler/gem_tasks"

namespace :kanban do
  desc "Build the Kanban stylesheet (Tailwind)"
  task :build_css do
    sh "bundle exec tailwindcss -i tailwind/kanban.css -o app/assets/stylesheets/kanban/application.css --minify"
  end
end
