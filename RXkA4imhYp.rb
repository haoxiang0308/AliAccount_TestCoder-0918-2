# Chef recipe to create a user
# File name: RXkA4imhYp.rb

# Create a system user
user 'myuser' do
  comment 'My Custom User'
  uid 1001
  gid 1001
  home '/home/myuser'
  shell '/bin/bash'
  password '$1$xyz$wtf0RRprigeYrL0CN34Fy/' # This is just an example
  action :create
end

# Create the user's home directory
directory '/home/myuser' do
  owner 'myuser'
  group 'myuser'
  mode '0755'
  action :create
end