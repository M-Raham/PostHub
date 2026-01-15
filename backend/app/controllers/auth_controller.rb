class AuthController < ApplicationController
  include JwtAuthenticatable
  
  skip_before_action :authenticate_user!, only: [:register, :verify_otp, :resend_otp, :login]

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
        error: "Registration failed",
        message: user.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    end
  end

  def verify_otp
    user = User.find_by(email: params[:email]&.downcase)
    
    unless user
      return render json: {
        error: "Invalid email",
        message: "User not found"
      }, status: :not_found
    end

    if user.verify_otp!(params[:otp_code])
      token = JwtAuthenticatable.encode_token(user.id)
      
      render json: {
        message: "Email verified successfully",
        token: token,
        user: {
          id: user.id,
          email: user.email,
          name: user.name,
          role: user.role,
          email_verified: user.email_verified
        }
      }, status: :ok
    else
      render json: {
        error: "OTP verification failed",
        message: user.otp_expired? ? "OTP has expired. Please request a new one." : "Invalid OTP code."
      }, status: :unprocessable_entity
    end
  end

  def resend_otp
    user = User.find_by(email: params[:email]&.downcase)
    
    unless user
      return render json: {
        error: "Invalid email",
        message: "User not found"
      }, status: :not_found
    end

    unless user.can_resend_otp?
      return render json: {
        error: "Rate limit exceeded",
        message: "You have exceeded the maximum number of OTP resend attempts. Please try again later."
      }, status: :too_many_requests
    end

    otp_code = user.generate_otp!
    user.increment_otp_resend_count!
    UserMailer.otp_verification_email(user, otp_code).deliver_now

    render json: {
      message: "OTP resent successfully to your email",
      expires_at: user.otp_expires_at
    }, status: :ok
  end

  def login
    user = User.find_by(email: params[:email]&.downcase)

    unless user&.authenticate(params[:password])
      return render json: {
        error: "Invalid credentials",
        message: "Email or password is incorrect"
      }, status: :unauthorized
    end

    unless user.email_verified?
      return render json: {
        error: "Email not verified",
        message: "Please verify your email address before logging in",
        email: user.email
      }, status: :forbidden
    end

    token = JwtAuthenticatable.encode_token(user.id)

    render json: {
      message: "Login successful",
      token: token,
      user: {
        id: user.id,
        email: user.email,
        name: user.name,
        role: user.role,
        email_verified: user.email_verified
      }
    }, status: :ok
  end

  def me
    authenticate_user!
    render json: {
      user: {
        id: current_user.id,
        email: current_user.email,
        name: current_user.name,
        role: current_user.role,
        email_verified: current_user.email_verified
      }
    }, status: :ok
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :name, :role)
  end
end
