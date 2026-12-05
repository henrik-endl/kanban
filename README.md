# Kanban

Kanban-Board als mountable Rails Engine: Boards, Spalten, Karten mit Drag & Drop und Kommentaren.
Voraussetzungen in der Host-App: Rails >= 8.0, Importmap, Turbo und Stimulus
(Stimulus-Controller werden über `eagerLoadControllersFrom("controllers", application)` geladen).

## Einbinden

```ruby
# Gemfile
gem "kanban", path: "../kanban"

# config/routes.rb
mount Kanban::Engine, at: "/kanban"
```

```sh
bin/rails kanban:install:migrations
bin/rails db:migrate
```

Optional `config/initializers/kanban.rb`:

```ruby
Kanban.parent_controller = "::ApplicationController" # Login-Logik der Host-App wird geerbt
Kanban.layout = "application"                        # oder "kanban/application" für ein eigenes Layout
```

Im Host-Layout müssen Routen-Helper der Host-App mit `main_app.` aufgerufen werden
(z. B. `main_app.session_path`), da das Layout auch innerhalb der Engine gerendert wird.

## Entwicklung

```sh
bin/rails db:migrate      # Dummy-App unter test/dummy
bin/rails test
bin/rails kanban:build_css # nach Änderungen an CSS-Klassen
```

CSS-Klassen nutzen das Tailwind-Präfix `kb:` (z. B. `kb:flex`), damit nichts mit der Host-App kollidiert.
