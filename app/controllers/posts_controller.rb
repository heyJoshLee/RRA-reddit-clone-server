class PostsController < ApplicationController
  before_action :set_post, only: [:show, :update, :destroy]

  def index
    @posts = Post.all
    render json: { posts: @posts }
  end

  def create
    @post = Post.new(post_params)
    user = User.first # TODO: Change this to the logged in user
    @post.user = user
    if @post.save
      render json: { post: @post }
    else
      render json: { errors: @post.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    if @post.present?
      render json: { post: @post }
    else
      render json: { error: "Post not found" }, status: :not_found
    end
  end

  def update
    if @post.update(post_params)
      render json: { post: @post }
    else
      render json: { errors: @post.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    if @post.destroy
      render json: { message: "Post deleted successfully" }
    else
      render json: { errors: @post.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def set_post
    @post = Post.find_by(id: params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :content)
  end
end