# HaulBed - Peer-to-Peer Hauling Platform

A Rails application that connects people who need items hauled with truck/trailer owners, similar to ride-sharing but for cargo transport.

## Features

- **Dual Role System**: Users can sign up as riders (those who need hauling), drivers (those with trucks/trailers), or both
- **Auth0 Authentication**: Secure authentication with Auth0 integration
- **Haul Request Management**: Create requests with photos, track status, and manage deliveries
- **Driver Discovery**: Find nearby available drivers based on location
- **Geocoding**: Automatic address geocoding and distance calculation
- **Image Uploads**: Active Storage with S3 for storing load photos
- **Real-time UX**: Hotwire (Turbo + Stimulus) for reactive user experience
- **Modern UI**: Tailwind CSS for responsive, mobile-friendly design

## Tech Stack

- **Framework**: Rails 7.2.3
- **Ruby**: 3.3.6
- **Database**: PostgreSQL
- **Authentication**: Auth0 with OmniAuth
- **File Storage**: Active Storage + Amazon S3
- **Frontend**: Hotwire (Turbo + Stimulus)
- **Styling**: Tailwind CSS
- **Geocoding**: Geocoder gem (using Nominatim)

## Prerequisites

- Ruby 3.3.6
- PostgreSQL 9.3+
- Node.js (for JavaScript dependencies)
- Auth0 account
- AWS account (for S3 storage)

## Setup Instructions

### 1. Clone the repository

```bash
git clone https://github.com/your-username/HaulBed.git
cd HaulBed
```

### 2. Install dependencies

```bash
bundle install
```

### 3. Configure environment variables

Copy the example environment file:

```bash
cp .env.example .env
```

Then edit `.env` with your credentials:

```env
# Auth0 Configuration
AUTH0_DOMAIN=your-domain.auth0.com
AUTH0_CLIENT_ID=your_client_id
AUTH0_CLIENT_SECRET=your_client_secret

# AWS S3 Configuration
AWS_ACCESS_KEY_ID=your_aws_access_key
AWS_SECRET_ACCESS_KEY=your_aws_secret_key
AWS_REGION=us-east-1
AWS_BUCKET=your-bucket-name
```

### 4. Set up Auth0

1. Create an Auth0 account at https://auth0.com
2. Create a new application (Regular Web Application)
3. Configure the following settings:
   - **Allowed Callback URLs**: `http://localhost:3000/auth/auth0/callback`
   - **Allowed Logout URLs**: `http://localhost:3000`
   - **Allowed Web Origins**: `http://localhost:3000`
4. Copy your Domain, Client ID, and Client Secret to your `.env` file

### 5. Set up AWS S3

1. Create an AWS account at https://aws.amazon.com
2. Create an S3 bucket for file uploads
3. Create an IAM user with S3 access
4. Copy the Access Key ID and Secret Access Key to your `.env` file

### 6. Database setup

```bash
# Create the database
rails db:create

# Run migrations
rails db:migrate

# (Optional) Seed the database
rails db:seed
```

### 7. Start the server

```bash
# Start the Rails server
rails server

# In another terminal, start the Tailwind CSS build process
rails tailwindcss:watch
```

Visit `http://localhost:3000` to see the application.

## Database Models

### User
- Authentication via Auth0
- Roles: rider, driver, or both
- Profile information (name, email, phone)

### DriverProfile
- Belongs to User
- Vehicle details (type, dimensions, capacity)
- Pricing (rate per mile)
- Location (latitude, longitude for geocoding)
- Availability status
- Vehicle photo

### HaulRequest
- Belongs to rider (User) and optionally driver (User)
- Pickup and dropoff addresses with geocoding
- Load description and estimated weight
- Multiple photo attachments
- Status tracking (pending, accepted, declined, completed, cancelled)
- Distance calculation

## Key Routes

- `GET /` - Landing page
- `GET /login` - Login with Auth0
- `GET /dashboard` - User dashboard (riders and drivers)
- `GET /profile/edit` - Edit user profile
- `GET /haul_requests` - List all haul requests
- `GET /haul_requests/new` - Create new haul request
- `GET /haul_requests/:id` - View haul request details
- `GET /drivers` - Browse available drivers
- `PATCH /haul_requests/:id/accept` - Accept haul request (drivers)
- `PATCH /haul_requests/:id/decline` - Decline haul request (drivers)
- `PATCH /haul_requests/:id/complete` - Mark as completed (drivers)
- `PATCH /haul_requests/:id/cancel` - Cancel request (riders)

## Configuration

### Geocoding

The application uses the Nominatim geocoding service (free, no API key required). For production, consider using a paid service like Google Maps API for better reliability and rate limits.

Configure in `config/initializers/geocoder.rb`:

```ruby
Geocoder.configure(
  timeout: 3,
  lookup: :nominatim,
  http_headers: { "User-Agent" => "HaulBed" },
  units: :mi
)
```

### Active Storage

Development uses local disk storage. Production uses Amazon S3.

Configure in `config/storage.yml` and update environment variables.

## Development

### Running tests

```bash
# Tests not yet implemented
# rails test
```

### Code quality

```bash
# Run Rubocop
rubocop

# Run Brakeman (security scanner)
brakeman
```

## Deployment

1. Set up production database
2. Configure environment variables on your hosting platform
3. Set `RAILS_ENV=production`
4. Precompile assets: `rails assets:precompile`
5. Run migrations: `rails db:migrate`
6. Start the server

## Future Enhancements

- Real-time location tracking
- In-app messaging between riders and drivers
- Stripe payment integration
- Rating and review system
- Push notifications
- Driver earnings dashboard
- Insurance verification
- Multi-language support

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is open source and available under the [MIT License](LICENSE).
