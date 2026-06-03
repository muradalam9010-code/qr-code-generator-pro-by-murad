# QR Code Generator Pro - Premium Full-Stack Application

A professional, feature-rich QR code generator built with modern web technologies. Generate, customize, and manage QR codes with an intuitive interface and robust backend.

## 🌟 Features

### Core Features
- ✨ **One-Click QR Generation** - Create professional QR codes instantly
- 🎨 **Customization** - Adjust colors, size, and error correction levels
- 📥 **Multiple Export Formats** - PNG and SVG downloads
- 📊 **Batch Processing** - Generate 100+ QR codes at once
- 💾 **QR Code History** - Store and manage all generated codes
- 🔍 **Search & Filter** - Find QR codes by content or notes
- 📈 **Analytics** - Track usage and popular codes
- 🎵 **Sound Effects** - Audio feedback with volume control
- 🌓 **Dark/Light Mode** - Beautiful theme switching
- 📱 **Fully Responsive** - Works seamlessly on all devices

### Advanced Features
- 🗄️ **Database Integration** - SQLite/PostgreSQL persistence
- 📊 **Statistics Dashboard** - View usage patterns
- 📥 **CSV Export** - Export history to spreadsheet
- 🔗 **REST API** - Complete API for integrations
- 🔐 **Secure** - Input validation and security headers
- ⚡ **Fast** - Optimized QR generation and caching
- 🚀 **Production Ready** - Docker, Nginx, and deployment configurations

## 🛠️ Technology Stack

### Frontend
- **HTML5** - Semantic markup
- **CSS3** - Modern styling with CSS Grid & Flexbox
- **JavaScript ES6+** - Modern JavaScript
- **No Framework** - Pure vanilla JS (lightweight & fast)

### Backend
- **Python 3.11** - Latest Python version
- **Flask** - Lightweight web framework
- **SQLAlchemy** - ORM for database operations
- **qrcode** - High-quality QR code generation
- **Gunicorn** - Production WSGI server

### Database
- **SQLite** - Default for development
- **PostgreSQL** - Optional for production

### Deployment
- **Docker** - Container orchestration
- **Docker Compose** - Multi-container setup
- **Nginx** - High-performance web server
- **Let's Encrypt** - Free SSL certificates

## 📋 Prerequisites

- Python 3.8+
- pip or conda
- Modern web browser
- Optional: Docker & Docker Compose
- Optional: PostgreSQL (for production)

## 🚀 Quick Start

### 1. Setup (Windows)
```bash
# Just double-click
startup.bat
```

### 1. Setup (macOS/Linux)
```bash
# Make executable and run
chmod +x startup.sh
./startup.sh
```

### 2. Start Backend
```bash
cd backend
source venv/bin/activate  # venv\Scripts\activate on Windows
python app.py
```

Backend runs on: **http://20.20.20.1:5000**

### 3. Start Frontend
```bash
cd frontend
python -m http.server 8000
```

Frontend runs on: **http://20.20.20.1:8000**

### 4. Open Browser
Visit: **http://20.20.20.1:8000**

## 🐳 Docker Deployment

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

Access at: **http://20.20.20.1**

## 📁 Project Structure

```
new qr code generator/
├── frontend/
│   ├── index.html          # Main user interface
│   ├── styles.css          # Professional styling (3000+ lines)
│   ├── app.js              # Frontend logic (900+ lines)
│   └── README.md           # Frontend documentation
│
├── backend/
│   ├── app.py              # Flask API (600+ lines)
│   ├── Config.py           # Configuration management
│   ├── requirements.txt     # Python dependencies
│   └── README.md           # Backend documentation
│
├── database/
│   ├── init_db.py          # Database initialization
│   ├── schema.sql          # Database schema
│   └── README.md           # Database documentation
│
├── docs/
│   ├── README.md           # Complete guide
│   ├── API.md              # API reference
│   ├── DEPLOYMENT.md       # Deployment guide
│   └── ARCHITECTURE.md     # Architecture docs
│
├── .env.example            # Environment template
├── Dockerfile              # Container configuration
├── docker-compose.yml      # Multi-container setup
├── nginx.conf              # Web server configuration
├── startup.sh              # Linux/Mac startup
├── startup.bat             # Windows startup
└── .gitignore              # Git ignore rules
```

