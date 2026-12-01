
resource "azurerm_application_gateway" "appgw" {

  name                = "appgw-lab"
  resource_group_name = azurerm_resource_group.rg01.name
  location            = azurerm_resource_group.rg01.location

  # Application Gateway SKU
  sku {
    name     = "Standard_v2"
    tier     = "Standard_v2"
    capacity = 1
  }

  # Application Gateway subnet
  gateway_ip_configuration {
    name      = "appgw-ip-config"
    subnet_id = azurerm_subnet.appgw_subnet.id
  }

  # Frontend port
  frontend_port {
    name = "frontend-port-80"
    port = 80
  }

  # Public IP association
  frontend_ip_configuration {
    name                 = "frontend-public-ip"
    public_ip_address_id = azurerm_public_ip.appgw_pip.id
  }

  # Backend pool - both private VMs
  backend_address_pool {
    name = "backend-pool"

    ip_addresses = [
      for nic in azurerm_network_interface.nic01 :
      nic.private_ip_address
    ]
  }

  # Backend HTTP settings
  backend_http_settings {
    name                  = "backend-http-settings"
    cookie_based_affinity = "Disabled"
    port                  = 80
    protocol              = "Http"
    request_timeout       = 30
    probe_name            = "nginx-health-probe"
  }

  # Health probe
  probe {
    name                = "nginx-health-probe"
    protocol            = "Http"
    path                = "/"
    host                = "127.0.0.1"
    interval            = 30
    timeout             = 30
    unhealthy_threshold = 3
  }

  # HTTP listener
  http_listener {
    name                           = "http-listener"
    frontend_ip_configuration_name = "frontend-public-ip"
    frontend_port_name             = "frontend-port-80"
    protocol                       = "Http"
  }

  # Request routing rule
  request_routing_rule {
    name                       = "basic-routing-rule"
    priority                   = 100
    rule_type                  = "Basic"
    http_listener_name         = "http-listener"
    backend_address_pool_name  = "backend-pool"
    backend_http_settings_name = "backend-http-settings"
  }

  tags = {
    environment = "lab"
  }
}
