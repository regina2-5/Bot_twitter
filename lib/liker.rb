class Liker
  def initialize(client)
    @client = client
  end

  def like_hello_world_tweets
    puts "🔎 Recherche des tweets avec #hello_world..."

    begin
      tweets = @client.search("#hello_world", result_type: "recent").take(25)
      tweets.each do |tweet|
        if !tweet.favorited?
          @client.favorite(tweet.id)
          puts "❤️ Tweet liké de @#{tweet.user.screen_name} : #{tweet.text}"
          sleep(1)  # Petite pause pour ne pas spammer
        else
          puts "⏩ Déjà liké : @#{tweet.user.screen_name}"
        end
      end
    rescue Twitter::Error => e
      puts "❌ Erreur pendant le like : #{e.message}"
    end
  end
end
