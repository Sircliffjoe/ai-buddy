require "test_helper"

class ExplanationsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get explanations_index_url
    assert_response :success
  end

  test "should get create" do
    get explanations_create_url
    assert_response :success
  end
end
