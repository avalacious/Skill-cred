# Quiz Question Creator for Educators

An AI-powered web application that helps educators create quiz questions from PDF documents. Upload a chapter, and the app will automatically generate multiple-choice and true/false questions using advanced AI models.

## 🚀 Features

### Core Functionality
- **PDF Upload & Text Extraction**: Upload PDF chapters and extract clean text using Hugging Face Unstructured toolkit
- **AI-Powered Question Generation**: Generate questions using free Hugging Face models + template fallback
- **Multiple Question Types**: Support for multiple-choice (4 options) and true/false questions
- **Interactive Question Editor**: Review, edit, and customize generated questions
- **Export Options**: Download as PDF or Word documents with answer keys

### Technical Features
- **Modern React Frontend**: Beautiful, responsive UI with Tailwind CSS
- **Node.js/Express Backend**: Robust API with security features
- **File Upload Handling**: Secure PDF processing with validation
- **Rate Limiting**: Protection against abuse
- **Error Handling**: Comprehensive error management and user feedback

## 🛠️ Tech Stack

### Backend
- **Node.js** with Express.js
- **PDF Processing**: Hugging Face Unstructured + pdf-parse
- **AI Integration**: Hugging Face free models + template generation
- **File Export**: jsPDF + docx libraries
- **Security**: Helmet, CORS, Rate limiting

### Frontend
- **React 18** with modern hooks
- **Tailwind CSS** for styling
- **React Dropzone** for file uploads
- **React Hot Toast** for notifications
- **Lucide React** for icons

## 📋 Prerequisites

Before running this application, you need:

1. **Node.js** (v16 or higher)
2. **npm** or **yarn**
3. **API Key** (Optional):
   - Hugging Face API key - [Get it here](https://huggingface.co/settings/tokens) (Free tier available)
   - **Note**: The app works without any API key using template-based generation

## 🚀 Quick Start

### 1. Clone the Repository
```bash
git clone <repository-url>
cd quiz-question-creator
```

### 2. Install Dependencies
```bash
# Install all dependencies (root, server, and client)
npm run install-all
```

### 3. Environment Configuration
```bash
# Copy the example environment file
cp server/env.example server/.env
```

Edit `server/.env` and add your API key (optional):
```env
# Server Configuration
PORT=5000
NODE_ENV=development

# AI API Key (optional - for enhanced features)
HUGGINGFACE_API_KEY=your_huggingface_api_key_here
```

### 4. Start the Application
```bash
# Start both backend and frontend in development mode
npm run dev
```

The application will be available at:
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000

## 📖 Usage Guide

### Step 1: Upload PDF
1. Click "Upload PDF" or drag and drop a PDF file
2. Supported formats: PDF only (max 10MB)
3. The app will extract text using AI-powered tools

### Step 2: Generate Questions
1. Configure question types (Multiple Choice, True/False)
2. Set the number of questions (5-25)
3. Click "Generate Questions" to create AI-powered questions

### Step 3: Edit Questions
1. Review generated questions
2. Edit question text, options, and correct answers
3. Add or remove questions as needed
4. Save your changes

### Step 4: Export
1. Choose export format (PDF or Word)
2. Set a custom title for your quiz
3. Download the file with questions and answer key

## 🔧 API Endpoints

### POST `/api/upload-pdf`
Upload and process a PDF file
- **Body**: FormData with PDF file
- **Response**: Extracted text

### POST `/api/generate-questions`
Generate questions from text
- **Body**: `{ text, questionTypes, numQuestions }`
- **Response**: Array of generated questions

### POST `/api/export-questions`
Export questions to PDF or Word
- **Body**: `{ questions, format, title }`
- **Response**: File buffer for download

### GET `/api/health`
Health check endpoint
- **Response**: Server status

## 🏗️ Project Structure

```
quiz-question-creator/
├── server/                 # Backend Node.js application
│   ├── services/          # Business logic services
│   │   ├── pdfService.js  # PDF processing
│   │   ├── questionService.js # AI question generation
│   │   └── exportService.js   # File export
│   ├── uploads/           # Temporary file storage
│   ├── index.js           # Express server
│   └── package.json       # Backend dependencies
├── client/                # React frontend
│   ├── src/
│   │   ├── components/    # React components
│   │   ├── App.js         # Main app component
│   │   └── index.js       # React entry point
│   └── package.json       # Frontend dependencies
├── package.json           # Root package.json
└── README.md             # This file
```

## 🔒 Security Features

- **File Upload Validation**: Only PDF files, size limits
- **Rate Limiting**: 100 requests per 15 minutes per IP
- **CORS Protection**: Configured for development/production
- **Input Validation**: Server-side validation for all inputs
- **Error Handling**: Comprehensive error management

## 🚀 Deployment

### Development
```bash
npm run dev
```

### Production Build
```bash
# Build the React app
npm run build

# Start production server
cd server
npm start
```

### Environment Variables for Production
```env
NODE_ENV=production
PORT=5000
HUGGINGFACE_API_KEY=your_huggingface_key
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 💰 Cost Information

### Completely Free Solution
- **No API Costs**: The app works without any API keys
- **Template Generation**: Uses intelligent text analysis and templates
- **Optional Enhancement**: Hugging Face API key for better AI-generated questions
- **Hugging Face Free Tier**: 30,000 requests per month (more than enough for educational use)

### How It Works
- **Primary**: Template-based question generation (no API needed)
- **Enhanced**: Hugging Face AI models for better quality (optional)
- **Fallback**: Always works even if API calls fail

## 🆘 Troubleshooting

### Common Issues

**PDF Upload Fails**
- Ensure the PDF is not password-protected
- Check file size (max 10MB)
- Verify the PDF contains selectable text

**Question Generation Fails**
- The app works without any API key using template generation
- If using Hugging Face API, check your key in `.env`
- Verify the extracted text is not empty

**Export Fails**
- Check if questions array is not empty
- Verify file permissions in uploads directory
- Ensure proper format selection

### Getting Help

If you encounter issues:
1. Check the browser console for errors
2. Review server logs in the terminal
3. Verify all environment variables are set
4. Ensure all dependencies are installed

## 🎯 Future Enhancements

- [ ] Support for more question types (essay, matching)
- [ ] Question difficulty levels
- [ ] Bulk question import/export
- [ ] User authentication and question history
- [ ] Integration with LMS platforms
- [ ] Question bank management
- [ ] Collaborative editing features

---

**Built with ❤️ for educators worldwide**
