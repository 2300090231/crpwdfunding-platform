# FundHope - Crowdfunding Platform (Spring Boot + MySQL)

A full-stack crowdfunding platform built with React frontend and Spring Boot backend with MySQL database. Users can create campaigns, make donations, and track fundraising progress.

## 🚀 Features

- **User Authentication**: Secure login/signup with JWT tokens
- **Campaign Management**: Create, edit, and manage fundraising campaigns
- **Donation System**: Make donations with real-time updates
- **User Profiles**: Comprehensive user profiles with social links
- **Dashboard**: Personal dashboard for campaign creators
- **Search & Filter**: Find campaigns by category and keywords
- **Responsive Design**: Mobile-friendly interface
- **Docker Support**: Full containerization for easy deployment

## 🛠️ Tech Stack

### Frontend
- **React 18** - UI framework
- **Vite** - Build tool and dev server
- **Lucide React** - Icon library
- **CSS3** - Styling with modern features

### Backend
- **Spring Boot 3.2** - Java framework
- **Spring Security** - Authentication and authorization
- **Spring Data JPA** - Data persistence
- **MySQL 8.0** - Database
- **JWT** - Token-based authentication
- **Maven** - Build tool

### DevOps
- **Docker** - Containerization
- **Docker Compose** - Multi-container orchestration
- **Nginx** - Reverse proxy and static file serving

## 📁 Project Structure

```
C.FUND/
├── frontend/                 # React frontend application
│   ├── src/
│   │   ├── components/       # Reusable React components
│   │   │   ├── LoginModal.jsx
│   │   │   └── SignupModal.jsx
│   │   ├── services/         # API service layer
│   │   ├── App.jsx          # Main application component
│   │   └── App.css          # Application styles
│   ├── package.json
│   └── vite.config.js
├── backend/                  # Spring Boot backend API
│   ├── src/main/java/com/fundhope/
│   │   ├── entity/          # JPA entities
│   │   │   ├── User.java
│   │   │   ├── Campaign.java
│   │   │   └── Donation.java
│   │   ├── repository/      # JPA repositories
│   │   ├── enums/           # Enumerations
│   │   └── FundHopeApplication.java
│   ├── src/main/resources/
│   │   ├── application.yml  # Configuration
│   │   └── sql/            # Database initialization
│   └── pom.xml             # Maven dependencies
├── docker-compose.yml       # Production Docker setup
├── Dockerfile.frontend      # Frontend container
├── Dockerfile.backend       # Backend container
├── nginx.conf              # Nginx configuration
├── setup-env.bat           # Environment setup (Windows)
└── README.md               # This file
```

## 🚀 Quick Start

### Prerequisites
- Docker Desktop
- Git

### Setup and Run

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd C.FUND
   ```

2. **Setup environment files**
   ```bash
   # On Windows
   .\setup-env.bat
   ```

3. **Start the application**
   ```bash
   docker-compose up --build
   ```

4. **Access the application**
   - Frontend: http://localhost
   - Backend API: http://localhost:8080/api
   - MySQL: localhost:3306

## 🔧 Configuration

### Database Configuration
- **Database**: fundhope
- **Username**: fundhope
- **Password**: fundhope_password
- **Root Password**: root_password

### Environment Variables

**Frontend (.env)**:
```env
VITE_API_URL=http://localhost:8080/api
```

**Backend (application.yml)**:
```yaml
spring:
  datasource:
    url: jdbc:mysql://mysql:3306/fundhope
    username: fundhope
    password: fundhope_password

jwt:
  secret: your-super-secret-jwt-key
  expiration: 604800000
```

## 🗄️ Database Schema

### Users Table
- id, name, email, password, avatar, bio, location, website
- role (USER/ADMIN), is_verified, last_login
- created_at, updated_at

### Campaigns Table
- id, title, description, category (PERSONAL/SOCIAL/BUSINESS)
- goal_amount, raised_amount, image_url, location
- is_featured, status (DRAFT/ACTIVE/COMPLETED/CANCELLED/SUSPENDED)
- start_date, end_date, creator_id
- created_at, updated_at

### Donations Table
- id, amount, message, is_anonymous
- status (PENDING/COMPLETED/FAILED/REFUNDED)
- payment_method, payment_id
- campaign_id, donor_id
- created_at, updated_at

## 🐳 Docker Services

### Production Stack
- **Frontend**: Nginx + React (Port 80)
- **Backend**: Spring Boot API (Port 8080)
- **Database**: MySQL 8.0 (Port 3306)

## 📊 API Endpoints

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `GET /api/auth/me` - Get current user
- `PUT /api/auth/profile` - Update profile

### Campaigns
- `GET /api/campaigns` - Get all campaigns
- `POST /api/campaigns` - Create campaign
- `GET /api/campaigns/{id}` - Get campaign details
- `PUT /api/campaigns/{id}` - Update campaign

### Donations
- `POST /api/donations` - Make donation
- `GET /api/donations/user` - Get user donations
- `GET /api/donations/campaign/{id}` - Get campaign donations

## 🧪 Testing

```bash
# Test API health
curl http://localhost:8080/actuator/health

# Test frontend
curl http://localhost/health
```

## 🚀 Deployment

### Production Deployment

1. **Update environment variables** for production
2. **Use production Docker Compose**:
   ```bash
   docker-compose up --build -d
   ```
3. **Configure SSL/HTTPS** (update nginx.conf)
4. **Set up domain names** and DNS

## 🔒 Security Features

- **Password Hashing**: BCrypt with salt rounds
- **JWT Authentication**: Secure token-based auth
- **Input Validation**: Spring Validation for all inputs
- **SQL Injection Protection**: JPA/Hibernate protection
- **CORS Configuration**: Configured for specific origins
- **Security Headers**: Spring Security configuration

## 📝 Sample Data

The application comes with sample data:
- 3 sample users (including admin)
- 3 sample campaigns
- 4 sample donations

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📝 License

This project is licensed under the MIT License.

## 🆘 Support

For issues or questions:
1. Check the logs: `docker-compose logs`
2. Verify environment variables
3. Ensure all ports are available
4. Check Docker Desktop is running

## 🔄 Updates

- **v2.0.0**: Migrated from Node.js to Spring Boot with MySQL
- **Docker Support**: Complete containerization
- **Production Ready**: Nginx reverse proxy and security features

---

**FundHope** - Empowering dreams through community support! ❤️
