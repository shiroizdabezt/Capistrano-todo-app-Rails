Rails.application.routes.draw do
  # Đặt trang chủ là trang đăng nhập
  root 'sessions#new'

  # Trang Todo chính (yêu cầu đăng nhập)
  resources :todos, only: [:index, :create, :update, :destroy]

  # Đăng ký
  get 'signup', to: 'users#new'
  resources :users, only: [:create]

  # Đăng nhập / Đăng xuất
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
end