## ⚙️ Configuration

### Edit `.env` for:
- Database URL
- Debug mode
- Secret key
- CORS origins
- Feature toggles

```bash
cp .env.example .env
# Edit .env with your settings
```

## 🧪 Testing

```bash
cd backend

# Run all tests
pytest

# Run with coverage
pytest --cov=.

# Run specific test
pytest tests/test_qr.py
```

## 📚 Documentation

- [Complete Setup Guide](docs/README.md)
- [API Reference](docs/API.md)
- [Deployment Guide](docs/DEPLOYMENT.md)
- [Architecture Overview](docs/ARCHITECTURE.md)

## 🔌 API Endpoints

### Health Check
```
GET /api/health
```

### Generate QR Code
```
POST /api/generate
{
    "data": "string",
    "size": 300,
    "error_correction": "M",
    "dark_color": "#000000",
    "light_color": "#ffffff"
}
```

### Get History
```
GET /api/history?page=1&limit=50
```

### Get Statistics
```
GET /api/stats
```

See [API.md](docs/API.md) for complete documentation.

## 🌐 Deployment Options

### Local Development
```bash
startup.bat  # Windows
./startup.sh # macOS/Linux
```

### Docker
```bash
docker-compose up
```

### Cloud Platforms
- **Heroku** - See [DEPLOYMENT.md](docs/DEPLOYMENT.md#heroku)
- **AWS** - See [DEPLOYMENT.md](docs/DEPLOYMENT.md#aws)
- **Google Cloud** - See [DEPLOYMENT.md](docs/DEPLOYMENT.md#google-cloud)
- **Azure** - See [DEPLOYMENT.md](docs/DEPLOYMENT.md#azure)
- **DigitalOcean** - See [DEPLOYMENT.md](docs/DEPLOYMENT.md#digitalocean)

## 🔒 Security Features

- ✅ CORS configuration
- ✅ Input validation
- ✅ SQL injection prevention
- ✅ XSS protection
- ✅ CSRF tokens
- ✅ Secure session cookies
- ✅ HTTPS ready
- ✅ Security headers

## 📊 Performance

- Optimized QR code generation (< 100ms)
- Database query optimization with indexes
- Gzip compression
- CSS/JS minification support
- Client-side caching
- Lazy loading

## 🎨 Customization

### Colors
Edit CSS variables in `frontend/styles.css`:
```css
:root {
    --primary-color: #6366f1;
    --success-color: #10b981;
    --danger-color: #ef4444;
}
```

### Themes
Add custom themes in `frontend/app.js`

### Sound Effects
Configure audio in `SoundManager` class

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Find what's using port 5000
lsof -i :5000  # macOS/Linux
netstat -ano | findstr :5000  # Windows

# Use different port
python app.py --port 5001
```

### Database Errors
```bash
# Reinitialize database
rm qr_code_generator.db
python database/init_db.py
```

### CORS Issues
Update `CORS_ORIGINS` in `backend/Config.py`

## 📞 Support

- 📖 [Full Documentation](docs/README.md)
- 🐛 [Report Issues](https://github.com/yourusername/qr-generator/issues)
- 💬 [Discussions](https://github.com/yourusername/qr-generator/discussions)

## 📝 License

MIT License - Free for personal and commercial use

See [LICENSE](LICENSE) for details

## 🤝 Contributing

Contributions are welcome! Please:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📊 Version History

### v2.0 (Current)
- ✨ Complete rewrite with modern stack
- 🎨 Professional UI/UX
- 🗄️ Database integration
- 🚀 Production ready
- 📱 Fully responsive

### v1.0
- Basic QR code generation
- Download functionality

## 👨‍💻 Author

**Your Name**
- Website: [yourwebsite.com](https://yourwebsite.com)
- Email: your.email@example.com
- GitHub: [@yourusername](https://github.com/yourusername)

## ⭐ Give a Star!

If you find this project useful, please give it a ⭐ on GitHub!

---

**Last Updated:** 2024
**Version:** 2.0
**Status:** ✅ Production Ready
