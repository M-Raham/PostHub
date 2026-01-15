class User < ApplicationRecord
  has_secure_password

  enum :role, { admin: 0, manager: 1, user: 2 }

  has_many :posts, foreign_key: :author_id, dependent: :destroy

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true
  validates :password, length: { minimum: 6 }, if: -> { new_record? || !password.nil? }

  before_validation :downcase_email

  # OTP methods
  def generate_otp!
    self.otp_code = SecureRandom.random_number(1000000).to_s.rjust(6, '0')
    self.otp_expires_at = 10.minutes.from_now
    self.otp_resend_count ||= 0
    save!
    otp_code
  end

  def verify_otp!(code)
    return false if otp_code.nil? || otp_expires_at.nil?
    return false if Time.current > otp_expires_at
    return false unless otp_code == code

    self.email_verified = true
    self.otp_code = nil
    self.otp_expires_at = nil
    self.otp_resend_count = 0
    save!
    true
  end

  def otp_expired?
    return true if otp_expires_at.nil?
    Time.current > otp_expires_at
  end

  def can_resend_otp?
    return true if otp_resend_attempted_at.nil?
    
    # Allow resend if last attempt was more than 1 hour ago
    return true if Time.current - otp_resend_attempted_at > 1.hour
    
    # Allow resend if count is less than 3
    (otp_resend_count || 0) < 3
  end

  def increment_otp_resend_count!
    self.otp_resend_count ||= 0
    self.otp_resend_count += 1
    self.otp_resend_attempted_at = Time.current
    save!
  end

  def reset_otp_resend_count!
    self.otp_resend_count = 0
    self.otp_resend_attempted_at = nil
    save!
  end

  private

  def downcase_email
    self.email = email.downcase if email.present?
  end
end
