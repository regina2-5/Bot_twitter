require_relative '../lib/liker'

RSpec.describe Liker do
  let(:fake_client) { instance_double("Twitter::REST::Client") }
  subject { described_class.new(fake_client) }

  describe "#like_hello_world_tweets" do
    let(:fake_user) { double("User", screen_name: "fake_user") }

    let(:tweet1) { double("Tweet", id: 1, text: "Hello #hello_world!", user: fake_user, favorited?: false) }
    let(:tweet2) { double("Tweet", id: 2, text: "Déjà liké #hello_world", user: fake_user, favorited?: true) }

    before do
      allow(subject).to receive(:sleep) # pour ne pas ralentir les tests
    end

    it "like les tweets non likés contenant #hello_world" do
      allow(fake_client).to receive_message_chain(:search, :take).and_return([tweet1, tweet2])
      expect(fake_client).to receive(:favorite).with(tweet1.id)
      expect(fake_client).not_to receive(:favorite).with(tweet2.id)

      subject.like_hello_world_tweets
    end

    it "gère les erreurs Twitter::Error sans planter" do
      allow(fake_client).to receive_message_chain(:search, :take).and_raise(Twitter::Error.new("Oops"))

      expect {
        subject.like_hello_world_tweets
      }.not_to raise_error
    end
  end
end
