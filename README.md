# SkillExchange Platform

A professional Django-based skill exchange marketplace where users can discover, share, and exchange skills with other professionals.

## Features

- **User Authentication**: Secure registration and login system
- **Skill Management**: Create, edit, and manage skills with image uploads
- **Skill Discovery**: Advanced search and filtering by category, expertise level, and rating
- **Skill Exchange**: Request and manage skill exchanges with other users
- **User Profiles**: Comprehensive profiles with ratings, reviews, and expertise levels
- **Notifications**: Real-time notifications for skill requests and exchanges
- **Rating System**: Rate and review completed exchanges
- **Professional Design**: Modern, corporate aesthetic with navy/teal color scheme

## Technology Stack

- **Backend**: Python Django 4.2
- **Database**: MySQL 8.0+
- **Frontend**: HTML5, CSS3, Bootstrap 5
- **Image Storage**: Cloudinary
- **Authentication**: Django Built-in Auth

## Installation

### Prerequisites

- Python 3.8+
- MySQL 8.0+
- Virtual Environment (recommended)

### Setup Instructions

1. **Clone or Download the Project**
   ```bash
   cd skillexchange
   ```

2. **Create and Activate Virtual Environment**
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. **Install Dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Configure Environment Variables**
   ```bash
   cp .env.example .env
   ```
   Edit `.env` with your configuration:
   - MySQL database credentials
   - Cloudinary API keys
   - Django secret key

5. **Create MySQL Database**
   ```sql
   CREATE DATABASE skillexchange;
   CREATE USER 'skillexchange'@'localhost' IDENTIFIED BY 'your_password';
   GRANT ALL PRIVILEGES ON skillexchange.* TO 'skillexchange'@'localhost';
   FLUSH PRIVILEGES;
   ```

6. **Run Migrations**
   ```bash
   python manage.py makemigrations
   python manage.py migrate
   ```

7. **Create Superuser (Admin)**
   ```bash
   python manage.py createsuperuser
   ```

8. **Collect Static Files**
   ```bash
   python manage.py collectstatic --noinput
   ```

9. **Run Development Server**
   ```bash
   python manage.py runserver
   ```

Visit `http://localhost:8000` to access the application.

## Project Structure

```
skillexchange/
├── skillexchange/          # Project configuration
│   ├── settings.py         # Django settings
│   ├── urls.py             # Main URL configuration
│   ├── wsgi.py             # WSGI configuration
│   └── asgi.py             # ASGI configuration
├── users/                  # User management app
│   ├── models.py           # UserProfile model
│   ├── views.py            # Authentication & profile views
│   ├── urls.py             # User URLs
│   └── admin.py            # Admin configuration
├── skills/                 # Skills management app
│   ├── models.py           # Skill model
│   ├── views.py            # Skill CRUD views
│   ├── urls.py             # Skills URLs
│   └── admin.py            # Admin configuration
├── requests_app/           # Skill exchange requests
│   ├── models.py           # SkillRequest model
│   ├── views.py            # Request management views
│   ├── urls.py             # Request URLs
│   └── admin.py            # Admin configuration
├── notifications/          # Notification system
│   ├── models.py           # Notification model
│   ├── views.py            # Notification views
│   └── admin.py            # Admin configuration
├── templates/              # HTML templates
│   ├── base.html           # Base template
│   ├── home.html           # Home page
│   ├── users/              # User templates
│   ├── skills/             # Skill templates
│   ├── requests_app/       # Request templates
│   └── notifications/      # Notification templates
├── static/                 # Static files
│   └── css/
│       └── style.css       # Professional styling
├── manage.py               # Django management script
└── requirements.txt        # Python dependencies
```

## Key Models

### UserProfile
- Extended Django User model with expertise levels
- Avatar and cover image storage via Cloudinary
- Rating and verification status tracking

### Skill
- Title, description, category, expertise level
- Image upload support
- Status tracking (available, unavailable, archived)
- Rating and view counters

### SkillRequest
- Manages skill exchange requests between users
- Tracks request status and messaging
- Stores ratings and reviews from both parties

### Notification
- Tracks all user notifications
- Multiple notification types (request, accepted, completed, etc.)
- Read status tracking

## Database Schema

The application uses the following main tables:

1. **auth_user** - Django's built-in user table
2. **users_userprofile** - Extended user profiles
3. **skills_skill** - Skills listings
4. **requests_app_skillrequest** - Exchange requests
5. **notifications_notification** - User notifications

## Admin Interface

Access the admin dashboard at `/admin/`:
- Manage users and profiles
- Monitor all skills
- Review and manage skill exchange requests
- View notifications

## Security Features

- CSRF protection on all forms
- Password hashing with Django's built-in system
- SQL injection prevention through ORM
- Secure session management
- Input validation and sanitization

## Deployment

### Production Checklist

1. Set `DEBUG = False` in settings.py
2. Update `ALLOWED_HOSTS` with your domain
3. Use environment variables for sensitive data
4. Configure MySQL with proper backups
5. Set up Gunicorn or uWSGI for WSGI
6. Use Nginx as reverse proxy
7. Enable HTTPS with SSL certificates
8. Configure static file serving
9. Set up log rotation
10. Monitor error tracking

### Deployment Options

- **Heroku**: Add Procfile and runtime.txt
- **AWS**: Use Elastic Beanstalk or EC2
- **DigitalOcean**: Use App Platform or Droplets
- **PythonAnywhere**: Zero-config Python hosting

## Future Enhancements

- [ ] Real-time chat system
- [ ] Video call integration for skill sessions
- [ ] Advanced recommendation engine
- [ ] Mobile app (React Native)
- [ ] Payment integration for premium features
- [ ] API for third-party integrations
- [ ] AI-powered skill matching
- [ ] Gamification system

## Troubleshooting

### Database Connection Error
- Ensure MySQL is running
- Verify database credentials in .env
- Check firewall settings

### Image Upload Issues
- Verify Cloudinary credentials
- Check Cloudinary account quotas
- Ensure image format is supported

### Static Files Not Loading
- Run `python manage.py collectstatic`
- Check `STATIC_URL` and `STATIC_ROOT` settings
- Verify file permissions

## Contributing

1. Create a new branch for features
2. Follow PEP 8 style guidelines
3. Write meaningful commit messages
4. Submit pull requests with detailed descriptions

## License

This project is licensed under the MIT License.

## Support

For issues and questions:
- Check the troubleshooting section
- Review Django documentation
- Contact the development team

---

**Created with ❤️ by the SkillExchange Team**
