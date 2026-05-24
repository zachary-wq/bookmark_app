class DashboardsController < ApplicationController
  def show
    @workspaces = Current.user.workspaces.order(Arel.sql("pinned DESC NULLS LAST"), updated_at: :desc).limit(4)
    @workspace_count = Current.user.workspaces.count
  end
end
