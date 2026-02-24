FROM php:8.4-fpm

# Install nginx
RUN apt-get update && apt-get install -y --no-install-recommends \
    nginx \
    && rm -rf /var/lib/apt/lists/*

# Set document root
ENV DOCUMENT_ROOT=/var/www/html

# Copy nginx config
COPY nginx.conf /etc/nginx/sites-available/default

# Copy PHP application
COPY index.php ${DOCUMENT_ROOT}/index.php

# Copy and set startup script
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 80

CMD ["/start.sh"]
