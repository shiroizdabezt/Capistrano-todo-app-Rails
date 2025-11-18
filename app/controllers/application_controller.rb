class ApplicationController < ActionController::Base
  # Các hàm helper này sẽ có sẵn trong tất cả các controller và view

  helper_method :current_user, :logged_in?

  private

  def current_user
    # Tìm user dựa trên session, nếu session tồn tại
    @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end

  def logged_in?
    # !! biến giá trị thành boolean (true/false)
    !!current_user
  end

  def require_user
    # Nếu chưa đăng nhập, đá về trang login
    unless logged_in?
      flash[:alert] = "Bạn phải đăng nhập để xem trang này."
      redirect_to login_path
    end
  end
end