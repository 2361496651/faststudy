require 'fastlane/action'
require 'fastlane_core'
require_relative '../helper/faststudy_helper'

module Fastlane
  module Actions
    class FaststudyAction < Action
      def self.run(params)
        UI.message("The faststudy plugin is working!")
        Fastlane::Helper::FaststudyHelper.show_message
        other_action.sentry_upload_dsym()
      end

      def self.description
        "study test"
      end

      def self.authors
        ["changzhi.zeng"]
      end

      def self.return_value
        # If your method provides a return value, you can describe here what it does
      end

      def self.details
        # Optional:
        "study test"
      end

      def self.available_options
        [
          # FastlaneCore::ConfigItem.new(key: :your_option,
          #                         env_name: "FASTSTUDY_YOUR_OPTION",
          #                      description: "A description of your option",
          #                         optional: false,
          #                             type: String)
        ]
      end

      def self.is_supported?(platform)
        # Adjust this if your plugin only works for a particular platform (iOS vs. Android, for example)
        # See: https://docs.fastlane.tools/advanced/#control-configuration-by-lane-and-by-platform
        #
        # [:ios, :mac, :android].include?(platform)
        true
      end
    end
  end
end
