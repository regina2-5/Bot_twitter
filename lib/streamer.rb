class Streamer
  def initialize(client)
    @client = client
  end

  def stream_hello_world
    puts "🚀 Démarrage du streaming sur #hello_world..."

    @client.filter(track: "#hello_world") do |object|
      if object.is_a?(Twitter::Tweet)
        user = object.user

        puts "🐦 Nouveau tweet de @#{user.screen_name} : #{object.text}"

        begin
          unless object.favorited?
            @client.favorite(object.id)
            puts "❤️ Tweet liké."
          end

          unless user.following? || user.protected?
            @client.follow(user.id)
            puts "👤 Utilisateur suivi."
          end
        rescue Twitter::Error => e
          puts "❌ Erreur API: #{e.message}"
        end
      end
    end
  end
end

