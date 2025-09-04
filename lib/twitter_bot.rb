require_relative 'login'
require_relative 'greeter'
require_relative 'liker'
require_relative 'follow'
require_relative 'streamer'

# === Initialisation du client Twitter ===
bot = TwitterBot.new
client = bot.client

# === Fonctionnalité 1 : Envoyer un message de remerciement ===
puts "\n📢 Envoi des messages de bonjour..."
greeter = Greeter.new(client)
greeter.send_greetings

# === Fonctionnalité 2 : Liker les tweets avec #hello_world ===
puts "\n❤️ Liking des tweets #hello_world..."
liker = Liker.new(client)
liker.like_hello_world_tweets

# === Fonctionnalité 3 : Suivre les utilisateurs de #hello_world ===
puts "\n👥 Following des utilisateurs #hello_world..."
follower = Follower.new(client)
follower.follow_hello_world_users

# === Fonctionnalité 4 : Streaming (like + follow en direct) ===
#puts "\n🚀 Démarrage du streaming..."
#streamer = Streamer.new(bot.streaming_client)
#streamer.stream_hello_world

puts "API Key: #{ENV['API_KEY']&.slice(0,4)}****"
puts "API Secret: #{ENV['API_SECRET']&.slice(0,4)}****"
puts "Access Token: #{ENV['ACCESS_TOKEN']&.slice(0,4)}****"
puts "Access Token Secret: #{ENV['ACCESS_TOKEN_SECRET']&.slice(0,4)}****"
