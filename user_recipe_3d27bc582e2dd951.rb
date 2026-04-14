# Chef recipe to create a user

default['create_user']['username'] = 'newuser'
default['create_user']['home'] = '/home/newuser'
default['create_user']['shell'] = '/bin/bash'
default['create_user']['groups'] = ['sudo']

user node['create_user']['username'] do
  home node['create_user']['home']
  shell node['create_user']['shell']
  groups node['create_user']['groups']
  action :create
end
