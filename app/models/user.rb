class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :research_sessions, dependent: :destroy
  has_many :thinking_sessions, dependent: :destroy
  has_many :explanation_requests, dependent: :destroy
  has_many :usage_logs, dependent: :destroy
  has_one :subscription, dependent: :destroy
  has_one :subscription_plan, through: :subscription

  enum :role, { student: 0, teacher: 1, admin: 2 }, default: :student

  validates :name, presence: true
end
