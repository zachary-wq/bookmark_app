json.extract! workspace, :id, :name, :user_id, :description, :icon, :color, :visibility, :sort_order, :pinned, :created_at, :updated_at
json.url workspace_url(workspace, format: :json)
