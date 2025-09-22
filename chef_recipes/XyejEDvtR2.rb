# Chef recipe to create a user
# Filename: XyejEDvtR2.rb

user 'chef_user' do
  comment 'Chef created user'
  uid 1001
  gid 1001
  home '/home/chef_user'
  shell '/bin/bash'
  password '$1$xyz$wCaTN1PvDV4YecXv.Z.UQ1' # Example encrypted password
  action :create
end