class TodosController < ApplicationController
  # Yêu cầu đăng nhập cho tất cả các hành động trong controller này
  before_action :require_user

  def index
    # Chỉ lấy todos của user hiện tại
    @todos = current_user.todos.ordered
    @todo = current_user.todos.new
  end

  def create
    @todo = current_user.todos.new(todo_params)
    if @todo.save
      redirect_to todos_path, notice: "Đã thêm việc cần làm!"
    else
      # Nếu lỗi, render lại trang index với danh sách cũ
      @todos = current_user.todos.ordered
      render :index, status: :unprocessable_entity
    end
  end

  def update
    @todo = current_user.todos.find(params[:id])
    # Dùng update thay vì todo_params để dễ dàng bật/tắt completed
    if @todo.update(completed: params[:todo][:completed])
      redirect_to todos_path
    end
  end

  def destroy
    @todo = current_user.todos.find(params[:id])
    @todo.destroy
    redirect_to todos_path, notice: "Đã xóa việc cần làm."
  end

  private

  def todo_params
    params.require(:todo).permit(:title, :completed)
  end
end