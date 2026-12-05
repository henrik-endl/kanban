require "active_support/core_ext/module/attribute_accessors"
require "importmap-rails"
require "turbo-rails"
require "stimulus-rails"
require "positioning"
require "kanban/version"
require "kanban/engine"

module Kanban
  # Controller, von dem die Kanban-Controller erben (z. B. für Login-Logik der Host-App).
  mattr_accessor :parent_controller, default: "::ApplicationController"

  # Layout, in dem das Board gerendert wird. "kanban/application" ist ein eigenes, schlichtes Layout.
  mattr_accessor :layout, default: "application"
end
