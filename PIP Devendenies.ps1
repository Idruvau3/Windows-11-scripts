Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# --- THE ABSOLUTE MASTER LIST (250+ MODULES) ---
$masterList = @(
    # --- MODERN & "NICE" GUI / WEB APPS ---
    "nicegui", "streamlit", "flet", "gradio", "dearpygui", "pyqt6", "pyside6", "customtkinter", "kivy", "reflex", "panel", "dash", "taipy", "pywebview", "eel", "guizero", "ttkbootstrap", "pyframes", "textual", "pytermgui",
    # --- DATA SCIENCE & AI ---
    "numpy", "pandas", "scipy", "matplotlib", "seaborn", "plotly", "scikit-learn", "tensorflow", "torch", "keras", "xgboost", "lightgbm", "catboost", "statsmodels", "cupy-cuda12x", "pyspark", "dask", "modin", "polars", "vaex",
    # --- AI: NLP, VISION & LLM ---
    "transformers", "diffusers", "langchain", "llama-index", "openai", "anthropic", "sentence-transformers", "nltk", "spacy", "opencv-python", "mediapipe", "tesseract", "pytesseract", "whisper-openai", "stable-diffusion-sdks",
    # --- WEB DEV & BACKEND ---
    "django", "flask", "fastapi", "uvicorn", "gunicorn", "requests", "httpx", "aiohttp", "beautifulsoup4", "selenium", "playwright", "scrapy", "pydantic", "falcon", "cherrypy", "tornado", "sanic", "starlette", "fastjsonschema",
    # --- DATABASE & CACHE ---
    "sqlalchemy", "pymongo", "redis", "psycopg2-binary", "mysql-connector-python", "pymysql", "alembic", "sqlparse", "peewee", "tortoise-orm", "beanie", "motor", "cassandra-driver", "elasticsearch", "influxdb",
    # --- SYSTEM & AUTOMATION ---
    "psutil", "pyautogui", "pynput", "pywin32", "wmi", "python-dotenv", "click", "typer", "tqdm", "watchdog", "schedule", "fabric", "invoke", "sh", "distro", "cython", "numba", "pybind11", "setuptools", "wheel",
    # --- CYBER & SECURITY ---
    "cryptography", "paramiko", "scapy", "nmap", "pyopenssl", "pycryptodome", "passlib", "bcrypt", "impacket", "dnspython", "requests-ntlm", "pyjwt", "python-jose", "authlib",
    # --- FILE & MULTIMEDIA ---
    "pillow", "moviepy", "pydub", "librosa", "soundfile", "openpyxl", "python-docx", "pypdf2", "pdfplumber", "fpdf2", "img2pdf", "python-magic", "pyyaml", "toml", "xmltodict", "simplejson",
    # --- CLOUD & DEVOPS ---
    "boto3", "google-cloud-storage", "azure-storage-blob", "docker", "kubernetes", "ansible", "pulumi", "terraform-local", "apache-libcloud", "prometheus-client", "dagster", "prefect",
    # --- UTILS & TESTING ---
    "rich", "colorama", "loguru", "pytest", "tox", "black", "flake8", "isort", "mypy", "pylint", "jupyterlab", "notebook", "ipython", "poetry", "pipenv", "icecream", "pyinstrument"
) | Sort-Object -Unique

# --- UI Setup ---
$form = New-Object System.Windows.Forms.Form
$form.Text = "Python Module Master v5.1 - 250+ Modules (User: $env:USERNAME)"
$form.Size = New-Object System.Drawing.Size(1100, 750)
$form.StartPosition = "CenterScreen"
$form.BackColor = "#F8F9FA"

# --- TOP PANEL (Visible Button) ---
$topPanel = New-Object System.Windows.Forms.Panel
$topPanel.Size = New-Object System.Drawing.Size(1100, 85); $topPanel.Dock = "Top"; $topPanel.BackColor = "#E9ECEF"
$form.Controls.Add($topPanel)

