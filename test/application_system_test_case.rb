require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  self.use_transactional_tests = false

  driver = ENV["VISIBLE"] ? :chrome : :headless_chrome
  driven_by :selenium, using: driver, screen_size: [1400, 1400]

  teardown do
    Capybara.reset_sessions!
    User.delete_all
  end
end
