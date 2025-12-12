require "test_helper"

class BgmControllerTest < ActionDispatch::IntegrationTest
  test "should get home" do
    get bgm_home_url
    assert_response :success
  end

  test "should get about" do
    get bgm_about_url
    assert_response :success
  end
end
