
pipeline {
    agent any

    environment {
        RG_NAME      = "rg-jenkins-demo"
        LOCATION     = "East US"
        VNET_NAME    = "vnet-jenkins-demo"
        VNET_ADDRESS = "10.0.0.0/16"
        SUBNET_NAME = "subnet-web"
        SUBNET_ADDRESS = "10.0.1.0/24"
    }

    stages {

        stage('Create VNet and Subnet') {
            steps {

                withCredentials([
                    string(credentialsId: 'azure-client-id', variable: 'CLIENT_ID'),
                    string(credentialsId: 'azure-tenant-id', variable: 'TENANT_ID'),
                    string(credentialsId: 'azure-client-secret', variable: 'CLIENT_SECRET')
                ]) {

                    powershell '''

                        # Azure Login
                        $password = ConvertTo-SecureString $env:CLIENT_SECRET -AsPlainText -Force

                        $credential = New-Object System.Management.Automation.PSCredential(
                            $env:CLIENT_ID, $password
                        )

                        Connect-AzAccount -ServicePrincipal `
                            -Tenant $env:TENANT_ID `
                            -Credential $credential

                        # Create Subnet Configuration
                        $subnet = New-AzVirtualNetworkSubnetConfig `
                            -Name $env:SUBNET_NAME `
                            -AddressPrefix $env:SUBNET_ADDRESS

                        # Create VNet with Subnet
                        New-AzVirtualNetwork `
                            -Name $env:VNET_NAME `
                            -ResourceGroupName $env:RG_NAME `
                            -Location $env:LOCATION `
                            -AddressPrefix $env:VNET_ADDRESS `
                            -Subnet $subnet

                        # Verify VNet and Subnet
                        Get-AzVirtualNetwork `
                            -Name $env:VNET_NAME `
                            -ResourceGroupName $env:RG_NAME |
                            Format-List Name, Location, AddressSpace

                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'VNet and Subnet Created Successfully!'
        }

        failure {
            echo 'VNet Deployment Failed!'
        }
    }
}
