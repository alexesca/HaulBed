Geocoder.configure(
  # Geocoding options
  timeout: 3,                 # geocoding service timeout (secs)
  lookup: :nominatim,         # name of geocoding service (symbol)
  language: :en,              # ISO-639 language code
  use_https: true,            # use HTTPS for lookup requests? (if supported)

  # Nominatim is free and doesn't require an API key
  # For production, consider using a paid service like Google Maps API
  http_headers: { "User-Agent" => "HaulBed" },

  # Caching configuration
  cache: Rails.cache,
  cache_prefix: 'geocoder:',

  # Units: :km for kilometers or :mi for miles
  units: :mi
)
