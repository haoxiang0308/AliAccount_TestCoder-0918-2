# Chef recipe to create a user

user 'chef_test_user' do
  comment 'Test user created by Chef'
  uid 1234
  gid 'users'
  home '/home/chef_test_user'
  shell '/bin/bash'
  password '$1$somehashedpassword'  # This is a placeholder
  action [:create]
end

# Create the user's home directory
directory '/home/chef_test_user' do
  owner 'chef_test_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end