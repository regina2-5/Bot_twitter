require_relative '../lib/streamer'

RSpec.describe Streamer do
  let(:fake_client) { double("TwitterStreamingClient") }
  subject { described_class.new(fake_client) }

  describe "#stream_hello_world" do
    let(:user) do
      double("User", id: 123, screen_name: "user1", following?: false, protected?: false)
    end

    let(:tweet) do
      double("Tweet", id: 123, text: "Hello #hello_world", user: user, favorited?: false)
    end

    it "like et follow un tweet non liké d’un utilisateur non suivi" do
      # 👇 Ceci est CRUCIAL : simule que le tweet est bien un Twitter::Tweet
      allow(tweet).to receive(:is_a?).with(Twitter::Tweet).and_return(true)

      allow(fake_client).to receive(:filter).with(track: "#hello_world").and_yield(tweet)

      expect(fake_client).to receive(:favorite).with(123).once
      expect(fake_client).to receive(:follow).with(123).once

      subject.stream_hello_world
    end
  end
 end
