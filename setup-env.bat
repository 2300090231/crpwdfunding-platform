@echo off
REM FundHope Environment Setup Script for Windows (Spring Boot + MySQL)
echo 🚀 Setting up FundHope environment files...

REM Create frontend .env file
(
echo # Frontend Environment Variables
echo VITE_API_URL=http://localhost:8080/api
) > frontend\.env

echo ✅ Environment files created successfully!
echo.
echo 📝 Next steps:
echo 1. Make sure you have Docker Desktop running
echo 2. Run 'docker-compose up --build' to start the application
echo.
echo 🔧 Services:
echo - Frontend: http://localhost
echo - Backend API: http://localhost:8080/api
echo - MySQL: localhost:3306
echo.
echo 🗄️ Database:
echo - Database: fundhope
echo - Username: fundhope
echo - Password: fundhope_password
echo - Root Password: root_password

pause
