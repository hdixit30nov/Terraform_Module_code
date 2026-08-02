RGs = {
  rg1 = {
    name     = "himnai-rg"
    location = "central india"
  }
}
vnets={
    vnet1={
  name     = "himi-vnet"
  location = "central india"
  resource_group_name = "himnai-rg"
  address_space       = ["10.0.0.0/16"]
    }
}
subnets={
    subnet1={
  name                 = "Frontend-subnet"
  resource_group_name  = "himnai-rg"
  virtual_network_name = "himi-vnet"
  address_prefixes     = ["10.0.1.0/24"]
}
  subnet2={
  name                 = "Backend-subnet"
  resource_group_name  = "himnai-rg"
  virtual_network_name = "himi-vnet"
  address_prefixes     = ["10.0.2.0/24"]
}
    }

    PIPs={
  pip1={
   name                = "Frontend-pip"
  resource_group_name = "himnai-rg"
  location            = "central india"
   allocation_method   = "Static"
}
pip2={
   name                = "Backend-pip"
  resource_group_name = "himnai-rg"
  location            = "central india"
   allocation_method   = "Static"
}
}

nics = {
  nic1 = {

    name                 = "frontend-nic"
    location             = "central india"
    resource_group_name  = "himnai-rg"
    data_subnet_name     = "Frontend-subnet"
    virtual_network_name = "himi-vnet"
    data_pip_name        = "Frontend-pip"

  }
  nic2 = {

    name                 = "Backend-nic"
    location             = "central india"
    resource_group_name  = "himnai-rg"
    data_subnet_name     = "Backend-subnet"
    virtual_network_name = "himi-vnet"
    data_pip_name        = "Backend-pip"
  }
}
vms = {
  vm1 = {
    name                            = "Frontend_VM"
    location                        = "central india"
    resource_group_name             = "himnai-rg"
    nic_name                        = "frontend-nic"
    vm_size                         = "Standard_D2S_v3"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
    storage_disk_name               = "myosdisk1"
    caching                         = "ReadWrite"
    create_option                   = "FromImage"
    managed_disk_type               = "Standard_LRS"
    computer_name                   = "hostname"
    admin_username                  = "testadmin"
    admin_password                  = "Password1234!"
    disable_password_authentication = false
  }
  vm2 = {
    name                            = "Backend_VM"
    location                        = "central india"
    resource_group_name             = "himnai-rg"
    nic_name                        = "Backend-nic"
    vm_size                         = "Standard_D2S_v3"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
    storage_disk_name               = "myosdisk2"
    caching                         = "ReadWrite"
    create_option                   = "FromImage"
    managed_disk_type               = "Standard_LRS"
    computer_name                   = "hostname"
    admin_username                  = "testadmin"
    admin_password                  = "Password1234!"
    disable_password_authentication = false
  }
}

