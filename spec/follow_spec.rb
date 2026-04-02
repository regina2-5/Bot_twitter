require_relative '../lib/follow'

RSpec.describe Follower do
  let(:fake_client) { instance_double("Twitter::REST::Client") }
  subject { described_class.new(fake_client) }

  describe "#follow_hello_world_users" do
    let(:user_followable) do
      double("User", id: 1, screen_name: "user1", following?: false, protected?: false)
    end

    let(:user_already_followed) do
      double("User", id: 2, screen_name: "user2", following?: true, protected?: false)
    end

    let(:user_protected) do
      double("User", id: 3, screen_name: "user3", following?: false, protected?: true)
    end

    let(:tweet1) { double("Tweet", user: user_followable) }
    let(:tweet2) { double("Tweet", user: user_already_followed) }
    let(:tweet3) { double("Tweet", user: user_protected) }

    before do
      allow(subject).to receive(:sleep) # éviter les pauses pendant le test
      allow(fake_client).to receive(:follow)
    end

    it "suit uniquement les utilisateurs non suivis et non protégés" do
      allow(fake_client).to receive_message_chain(:search, :take).and_return([tweet1, tweet2, tweet3])

      expect(fake_client).to receive(:follow).with(user_followable.id).once
      expect(fake_client).not_to receive(:follow).with(user_already_followed.id)
      expect(fake_client).not_to receive(:follow).with(user_protected.id)

      subject.follow_hello_world_users
    end

    it "s'arrête après avoir suivi 20 utilisateurs" do
      users = (1..25).map do |i|
        user = double("User", id: i, screen_name: "user#{i}", following?: false, protected?: false)
        double("Tweet", user: user)
      end

      allow(fake_client).to receive_message_chain(:search, :take).and_return(users)

      expect(fake_client).to receive(:follow).exactly(20).times

      subject.follow_hello_world_users
    end

    it "gère les erreurs Twitter::Error proprement" do
      allow(fake_client).to receive_message_chain(:search, :take).and_raise(Twitter::Error.new("API error"))

      expect {
        subject.follow_hello_world_users
      }.not_to raise_error
    end
  end
end
