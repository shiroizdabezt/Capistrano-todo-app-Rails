class SessionsController < ApplicationController
  def new
    # Nếu đã đăng nhập, chuyển hướng đến trang todos
    redirect_to todos_path if logged_in?
  end

  def create
    user = User.find_by(email: params[:session][:email].downcase)
    if user && user.authenticate(params[:session][:password])
      # Đăng nhập thành công, lưu user_id vào session
      session[:user_id] = user.id
      redirect_to todos_path, notice: "Đăng nhập thành công!"
    else
      # Đăng nhập thất bại
      flash.now[:alert] = "Email hoặc mật khẩu không đúng."
      render :new, status: :unprocessable_entity
    end
  end

  # --- DÒNG CODE SỬA LỖI NẰM Ở ĐÂY ---
  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Đã đăng xuất."
  end
  # -----------------------------------
  
end