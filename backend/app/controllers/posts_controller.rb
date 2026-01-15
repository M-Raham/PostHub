class PostsController < ApplicationController
  include JwtAuthenticatable
  
  before_action :authenticate_user!
  before_action :require_email_verified!
  before_action :set_post, only: [:show, :update, :destroy]
  before_action :require_admin_or_manager!, only: [:update]
  before_action :require_admin!, only: [:create, :destroy]

  def index
    posts = Post.includes(:author).order(created_at: :desc)
    
    render json: {
      posts: posts.map do |post|
        {
          id: post.id,
          title: post.title,
          content: post.content,
          author: {
            id: post.author.id,
            name: post.author.name,
            email: post.author.email
          },
          created_at: post.created_at,
          updated_at: post.updated_at
        }
      end
    }, status: :ok
  end

  def show
    render json: {
      post: {
        id: @post.id,
        title: @post.title,
        content: @post.content,
        author: {
          id: @post.author.id,
          name: @post.author.name,
          email: @post.author.email
        },
        created_at: @post.created_at,
        updated_at: @post.updated_at
      }
    }, status: :ok
  end

  def create
    post = current_user.posts.build(post_params)

    if post.save
      render json: {
        message: "Post created successfully",
        post: {
          id: post.id,
          title: post.title,
          content: post.content,
          author: {
            id: post.author.id,
            name: post.author.name
          },
          created_at: post.created_at,
          updated_at: post.updated_at
        }
      }, status: :created
    else
      render json: {
        error: "Post creation failed",
        message: post.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    end
  end

  def update
    if @post.update(post_params)
      render json: {
        message: "Post updated successfully",
        post: {
          id: @post.id,
          title: @post.title,
          content: @post.content,
          author: {
            id: @post.author.id,
            name: @post.author.name
          },
          created_at: @post.created_at,
          updated_at: @post.updated_at
        }
      }, status: :ok
    else
      render json: {
        error: "Post update failed",
        message: @post.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    end
  end

  def destroy
    if @post.destroy
      render json: {
        message: "Post deleted successfully"
      }, status: :ok
    else
      render json: {
        error: "Post deletion failed",
        message: @post.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    end
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :content)
  end
end
