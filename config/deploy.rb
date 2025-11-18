# config/deploy.rb

lock "~> 3.18.0"

set :application, "todo_app"
set :repo_url, "git@github.com:username/todo_app.git" # THAY THẾ BẰNG GIT REPO CỦA BẠN

# --- CẤU HÌNH QUAN TRỌNG NẾU PROJECT Ở TRONG THƯ MỤC CON ---
# Nếu Rails app nằm trong thư mục con (ví dụ: 'backend/rails_app'), hãy bỏ comment dòng dưới:
set :repo_tree, 'path/to/your/rails_app_folder' 

# Default branch is :master
# ask :branch, `git rev-parse --abbrev-ref HEAD`.chomp

# Đường dẫn trên server (Sẽ tạo folder này sau)
set :deploy_to, "/var/www/todo_app"

# Cấu hình RVM
set :rvm_type, :user                     # Hoặc :system tuỳ vào cách bạn cài RVM
set :rvm_ruby_version, '3.1.4'           # Phiên bản Ruby trên Server

# Các file và thư mục cần giữ lại giữa các lần deploy (Symlink)
append :linked_files, "config/database.yml", "config/master.key"
append :linked_dirs, "log", "tmp/pids", "tmp/cache", "tmp/sockets", "public/system", "storage"

# Số lượng bản release giữ lại
set :keep_releases, 5

# Khởi động lại Passenger sau khi deploy
set :passenger_restart_with_touch, true


File: config/deploy/production.rb

Cấu hình riêng cho server 192.168.122.143.

Lưu ý: Bạn cần thay deploy_user bằng tên user thật trên server (ví dụ: ubuntu, root, hoặc deploy). User này phải có quyền SSH và quyền ghi vào thư mục /var/www/.

# config/deploy/production.rb

server "192.168.122.143", user: "deploy_user", roles: %w{app db web}

# Nếu bạn dùng SSH Key không mặc định:
# set :ssh_options, {
#   keys: %w(/home/user/.ssh/id_rsa),
#   forward_agent: true,
#   auth_methods: %w(publickey)
# }