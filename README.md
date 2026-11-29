# Azure VNet Peering Project

## Project Overview
This project demonstrates how to connect two separate Azure Virtual Networks (VNets) using VNet Peering for secure, private communication between workloads.

I deployed two VNets in the same resource group, peered them, and tested connectivity between virtual machines using their private IP addresses.

## Architecture
- **Resource Group:** abcofcloudtraining-RG
- **VNet 1:** Chinedu-Vnet
    - Address Space: 192.168.9.0/25
    - Subnet Mask: 255.255.255.128
- **VNet 2:** chinedu-Branch-Vnet
    - Address Space: 172.16.9.0/24
- **Peering:**
    - Link-to-Branch (Chinedu-Vnet -> chinedu-Branch-Vnet)
    - Link-from-Branch (chinedu-Branch-Vnet -> Chinedu-Vnet)

## Technologies Used
- Microsoft Azure
- Azure Virtual Network
- VNet Peering
- Azure Virtual Machines
- Bicep (Infrastructure as Code)
- Azure Portal

## Deployment Steps
1. Created Resource Group `abcofcloudtraining-RG`
2. Created `Chinedu-Vnet` with address space 192.168.9.0/25
3. Created `chinedu-Branch-Vnet` with address space 172.16.9.0/24
4. Created VNet Peering `Link-to-Branch` from Chinedu-Vnet to chinedu-Branch-Vnet
5. Created VNet Peering `Link-from-Branch` from chinedu-Branch-Vnet to Chinedu-Vnet
6. Verified peering status shows **Connected** on both sides
7. Tested connectivity using ping and RDP between VMs in both VNets

## Testing
- Ping from VM in Chinedu-Vnet to VM in chinedu-Branch-Vnet: Successful
- RDP connectivity between both VNets: Successful
- Private IPs remained unchanged after peering

## Challenges Faced
**Initial Error:** I initially used 192.169.9.0/25 for the first VNet.
After deployment, I discovered that 192.169.x.x is not a valid private IP range. I had to delete and redeploy using the correct private range 192.168.9.0/25.

**Lesson Learned:** Always verify your IP address range before deployment. Private IP ranges are:
- 10.0.0.0/8
- 172.16.0.0/12
- 192.168.0.0/16

## What I Learned
- How to design non-overlapping address spaces
- How VNet Peering works
- Difference between public and private IP connectivity
- How to troubleshoot Azure networking issues
- How to deploy infrastructure using Bicep

## Project Files
- `main.bicep` - Infrastructure as Code for deployment
- `screenshots/` - Proof of deployment and testing

## Author
**Chinedu Ukaegbu**
Technology Support Officer | Azure Administrator.
GitHub: https://github.com/chineduukaegbu
