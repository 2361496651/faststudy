require 'fastlane_core/ui/ui'

module Fastlane
  UI = FastlaneCore::UI unless Fastlane.const_defined?(:UI)

  module Helper
    class FaststudyHelper
      # class methods that you define here become available in your action
      # as `Helper::FaststudyHelper.your_method`
      #
      def self.show_message
        UI.message("Hello from the faststudy plugin helper!")
      end
    end
  end
end
