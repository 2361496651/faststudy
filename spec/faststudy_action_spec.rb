describe Fastlane::Actions::FaststudyAction do
  describe '#run' do
    it 'prints a message' do
      expect(Fastlane::UI).to receive(:message).with("The faststudy plugin is working!")

      Fastlane::Actions::FaststudyAction.run(nil)
    end
  end
end
