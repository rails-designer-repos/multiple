# frozen_string_literal: true

# Load all YAML files from `config/configurations/` into `Config` constants.
#
# == Usage
#
# 1. A file named `config/configurations/bot.yml` becomes `Config::Bot`.
# 2. In `config/application.rb`, require this module and call `load!`:
#  ```ruby
#  require "./lib/config"
#
#  module MyApp
#    class Application < Rails::Application
#      Config.load!

#      # …
#    end
#  end
#  ```
#
module Config
  module_function

  def load!
    configurations_path = Rails.root.join("config", "configurations")

    return unless File.directory?(configurations_path)

    Dir.glob(configurations_path.join("*.yml")).each do |path|
      file_name = File.basename(path, ".yml")

      const_set(
        file_name.camelize,
        Rails.application.config_for("configurations/#{file_name}")
      )
    end
  end
end
