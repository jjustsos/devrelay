# DevRelay - AI-Powered Development Assistant
# An open-source PowerShell module that uses Groq's API for code review,
# debugging help, code explanation, and code generation.

$script:GroqKey = $env:DEVRELAY_GROQ_KEY

function Set-DevRelayKey {
    param([string]$ApiKey)
    $script:GroqKey = $ApiKey
    $env:DEVRELAY_GROQ_KEY = $ApiKey
    Write-Host "[DevRelay] API key set." -ForegroundColor Green
}

function _CallGroq {
    param([string]$SystemPrompt, [string]$UserPrompt, [int]$MaxTokens = 2000)
    
    if (-not $script:GroqKey) {
        throw "No API key. Set it with: Set-DevRelayKey 'your-groq-key' or set DEVRELAY_GROQ_KEY env var.`nGet a free key at: https://console.groq.com/keys"
    }
    
    $body = @{
        model = "llama-3.3-70b-versatile"
        messages = @(
            @{ role = "system"; content = $SystemPrompt }
            @{ role = "user"; content = $UserPrompt }
        )
        max_tokens = $MaxTokens
        temperature = 0.3
    } | ConvertTo-Json -Depth 4

    try {
        $response = Invoke-RestMethod -Uri "https://api.groq.com/openai/v1/chat/completions" `
            -Method Post `
            -Headers @{ 
                "Authorization" = "Bearer $script:GroqKey"
                "Content-Type" = "application/json"
            } `
            -Body $body `
            -TimeoutSec 60
        return $response.choices[0].message.content
    } catch {
        throw "Groq API error: $($_.Exception.Message)"
    }
}

<#
.SYNOPSIS
    AI code review - analyzes a file and suggests improvements.
.DESCRIPTION
    Reads a source file and provides a detailed code review with suggestions.
.PARAMETER Path
    Path to the file to review.
.EXAMPLE
    Invoke-Review .\my-script.ps1
#>
function Invoke-Review {
    param([Parameter(Mandatory=$true)][string]$Path)
    
    Write-Host "`n[DevRelay] Reviewing: $Path" -ForegroundColor Cyan
    $code = Get-Content $Path -Raw
    
    if ($code.Length -gt 15000) {
        Write-Host "  Truncating large file to first 15000 chars..." -ForegroundColor Yellow
        $code = $code.Substring(0, 15000)
    }
    
    $result = _CallGroq -SystemPrompt @"
You are an expert code reviewer. Analyze the code and provide:
1. **Overall Score** (1-10)
2. **Bugs/Risks** found
3. **Improvement Suggestions** (with code examples)
4. **What's Good** (positive feedback)
Be concise and actionable. Use Markdown format.
"@ -UserPrompt "Review this code:`n`n$code"
    
    Write-Host $result
}

<#
.SYNOPSIS
    AI debug helper - explains errors and suggests fixes.
.DESCRIPTION
    Paste an error message and get AI-powered debugging help.
.PARAMETER Error
    The error message or description.
.EXAMPLE
    Invoke-Debug "TypeError: cannot read property 'map' of undefined"
#>
function Invoke-Debug {
    param([Parameter(Mandatory=$true)][string]$Error)
    
    Write-Host "`n[DevRelay] Debugging..." -ForegroundColor Cyan
    $context = if (Test-Path ".\*.log") { Get-Content ".\*.log" -Tail 20 | Out-String } else { "" }
    
    $result = _CallGroq -SystemPrompt @"
You are an expert debugger. For the given error:
1. **Root Cause** - explain what this error means
2. **Likely Fix** - the most probable solution with code
3. **Prevention** - how to avoid this in future
Be concise. Use Markdown.
"@ -UserPrompt "Error: $Error`n`nRecent logs:`n$context"
    
    Write-Host $result
}

<#
.SYNOPSIS
    AI code explainer - explains what code does in plain language.
.DESCRIPTION
    Reads a file and explains its logic in simple terms.
.PARAMETER Path
    Path to the file to explain.
.EXAMPLE
    Invoke-Explain .\complex-function.js
#>
function Invoke-Explain {
    param([Parameter(Mandatory=$true)][string]$Path)
    
    Write-Host "`n[DevRelay] Explaining: $Path" -ForegroundColor Cyan
    $code = Get-Content $Path -Raw
    
    if ($code.Length -gt 8000) {
        $code = $code.Substring(0, 8000)
    }
    
    $result = _CallGroq -SystemPrompt @"
You are a patient coding teacher. Explain this code:
1. **What it does** (one sentence summary)
2. **How it works** (step by step)
3. **Key concepts** used
Be clear and beginner-friendly. Use Markdown.
"@ -UserPrompt "Explain this code:`n`n$code"
    
    Write-Host $result
}

<#
.SYNOPSIS
    AI code generator - generates code from a description.
.DESCRIPTION
    Describe what you want and get generated code.
.PARAMETER Prompt
    Description of the code to generate.
.PARAMETER Language
    Target language (default: auto-detect).
.EXAMPLE
    Invoke-Generate "A Python script that downloads all images from a webpage"
#>
function Invoke-Generate {
    param(
        [Parameter(Mandatory=$true)][string]$Prompt,
        [string]$Language = ""
    )
    
    Write-Host "`n[DevRelay] Generating code..." -ForegroundColor Cyan
    $langHint = if ($Language) { "Write ONLY in $Language." } else { "Detect the best language. Return ONLY code with brief comments." }
    
    $result = _CallGroq -SystemPrompt @"
You are an expert programmer. Generate clean, working code based on the description.
$langHint
Include necessary imports. Use best practices.
"@ -UserPrompt $Prompt -MaxTokens 3000
    
    Write-Host $result
}

Write-Host "`n[DevRelay] Module loaded!" -ForegroundColor Green
Write-Host "  Commands: Invoke-Review | Invoke-Debug | Invoke-Explain | Invoke-Generate" -ForegroundColor Yellow
Write-Host "  First run: Set-DevRelayKey 'your-groq-api-key'`n" -ForegroundColor Yellow
