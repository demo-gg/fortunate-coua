class Recipient
  attr_reader :email, :name, :attributes

  def initialize(email, name = nil, attributes = {})
    @email = email
    @name = name || extract_name_from_email(email)
    @attributes = attributes
  end

  def valid?
    email.match?(/\A[\w\.\+\-]+@[\w\.\-]+\.\w+\z/)
  end

  def to_sendgrid_email
    SendGrid::Email.new(email: email, name: name)
  end

  def to_h
    {
      email: email,
      name: name,
      attributes: attributes
    }
  end

  private

  def extract_name_from_email(email)
    email.split('@').first.gsub(/[._-]/, ' ').titleize
  end
end
