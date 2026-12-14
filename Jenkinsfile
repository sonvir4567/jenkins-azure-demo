
pipeline {
    agent any

    environment {
        RG_NAME       = "rg-jenkins-vm"
        LOCATION      = "East US"
        VNET_NAME     = "vnet-jenkins"
        SUBNET_NAME   = "subnet-jenkins"
        VM_NAME       = "ram-vm01"
        VM_SIZE       = "Standard_B1s"

        TENANT_ID     = "YOUR-TENANT-ID"
        SUBSCRIPTION  = "YOUR-SUBSCRIPTION-ID"
    }

    stages {

        stage('Azure Login') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'azure-sp',
                        usernameVariable: 'CLIENT_ID',
                        passwordVariable: 'CLIENT_SECRET'
                    )
                ]) {
                    powershell '''
                        az login --service-principal `
                          -u $env:CLIENT_ID `
                          -p $env:CLIENT_SECRET `
                          --tenant $env:TENANT_ID

                        az account set --subscription $env:SUBSCRIPTION
                    '''
                }
            }
        }

        stage('Create Resource Group') {
            steps {
                powershell '''
                    az group create `
                      --name $env:RG_NAME `
                      --location "$env:LOCATION"
                '''
            }
        }

        stage('Create VNet and Subnet') {
            steps {
                powershell '''
                    az network vnet create `
                      --resource-group $env:RG_NAME `
                      --name $env:VNET_NAME `
                      --address-prefix 10.0.0.0/16 `
                      --subnet-name $env:SUBNET_NAME `
                      --subnet-prefix 10.0.1.0/24
                '''
            }
        }

        stage('Create Virtual Machine') {
            steps {
                powershell '''
                    az vm create `
                      --resource-group $env:RG_NAME `
                      --name $env:VM_NAME `
                      --location "$env:LOCATION" `
                      --image Ubuntu2204 `
                      --size $env:VM_SIZE `
                      --vnet-name $env:VNET_NAME `
                      --subnet $env:SUBNET_NAME `
                      --admin-username azureuser `
                      --authentication-type ssh `
                      --generate-ssh-keys
                '''
            }
        }

        stage('Verify VM') {
            steps {
                powershell '''
                    az vm show `
                      --resource-group $env:RG_NAME `
                      --name $env:VM_NAME `
                      --show-details `
                      --output table
                '''
            }
        }
    }

    post {
        success {
            echo 'Azure VM created successfully!'
        }

        failure {
            echo 'VM deployment failed. Check Jenkins console output.'
        }
    }
}
