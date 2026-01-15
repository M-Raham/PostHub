class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found
  rescue_from ActiveRecord::RecordInvalid, with: :render_unprocessable_entity

  private

  def render_not_found(exception)
    render json: {
      error: "Not Found",
      message: exception.message
    }, status: :not_found
  end

  def render_unprocessable_entity(exception)
    render json: {
      error: "Validation Error",
      message: exception.record.errors.full_messages.join(", ")
    }, status: :unprocessable_entity
  end
end
