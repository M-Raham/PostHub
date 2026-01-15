module JwtAuthenticatable
  extend ActiveSupport::Concern

  SECRET_KEY = ENV.fetch("JWT_SECRET_KEY", Rails.application.credentials.dig(:jwt_secret_key) || "your-secret-key-change-in-production")

  included do
    # before_action is optional - controllers can skip it if needed
  end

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

  def current_user
    @current_user
  end

  def require_email_verified!
    return if current_user&.email_verified?

    render json: {
      error: "Email not verified",
      message: "Please verify your email address before accessing this resource"
    }, status: :forbidden
  end

  def require_role!(required_role)
    return if current_user&.role == required_role.to_s

    render json: {
      error: "Insufficient permissions",
      message: "This action requires #{required_role} role"
    }, status: :forbidden
  end

  def require_admin!
    require_role!(:admin)
  end

  def require_admin_or_manager!
    return if current_user&.admin? || current_user&.manager?

    render json: {
      error: "Insufficient permissions",
      message: "This action requires admin or manager role"
    }, status: :forbidden
  end

  private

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

  module ClassMethods
    def self.encode_token(user_id)
      payload = { user_id: user_id, exp: 24.hours.from_now.to_i }
      JWT.encode(payload, SECRET_KEY, "HS256")
    end
  end

  def self.encode_token(user_id)
    payload = { user_id: user_id, exp: 24.hours.from_now.to_i }
    JWT.encode(payload, SECRET_KEY, "HS256")
  end
end
