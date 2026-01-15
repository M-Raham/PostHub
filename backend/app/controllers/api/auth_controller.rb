module Api
  class AuthController < ApplicationController
    SECRET_KEY = ENV.fetch("JWT_SECRET_KEY", Rails.application.credentials.dig(:jwt_secret_key) || "your-secret-key-change-in-production")

    before_action :authenticate_user!, except: [:register, :verify_otp, :resend_otp, :login]

    def register
      user = User.new(user_params)

      if user.save
        otp_code = user.generate_otp!
        UserMailer.otp_verification_email(user, otp_code).deliver_now

        render json: {
          message: "Registration successful. OTP sent to your email.",
          user: {
            id: user.id,
            email: user.email,
            name: user.name,
            role: user.role
          }
        }, status: :created
      else
        render json: { 
          message: "Registration failed", 
          errors: user.errors.full_messages 
        }, status: :unprocessable_entity
      end
    end

    def verify_otp
      user = User.find_by(email: params[:email])

      if user && user.verify_otp!(params[:otp_code])
        render json: {
          message: "Email verified successfully. You can now login."
        }
      else
        render json: {
          message: "Invalid or expired OTP code."
        }, status: :unprocessable_entity
      end
    end

    def resend_otp
      user = User.find_by(email: params[:email])

      if user && !user.email_verified?
        otp_code = user.generate_otp!
        UserMailer.otp_verification_email(user, otp_code).deliver_now

        render json: {
          message: "OTP resent to your email."
        }
      else
        render json: {
          message: "Email not found or already verified."
        }, status: :unprocessable_entity
      end
    end

    def login
      user = User.find_by(email: params[:email])

      if user && user.authenticate(params[:password])
        unless user.email_verified?
          render json: {
            message: "Please verify your email first.",
            email: user.email
          }, status: :forbidden
          return
        end

        token = self.class.encode_token(user.id)
        
        render json: {
          message: "Login successful",
          user: {
            id: user.id,
            email: user.email,
            name: user.name,
            role: user.role
          },
          token: token
        }
      else
        render json: {
          message: "Invalid email or password"
        }, status: :unauthorized
      end
    end

    def me
      render json: {
        user: {
          id: @current_user.id,
          email: @current_user.email,
          name: @current_user.name,
          role: @current_user.role
        }
      }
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

    def self.encode_token(user_id)
      payload = { user_id: user_id, exp: 24.hours.from_now.to_i }
      JWT.encode(payload, SECRET_KEY, "HS256")
    end

    def user_params
      params.require(:user).permit(:email, :password, :name, :role)
    end
  end
end
