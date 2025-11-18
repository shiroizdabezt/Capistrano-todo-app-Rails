# config/deploy.rb

lock "~> 3.19.2"

set :application, "todo_app"
set :repo_url, "https://github.com/shiroizdabezt/Capistrano-todo-app-Rails.git" # THAY THẾ BẰNG GIT REPO CỦA BẠN

# --- CẤU HÌNH QUAN TRỌNG NẾU PROJECT Ở TRONG THƯ MỤC CON ---
# Nếu Rails app nằm trong thư mục con (ví dụ: 'backend/rails_app'), hãy bỏ comment dòng dưới:
#set :repo_tree, 'path/to/your/rails_app_folder' 

# Default branch is :master
# ask :branch, `git rev-parse --abbrev-ref HEAD`.chomp
set :branch, "main"

# Đường dẫn trên server (Sẽ tạo folder này sau)
set :deploy_to, "/var/www/todo_app"

# Cấu hình RVM
set :rvm_type, :system                     # Hoặc :system tuỳ vào cách bạn cài RVM
set :rvm_custom_path, '/usr/share/rvm'
set :rvm_ruby_version, '3.1.4'           # Phiên bản Ruby trên Server

# Các file và thư mục cần giữ lại giữa các lần deploy (Symlink)
append :linked_files, "config/database.yml", "config/master.key"
append :linked_dirs, "log", "tmp/pids", "tmp/cache", "tmp/sockets", "public/system", "storage"

# Số lượng bản release giữ lại
set :keep_releases, 5

# Khởi động lại Passenger sau khi deploy
set :passenger_restart_with_touch, true
