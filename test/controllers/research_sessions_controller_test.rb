require "test_helper"

class ResearchSessionsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get research_sessions_index_url
    assert_response :success
  end

  test "should get show" do
    get research_sessions_show_url
    assert_response :success
  end

  test "should get new" do
    get research_sessions_new_url
    assert_response :success
  end

  test "should get create" do
    get research_sessions_create_url
    assert_response :success
  end
end
