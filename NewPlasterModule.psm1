# Implement your module commands in this script.
function Get-MemoryInfo {
    [CmdletBinding()]
    param()

    $outPutObj = @{
        'ComputerName'     = ''
        'HardwareCategory' = 'Memory'
        'Info'             = $null
    }
    $outPutObj
}
function Get-StorageInfo {
    [CmdletBinding()]
    param()
    $outPutObj = @{
        'ComputerName'     = ''
        'HardwareCategory' = 'Storage'
        'Info'             = $null
    }
    $outPutObj
}

function Get-ProcessorInfo {
    [CmdletBinding()]
    param()
    $outPutObj = @{
        'ComputerName'     = ''
        'HardwareCategory' = 'Processor'
        'Info'             = $null
    }
    $outPutObj
}
# Export only the functions using PowerShell standard verb-noun naming.
# Be sure to list each exported functions in the FunctionsToExport field of the module manifest file.
# This improves performance of command discovery in PowerShell.
Export-ModuleMember -Function Get-MemoryInfo
