module HomeHelper
  def profile_avatar(user, size = 45)
    if user.avatar.attached?
      image_tag(
        user.avatar,
        class: "rounded-circle border",
        width: size,
        height: size
      )
    else
      image_tag(
        "https://ui-avatars.com/api/?name=User&background=random",
        class: "rounded-circle border",
        width: size,
        height: size
      )
    end
  end

  def post_image(post)
    if post.image.attached?
      image_tag(
        post.image,
        class: "card-img-top"
      )
    else
      image_tag(
        "no-image.png",
        class: "card-img-top"
      )
    end
  end
end