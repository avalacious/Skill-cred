# Manual Setup Guide (No PowerShell Scripts)

If you're getting "scripts are disabled" errors, follow this manual setup guide instead.

## 🚀 Quick Setup (No Scripts Required)

### Step 1: Check Node.js
Open Command Prompt and run:
```bash
node --version
```
If you see a version number (v16 or higher), you're good! If not, download from https://nodejs.org/

### Step 2: Install Dependencies
Run these commands one by one:

```bash
# Install root dependencies
npm install

# Install server dependencies
cd server
npm install
cd ..

# Install client dependencies
cd client
npm install
cd ..
```

### Step 3: Create Environment File
```bash
# Copy the example environment file
copy server\env.example server\.env
```

### Step 4: Create Uploads Directory
```bash
# Create the uploads folder
mkdir server\uploads
```

### Step 5: Start the Application
```bash
# Start both frontend and backend
npm run dev
```

## 🎯 Alternative: Use the Simple Batch File

If you prefer, use the `run-app.bat` file I created:

1. **Double-click** `run-app.bat` in File Explorer
2. Or **right-click** → "Run as administrator"

## 🌐 Access the Application

Once running, open your browser to:
- **Frontend**: http://localhost:3000
- **Backend**: http://localhost:5000

## 🔧 Troubleshooting

### If you get "scripts are disabled":
- Use the manual commands above
- Or use the `run-app.bat` file
- Or run PowerShell as Administrator and type: `Set-ExecutionPolicy RemoteSigned`

### If npm commands fail:
- Make sure Node.js is installed
- Try running Command Prompt as Administrator
- Check your internet connection

### If the app doesn't start:
- Check if ports 3000 and 5000 are available
- Make sure all dependencies are installed
- Check the console for error messages

## ✅ Success!

Once the app is running, you can:
1. Upload a PDF file
2. Generate quiz questions (works without any API keys!)
3. Edit and customize questions
4. Export as PDF or Word document

**No API keys required** - the app works completely free using template-based generation!

