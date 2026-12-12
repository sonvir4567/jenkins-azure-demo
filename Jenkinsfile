
pipeline {
    agent any

    environment {
        RG_NAME = "rg-jenkins-demo"
        LOCATION = "East US"
    }

    stages {

        stage('Azure Login') {
            steps {
                withCredentials([
                    string(credentialsId: 'azure-client-id', variable: 'CLIENT_ID'),
                    string(credentialsId: 'azure-tenant-id', variable: 'TENANT_ID'),
                    string(credentialsId: 'azure-client-secret', variable: 'CLIENT_SECRET')
                ]) {
                    powershell '''
                        $password = ConvertTo-SecureString $env:CLIENT_SECRET -AsPlainText -Force

                        $credential = New-Object System.Management.Automation.PSCredential(
                            $env:CLIENT_ID, $password
                        )

                        Connect-AzAccount -ServicePrincipal `
                            -Tenant $env:TENANT_ID `
                            -Credential $credential
                    '''
                }
            }
        }

        stage('Create Resource Group') {
            steps {
                powershell '''
                    New-AzResourceGroup `
                        -Name $env:RG_NAME `
                        -Location $env:LOCATION
                '''
            }
        }

        stage('Verify Resource Group') {
            steps {
                powershell '''
                    Get-AzResourceGroup -Name $env:RG_NAME |
                    Format-Table ResourceGroupName, Location, ProvisioningState
                '''
            }
        }
    }

    post {
        success {
            echo 'Azure Resource Group Created Successfully!'
        }

        failure {
            echo 'Pipeline Failed!'
        }
    }
}
