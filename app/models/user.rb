class User < ApplicationRecord
  has_secure_password 
  validates :email, uniqueness: true 
   # make sure that you can ONLY create a user with the role 'user' or 'admin'
  validates :role, inclusion: { in: %w[customer admin], message: "%{value} is not a valid role" }

  has_many :products

  def admin?
    # returns true if user.role == admin
    # returns false otherwise
    return role == "admin"
  end

  def customer?
    # returns true if user.role == customer
    # returns false otherwise
    role == "customer"
  end
end
