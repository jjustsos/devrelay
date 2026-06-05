@{
    RootModule = 'devrelay.psm1'
    ModuleVersion = '1.0.0'
    GUID = 'a1b2c3d4-e5f6-7890-abcd-ef1234567890'
    Author = 'DevRelay Contributors'
    CompanyName = 'Open Source'
    Description = 'AI-powered development assistant using Groq API - code review, debug, explain, and generate.'
    PowerShellVersion = '5.1'
    FunctionsToExport = @('Invoke-Review','Invoke-Debug','Invoke-Explain','Invoke-Generate','Set-DevRelayKey')
    CmdletsToExport = @()
    VariablesToExport = @()
    AliasesToExport = @()
    PrivateData = @{
        PSData = @{
            Tags = @('AI', 'code-review', 'debugging', 'groq', 'llm', 'developer-tools')
            LicenseUri = 'https://github.com/ihug-001/devrelay/blob/main/LICENSE'
            ProjectUri = 'https://github.com/ihug-001/devrelay'
            ReleaseNotes = 'Initial release: Invoke-Review, Invoke-Debug, Invoke-Explain, Invoke-Generate'
        }
    }
}
