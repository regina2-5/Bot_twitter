class Follower
  def initialize(client)
    @client = client
  end

  def follow_hello_world_users
    puts "🔍 Recherche des utilisateurs à follow sur #hello_world..."

    begin
      tweets = @client.search("#hello_world", result_type: "recent").take(50)
      followed = 0

      tweets.each do |tweet|
        user = tweet.user

        next if user.following? || user.protected?

        @client.follow(user.id)
        puts "👤 Followed @#{user.screen_name}"
        followed += 1
        sleep(1)

        break if followed >= 20
      end

      puts "✅ #{followed} utilisateurs suivis."

    rescue Twitter::Error => e
      puts "❌ Erreur pendant le follow : #{e.message}"
    end
  end
end
