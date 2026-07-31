class ProfilesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user
  before_action :authorize_user!, only: %i[edit update]

  def show
    @posts = @user.posts
                  .includes(:likes, :comments)
                  .order(created_at: :desc)

    @total_likes = Like.joins(:post)
                       .where(posts: { user_id: @user.id })
                       .count
  end

  def edit
  end

  def update
    if @user.update(profile_params)
      redirect_to profile_path(@user),
                  notice: "Profile updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def authorize_user!
    return if @user == current_user

    redirect_to profile_path(current_user),
                alert: "Not authorized."
  end

  def profile_params
    params.require(:user).permit(
      :name,
      :bio,
      :avatar
    )
  end
end