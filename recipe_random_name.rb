# Recipe for installing a package using Chef
#
# This recipe installs the 'curl' package as an example.
# You can replace 'curl' with any package name you need to install.

package 'curl' do
  action :install
end