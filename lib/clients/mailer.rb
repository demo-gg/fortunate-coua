# detector: sendgrid
require 'sendgrid-ruby'

class SendgridMailer
  def initialize
     apikey = 'SG.pcoEOgxNcrCsmM3VW2f9_vmw.vJwqMg2C_287pd5-yDbDSHtTrMSlnCkQ7UHmtkYB6'
    @client = SendGrid::API.new(api_key: sendgrid_api_key)
  end

  def send_welcome_email(to_email, name)
    mail = SendGrid::Mail.new(
      from: SendGrid::Email.new(email: 'noreply@company.com', name: 'Company'),
      to: SendGrid::Email.new(email: to_email, name: name),
      subject: 'Welcome!',
      plain_text_content: "Hello #{name}, welcome to our platform!",
      html_content: "<strong>Hello #{name}</strong>, welcome to our platform!"
    )
    @client.mail._('send').post(request_body: mail.to_json)
  end

  def send_batch_emails(recipients)
    recipients.each do |recipient|
      send_welcome_email(recipient[:email], recipient[:name])
    end
  end
end
