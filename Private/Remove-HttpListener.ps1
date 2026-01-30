function Remove-HttpListener {

    $httpListeners = winrm enumerate winrm/config/Listener |
        Select-String 'Transport = HTTP'

    if ($httpListeners) {
        Write-Verbose "Removing HTTP WinRM listeners"
        winrm delete winrm/config/Listener?Address=*+Transport=HTTP
    }
    else {
        Write-Verbose "No HTTP WinRM listeners found"
    }
}
