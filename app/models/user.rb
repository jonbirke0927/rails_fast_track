class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :lockable, :timeoutable, and :omniauthable
  devise :database_authenticatable, :registerable,
    :recoverable, :rememberable, :validatable, :trackable, :confirmable

  pay_customer stripe_attributes: :stripe_attributes, default_payment_processor: :stripe

  def private_metadata_json
    as_json(only: %i[email]).merge(subscribed: is_subscribed?)
  end

  private

  def is_subscribed?
    payment_processor&.subscribed?
  end

  def stripe_attributes(pay_customer)
    {
      metadata: {
        pay_customer_id: pay_customer.id,
        user_id: id
      }
    }
  end
end
