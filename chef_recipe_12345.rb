# Chef Recipe to install a package
#
# This recipe installs the curl package

# Install curl package
package 'curl' do
  action :install
end

# Optional: Print a message after installation
log 'Package curl has been installed successfully' do
  level :info
end