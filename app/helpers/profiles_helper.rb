module ProfilesHelper
  def profile_avatar(user, size = 180)
    if user.avatar.attached?
      image_tag(
        user.avatar,
        width: size,
        height: size,
        class: "rounded-circle border shadow"
      )
    else
      image_tag(
        "https://ui-avatars.com/api/?name=User&background=random",
        width: size,
        height: size,
        class: "rounded-circle border shadow"
      )
    end
  end
end