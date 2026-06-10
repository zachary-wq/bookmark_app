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
    assert_select "title", /Workspaces/
    assert_select "h1", "Workspaces"
    assert_select "nav[aria-label=?]", "Workspace navigation" do
      assert_select "a[href=?]", workspaces_path, text: /Workspace/
    end
    assert_select "#workspace_#{@workspace.id}", text: /MyString/
    assert_select "#workspace_#{workspaces(:two).id}", count: 0
    assert_select "button[data-action=?]", "dialog#open", text: /New Workspace/
    assert_select "dialog[data-dialog-target=?]", "dialog"
  end

  test "index json defaults to current users workspaces" do
    get workspaces_url(format: :json)

    workspace_ids = JSON.parse(response.body).map { |workspace| workspace["id"] }

    assert_response :success
    assert_equal users(:one).workspaces.ids.sort, workspace_ids.sort
    assert_not_includes workspace_ids, workspaces(:two).id
  end

  test "should get new" do
    get new_workspace_url

    assert_response :success
    assert_select "h1", "Create workspace"
    assert_select "input[name=?]", "workspace[name]"
  end

  test "lists pinned workspaces before unpinned workspaces" do
    pinned_workspace = Workspace.create!(user: users(:one), name: "Pinned", pinned: true)
    Workspace.create!(user: users(:one), name: "Unset", pinned: nil)

    get workspaces_url

    assert_equal "workspace_#{pinned_workspace.id}", css_select("#workspaces article").first["id"]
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
    assert_select "h1", @workspace.name
    assert_select "a[href=?]", edit_workspace_path(@workspace), text: /Edit/
    assert_select ".tree-line", minimum: 1
  end

  test "should not show another users workspace" do
    get workspace_url(workspaces(:two))

    assert_response :not_found
  end

  test "should get edit" do
    get edit_workspace_url(@workspace)

    assert_response :success
    assert_select "h1", "Edit workspace"
    assert_select "input[name=?][value=?]", "workspace[name]", @workspace.name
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
