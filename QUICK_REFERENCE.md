# SkillExchange Quick Reference Guide

## 🚀 Getting Started (5 Minutes)

### Step 1: Prerequisites Check
```bash
python --version  # Should be 3.8+
mysql --version   # Should be 8.0+
```

### Step 2: Install & Setup
```bash
# Navigate to project
cd /vercel/share/v0-project

# Install dependencies
pip install -r requirements.txt

# Configure environment
cp .env.example .env
# Edit .env with your database info

# Create database
mysql -u root -p
> CREATE DATABASE skillexchange;

# Run migrations
python manage.py migrate

# Create admin user
python manage.py createsuperuser

# Start server
python manage.py runserver
```

### Step 3: Access Application
- **Website**: http://localhost:8000
- **Admin**: http://localhost:8000/admin/
- **Default User**: Create via registration form

## 📊 Key URLs

### Public Pages
- `/` - Home page
- `/register/` - Register new account
- `/login/` - Login
- `/skills/` - Browse skills

### Authenticated Pages
- `/dashboard/` - User dashboard
- `/profile/<username>/` - View profile
- `/profile/edit/` - Edit your profile
- `/skills/create/` - Create new skill
- `/skills/<id>/` - View skill details
- `/skills/<id>/edit/` - Edit skill
- `/requests/my-requests/` - Manage exchanges
- `/notifications/` - View notifications

### Admin
- `/admin/` - Admin interface
- `/admin/users/userprofile/` - Manage users
- `/admin/skills/skill/` - Manage skills
- `/admin/requests_app/skillrequest/` - Manage requests

## 💾 Database Configuration

### MySQL Setup
```sql
CREATE DATABASE skillexchange;
CREATE USER 'skillexchange'@'localhost' IDENTIFIED BY 'your_password';
GRANT ALL PRIVILEGES ON skillexchange.* TO 'skillexchange'@'localhost';
FLUSH PRIVILEGES;
```

### .env Configuration
```
DB_NAME=skillexchange
DB_USER=skillexchange
DB_PASSWORD=your_password
DB_HOST=localhost
DB_PORT=3306
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
```

## 🎨 Design System

### Color Palette
| Color | Hex | Usage |
|-------|-----|-------|
| Navy | #1a2f4a | Primary background |
| Slate | #475569 | Secondary elements |
| Teal | #0d9488 | Buttons & accents |
| White | #ffffff | Text & cards |
| Gray | #6b7280 | Muted text |

### CSS Classes
```css
.btn-teal          /* Primary button */
.card-skill        /* Skill card */
.profile-avatar    /* Profile image */
.rating            /* Star rating */
.text-teal         /* Teal text */
.shadow-teal       /* Teal shadow */
```

## 🔧 Common Commands

### Django Management
```bash
# Create migrations
python manage.py makemigrations

# Apply migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Collect static files
python manage.py collectstatic

# Run development server
python manage.py runserver

# Access shell
python manage.py shell

# Run tests
python manage.py test

# Create app
python manage.py startapp app_name
```

### Docker Commands
```bash
# Build and run
docker-compose up --build

# Run in background
docker-compose up -d

# Stop containers
docker-compose down

# View logs
docker-compose logs -f web

# Execute command in container
docker-compose exec web python manage.py migrate
```

## 📱 Responsive Breakpoints

```css
Mobile: < 576px
Tablet: 576px - 992px
Desktop: > 992px
```

## 🔐 Important Security Notes

1. **Never commit secrets** - Use .env files
2. **Change SECRET_KEY** in production
3. **Set DEBUG=False** in production
4. **Use HTTPS** in production
5. **Validate all inputs** in forms
6. **Use CSRF tokens** on all forms

## 🐛 Troubleshooting

### Issue: Import Error "No module named 'django'"
**Solution**: Run `pip install -r requirements.txt`

### Issue: "Unknown database 'skillexchange'"
**Solution**: Run `python manage.py migrate`

### Issue: "Access denied for user 'skillexchange'"
**Solution**: Check DB_USER and DB_PASSWORD in .env

### Issue: Image upload fails
**Solution**: Verify Cloudinary credentials in .env

### Issue: Static files not loading
**Solution**: Run `python manage.py collectstatic`

## 📈 Performance Tips

1. **Use indexes** on frequently searched fields
2. **Paginate** large result sets
3. **Cache** expensive queries
4. **Compress** static files
5. **Optimize** images via Cloudinary

## 🔄 Workflow Examples

### Create a Skill
1. Login to account
2. Click "Share a Skill"
3. Fill form with details
4. Upload image
5. Click "Share Skill"

### Request a Skill
1. Browse skills page
2. Click skill you want
3. Click "Request Exchange"
4. Enter skill you offer
5. Add message (optional)
6. Click "Send Request"

### Accept & Rate
1. Go to Dashboard
2. View received requests
3. Click "Accept"
4. After exchange, click "Complete"
5. Rate and review
6. Submit

## 📚 File Organization

```
skillexchange/
├── Django Config
│   ├── settings.py     ← Main config
│   ├── urls.py         ← URL routing
│   └── wsgi.py         ← Production
├── Apps
│   ├── users/          ← Auth
│   ├── skills/         ← Listing
│   ├── requests_app/   ← Exchanges
│   └── notifications/  ← Alerts
├── Templates
│   ├── base.html       ← Layout
│   ├── home.html       ← Landing
│   ├── users/          ← Auth pages
│   ├── skills/         ← Skill pages
│   └── requests_app/   ← Exchange pages
└── Static
    ├── css/style.css   ← Styling
    └── js/main.js      ← JavaScript
```

## 🚢 Deployment Checklist

- [ ] Update settings.py (DEBUG=False)
- [ ] Set SECRET_KEY to strong random string
- [ ] Configure ALLOWED_HOSTS
- [ ] Setup environment variables
- [ ] Run migrations on production DB
- [ ] Collect static files
- [ ] Configure Cloudinary
- [ ] Setup SSL/HTTPS
- [ ] Configure email
- [ ] Setup backups
- [ ] Enable monitoring
- [ ] Configure CDN (optional)

## 📞 Support Resources

- **Django Docs**: https://docs.djangoproject.com/
- **Bootstrap Docs**: https://getbootstrap.com/
- **MySQL Docs**: https://dev.mysql.com/doc/
- **Cloudinary Docs**: https://cloudinary.com/documentation

## 🎯 Model Overview

```python
UserProfile
├── user (User)
├── bio
├── avatar (Cloudinary)
├── expertise_level
└── rating

Skill
├── user (User)
├── title, description
├── category
├── expertise_level
├── image (Cloudinary)
└── status

SkillRequest
├── requester (User)
├── provider (User)
├── skill_requested (Skill)
├── skill_offered
└── status

Notification
├── user (User)
├── type
├── title, message
├── actor (User)
└── is_read
```

## 🎓 Learning Path

1. **Basics**: Read README.md
2. **Setup**: Follow Quick Start
3. **Testing**: Create test accounts
4. **Exploration**: Browse admin panel
5. **Customization**: Modify templates
6. **Extension**: Add new features
7. **Deployment**: Follow deployment guide

---

**Version**: 1.0.0  
**Last Updated**: May 2024  
**Status**: Production Ready ✓

Happy skill exchanging! 🎉
