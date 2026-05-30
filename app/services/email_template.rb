class EmailTemplate
  TEMPLATES = {
    welcome: {
      subject: 'Welcome to Our Service',
      text_body: 'Thank you for signing up! Your account is ready.',
      html_body: '<h1>Welcome</h1><p>Your account is ready.</p>'
    },
    password_reset: {
      subject: 'Password Reset Request',
      text_body: 'Click the link below to reset your password.',
      html_body: '<p>Click <a href="#">here</a> to reset your password.</p>'
    },
    notification: {
      subject: 'New Notification',
      text_body: 'You have a new notification.',
      html_body: '<p>You have a new notification.</p>'
    }
  }.freeze

  def self.get(template_name)
    TEMPLATES[template_name.to_sym]
  end

  def self.render(template_name, variables = {})
    template = get(template_name)
    return nil unless template

    {
      subject: template[:subject],
      text_body: interpolate(template[:text_body], variables),
      html_body: interpolate(template[:html_body], variables)
    }
  end

  private

  def self.interpolate(content, variables)
    variables.each { |key, value| content.gsub!("{{#{key}}}", value.to_s) }
    content
  end
end
