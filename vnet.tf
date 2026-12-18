provider "azurerm" {    
  features {}
	
}

resource "azurerm_virtual_network" "vnet" {
  name                = "vnet20"
  location            = "centralindia"
  resource_group_name = "TCS-TF-Labs"
  address_space       = ["10.20.0.0/16"] 

  tags = {
    name = "Yogesh"
    purpose = "demo"
    git = "true"
    env = "dev"
  }
}

resource "azurerm_subnet" "websubnet" {
  name                 = "websubnet20"
  resource_group_name  = "TCS-TF-Labs"
  virtual_network_name = "vnet20"
  address_prefixes     = ["10.20.1.0/24"]
}

resource "azurerm_subnet" "dbsubnet" {
  name                 = "dbsubnet20"
  resource_group_name  = "TCS-TF-Labs"
  virtual_network_name = "vnet20"
  address_prefixes     = ["10.20.2.0/24"]
}
