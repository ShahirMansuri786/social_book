class HomeController < ApplicationController
  def index
    @posts = Post.includes(
      :user,
      :likes,
      comments: :user
    ).order(created_at: :desc)

    @recent_users = User.order(created_at: :desc).limit(5)

    @trending_posts = Post
                        .left_joins(:likes)
                        .group(:id)
                        .order(Arel.sql("COUNT(likes.id) DESC"))
                        .limit(5)
  end
end