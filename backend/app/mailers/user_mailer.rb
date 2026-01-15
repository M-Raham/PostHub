class UserMailer < ApplicationMailer
  def otp_verification_email(user, otp_code)
    @user = user
    @otp_code = otp_code
    @expires_at = user.otp_expires_at

    mail(
      to: @user.email,
      subject: "Verify your PostHub account - OTP Code"
    )
  end
end
