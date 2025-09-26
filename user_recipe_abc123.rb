#
# Cookbook Name:: user_management
# Recipe:: create_user
#
# This recipe creates a user account.

# Define the user to be created
user_name = 'newuser'
user_home = "/home/#{user_name}"

# Create the user
user user_name do
  comment 'A new user account'
  home user_home
  shell '/bin/bash'
  password '$1$hashedpassword$example' # This should be a real hash
  action :create
end

# Create the user's home directory group
group user_name do
  action :create
  members user_name
end
