require "test_helper"

class WorkspacesControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in_as users(:one)
    @workspace = workspaces(:one)
  end

  test "redirects visitors to sign in" do
    sign_out

    get workspaces_url

    assert_redirected_to new_session_path
  end

  test "should get index" do
    get workspaces_url
    assert_response :success
  end

  test "should get new" do
    get new_workspace_url
    assert_response :success
  end

  test "should create workspace" do
    assert_difference("Workspace.count") do
      post workspaces_url, params: { workspace: { color: @workspace.color, description: @workspace.description, icon: @workspace.icon, name: @workspace.name, pinned: @workspace.pinned, sort_order: @workspace.sort_order, user_id: users(:two).id, visibility: @workspace.visibility } }
    end

    assert_redirected_to workspace_url(Workspace.last)
    assert_equal users(:one), Workspace.last.user
  end

  test "should show workspace" do
    get workspace_url(@workspace)
    assert_response :success
  end

  test "should not show another users workspace" do
    get workspace_url(workspaces(:two))

    assert_response :not_found
  end

  test "should get edit" do
    get edit_workspace_url(@workspace)
    assert_response :success
  end

  test "should update workspace" do
    patch workspace_url(@workspace), params: { workspace: { color: @workspace.color, description: @workspace.description, icon: @workspace.icon, name: @workspace.name, pinned: @workspace.pinned, sort_order: @workspace.sort_order, user_id: users(:two).id, visibility: @workspace.visibility } }
    assert_redirected_to workspace_url(@workspace)
    assert_equal users(:one), @workspace.reload.user
  end

  test "should destroy workspace" do
    assert_difference("Workspace.count", -1) do
      delete workspace_url(@workspace)
    end

    assert_redirected_to workspaces_url
  end
end
