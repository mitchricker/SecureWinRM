@{
    RootModule        = 'SecureWinRM.psm1'
    ModuleVersion     = '0.1.0'
    GUID              = 'd7e4b6c2-9a3c-4d6a-9e63-8b7f3d6f9a11'
    Author            = 'Mitch Ricker'
    CompanyName       = 'Automating.Systems'
    Description       = 'Opinionated WinRM hardening module enforcing HTTPS and strong authentication.'
    PowerShellVersion = '5.1'

    FunctionsToExport = @(
        'Enable-SecureWinRM'
    )

    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()

    PrivateData = @{
        PSData = @{
            Tags       = @('WinRM', 'Security', 'Hardening', 'ActiveDirectory')
            LicenseUri = 'https://opensource.org/licenses/MIT'
            ProjectUri = 'https://github.com/mitchricker/SecureWinRM'
        }
    }
}