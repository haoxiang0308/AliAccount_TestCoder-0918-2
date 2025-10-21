# Chef recipe to install curl package

package 'curl' do
  action :install
end

# Log that the recipe has run
log 'Curl package has been installed successfully'