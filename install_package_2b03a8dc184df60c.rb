# A simple Chef recipe to install a package

package 'curl' do
  action :install
end

# This recipe installs the curl package
# It can be run with: chef-client --local-mode --runlist 'recipe[recipe.rb]'