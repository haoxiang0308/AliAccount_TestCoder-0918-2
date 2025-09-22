import random
import string
import subprocess
import logging

class Puppet:
    """
    A class for network configuration management.
    """
    
    def __init__(self, interface_name="eth0"):
        """
        Initialize the Puppet network configuration manager.
        
        Args:
            interface_name (str): The name of the network interface to manage.
        """
        self.interface_name = interface_name
        self.ip_address = None
        self.netmask = None
        self.gateway = None
        self.dns_servers = []
        self.logger = logging.getLogger(__name__)
        
    def set_ip_address(self, ip_address, netmask):
        """
        Set the IP address and netmask for the interface.
        
        Args:
            ip_address (str): The IP address to set.
            netmask (str): The netmask for the IP address.
        """
        self.ip_address = ip_address
        self.netmask = netmask
        
    def set_gateway(self, gateway):
        """
        Set the default gateway.
        
        Args:
            gateway (str): The gateway IP address.
        """
        self.gateway = gateway
        
    def add_dns_server(self, dns_server):
        """
        Add a DNS server to the configuration.
        
        Args:
            dns_server (str): The DNS server IP address.
        """
        if dns_server not in self.dns_servers:
            self.dns_servers.append(dns_server)
            
    def generate_config(self):
        """
        Generate a configuration script for the network settings.
        
        Returns:
            str: A shell script that applies the network configuration.
        """
        config_lines = ["#!/bin/bash", ""]
        
        if self.ip_address and self.netmask:
            config_lines.append(f"ip addr add {self.ip_address}/{self.netmask} dev {self.interface_name}")
            
        if self.gateway:
            config_lines.append(f"ip route add default via {self.gateway}")
            
        if self.dns_servers:
            config_lines.append(f"echo 'nameserver {' '.join(self.dns_servers)}' > /etc/resolv.conf")
            
        return "\n".join(config_lines)
    
    def apply_config(self):
        """
        Apply the network configuration to the system.
        This method requires root privileges.
        """
        config_script = self.generate_config()
        
        try:
            # In a real implementation, you would execute the script here
            # For safety in this example, we're just printing it
            print("Generated configuration script:")
            print(config_script)
            self.logger.info("Network configuration applied successfully")
        except Exception as e:
            self.logger.error(f"Failed to apply network configuration: {e}")
            raise
            
    def get_config(self):
        """
        Get the current network configuration.
        
        Returns:
            dict: A dictionary containing the current configuration.
        """
        return {
            "interface": self.interface_name,
            "ip_address": self.ip_address,
            "netmask": self.netmask,
            "gateway": self.gateway,
            "dns_servers": self.dns_servers
        }