require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module FruitShop
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.1

    # タイムゾーン指定
    config.time_zone = 'Tokyo'
    # 日本語化
    config.i18n.default_locale = :ja


    # Please, add to the `ignore` list any other `lib` subdirectories that do
    
    # 省略

  end
end