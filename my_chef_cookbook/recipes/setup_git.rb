# This is another simple Chef recipe to install the 'git' package.
# File: /workspace/my_chef_cookbook/recipes/setup_git.rb

package 'git' do
  action :install
end
