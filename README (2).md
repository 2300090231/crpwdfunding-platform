# FundHope - Crowdfunding Platform

A modern, full-stack crowdfunding platform built with React and Express.js. FundHope allows users to create campaigns, donate to causes they care about, and track their impact.

## 🚀 Features

### Frontend (React + Vite)
- **Modern UI**: Clean, responsive design optimized for desktop
- **Campaign Discovery**: Browse and search campaigns by category
- **User Authentication**: Secure login/registration system
- **Campaign Management**: Create and manage crowdfunding campaigns
- **Donation System**: Support campaigns with secure donations
- **Real-time Updates**: Live campaign progress and statistics
- **Dashboard**: Personal dashboard for campaign creators

### Backend (Express.js + MongoDB)
- **RESTful API**: Comprehensive API endpoints for all features
- **User Management**: Registration, authentication, profile management
- **Campaign CRUD**: Full campaign lifecycle management
- **Donation Processing**: Secure donation handling with payment integration
- **Database**: MongoDB with Mongoose ODM
- **Security**: JWT authentication, rate limiting, input validation
- **Admin Panel**: User and campaign administration

## 🛠️ Tech Stack

### Frontend
- **React 18** - Modern React with hooks
- **Vite** - Fast build tool and dev server
- **Lucide React** - Beautiful icon library
- **CSS3** - Custom styling with desktop-first approach

### Backend
- **Node.js** - JavaScript runtime
- **Express.js** - Web framework
- **MongoDB** - NoSQL database
- **Mongoose** - MongoDB object modeling
- **JWT** - JSON Web Token authentication
- **bcryptjs** - Password hashing
- **Express Validator** - Input validation
- **Helmet** - Security middleware
- **CORS** - Cross-origin resource sharing

## 📦 Installation & Setup

### Prerequisites
- Node.js (v16 or higher)
- MongoDB (local installation or MongoDB Atlas)
- npm or yarn

### Backend Setup

1. **Navigate to backend directory**
   ```bash
   cd backend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp env.example .env
   ```
   
   Edit `.env` file with your configuration:
   ```env
   MONGODB_URI=mongodb://localhost:27017/fundhope
   JWT_SECRET=your-super-secret-jwt-key
   PORT=5000
   NODE_ENV=development
   ```

4. **Start MongoDB**
   - Local: Ensure MongoDB is running on your system
   - Atlas: Use your MongoDB Atlas connection string

5. **Seed the database (optional)**
   ```bash
   npm run seed
   ```

6. **Start the backend server**
   ```bash
   npm run dev
   ```

   The backend will be available at `http://localhost:5000`

### Frontend Setup

1. **Navigate to project root**
   ```bash
   cd ..
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp env.example .env
   ```
   
   Edit `.env` file:
   ```env
   VITE_API_URL=http://localhost:5000/api
   VITE_APP_NAME=FundHope
   VITE_APP_VERSION=1.0.0
   ```

4. **Start the frontend development server**
   ```bash
   npm run dev
   ```

   The frontend will be available at `http://localhost:5173`

## 🎯 Quick Start

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd fundhope
   ```

2. **Set up backend**
   ```bash
   cd backend
   npm install
   cp env.example .env
   npm run seed
   npm run dev
   ```

3. **Set up frontend** (in a new terminal)
   ```bash
   cd ..
   npm install
   cp env.example .env
   npm run dev
   ```

4. **Access the application**
   - Frontend: http://localhost:5173
   - Backend API: http://localhost:5000/api
   - Health Check: http://localhost:5000/api/health

## 👥 Sample Accounts

The seeded database includes these test accounts:

- **Admin**: admin@fundhope.com / admin123
- **User**: john@example.com / password123
- **User**: sarah@example.com / password123
- **User**: mike@example.com / password123

## 📚 API Documentation

### Authentication Endpoints
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - User login
- `GET /api/auth/me` - Get current user profile
- `PUT /api/auth/profile` - Update user profile
- `POST /api/auth/logout` - Logout user

### Campaign Endpoints
- `GET /api/campaigns` - Get all campaigns (with filtering)
- `GET /api/campaigns/featured` - Get featured campaigns
- `GET /api/campaigns/:id` - Get single campaign
- `POST /api/campaigns` - Create new campaign
- `PUT /api/campaigns/:id` - Update campaign
- `DELETE /api/campaigns/:id` - Delete campaign
- `POST /api/campaigns/:id/launch` - Launch campaign

### Donation Endpoints
- `POST /api/donations` - Create new donation
- `GET /api/donations/campaign/:campaignId` - Get campaign donations
- `GET /api/donations/user` - Get user's donations
- `POST /api/donations/:id/refund` - Request refund

### User Endpoints
- `GET /api/users/:id` - Get user profile
- `GET /api/users/:id/campaigns` - Get user's campaigns
- `GET /api/users/:id/donations` - Get user's donations

## 🎨 Design Features

### Desktop-First CSS
- Optimized for desktop viewing experience
- Responsive design that scales down to mobile
- No mobile-first approach - clean desktop layout
- Fixed right-side gap issues

### Modern UI Components
- Clean, professional design
- Smooth animations and transitions
- Intuitive user interface
- Accessible color schemes

## 🔒 Security Features

- **JWT Authentication**: Secure token-based authentication
- **Password Hashing**: bcryptjs for secure password storage
- **Rate Limiting**: Prevent abuse with request rate limiting
- **Input Validation**: Comprehensive input validation and sanitization
- **CORS**: Cross-origin resource sharing configuration
- **Helmet**: Security headers for Express.js
- **Error Handling**: Centralized error handling and logging

## 📁 Project Structure

```
fundhope/
├── backend/                 # Backend API
│   ├── models/             # Database models
│   ├── routes/             # API route handlers
│   ├── middleware/         # Custom middleware
│   ├── scripts/           # Database seeding scripts
│   ├── server.js          # Main server file
│   └── package.json       # Backend dependencies
├── src/                    # Frontend React app
│   ├── components/        # React components
│   ├── services/          # API service layer
│   ├── App.jsx           # Main App component
│   ├── App.css           # Main stylesheet
│   └── main.jsx          # React entry point
├── public/                # Static assets
├── package.json          # Frontend dependencies
└── README.md             # This file
```

## 🚀 Deployment

### Backend Deployment
1. Set up MongoDB Atlas or cloud MongoDB instance
2. Configure environment variables for production
3. Deploy to platforms like Heroku, Railway, or DigitalOcean
4. Set up SSL/HTTPS

### Frontend Deployment
1. Build the production bundle: `npm run build`
2. Deploy to platforms like Vercel, Netlify, or AWS S3
3. Configure environment variables
4. Set up custom domain

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Make your changes
4. Add tests if applicable
5. Commit your changes: `git commit -m 'Add feature'`
6. Push to the branch: `git push origin feature-name`
7. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

If you encounter any issues or have questions:

1. Check the API health endpoint: `http://localhost:5000/api/health`
2. Verify MongoDB connection
3. Check environment variables
4. Review the console for error messages
5. Create an issue in the repository

## 🎉 Acknowledgments

- Built with modern web technologies
- Inspired by popular crowdfunding platforms
- Designed for scalability and maintainability
- Open source and community-driven

---

**FundHope** - Empowering dreams through community support 💝