# This is a simple Chef recipe to install the 'curl' package.
# File: /workspace/my_chef_cookbook/recipes/install_curl.rb

package 'curl' do
  action :install
end
