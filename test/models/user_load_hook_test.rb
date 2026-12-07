# frozen_string_literal: true

require "test_helper"

class UserLoadHookTest < ActiveSupport::TestCase
  test "on_load(:administratum_user) hooks are applied to Administratum::User" do
    hooked = nil
    ActiveSupport.on_load(:administratum_user) do
      hooked = self
      define_method(:load_hook_test_marker) { :hooked } unless method_defined?(:load_hook_test_marker)
    end

    assert_equal Administratum::User, hooked
    assert_equal :hooked, Administratum::User.new.load_hook_test_marker
  end
end
