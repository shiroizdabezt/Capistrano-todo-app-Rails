class UsersController < ApplicationController
  def new
    @user = User.new # <--- DÒNG NÀY SẼ SỬA LỖI CỦA BẠN
  end

  def create
    @user = User.new(user_params)
    if @user.save
      # Tự động đăng nhập cho user sau khi đăng ký
      session[:user_id] = @user.id
      redirect_to todos_path, notice: "Tạo tài khoản thành công!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end