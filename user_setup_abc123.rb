# Chef recipe to create a user

user 'demo_user' do
  comment 'Demo User Account'
  uid 1001
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  manage_home true
  action :create
end

# Ensure the user's group exists
group 'demo_user' do
  gid 1001
  action :create
end

# Set up user's SSH directory
directory '/home/demo_user/.ssh' do
  owner 'demo_user'
  group 'demo_user'
  mode '0700'
  action :create
  recursive true
end