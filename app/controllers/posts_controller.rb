class PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post, only: %i[
    show
    edit
    update
    destroy
  ]

  before_action :authorize_user!,
                only: %i[
                  edit
                  update
                  destroy
                ]

  def index
    @posts = Post.includes(:user, :likes, :comments)
                 .order(created_at: :desc)
  end

  def show
    @comment = Comment.new
    @comments = @post.comments.includes(:user)
  end

  def new
    @post = current_user.posts.new
  end

  def create
    @post = current_user.posts.new(post_params)

    if @post.save
      redirect_to posts_path,
                  notice: "Post created successfully."
    else
      render :new,
             status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post,
                  notice: "Post updated successfully."
    else
      render :edit,
             status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy

    redirect_to posts_path,
                notice: "Post deleted successfully."
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def authorize_user!
    return if @post.user == current_user

    redirect_to posts_path,
                alert: "You are not authorized."
  end

  def post_params
    params.require(:post)
          .permit(
            :caption,
            :image
          )
  end
end