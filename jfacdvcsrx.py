import random
import string
import subprocess
import logging

class Puppet:
    """
    A class for network configuration using Puppet-like functionality.
    """
    
    def __init__(self, hostname=None):
        """
        Initialize the Puppet configuration manager.
        
        Args:
            hostname (str): Optional hostname for the system.
        """
        self.hostname = hostname or self._generate_random_hostname()
        self.interfaces = {}
        self.dns_servers = []
        self.logger = self._setup_logger()
        
    def _generate_random_hostname(self):
        """Generate a random hostname."""
        prefix = "host"
        suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
        return f"{prefix}-{suffix}"
        
    def _setup_logger(self):
        """Set up logger for the Puppet class."""
        logger = logging.getLogger(f"Puppet-{self.hostname}")
        logger.setLevel(logging.INFO)
        if not logger.handlers:
            handler = logging.StreamHandler()
            formatter = logging.Formatter('%(name)s - %(levelname)s - %(message)s')
            handler.setFormatter(formatter)
            logger.addHandler(handler)
        return logger
    
    def add_interface(self, name, ip_address, netmask, gateway=None):
        """
        Add a network interface configuration.
        
        Args:
            name (str): Interface name (e.g., eth0)
            ip_address (str): IP address for the interface
            netmask (str): Netmask for the interface
            gateway (str): Optional gateway for the interface
        """
        self.interfaces[name] = {
            'ip_address': ip_address,
            'netmask': netmask,
            'gateway': gateway
        }
        self.logger.info(f"Added interface {name} with IP {ip_address}")
        
    def set_dns_servers(self, servers):
        """
        Set DNS servers.
        
        Args:
            servers (list): List of DNS server IP addresses
        """
        self.dns_servers = servers
        self.logger.info(f"Set DNS servers: {', '.join(servers)}")
        
    def apply_configuration(self):
        """
        Apply the network configuration.
        This is a simulation method. In a real implementation, this would
        interact with system configuration files or network management tools.
        """
        self.logger.info("Applying network configuration...")
        
        # Print configuration details
        print(f"Hostname: {self.hostname}")
        print("Network Interfaces:")
        for name, config in self.interfaces.items():
            print(f"  {name}:")
            print(f"    IP Address: {config['ip_address']}")
            print(f"    Netmask: {config['netmask']}")
            if config['gateway']:
                print(f"    Gateway: {config['gateway']}")
                
        print("DNS Servers:")
        for server in self.dns_servers:
            print(f"  {server}")
            
        self.logger.info("Network configuration applied successfully.")
        
    def get_configuration(self):
        """
        Get the current network configuration.
        
        Returns:
            dict: Dictionary containing the current configuration
        """
        return {
            'hostname': self.hostname,
            'interfaces': self.interfaces,
            'dns_servers': self.dns_servers
        }

# Example usage
if __name__ == "__main__":
    # Create a Puppet instance
    puppet = Puppet("webserver01")
    
    # Add network interfaces
    puppet.add_interface("eth0", "192.168.1.100", "255.255.255.0", "192.168.1.1")
    puppet.add_interface("eth1", "10.0.0.100", "255.255.255.0")
    
    # Set DNS servers
    puppet.set_dns_servers(["8.8.8.8", "8.8.4.4"])
    
    # Apply configuration
    puppet.apply_configuration()
    
    # Get configuration
    config = puppet.get_configuration()
    print("\nConfiguration object:")
    print(config)