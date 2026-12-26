import {
  to = azurerm_resource_group.lab
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab"
}

import {
  to = module.network.azurerm_virtual_network.vnet_hub
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-hub"
}

import {
  to = module.network.azurerm_subnet.snet_shared
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-hub/subnets/snet-shared"
}

import {
  to = module.network.azurerm_subnet.snet_nva
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-hub/subnets/snet-nva"
}

import {
  to = module.network.azurerm_virtual_network.vnet_spoke_dev
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-spoke-dev"
}

import {
  to = module.network.azurerm_subnet.snet_dev
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-spoke-dev/subnets/snet-dev"
}

import {
  to = module.network.azurerm_virtual_network.vnet_spoke_prod
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-spoke-prod"
}

import {
  to = module.network.azurerm_subnet.snet_prod
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-spoke-prod/subnets/snet-prod"
}

import {
  to = module.network.azurerm_virtual_network_peering.hub_to_prod
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-hub/virtualNetworkPeerings/hub-to-prod"
}

import {
  to = module.network.azurerm_virtual_network_peering.hub_to_dev
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-hub/virtualNetworkPeerings/hub-to-dev"
}

import {
  to = module.network.azurerm_virtual_network_peering.dev_to_hub
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-spoke-dev/virtualNetworkPeerings/dev-to-hub"
}

import {
  to = module.network.azurerm_virtual_network_peering.prod_to_hub
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-spoke-prod/virtualNetworkPeerings/prod-to-hub"
}

import {
  to = module.security.azurerm_network_security_group.nsg_hub_nva
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/networkSecurityGroups/nsg-hub-nva"
}

import {
  to = module.security.azurerm_network_security_group.nsg_spoke_dev
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/networkSecurityGroups/nsg-spoke-dev"
}

import {
  to = module.security.azurerm_network_security_group.nsg_spoke_prod
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/networkSecurityGroups/nsg-spoke-prod"
}

import {
  to = module.security.azurerm_subnet_network_security_group_association.snet_nva
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-hub/subnets/snet-nva"
}

import {
  to = module.security.azurerm_subnet_network_security_group_association.snet_dev
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-spoke-dev/subnets/snet-dev"
}

import {
  to = module.security.azurerm_subnet_network_security_group_association.snet_prod
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-spoke-prod/subnets/snet-prod"
}

import {
  to = module.routing.azurerm_route_table.rt_spoke_dev
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/routeTables/rt-spoke-dev"
}

import {
  to = module.routing.azurerm_route.route_to_prod_via_nva
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/routeTables/rt-spoke-dev/routes/route-to-prod-via-nva"
}

import {
  to = module.routing.azurerm_subnet_route_table_association.rt_spoke_dev
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-spoke-dev/subnets/snet-dev"
}

import {
  to = module.routing.azurerm_route_table.rt_spoke_prod
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/routeTables/rt-spoke-prod"
}

import {
  to = module.routing.azurerm_route.route_to_dev_via_nva
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/routeTables/rt-spoke-prod/routes/route-to-dev-via-nva"
}

import {
  to = module.routing.azurerm_subnet_route_table_association.rt_spoke_prod
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/virtualNetworks/vnet-spoke-prod/subnets/snet-prod"
}

import {
  to = module.compute.azurerm_network_interface.vm_hub_nva751
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/networkInterfaces/vm-hub-nva751"
}

import {
  to = module.compute.azurerm_network_interface.vm_spoke_dev140
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/networkInterfaces/vm-spoke-dev140"
}

import {
  to = module.compute.azurerm_network_interface.vm_spoke_prod373
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/networkInterfaces/vm-spoke-prod373"
}

import {
  to = module.compute.azurerm_linux_virtual_machine.vm_hub_nva
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Compute/virtualMachines/vm-hub-nva"
}

import {
  to = module.compute.azurerm_linux_virtual_machine.vm_spoke_dev
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Compute/virtualMachines/vm-spoke-dev"
}

import {
  to = module.compute.azurerm_linux_virtual_machine.vm_spoke_prod
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Compute/virtualMachines/vm-spoke-prod"
}

import {
  to = module.dns.azurerm_private_dns_zone.zone
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/privateDnsZones/prod.enterprise.internal"
}

import {
  to = module.dns.azurerm_private_dns_zone_virtual_network_link.link_dev
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/privateDnsZones/prod.enterprise.internal/virtualNetworkLinks/link-dev"
}

import {
  to = module.dns.azurerm_private_dns_zone_virtual_network_link.link_prod
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/privateDnsZones/prod.enterprise.internal/virtualNetworkLinks/link-prod"
}

import {
  to = module.dns.azurerm_private_dns_a_record.api
  id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-hub-spoke-lab/providers/Microsoft.Network/privateDnsZones/prod.enterprise.internal/A/api"
}
