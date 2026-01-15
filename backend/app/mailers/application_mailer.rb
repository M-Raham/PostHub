class ApplicationMailer < ActionMailer::Base
  default from: ENV.fetch("SMTP_FROM_EMAIL", "noreply@posthub.com")
  layout "mailer"
end
