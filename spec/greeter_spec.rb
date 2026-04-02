require_relative '../lib/greeter'

RSpec.describe Greeter do
  let(:fake_client) { instance_double("Twitter::REST::Client") }
  subject { described_class.new(fake_client) }

  describe "#send_greetings" do
    before do
      # On évite les vraies pauses de 5 secondes dans les tests
      allow(subject).to receive(:sleep)

      # On s'assure que l'appel à update ne fait rien, mais peut être testé
      allow(fake_client).to receive(:update)
    end

    it "envoie 5 tweets à des journalistes différents" do
      expect(fake_client).to receive(:update).exactly(5).times

      subject.send_greetings
    end

    it "compose un message avec un handle de journaliste, un message et @TS_4Afreeka" do
      expect(fake_client).to receive(:update).exactly(5).times do |message|
        expect(message).to match(/^@.+ #bonjour_monde .+ @TS_4Afreeka$/)
      end

      subject.send_greetings
    end

    it "gère les erreurs Twitter::Error sans planter" do
      # Simuler une exception sur le premier appel
      call_count = 0
      allow(fake_client).to receive(:update) do
        call_count += 1
        raise Twitter::Error.new("Rate limit exceeded") if call_count == 1
      end

      expect { subject.send_greetings }.not_to raise_error
    end
  end
end
