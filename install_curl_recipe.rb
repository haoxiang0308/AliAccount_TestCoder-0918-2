# Recipe to install curl package

# Define the package resource
package 'curl' do
  # Specify the package manager (optional, defaults based on platform)
  # provider Chef::Provider::Package::Apt # for apt-based systems
  action :install
end