function Enable-SecureWinRM {
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [string]$DnsName = $env:COMPUTERNAME,

        [switch]$UseSelfSignedCertificate = $true
    )

    if ($PSCmdlet.ShouldProcess("WinRM on $env:COMPUTERNAME", "Enable secure HTTPS-only configuration")) {

        Write-Verbose "Enabling WinRM service"
        winrm quickconfig -q

        Write-Verbose "Disabling unencrypted traffic and weak authentication"
        winrm set winrm/config/service '@{AllowUnencrypted="false"}'
        winrm set winrm/config/service/Auth '@{Basic="false"; Kerberos="true"; Certificate="true"}'

        Remove-HttpListener

        $cert = Get-WinRMCertificate -DnsName $DnsName -UseSelfSigned:$UseSelfSignedCertificate

        if (-not (Test-HttpsListener -Thumbprint $cert.Thumbprint)) {
            Write-Verbose "Creating HTTPS WinRM listener"
            winrm create winrm/config/Listener?Address=*+Transport=HTTPS `
                "@{Enabled='true'; CertificateThumbprint='$($cert.Thumbprint)'}"
        }
        else {
            Write-Verbose "HTTPS listener already present"
        }

        Write-Verbose "Secure WinRM configuration complete"
    }
}
