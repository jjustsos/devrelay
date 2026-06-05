# DevRelay 🚀

**AI-Powered Development Assistant for PowerShell**

DevRelay brings AI into your terminal. Code review, debug errors, explain complex code, and generate new code — all from the command line. Powered by [Groq](https://groq.com)'s ultra-fast LLM API.

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue.svg)](https://github.com/PowerShell/PowerShell)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## ⚡ Features

| Command | What it does |
|---------|-------------|
| `Invoke-Review` | AI code review with scoring, bug detection, and suggestions |
| `Invoke-Debug` | Explain error messages and suggest fixes |
| `Invoke-Explain` | Explain what code does in plain language |
| `Invoke-Generate` | Generate code from natural language description |

---

## 📦 Installation

```powershell
# 1. Clone the repo
git clone https://github.com/ihug-001/devrelay.git
# 2. Import the module
Import-Module .\devrelay\devrelay.psd1
# 3. Set your Groq API key (get free key: https://console.groq.com/keys)
Set-DevRelayKey "gsk_your_key_here"
```

Or set via environment variable:
```powershell
$env:DEVRELAY_GROQ_KEY = "gsk_your_key_here"
```

---

## 🎯 Usage Examples

### Code Review
```powershell
Invoke-Review .\my-script.ps1
```
> Get a detailed review with scoring, bugs, and improvement suggestions.

### Debug Errors
```powershell
Invoke-Debug "TypeError: Cannot read property 'map' of undefined"
```
> Paste any error message and get root cause + fix.

### Explain Code
```powershell
Invoke-Explain .\complex-function.js
```
> Understand unfamiliar code in simple terms.

### Generate Code
```powershell
Invoke-Generate "Python script to batch resize images"
```
> Describe what you need, get working code.

---

## 🔑 API Key

DevRelay uses **Groq** for inference (free tier available).
1. Go to [console.groq.com](https://console.groq.com/keys)
2. Sign up (Google OAuth supported)
3. Create an API key
4. Run `Set-DevRelayKey "your-key"`

---

## 🤖 Why Groq?

- **Fast**: Sub-second inference on LLaMA 3.3 70B
- **Free tier**: Generous daily limits
- **Open models**: No vendor lock-in

---

## 📝 Requirements

- PowerShell 5.1 or later (Windows) / PowerShell Core 7+ (cross-platform)
- Internet connection
- Groq API key (free)

---

## 🤝 Contributing

Pull requests welcome! Areas to improve:
- Add more commands (test generation, refactoring, etc.)
- Support more API backends (OpenAI, Claude, Gemini)
- Cross-platform testing

---

## 📄 License

MIT — use freely, attribution appreciated.

---

*Built with ❤️ by the DevRelay community*
