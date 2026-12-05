module Kanban
  class ApplicationController < Kanban.parent_controller.constantize
    layout -> { turbo_frame_request? ? "turbo_rails/frame" : Kanban.layout }
  end
end