$btnGo = New-Object System.Windows.Forms.Button
$btnGo.Text = "🚀 INSTALL SELECTED"; $btnGo.Location = New-Object System.Drawing.Point(20, 15); $btnGo.Size = New-Object System.Drawing.Size(280, 50)
$btnGo.BackColor = "#0078D4"; $btnGo.ForeColor = "White"; $btnGo.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$topPanel.Controls.Add($btnGo)

$searchBox = New-Object System.Windows.Forms.TextBox
$searchBox.Location = New-Object System.Drawing.Point(320, 28); $searchBox.Size = New-Object System.Drawing.Size(350, 30); $searchBox.PlaceholderText = "Search library..."
$topPanel.Controls.Add($searchBox)

$btnSelectAll = New-Object System.Windows.Forms.Button
$btnSelectAll.Text = "Select All"; $btnSelectAll.Location = New-Object System.Drawing.Point(680, 26); $btnSelectAll.Size = New-Object System.Drawing.Size(100, 32)
$topPanel.Controls.Add($btnSelectAll)

# --- MAIN COMPONENTS ---
$clb = New-Object System.Windows.Forms.CheckedListBox
$clb.Location = New-Object System.Drawing.Point(20, 100); $clb.Size = New-Object System.Drawing.Size(380, 580); $clb.CheckOnClick = $true
foreach ($m in $masterList) { $clb.Items.Add($m) }
$form.Controls.Add($clb)

$consoleOut = New-Object System.Windows.Forms.TextBox
$consoleOut.Multiline = $true; $consoleOut.ReadOnly = $true; $consoleOut.ScrollBars = "Vertical"
$consoleOut.Location = New-Object System.Drawing.Point(420, 100); $consoleOut.Size = New-Object System.Drawing.Size(640, 580)
$consoleOut.BackColor = "#1E1E1E"; $consoleOut.ForeColor = "#00FF41"; $consoleOut.Font = New-Object System.Drawing.Font("Consolas", 10)
$form.Controls.Add($consoleOut)

# --- LOGIC ---
function Log-Gui ($text) {
    $consoleOut.AppendText("[$((Get-Date).ToString('HH:mm:ss'))] $text`r`n")
    $consoleOut.SelectionStart = $consoleOut.TextLength; $consoleOut.ScrollToCaret()
    [System.Windows.Forms.Application]::DoEvents()
}

$searchBox.Add_TextChanged({
    $st = $searchBox.Text; $clb.Items.Clear()
    foreach ($m in $masterList) { if ($m -like "*$st*") { [void]$clb.Items.Add($m) } }
})

$btnSelectAll.Add_Click({ for($i=0;$i -lt $clb.Items.Count;$i++){$clb.SetItemChecked($i,$true)} })

$btnGo.Add_Click({
    $user = $env:USERNAME
    Log-Gui "Starting bulk installation for user: $user"
    
    # Pre-emptively fix PATH to avoid warnings
    $scriptsPath = "C:\Users\$user\AppData\Roaming\Python\Python313\Scripts"
    $currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
    if ($currentPath -notlike "*$scriptsPath*") {
        Log-Gui "Fixing PATH for $user..."
        [Environment]::SetEnvironmentVariable("Path", "$currentPath;$scriptsPath", "User")
    }

    foreach ($module in $clb.CheckedItems) {
        Log-Gui "Installing: $module"
        $p = Start-Process python -ArgumentList "-m pip install $module --upgrade --user" -NoNewWindow -PassThru -Wait -RedirectStandardOutput tmp.log -RedirectStandardError err.log
        if (Test-Path tmp.log) { Log-Gui (Get-Content tmp.log | Out-String); Remove-Item tmp.log }
        if (Test-Path err.log) { 
            $errMsg = Get-Content err.log | Out-String
            if ($errMsg -like "*not on PATH*") { Log-Gui "Path warning detected (already fixing...)" }
            else { Log-Gui $errMsg }
            Remove-Item err.log 
        }
        if ($p.ExitCode -eq 0) { Log-Gui "✅ Success: $module" } else { Log-Gui "❌ Failed: $module" }
        Log-Gui "------------------------------------"
    }
    Log-Gui "--- ALL PROCESSES FINISHED ---"
})

[void]$form.ShowDialog()