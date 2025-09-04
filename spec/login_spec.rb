require_relative '../lib/login'

RSpec.describe TwitterBot do
  before do
    allow(ENV).to receive(:[]).with('API_KEY').and_return('fake_api_key')
    allow(ENV).to receive(:[]).with('API_SECRET').and_return('fake_api_secret')
    allow(ENV).to receive(:[]).with('ACCESS_TOKEN').and_return('fake_access_token')
    allow(ENV).to receive(:[]).with('ACCESS_TOKEN_SECRET').and_return('fake_access_token_secret')
  end

  it 'initializes a Twitter client with correct credentials' do
    bot = TwitterBot.new
    expect(bot.client).to be_a(Twitter::REST::Client)
  end
end
