# require_relative "boot"
#
# require "rails/all"
#
# # Require the gems listed in Gemfile, including any gems
# # you've limited to :test, :development, or :production.
# Bundler.require(*Rails.groups)
#
# module Bridgingmind
#   class Application < Rails::Application
#     # Initialize configuration defaults for originally generated Rails version.
#     config.load_defaults 8.0
#
#     # Please, add to the `ignore` list any other `lib` subdirectories that do
#     # not contain `.rb` files, or that should not be reloaded or eager loaded.
#     # Common ones are `templates`, `generators`, or `middleware`, for example.
#     config.autoload_lib(ignore: %w[assets tasks])
#
#     # Configuration for the application, engines, and railties goes here.
#     #
#     # These settings can be overridden in specific environments using the files
#     # in config/environments, which are processed later.
#     #
#     # config.time_zone = "Central Time (US & Canada)"
#     # config.eager_load_paths << Rails.root.join("extras")
#   end
# end
require_relative "boot"

# REMOVE this:
# require "rails/all"

# ADD THIS INSTEAD (Rails without ActiveRecord)
require "rails"

require "action_controller/railtie"
require "action_view/railtie"
require "action_mailer/railtie"
require "active_job/railtie"
require "rails/test_unit/railtie"

# Do NOT require ActiveRecord
# require "active_record/railtie"  # intentionally removed

Bundler.require(*Rails.groups)

module Bridgingmind
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

    # Since ActiveRecord is disabled, avoid anything relying on DB
    # config.active_record.migration_error = :ignore if defined?(ActiveRecord)

    config.autoload_lib(ignore: %w[assets tasks])

    # Additional future MongoDB config can be added here
    # when you add Mongoid.
  end
end
