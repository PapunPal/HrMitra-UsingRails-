class Employee < ApplicationRecord
  has_many :documents

  validates :first_name, :last_name, :personal_email, presence: true
  validates :personal_email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :personal_email, uniqueness: true
  validates :city, :state, :country, :pincode, presence: true


  def name_with_email
    "#{first_name} #{last_name} (#{personal_email})"  
    
  end
end
