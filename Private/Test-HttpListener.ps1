function Test-HttpsListener {
    param(
        [Parameter(Mandatory)]
        [string]$Thumbprint
    )

    $listeners = winrm enumerate winrm/config/Listener

    return ($listeners -match 'Transport = HTTPS' -and
            $listeners -match $Thumbprint)
}
