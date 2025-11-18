# Load DSL and set up stages
require "capistrano/setup"
require "capistrano/deploy"

# Include rvm, rails and passenger modules
require "capistrano/rvm"
require "capistrano/rails/assets"
require "capistrano/rails/migrations"
require "capistrano/bundler"
require "capistrano/passenger"
require "capistrano/scm/git"

install_plugin Capistrano::SCM::Git
#install_plugin Capistrano::Puma # Xoá dòng này nếu bạn dùng Passenger Standalone, nhưng ở đây ta dùng Passenger tích hợp Nginx nên không cần plugin Puma/Unicorn


