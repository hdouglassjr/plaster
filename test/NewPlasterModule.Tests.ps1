BeforeAll {
    $ModuleName = 'NewPlasterModule'
    $ModuleManifestName = "$ModuleName.psd1"
    $ModuleManifestPath = Join-Path $PSScriptRoot "..\$ModuleManifestName" -Resolve
    Import-Module -Name (Join-Path $PSScriptRoot "..\$ModuleName.psm1" -Resolve) -Force
}

Describe 'Module Manifest Tests' {
    Context 'Module manifest exists.' {
        It 'Passes Test-ModuleManifest' {
            Test-ModuleManifest -Path $ModuleManifestPath | Should -Not -BeNullOrEmpty
            $? | Should -Be $true
        }
    }
}
Describe 'Get Categories' {
    It 'Passes Get-MemoryInfo' {
        $outPut = Get-MemoryInfo
        $outPut.HardwareCategory | Should-Be 'Memory'
    }
}

