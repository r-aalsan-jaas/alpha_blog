module ApplicationHelper

    def gravatar_for(users)
        email_address = users.email.to_s.downcase
        hash = Digest::MD5.hexdigest(email_address)
        gravatar_url = "https://wwww.gravatar.com/avatar/#{hash}"
        image_tag(gravatar_url, alt: users.username, class: "rounded mx-auto d-block text-center" )
    end

end
