class LikesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post

  def create
    @like = @post.likes.find_or_initialize_by(user: current_user)

    if @like.persisted?
      redirect_to posts_path, alert: "You have already liked this post."
    elsif @like.save
      redirect_to posts_path, notice: "Post liked successfully."
    else
      redirect_to posts_path, alert: @like.errors.full_messages.to_sentence
    end
  end

  def destroy
    @like = @post.likes.find_by(user: current_user)

    if @like
      @like.destroy
      redirect_to posts_path, notice: "Like removed successfully."
    else
      redirect_to posts_path, alert: "Like not found."
    end
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end
end