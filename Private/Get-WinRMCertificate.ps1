function Get-WinRMCertificate {
    param(
        [Parameter(Mandatory)]
        [string]$DnsName,

        [switch]$UseSelfSignedCertificate
    )

    $cert = Get-ChildItem Cert:\LocalMachine\My |
        Where-Object {
            $_.Subject -match $DnsName -and
            $_.NotAfter -gt (Get-Date) -and
            $_.HasPrivateKey
        } |
        Sort-Object NotAfter -Descending |
        Select-Object -First 1

    if (-not $cert -and $UseSelfSignedCertificate) {
        Write-Verbose "Creating self-signed certificate for $DnsName"
        $cert = New-SelfSignedCertificate `
            -DnsName $DnsName `
            -CertStoreLocation 'Cert:\LocalMachine\My' `
            -KeyUsage DigitalSignature, KeyEncipherment `
            -TextExtension @("2.5.29.37={text}1.3.6.1.5.5.7.3.1")
    }

    if (-not $cert) {
        throw "No valid certificate found for $DnsName"
    }

    return $cert
}
