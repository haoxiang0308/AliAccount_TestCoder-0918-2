# Chef Recipe to Install a Package
#
# This recipe installs a package using Chef's package resource

# Install the 'git' package
package 'git' do
  action :install
end

# Example of installing multiple packages
%w[wget curl vim].each do |pkg|
  package pkg do
    action :install
  end
end