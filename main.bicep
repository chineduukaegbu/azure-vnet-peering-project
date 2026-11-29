param location string = 'westeurope'

resource chineduVnet 'Microsoft.Network/virtualNetworks@2023-09-01' = {
  name: 'Chinedu-Vnet'
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: ['192.168.9.0/25']
    }
    subnets: [
      {
        name: 'default'
        properties: {
          addressPrefix: '192.168.9.0/25'
        }
      }
    ]
  }
}

resource branchVnet 'Microsoft.Network/virtualNetworks@2023-09-01' = {
  name: 'chinedu-Branch-Vnet'
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: ['172.16.9.0/24']
    }
    subnets: [
      {
        name: 'default'
        properties: {
          addressPrefix: '172.16.9.0/24'
        }
      }
    ]
  }
}

resource linkToBranch 'Microsoft.Network/virtualNetworks/virtualNetworkPeerings@2023-09-01' = {
  parent: chineduVnet
  name: 'Link-to-Branch'
  properties: {
    remoteVirtualNetwork: {
      id: branchVnet.id
    }
    allowVirtualNetworkAccess: true
    allowForwardedTraffic: true
    allowGatewayTransit: false
    useRemoteGateways: false
  }
}

resource linkFromBranch 'Microsoft.Network/virtualNetworks/virtualNetworkPeerings@2023-09-01' = {
  parent: branchVnet
  name: 'Link-from-Branch'
  properties: {
    remoteVirtualNetwork: {
      id: chineduVnet.id
    }
    allowVirtualNetworkAccess: true
    allowForwardedTraffic: true
    allowGatewayTransit: false
    useRemoteGateways: false
  }
}
