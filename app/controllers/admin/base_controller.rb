module Admin
  class BaseController < ApplicationController
    before_action :authenticate_user!
    before_action :ensure_admin_or_teacher!
    
    layout "admin"

    private

    def ensure_admin_or_teacher!
      unless current_user.admin? || current_user.teacher?
        redirect_to root_path, alert: "You are not authorized to access this area."
      end
    end
  end
end
