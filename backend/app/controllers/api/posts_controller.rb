module Api
  class PostsController < ApplicationController
    SECRET_KEY = ENV.fetch("JWT_SECRET_KEY", Rails.application.credentials.dig(:jwt_secret_key) || "your-secret-key-change-in-production")

    before_action :authenticate_user!
    before_action :set_post, only: [:show, :update, :destroy]

    def index
      @posts = Post.includes(:author).all
      render json: {
        posts: @posts.map do |post|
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
      }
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
      }
    end

    def create
      @post = Post.new(post_params)
      @post.author = @current_user

      if @post.save
        render json: {
          message: "Post created successfully",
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
        }, status: :created
      else
        render json: {
          message: "Failed to create post",
          errors: @post.errors.full_messages
        }, status: :unprocessable_entity
      end
    end

    def update
      if @post.author == @current_user || @current_user.role.in?(%w[admin manager])
        if @post.update(post_params)
          render json: {
            message: "Post updated successfully",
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
          }
        else
          render json: {
            message: "Failed to update post",
            errors: @post.errors.full_messages
          }, status: :unprocessable_entity
        end
      else
        render json: {
          message: "You are not authorized to update this post"
        }, status: :forbidden
      end
    end

    def destroy
      if @post.author == @current_user || @current_user.role.in?(%w[admin manager])
        @post.destroy
        render json: {
          message: "Post deleted successfully"
        }
      else
        render json: {
          message: "You are not authorized to delete this post"
        }, status: :forbidden
      end
    end

    private

    def authenticate_user!
      token = extract_token_from_header
      return render_unauthorized("Missing authentication token") unless token

      decoded_token = decode_token(token)
      return render_unauthorized("Invalid or expired token") unless decoded_token

      @current_user = User.find_by(id: decoded_token[:user_id])
      return render_unauthorized("User not found") unless @current_user
    rescue JWT::DecodeError, JWT::ExpiredSignature
      render_unauthorized("Invalid or expired token")
    end

    def extract_token_from_header
      auth_header = request.headers["Authorization"]
      return nil unless auth_header

      auth_header.split(" ").last if auth_header.start_with?("Bearer ")
    end

    def decode_token(token)
      decoded = JWT.decode(token, SECRET_KEY, true, { algorithm: "HS256" })
      decoded[0].symbolize_keys
    end

    def render_unauthorized(message)
      render json: {
        error: "Unauthorized",
        message: message
      }, status: :unauthorized
    end

    def set_post
      @post = Post.find(params[:id])
    end

    def post_params
      params.require(:post).permit(:title, :content)
    end
  end
end
