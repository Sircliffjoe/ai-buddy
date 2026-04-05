require "test_helper"

class ThinkingSessionsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get thinking_sessions_index_url
    assert_response :success
  end

  test "should get create" do
    get thinking_sessions_create_url
    assert_response :success
  end
end
