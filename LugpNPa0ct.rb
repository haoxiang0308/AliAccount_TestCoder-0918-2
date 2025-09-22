# Chef recipe to create a user
# File name: LugpNPa0ct.rb

# Create a new user
user 'chef_user' do
  comment 'Chef User'
  uid 1001
  gid 1001
  home '/home/chef_user'
  shell '/bin/bash'
  password '$1$xyz$wCaSsY33sE.EUemHQnjw4/' # Example encrypted password
  action :create
end

# Create home directory for the user
directory '/home/chef_user' do
  owner 'chef_user'
  group 'chef_user'
  mode '0755'
  action :create
end