module SendgridMailerConfig
  FROM_EMAIL = 'noreply@company.com'.freeze
  FROM_NAME = 'Company Support'.freeze

  REPLY_TO_EMAIL = 'support@company.com'.freeze

  TIMEOUT_SECONDS = 30
  RETRY_ATTEMPTS = 3
  RETRY_DELAY = 1

  TEMPLATE_CATEGORIES = {
    welcome: 'user-welcome',
    password_reset: 'password-reset',
    notification: 'notification',
    marketing: 'marketing'
  }.freeze

  def self.from_email_object
    SendGrid::Email.new(
      email: FROM_EMAIL,
      name: FROM_NAME
    )
  end

  def self.tracking_settings
    {
      click_tracking_enabled: true,
      open_tracking_enabled: true,
      unsubscribe_tracking_enabled: true
    }
  end
end
